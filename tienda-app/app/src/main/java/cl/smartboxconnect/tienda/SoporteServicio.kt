package cl.smartboxconnect.tienda

import android.app.ActivityManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.ServiceInfo
import android.graphics.Bitmap
import android.graphics.PixelFormat
import android.hardware.display.DisplayManager
import android.hardware.display.VirtualDisplay
import android.media.ImageReader
import android.media.projection.MediaProjection
import android.media.projection.MediaProjectionManager
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.HandlerThread
import android.os.IBinder
import android.os.Looper
import android.os.StatFs
import android.os.SystemClock
import android.provider.Settings
import android.util.DisplayMetrics
import android.view.WindowManager
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Servicio del soporte remoto (servicio en primer plano, con aviso fijo en la barra de notificaciones).
 *
 *  1. Recibe el permiso para compartir la pantalla (lo aceptó el cliente en SoporteActivity).
 *  2. Pide ayuda al servidor (código de 6 dígitos) y se conecta por WebSocket, reconectando si se corta internet.
 *  3. Cuando entra el técnico: manda la pantalla en JPEG (una imagen a la vez, la siguiente cuando el técnico
 *     avisa que la recibió) y ejecuta sus órdenes con la Accesibilidad.
 */
class SoporteServicio : Service() {

    companion object {
        private const val CANAL = "soporte"
        private const val AVISO_ID = 4821
        private const val EXTRA_CODIGO = "codigo"
        private const val EXTRA_DATOS = "datos"
        private const val EXTRA_ALTERNA = "alterna"
        private const val ACCION_TERMINAR = "cl.smartboxconnect.tienda.SOPORTE_TERMINAR"

        @Volatile var activo = false
            private set
        @Volatile private var instancia: SoporteServicio? = null

        /** La Accesibilidad se acaba de activar (puede pasar en plena sesión): se avisa al técnico. */
        fun controlActivado() { instancia?.avisarControl() }

        fun iniciar(ctx: Context, resultado: Int, datos: Intent) {
            val i = Intent(ctx, SoporteServicio::class.java).putExtra(EXTRA_CODIGO, resultado).putExtra(EXTRA_DATOS, datos)
            if (Build.VERSION.SDK_INT >= 26) ctx.startForegroundService(i) else ctx.startService(i)
        }

        /** Sin el permiso de compartir pantalla: la imagen sale del control remoto. El cliente ya lo aceptó en la tienda. */
        fun iniciarAlterna(ctx: Context) {
            val i = Intent(ctx, SoporteServicio::class.java).putExtra(EXTRA_ALTERNA, true)
            if (Build.VERSION.SDK_INT >= 26) ctx.startForegroundService(i) else ctx.startService(i)
        }

        fun terminar(ctx: Context) {
            if (!activo) { Soporte.cambiar(Soporte.Fase.INACTIVO); return }
            ctx.startService(Intent(ctx, SoporteServicio::class.java).setAction(ACCION_TERMINAR))
        }
    }

    private class Calidad(val ancho: Int, val jpeg: Int, val intervalo: Long)
    private val calidades = mapOf(
        "baja" to Calidad(854, 45, 260),
        "normal" to Calidad(1280, 55, 160),
        "alta" to Calidad(1920, 70, 130),
    )

    private val main = Handler(Looper.getMainLooper())
    private var hiloImagen: HandlerThread? = null
    private var proyeccion: MediaProjection? = null
    private var pantallaVirtual: VirtualDisplay? = null
    private var lector: ImageReader? = null
    @Volatile private var calidad = calidades.getValue("normal")
    @Volatile private var ancho = 0
    @Volatile private var alto = 0

    @Volatile private var ws: SoporteWs? = null
    @Volatile private var funcionando = false
    @Volatile private var tecnico = false
    @Volatile private var expira = 0L

    // Imagen lista para enviar
    private val candado = Object()
    @Volatile private var ultimoJpeg: ByteArray? = null
    @Volatile private var hayNueva = false
    @Volatile private var esperandoOk = false
    @Volatile private var ultimoEnvio = 0L
    @Volatile private var ultimaCaptura = 0L
    private var reutilizable: Bitmap? = null
    /** La imagen se saca con el control remoto (Accesibilidad) y no compartiendo la pantalla. */
    @Volatile private var alterna = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACCION_TERMINAR) {
            terminar("Terminaste el soporte.", avisarServidor = true)
            return START_NOT_STICKY
        }
        if (activo) return START_NOT_STICKY // ya hay una sesión
        SoporteRegistro.instalar(this)
        SoporteRegistro.evento(this, "Sesión iniciada (control: ${SoporteRegistro.estadoControl(this)})")
        val codigo = intent?.getIntExtra(EXTRA_CODIGO, 0) ?: 0
        @Suppress("DEPRECATION")
        val datos: Intent? = if (Build.VERSION.SDK_INT >= 33) intent?.getParcelableExtra(EXTRA_DATOS, Intent::class.java)
        else intent?.getParcelableExtra(EXTRA_DATOS)
        alterna = intent?.getBooleanExtra(EXTRA_ALTERNA, false) == true
        if (datos == null && !alterna) { stopSelf(); return START_NOT_STICKY }

        // Android exige mostrar el aviso fijo ANTES de empezar a capturar la pantalla
        crearCanal()
        val aviso = notificacion("Preparando soporte remoto…")
        if (alterna) {
            if (Build.VERSION.SDK_INT >= 34) startForeground(AVISO_ID, aviso, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE)
            else if (Build.VERSION.SDK_INT >= 29) startForeground(AVISO_ID, aviso, 0)
            else startForeground(AVISO_ID, aviso)
        } else if (Build.VERSION.SDK_INT >= 29) startForeground(AVISO_ID, aviso, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION)
        else startForeground(AVISO_ID, aviso)
        activo = true
        instancia = this
        funcionando = true
        Soporte.cambiar(Soporte.Fase.PIDIENDO)

        if (datos != null && !alterna) try {
            val mpm = getSystemService(Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
            proyeccion = mpm.getMediaProjection(codigo, datos)
            prepararCaptura()
        } catch (e: Exception) {
            terminar("Este equipo no permitió compartir la pantalla (${e.message ?: "error"}).", avisarServidor = false)
            return START_NOT_STICKY
        }

        Thread({ sesion() }, "soporte-conexion").start()
        Thread({ vigilarControl() }, "soporte-control").start()
        Thread({ enviarImagenes() }, "soporte-envio").start()
        Thread({ capturaAlterna() }, "soporte-captura").start()
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        if (activo) terminar("", avisarServidor = true)
        super.onDestroy()
    }

    // ---------- Aviso fijo ----------

    private fun crearCanal() {
        if (Build.VERSION.SDK_INT < 26) return
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        nm.createNotificationChannel(NotificationChannel(CANAL, "Soporte remoto", NotificationManager.IMPORTANCE_LOW).apply {
            description = "Aviso mientras Smart Box Connect te ayuda a distancia"
        })
    }

    private fun notificacion(texto: String): Notification {
        val flagsPi = PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 23) PendingIntent.FLAG_IMMUTABLE else 0)
        val abrir = PendingIntent.getActivity(this, 1, Intent(this, SoporteActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP), flagsPi)
        val cortar = PendingIntent.getService(this, 2, Intent(this, SoporteServicio::class.java).setAction(ACCION_TERMINAR), flagsPi)
        @Suppress("DEPRECATION")
        val b = if (Build.VERSION.SDK_INT >= 26) Notification.Builder(this, CANAL) else Notification.Builder(this)
        @Suppress("DEPRECATION")
        return b.setContentTitle("Soporte remoto SBC")
            .setContentText(texto)
            .setSmallIcon(android.R.drawable.presence_video_online)
            .setOngoing(true)
            .setContentIntent(abrir)
            .addAction(Notification.Action.Builder(null, "Terminar soporte", cortar).build())
            .build()
    }

    private fun avisar(texto: String) {
        try {
            (getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager).notify(AVISO_ID, notificacion(texto))
        } catch (_: Exception) {}
    }

    // ---------- Captura de pantalla ----------

    private fun medidas(): DisplayMetrics {
        val m = DisplayMetrics()
        @Suppress("DEPRECATION") (getSystemService(Context.WINDOW_SERVICE) as WindowManager).defaultDisplay.getRealMetrics(m)
        return m
    }

    private fun tamano(): Pair<Int, Int> {
        val m = medidas()
        val w = minOf(calidad.ancho, m.widthPixels).coerceAtLeast(320)
        val h = (m.heightPixels.toLong() * w / m.widthPixels).toInt()
        return (w and 1.inv()) to (h and 1.inv())
    }

    private fun prepararCaptura() {
        val p = proyeccion ?: return
        val hilo = HandlerThread("soporte-imagen").also { it.start() }
        hiloImagen = hilo
        val h = Handler(hilo.looper)
        // Android 14+ exige registrar este aviso antes de crear la pantalla virtual
        p.registerCallback(object : MediaProjection.Callback() {
            override fun onStop() {
                main.post {
                    if (!funcionando) return@post
                    pantallaVirtual = null
                    enviar(JSONObject().put("t", "aviso").put("msg", "El cliente dejó de compartir la pantalla. Aún puedes usar el control."))
                }
            }
        }, h)
        val (w, hgt) = tamano()
        ancho = w; alto = hgt
        val r = nuevoLector(w, hgt, h)
        pantallaVirtual = p.createVirtualDisplay("SoporteSBC", w, hgt, medidas().densityDpi,
            DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR, r.surface, null, h)
    }

    private fun nuevoLector(w: Int, h: Int, hilo: Handler): ImageReader {
        val r = ImageReader.newInstance(w, h, PixelFormat.RGBA_8888, 2)
        r.setOnImageAvailableListener({ lr -> capturar(lr) }, hilo)
        lector?.let { viejo -> hilo.postDelayed({ try { viejo.close() } catch (_: Exception) {} }, 500) }
        lector = r
        return r
    }

    private fun cambiarCalidad(nombre: String) {
        val c = calidades[nombre] ?: return
        calidad = c
        val hilo = hiloImagen ?: return
        val vd = pantallaVirtual ?: return
        Handler(hilo.looper).post {
            try {
                val (w, h) = tamano()
                ancho = w; alto = h
                val r = nuevoLector(w, h, Handler(hilo.looper))
                vd.resize(w, h, medidas().densityDpi)
                vd.surface = r.surface
                hayNueva = false
            } catch (_: Exception) {}
        }
    }

    /** Se llama cada vez que cambia la pantalla. Solo se convierte a JPEG si hay técnico mirando. */
    private fun capturar(r: ImageReader) {
        val img = try { r.acquireLatestImage() } catch (_: Exception) { null } ?: return
        try {
            val ahora = SystemClock.uptimeMillis()
            if (!tecnico || ahora - ultimaCaptura < calidad.intervalo) return
            ultimaCaptura = ahora
            val plano = img.planes[0]
            val px = plano.pixelStride
            val fila = plano.rowStride
            val anchoBuffer = fila / px
            var bmp = reutilizable
            if (bmp == null || bmp.width != anchoBuffer || bmp.height != img.height) {
                bmp = Bitmap.createBitmap(anchoBuffer, img.height, Bitmap.Config.ARGB_8888)
                reutilizable = bmp
            }
            bmp.copyPixelsFromBuffer(plano.buffer.rewind())
            val recorte = if (anchoBuffer != img.width) Bitmap.createBitmap(bmp, 0, 0, img.width, img.height) else bmp
            val out = ByteArrayOutputStream(96 * 1024)
            recorte.compress(Bitmap.CompressFormat.JPEG, calidad.jpeg, out)
            if (recorte !== bmp) recorte.recycle()
            synchronized(candado) {
                ultimoJpeg = out.toByteArray()
                hayNueva = true
                candado.notifyAll()
            }
        } catch (_: Exception) {
        } finally {
            try { img.close() } catch (_: Exception) {}
        }
    }

    /**
     * Imagen sin compartir pantalla: captura real en Android 11+, esquema en Android 7 a 10.
     * También entra si el cliente aceptó compartir pero el equipo no entrega ninguna imagen en 8 s.
     */
    private fun capturaAlterna() {
        val app = applicationContext
        var pausa = if (Build.VERSION.SDK_INT >= 31) 400L else 1050L
        var fallas = 0
        var real = Build.VERSION.SDK_INT >= 30
        var huella = 0
        var sinImagenDesde = 0L
        while (funcionando) {
            if (!tecnico) { sinImagenDesde = 0L; SystemClock.sleep(300); continue }
            val acc = SoporteAccesibilidad.instancia
            if (!alterna) {
                val ahora = SystemClock.uptimeMillis()
                if (sinImagenDesde == 0L) sinImagenDesde = ahora
                if (ultimoJpeg != null || pantallaVirtual == null) { // ya hay imagen, o el cliente dejó de compartir
                    SystemClock.sleep(1000); continue }
                if (acc == null || ahora - sinImagenDesde < 8000) { SystemClock.sleep(500); continue }
                alterna = true
                SoporteRegistro.evento(app, "Sin imagen al compartir pantalla: se usa el modo alternativo")
            }
            if (acc == null) { SystemClock.sleep(500); continue }
            val inicio = SystemClock.uptimeMillis()
            try {
                val (w, h) = tamano()
                ancho = w; alto = h
                val bmp: Bitmap?
                if (real) {
                    val (b, codigo) = acc.capturar(w, h)
                    bmp = b
                    if (b != null) fallas = 0
                    else if (codigo == 3) pausa = minOf(pausa + 200, 1100L) // Android pide ir más lento
                    else if (++fallas >= 4) {
                        real = false
                        SoporteRegistro.evento(app, "Este equipo no permite capturar (código $codigo): se usa el esquema")
                    }
                } else bmp = acc.esquema(w, h)
                if (bmp != null) {
                    val out = ByteArrayOutputStream(96 * 1024)
                    bmp.compress(Bitmap.CompressFormat.JPEG, calidad.jpeg, out)
                    bmp.recycle()
                    val datos = out.toByteArray()
                    val nueva = datos.contentHashCode()
                    if (nueva != huella && tecnico && funcionando) {
                        huella = nueva
                        synchronized(candado) { ultimoJpeg = datos; hayNueva = true; candado.notifyAll() }
                    }
                }
            } catch (e: Exception) {
                SoporteRegistro.evento(app, "Captura: ${e.javaClass.simpleName} ${e.message ?: ""}".take(120))
                SystemClock.sleep(1000)
            } catch (_: OutOfMemoryError) { SystemClock.sleep(2000) }
            SystemClock.sleep((pausa - (SystemClock.uptimeMillis() - inicio)).coerceAtLeast(120))
        }
    }

    /** Manda la imagen más reciente cuando el técnico ya recibió la anterior (o pasaron 2 s). */
    private fun enviarImagenes() {
        while (funcionando) {
            var datos: ByteArray? = null
            synchronized(candado) {
                val ahora = SystemClock.uptimeMillis()
                val libre = !esperandoOk || ahora - ultimoEnvio > 2000
                if (tecnico && hayNueva && libre && ws?.abierto == true) {
                    datos = ultimoJpeg; hayNueva = false
                } else candado.wait(100)
            }
            val d = datos ?: continue
            if (ws?.binario(d) == true) {
                esperandoOk = true
                ultimoEnvio = SystemClock.uptimeMillis()
            }
        }
    }

    private fun pedirImagen() {
        synchronized(candado) {
            esperandoOk = false
            if (ultimoJpeg != null) hayNueva = true // la pantalla puede estar quieta: se reenvía la última
            ultimaCaptura = 0
            candado.notifyAll()
        }
    }

    private val reencendidos = ArrayDeque<Long>()
    @Volatile private var pausaHasta = 0L

    /**
     * Vuelve a encender el control, con freno: como mucho una vez cada 3 s, y si el equipo lo apaga
     * más de 8 veces en un minuto se pausa 60 s (encender y apagar sin parar puede colgar algunos TV).
     */
    private fun reencender(motivo: String) {
        val ahora = SystemClock.elapsedRealtime()
        synchronized(reencendidos) {
            if (ahora < pausaHasta) return
            if (reencendidos.isNotEmpty() && ahora - reencendidos.last() < 3000) return
            while (reencendidos.isNotEmpty() && ahora - reencendidos.first() > 60000) reencendidos.removeFirst()
            if (reencendidos.size >= 8) {
                pausaHasta = ahora + 60000
                reencendidos.clear()
                SoporteRegistro.evento(this, "Pausa de 60 s: el equipo apaga el control una y otra vez")
                enviar(JSONObject().put("t", "aviso").put("msg", "El TV apaga el control una y otra vez: se pausa 1 minuto para no colgarlo. Mientras, solo puedes ver."))
                return
            }
            reencendidos.addLast(ahora)
        }
        if (Soporte.autoActivar(this)) SoporteRegistro.evento(this, motivo)
    }

    /** Si la tienda tiene permiso de ADB, mantiene encendido el control remoto durante toda la sesión. */
    private fun vigilarControl() {
        if (!Soporte.puedeAutoActivar(this)) return
        // Apenas algo del equipo cambia el ajuste de Accesibilidad, se vuelve a encender (sin esperar)
        val hilo = HandlerThread("soporte-ajustes").also { it.start() }
        val observador = object : android.database.ContentObserver(Handler(hilo.looper)) {
            override fun onChange(selfChange: Boolean) {
                if (!funcionando) return
                val cr = contentResolver
                val lista = try { Settings.Secure.getString(cr, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: "" } catch (_: Exception) { "?" }
                val general = try { Settings.Secure.getInt(cr, Settings.Secure.ACCESSIBILITY_ENABLED, -1) } catch (_: Exception) { -1 }
                if (lista.contains(packageName)) return
                SoporteRegistro.evento(this@SoporteServicio, "Apagado en Ajustes (general=$general, lista='${lista.take(60)}', tienda al frente=${SoporteActivity.visible})")
                reencender("Control remoto encendido otra vez")
            }
        }
        try {
            contentResolver.registerContentObserver(Settings.Secure.getUriFor(Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES), false, observador)
        } catch (_: Exception) {}
        while (funcionando) {
            if (SoporteAccesibilidad.instancia == null && !Soporte.controlEnAjustes(this)) reencender("Control remoto encendido automáticamente")
            SystemClock.sleep(1000)
        }
        try { contentResolver.unregisterContentObserver(observador) } catch (_: Exception) {}
        hilo.quitSafely()
    }

    // ---------- Conexión ----------

    private fun sesion() {
        val sol = try { Soporte.pedir(this) } catch (e: Exception) {
            main.post { terminar(e.message ?: "No se pudo pedir ayuda.", avisarServidor = false) }
            return
        }
        expira = fechaMs(sol.expira) ?: (System.currentTimeMillis() + 30 * 60000L)
        Soporte.cambiar(Soporte.Fase.ESPERANDO, sol.codigo)
        avisar("Código ${Soporte.formatear(sol.codigo)} · esperando al técnico")

        var espera = 2000L
        while (funcionando) {
            if (System.currentTimeMillis() > expira + 60000) {
                main.post { terminar("La solicitud venció. Si aún necesitas ayuda, pídela de nuevo.", avisarServidor = false) }
                return
            }
            val c = SoporteWs(sol.ws,
                alAbrir = {
                    SoporteRegistro.evento(this, "Conectado al servidor")
                    espera = 2000L
                    enviar(hola())
                },
                alTexto = { t -> recibir(t) },
                alBinario = {})
            ws = c
            try {
                Thread({
                    // ping cada 25 s para que la conexión no se corte por inactividad
                    while (funcionando && ws === c) {
                        SystemClock.sleep(25000)
                        if (c.abierto) c.texto("{\"t\":\"ping\"}")
                    }
                }, "soporte-ping").start()
                c.conectar()
            } catch (e: SoporteWs.Rechazo) {
                SoporteRegistro.evento(this, "Servidor rechazó la conexión (${e.codigo})")
                if (e.codigo == 410 || e.codigo == 403 || e.codigo == 404) {
                    main.post { terminar("La sesión de soporte terminó.", avisarServidor = false) }
                    return
                }
            } catch (e: Exception) {
                SoporteRegistro.evento(this, "Conexión cortada: ${e.javaClass.simpleName} ${e.message ?: ""}".take(120))
            }
            if (!funcionando) return
            // Se cortó: el técnico deja de ver hasta que vuelva internet
            if (tecnico) { tecnico = false; Soporte.cambiar(Soporte.Fase.ESPERANDO, Soporte.codigo, "Se cortó el internet. Reconectando…") }
            mostrarAvisoEnPantalla(false)
            SystemClock.sleep(espera)
            espera = minOf(espera * 2, 15000L)
        }
    }

    /** Una sola cola de envío, en su propio hilo: Android corta la conexión si se usa la red desde el hilo principal. */
    private val cola = java.util.concurrent.Executors.newSingleThreadExecutor()

    private fun enviar(j: JSONObject) {
        val c = ws ?: return
        val t = j.toString()
        try { cola.execute { c.texto(t) } } catch (_: Exception) {}
    }

    private fun res(id: String, ok: Boolean, msg: String = "") {
        if (id.isBlank() && msg.isBlank()) return
        enviar(JSONObject().put("t", "res").put("id", id).put("ok", ok).put("msg", msg))
    }

    private fun hola(): JSONObject = JSONObject().put("t", "hola")
        .put("modelo", (Build.MANUFACTURER + " " + Build.MODEL).trim())
        .put("android", Build.VERSION.RELEASE)
        .put("ancho", ancho).put("alto", alto)
        .put("control", Soporte.controlActivo(this))
        .put("controlDetalle", SoporteRegistro.estadoControl(this))
        .put("version", Soporte.version(this))

    private fun recibir(texto: String) {
        val m = try { JSONObject(texto) } catch (_: Exception) { return }
        val id = m.optString("id")
        when (m.optString("t")) {
            "ok" -> synchronized(candado) { esperandoOk = false; candado.notifyAll() }
            "bienvenido" -> fechaMs(m.optString("expira"))?.let { expira = it }
            "tecnico" -> {
                val si = m.optBoolean("conectado")
                tecnico = si
                if (si) {
                    enviar(hola())
                    pedirImagen()
                    Soporte.cambiar(Soporte.Fase.CONECTADO, Soporte.codigo)
                    avisar("Técnico conectado · Smart Box Connect está manejando tu equipo")
                } else {
                    Soporte.cambiar(Soporte.Fase.ESPERANDO, Soporte.codigo)
                    avisar("Código ${Soporte.formatear(Soporte.codigo)} · esperando al técnico")
                }
                mostrarAvisoEnPantalla(si)
            }
            "fin" -> {
                val motivo = when (m.optString("motivo")) {
                    "tecnico" -> "Smart Box Connect terminó el soporte. ¡Gracias!"
                    "tiempo" -> "Se acabó el tiempo de la sesión de soporte."
                    "nueva" -> ""
                    else -> "El soporte terminó."
                }
                main.post { terminar(motivo, avisarServidor = false) }
            }
            "calidad" -> cambiarCalidad(m.optString("v"))
            "tecla", "toque", "mantener", "deslizar", "texto" -> main.post { control(m, id) }
            "ajustes" -> main.post { res(id, abrirAjuste(m.optString("v")), "") }
            "abrir" -> main.post {
                val ok = abrirActividad(packageManager.getLaunchIntentForPackage(m.optString("paquete"))
                    ?: packageManager.getLeanbackLaunchIntentForPackage(m.optString("paquete")))
                res(id, ok, if (ok) "" else "No se pudo abrir la app")
            }
            "detalle" -> main.post {
                val ok = abrirActividad(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:" + m.optString("paquete"))))
                res(id, ok, if (ok) "Ficha abierta: ahí puedes borrar caché o forzar el cierre" else "No se pudo abrir la ficha")
            }
            "desinstalar" -> main.post {
                // Primero se sale al inicio: desinstalar una app que está abierta puede colgar algunos TV
                val acc = SoporteAccesibilidad.instancia
                val espera = if (acc != null && acc.performGlobalAction(android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_HOME)) 1200L else 0L
                main.postDelayed({
                    @Suppress("DEPRECATION")
                    val ok = abrirActividad(Intent(Intent.ACTION_DELETE, Uri.parse("package:" + m.optString("paquete"))))
                    res(id, ok, if (ok) "Confirma la desinstalación en la pantalla del TV" else "No se pudo pedir la desinstalación")
                }, espera)
            }
            "instalar" -> main.post { instalar(m, id) }
            "apps" -> Thread { enviar(JSONObject().put("t", "apps").put("id", id).put("lista", apps())) }.start()
            "info" -> Thread { enviar(JSONObject().put("t", "info").put("id", id).put("datos", info())) }.start()
        }
    }

    private fun mostrarAvisoEnPantalla(si: Boolean) = main.post { SoporteAccesibilidad.instancia?.mostrarAviso(si) }

    // ---------- Órdenes del técnico ----------

    private var ultimoAvisoControl = 0L

    fun avisarControl() {
        main.post { if (tecnico) mostrarAvisoEnPantalla(true) }
        Thread {
            enviar(hola())
            enviar(JSONObject().put("t", "aviso").put("msg", "✓ El cliente activó el control remoto: ya puedes manejar el equipo."))
        }.start()
    }

    private fun control(m: JSONObject, id: String) {
        val acc = SoporteAccesibilidad.instancia
        if (acc == null) {
            // Sin Accesibilidad: se le recuerda al técnico (como mucho cada 8 s, para no llenarlo de avisos)
            val ahora = SystemClock.uptimeMillis()
            if (ahora - ultimoAvisoControl > 8000) {
                ultimoAvisoControl = ahora
                enviar(hola())
                enviar(JSONObject().put("t", "aviso").put("msg", "El control remoto no está activado en el TV: solo puedes ver."))
            }
            return
        }
        val error: String? = when (m.optString("t")) {
            "tecla" -> acc.tecla(m.optString("k"))
            "toque" -> if (acc.toque(m.optDouble("x"), m.optDouble("y"), 60)) null else "No se pudo tocar"
            "mantener" -> if (acc.toque(m.optDouble("x"), m.optDouble("y"), 900)) null else "No se pudo mantener"
            "deslizar" -> if (acc.deslizar(m.optDouble("x1"), m.optDouble("y1"), m.optDouble("x2"), m.optDouble("y2"))) null else "No se pudo deslizar"
            "texto" -> acc.escribir(m.optString("v"))
            else -> null
        }
        if (error != null) res(id, false, error) else if (id.isNotBlank()) res(id, true)
    }

    /** Abre una pantalla. Desde Android 10 solo se puede desde la Accesibilidad (la app está en segundo plano). */
    private fun abrirActividad(i: Intent?): Boolean {
        if (i == null) return false
        val ctx: Context = SoporteAccesibilidad.instancia ?: this
        return try { ctx.startActivity(SoporteRegistro.sinPreguntar(ctx, i).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); true } catch (_: Exception) { false }
    }

    private fun abrirAjuste(v: String): Boolean {
        val accion = when (v) {
            "wifi" -> Settings.ACTION_WIFI_SETTINGS
            "red" -> Settings.ACTION_WIRELESS_SETTINGS
            "apps" -> Settings.ACTION_APPLICATION_SETTINGS
            "almacenamiento" -> Settings.ACTION_INTERNAL_STORAGE_SETTINGS
            "fecha" -> Settings.ACTION_DATE_SETTINGS
            "pantalla" -> Settings.ACTION_DISPLAY_SETTINGS
            "sonido" -> Settings.ACTION_SOUND_SETTINGS
            "accesibilidad" -> Settings.ACTION_ACCESSIBILITY_SETTINGS
            "desarrollador" -> Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS
            "fuentes" -> return Instalador.pedirPermisoDesde(SoporteAccesibilidad.instancia ?: this)
            else -> Settings.ACTION_SETTINGS
        }
        return abrirActividad(Intent(accion)) || abrirActividad(Intent(Settings.ACTION_SETTINGS))
    }

    private fun instalar(m: JSONObject, id: String) {
        val nombre = m.optString("nombre").ifBlank { "la app" }
        val url = m.optString("url")
        if (url.isBlank()) { res(id, false, "Esa app no tiene enlace de descarga"); return }
        enviar(JSONObject().put("t", "aviso").put("msg", "Descargando «$nombre» en el equipo…"))
        var ultimo = -1
        Descarga(applicationContext).iniciar(Acceso.urlDescarga(this, url), m.optString("paquete").ifBlank { nombre }, m.optString("sha256"),
            progreso = { leidos, total ->
                if (total > 0) {
                    val pct = (leidos * 100 / total).toInt() / 25 * 25
                    if (pct != ultimo && pct in 25..75) {
                        ultimo = pct
                        enviar(JSONObject().put("t", "aviso").put("msg", "«$nombre»: $pct% descargado"))
                    }
                }
            },
            listo = { apk ->
                val problema = Instalador.revisar(this, apk)
                when {
                    problema != null -> res(id, false, problema)
                    !Instalador.puedeInstalar(this) -> {
                        Instalador.pedirPermisoDesde(SoporteAccesibilidad.instancia ?: this)
                        res(id, false, "Falta el permiso «Fuentes desconocidas» de la tienda: lo abrí en el TV. Actívalo y vuelve a instalar.")
                    }
                    else -> try {
                        Instalador.instalar(SoporteAccesibilidad.instancia ?: this, apk)
                        res(id, true, "«$nombre» descargada: acepta «Instalar» en la pantalla del TV")
                    } catch (e: Exception) {
                        res(id, false, "No se pudo abrir el instalador: ${e.message}")
                    }
                }
            },
            error = { msg -> res(id, false, "No se pudo descargar «$nombre»: $msg") })
    }

    // ---------- Datos del equipo ----------

    @Suppress("DEPRECATION")
    private fun apps(): JSONArray {
        val pm = packageManager
        val lista = JSONArray()
        val todas = try { pm.getInstalledApplications(0) } catch (_: Exception) { emptyList<ApplicationInfo>() }
        for (a in todas) {
            if (a.packageName == packageName) continue
            val abre = pm.getLaunchIntentForPackage(a.packageName) != null || pm.getLeanbackLaunchIntentForPackage(a.packageName) != null
            val sistema = a.flags and ApplicationInfo.FLAG_SYSTEM != 0 && a.flags and ApplicationInfo.FLAG_UPDATED_SYSTEM_APP == 0
            if (!abre && sistema) continue
            val ver = try { pm.getPackageInfo(a.packageName, 0).versionName ?: "" } catch (_: Exception) { "" }
            lista.put(JSONObject().put("nombre", try { pm.getApplicationLabel(a).toString() } catch (_: Exception) { a.packageName })
                .put("paquete", a.packageName).put("version", ver).put("sistema", sistema))
        }
        return lista
    }

    private fun info(): JSONObject {
        val d = JSONObject()
        val gb = { b: Long -> String.format(Locale.US, "%.1f GB", b / 1_073_741_824.0) }
        d.put("Modelo", (Build.MANUFACTURER + " " + Build.MODEL).trim())
        d.put("Android", "${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
        d.put("Tienda", Soporte.version(this) + (if (packageName.endsWith(".prueba")) " (PRUEBA)" else ""))
        d.put("Control remoto", SoporteRegistro.estadoControl(this))
        d.put("Imagen", if (!alterna) "Pantalla compartida" else if (Build.VERSION.SDK_INT >= 30) "Alternativa (captura del control remoto)" else "Alternativa (esquema)")
        d.put("Activación automática", if (Soporte.puedeAutoActivar(this)) "Sí (permiso dado por ADB)" else "No")
        try {
            val s = StatFs(Environment.getDataDirectory().path)
            d.put("Almacenamiento libre", "${gb(s.availableBytes)} de ${gb(s.totalBytes)}")
        } catch (_: Exception) {}
        try {
            val mi = ActivityManager.MemoryInfo()
            (getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager).getMemoryInfo(mi)
            d.put("RAM libre", "${gb(mi.availMem)} de ${gb(mi.totalMem)}")
        } catch (_: Exception) {}
        val m = medidas()
        d.put("Pantalla", "${m.widthPixels} × ${m.heightPixels}")
        d.put("Red", red())
        d.put("Hora del equipo", SimpleDateFormat("dd-MM-yyyy HH:mm", Locale.US).format(Date()))
        d.put("Encendido hace", horas(SystemClock.elapsedRealtime()))
        d.put("Instalar apps", if (Instalador.puedeInstalar(this)) "Permitido" else "Falta «Fuentes desconocidas»")
        d.put("Eventos", SoporteRegistro.lista().joinToString("\n").ifBlank { "—" })
        SoporteRegistro.ultimoError(this).takeIf { it.isNotBlank() }?.let { d.put("Último error", it) }
        return d
    }

    private fun red(): String = try {
        val cm = getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val cap = cm.getNetworkCapabilities(cm.activeNetwork)
        when {
            cap == null -> "Sin conexión"
            cap.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET) -> "Cable (Ethernet)"
            cap.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) -> "Wi-Fi"
            cap.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) -> "Datos móviles"
            cap.hasTransport(NetworkCapabilities.TRANSPORT_VPN) -> "VPN"
            else -> "Conectado"
        } + (if (cap?.hasTransport(NetworkCapabilities.TRANSPORT_VPN) == true) " + VPN" else "")
    } catch (_: Exception) { "Desconocida" }

    private fun horas(ms: Long): String {
        val min = ms / 60000
        return if (min < 60) "$min min" else if (min < 1440) "${min / 60} h ${min % 60} min" else "${min / 1440} días"
    }

    private fun fechaMs(iso: String): Long? = try {
        SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US).apply { timeZone = java.util.TimeZone.getTimeZone("UTC") }
            .parse(iso.take(19))?.time
    } catch (_: Exception) { null }

    // ---------- Fin ----------

    private fun terminar(msg: String, avisarServidor: Boolean) {
        if (funcionando) SoporteRegistro.evento(this, "Sesión terminada" + if (msg.isNotBlank()) ": $msg".take(80) else "")
        if (!activo && !funcionando) { Soporte.cambiar(Soporte.Fase.INACTIVO, msg = msg); return }
        funcionando = false
        tecnico = false
        val c = ws
        ws = null
        Thread {
            if (avisarServidor) c?.texto("{\"t\":\"fin\"}")
            SystemClock.sleep(150)
            c?.cerrar()
        }.start()
        synchronized(candado) { candado.notifyAll() }
        SoporteAccesibilidad.instancia?.mostrarAviso(false)
        try { pantallaVirtual?.release() } catch (_: Exception) {}
        pantallaVirtual = null
        try { proyeccion?.stop() } catch (_: Exception) {}
        proyeccion = null
        val hilo = hiloImagen
        hiloImagen = null
        if (hilo != null) Handler(hilo.looper).post {
            try { lector?.close() } catch (_: Exception) {}
            lector = null
            hilo.quitSafely()
        }
        activo = false
        if (instancia === this) instancia = null
        Soporte.cambiar(Soporte.Fase.INACTIVO, msg = msg)
        stopForeground(STOP_FOREGROUND_REMOVE) // el soporte solo existe desde Android 7 (API 24)
        stopSelf()
    }
}
