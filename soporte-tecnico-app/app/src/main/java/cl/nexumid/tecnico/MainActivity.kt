package cl.nexumid.tecnico

import android.app.Activity
import android.app.AlertDialog
import android.content.Context
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.Editable
import android.text.InputType
import android.text.TextWatcher
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import android.widget.Button
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import cl.smartboxconnect.tienda.SoporteWs
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.TimeZone

/**
 * SBC Técnico: app del técnico para el soporte remoto de la Tienda SBC.
 * Ingreso con la clave → clientes esperando → pantalla en vivo + control + apps + equipo.
 * Habla el mismo protocolo que el panel web (sbc-soporte/PROTOCOLO.md).
 */
class MainActivity : Activity() {

    private companion object {
        const val API_JSON = "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/api.json"
        const val SERVIDOR_RESPALDO = "https://sbc-soporte.nexumid-familia.workers.dev"
        const val CATALOGO = "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/apps.json"

        const val FONDO = 0xFF05070D.toInt()
        const val PANEL = 0xFF0B111C.toInt()
        const val PANEL2 = 0xFF101A2A.toInt()
        const val BORDE = 0xFF1B2A40.toInt()
        const val NEON = 0xFF00B4FF.toInt()
        const val NEON2 = 0xFF35D6FF.toInt()
        const val TEXTO = 0xFFE7F1FF.toInt()
        const val SUAVE = 0xFF8AA0BD.toInt()
        const val VERDE = 0xFF2BD98A.toInt()
        const val ROJO = 0xFFFF5470.toInt()
        const val AMARILLO = 0xFFFFC24B.toInt()
    }

    private val main = Handler(Looper.getMainLooper())
    private val cola = java.util.concurrent.Executors.newSingleThreadExecutor()
    private val prefs by lazy { getSharedPreferences("tecnico", Context.MODE_PRIVATE) }
    private var clave = ""
    private var servidor = ""
    private var pantallaActual = ""

    // Lista
    private val refresco = object : Runnable {
        override fun run() { if (pantallaActual == "lista") { cargarSolicitudes(); main.postDelayed(this, 4000) } }
    }
    private var cajaAbiertas: LinearLayout? = null
    private var cajaRecientes: LinearLayout? = null
    private var lineaEstado: TextView? = null

    // Sesión
    private var ws: SoporteWs? = null
    private var sesion: JSONObject? = null
    @Volatile private var finalizada = false
    private var reintentos = 0
    private var sigId = 1
    private var imagen: ImageView? = null
    private var mensaje: TextView? = null
    private var punto: View? = null
    private var cajaApps: LinearLayout? = null
    private var cajaCatalogo: LinearLayout? = null
    private var cajaDatos: LinearLayout? = null
    private var filtro = ""
    private var appsEquipo = JSONArray()
    private var ultimaImagen: Bitmap? = null
    private var pestana = "control"
    private var sinControl = false
    private var avisoControl: TextView? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        clave = prefs.getString("clave", "") ?: ""
        servidor = prefs.getString("servidor", "") ?: ""
        Thread { buscarServidor() }.start()
        if (clave.isBlank()) verIngreso() else verLista()
    }

    override fun onResume() {
        super.onResume()
        if (pantallaActual == "lista") { main.removeCallbacks(refresco); main.post(refresco) }
    }

    override fun onPause() {
        main.removeCallbacks(refresco)
        super.onPause()
    }

    override fun onDestroy() {
        finalizada = true
        ws?.cerrar()
        super.onDestroy()
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        if (pantallaActual == "sesion") armarSesion() // al girar el celular se reacomoda
    }

    @Deprecated("Atrás")
    override fun onBackPressed() {
        when (pantallaActual) {
            "sesion" -> salirSesion(cerrar = false)
            else -> super.onBackPressed()
        }
    }

    // ---------- Servidor ----------

    private fun buscarServidor() {
        try {
            val url = JSONObject(leer(API_JSON + "?t=" + System.currentTimeMillis() / 60000)).optString("url")
            if (url.isNotBlank()) {
                servidor = url.replace("sbc-tienda", "sbc-soporte").trimEnd('/')
                prefs.edit().putString("servidor", servidor).apply()
            }
        } catch (_: Exception) {}
    }

    private fun base() = servidor.ifBlank { SERVIDOR_RESPALDO }

    private fun leer(url: String): String {
        val c = URL(url).openConnection() as HttpURLConnection
        c.connectTimeout = 15000; c.readTimeout = 15000
        try { return c.inputStream.bufferedReader().use { it.readText() } } finally { c.disconnect() }
    }

    /** Llamada al servidor con la clave. Devuelve el JSON o lanza el mensaje de error. */
    private fun api(ruta: String, datos: JSONObject? = null): JSONObject {
        val c = URL(base() + ruta).openConnection() as HttpURLConnection
        try {
            c.connectTimeout = 15000; c.readTimeout = 15000
            c.setRequestProperty("Authorization", "Bearer $clave")
            if (datos != null) {
                c.requestMethod = "POST"; c.doOutput = true
                c.setRequestProperty("Content-Type", "application/json")
                c.outputStream.use { it.write(datos.toString().toByteArray()) }
            }
            val st = c.responseCode
            val txt = (if (st < 400) c.inputStream else c.errorStream)?.bufferedReader()?.use { it.readText() }.orEmpty()
            val j = try { JSONObject(txt) } catch (_: Exception) { JSONObject() }
            if (st == 401) throw ClaveMala()
            if (st >= 400 || !j.optBoolean("ok", true)) throw Exception(j.optString("error").ifBlank { "Error $st" })
            return j
        } finally { c.disconnect() }
    }

    private class ClaveMala : Exception("La clave no es correcta")

    private fun enHilo(trabajo: () -> Unit) = Thread {
        try { trabajo() } catch (e: ClaveMala) {
            main.post { salir("La clave no es correcta.") }
        } catch (e: Exception) {
            main.post { aviso(e.message ?: "Sin conexión", true) }
        }
    }.start()

    // ---------- Piezas de la interfaz ----------

    private fun dp(v: Int) = (v * resources.displayMetrics.density + 0.5f).toInt()

    private fun fondo(color: Int, borde: Int = BORDE, radio: Int = 12) = GradientDrawable().apply {
        setColor(color); cornerRadius = dp(radio).toFloat(); setStroke(dp(1), borde)
    }

    private fun texto(t: String, tam: Float = 15f, color: Int = TEXTO, negrita: Boolean = false) = TextView(this).apply {
        text = t; textSize = tam; setTextColor(color)
        if (negrita) typeface = Typeface.DEFAULT_BOLD
    }

    private fun boton(t: String, principal: Boolean = false, peligro: Boolean = false, accion: () -> Unit) = Button(this).apply {
        text = t; isAllCaps = false; textSize = 15f
        setTextColor(if (peligro) 0xFFFFB3C0.toInt() else Color.WHITE)
        background = when {
            principal -> GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, intArrayOf(0xFF0A8FD0.toInt(), 0xFF0071B0.toInt()))
                .apply { cornerRadius = dp(12).toFloat(); setStroke(dp(1), 0xFF19B8FF.toInt()) }
            peligro -> fondo(PANEL2, 0xFF5A2030.toInt())
            else -> fondo(PANEL2)
        }
        stateListAnimator = null
        minHeight = dp(46); minimumHeight = dp(46); minWidth = 0; minimumWidth = 0
        setPadding(dp(14), 0, dp(14), 0)
        setOnClickListener { it.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP); accion() }
    }

    private fun campo(pista: String, tipo: Int) = EditText(this).apply {
        hint = pista; inputType = tipo; textSize = 16f
        setTextColor(TEXTO); setHintTextColor(SUAVE)
        background = fondo(0xFF070C16.toInt()); setPadding(dp(14), dp(12), dp(14), dp(12))
        isSingleLine = true
    }

    private fun vertical(pad: Int = 0) = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL; setPadding(dp(pad), dp(pad), dp(pad), dp(pad)) }
    private fun horizontal() = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL; gravity = Gravity.CENTER_VERTICAL }
    private fun lp(w: Int = ViewGroup.LayoutParams.MATCH_PARENT, h: Int = ViewGroup.LayoutParams.WRAP_CONTENT, peso: Float = 0f, arriba: Int = 0, izq: Int = 0) =
        LinearLayout.LayoutParams(w, h, peso).apply { topMargin = dp(arriba); leftMargin = dp(izq) }

    private fun aviso(t: String, mal: Boolean = false) {
        if (t.isBlank()) return
        Toast.makeText(this, (if (mal) "⚠ " else "") + t, if (t.length > 60) Toast.LENGTH_LONG else Toast.LENGTH_SHORT).show()
    }

    private fun titulo(): TextView = texto("Soporte remoto ", 22f, TEXTO, true).apply {
        val s = android.text.SpannableString("Soporte remoto SBC")
        s.setSpan(android.text.style.ForegroundColorSpan(NEON), 15, 18, 0)
        text = s
    }

    // ---------- Ingreso ----------

    private fun verIngreso(error: String = "") {
        pantallaActual = "ingreso"
        val caja = vertical(24)
        caja.gravity = Gravity.CENTER
        val tarjeta = vertical(22).apply { background = fondo(PANEL, BORDE, 18) }
        tarjeta.addView(titulo())
        tarjeta.addView(texto("App del técnico · Smart Box Connect", 13f, SUAVE), lp(arriba = 4))
        val c = campo("Clave de técnico", InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_VARIATION_PASSWORD)
        tarjeta.addView(c, lp(arriba = 18))
        val err = texto(error, 13f, ROJO)
        val entrar = boton("Entrar", principal = true) {
            val k = c.text.toString().trim()
            if (k.isEmpty()) return@boton
            clave = k
            enHilo {
                api("/v1/tecnico/solicitudes")
                prefs.edit().putString("clave", k).apply()
                main.post { verLista() }
            }
        }
        c.setOnEditorActionListener { _, a, _ -> if (a == EditorInfo.IME_ACTION_DONE) { entrar.performClick(); true } else false }
        tarjeta.addView(entrar, lp(arriba = 12))
        tarjeta.addView(err, lp(arriba = 10))
        caja.addView(tarjeta, lp())
        setContentView(caja)
    }

    private fun salir(msg: String = "") {
        clave = ""; prefs.edit().remove("clave").apply()
        main.removeCallbacks(refresco)
        verIngreso(msg)
    }

    // ---------- Lista de clientes ----------

    private fun verLista() {
        pantallaActual = "lista"
        val sv = ScrollView(this)
        val caja = vertical(16)
        sv.addView(caja)

        val cab = horizontal()
        val tit = vertical()
        tit.addView(titulo())
        lineaEstado = texto("Buscando solicitudes…", 13f, SUAVE)
        tit.addView(lineaEstado)
        cab.addView(tit, lp(0, peso = 1f))
        cab.addView(boton("Salir") {
            AlertDialog.Builder(this).setMessage("¿Cerrar sesión en esta app?")
                .setPositiveButton("Salir") { _, _ -> salir() }.setNegativeButton("No", null).show()
        })
        caja.addView(cab)

        val fila = horizontal().apply { background = fondo(PANEL, BORDE, 16); setPadding(dp(12), dp(12), dp(12), dp(12)) }
        val cod = campo("Código del cliente (6 dígitos)", InputType.TYPE_CLASS_NUMBER)
        fila.addView(cod, lp(0, peso = 1f))
        fila.addView(boton("Conectar", principal = true) {
            val c = cod.text.toString().filter { it.isDigit() }
            if (c.length != 6) aviso("El código tiene 6 dígitos", true) else conectar(c)
        }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 10))
        caja.addView(fila, lp(arriba = 16))

        caja.addView(seccion("CLIENTES ESPERANDO"), lp(arriba = 22))
        cajaAbiertas = vertical()
        caja.addView(cajaAbiertas)
        caja.addView(seccion("ÚLTIMAS SESIONES"), lp(arriba = 22))
        cajaRecientes = vertical()
        caja.addView(cajaRecientes)
        setContentView(sv)
        main.removeCallbacks(refresco)
        main.post(refresco)
    }

    private fun seccion(t: String) = texto(t, 13f, SUAVE, true).apply { letterSpacing = 0.08f }

    private fun cargarSolicitudes() = enHilo {
        val j = api("/v1/tecnico/solicitudes")
        main.post { pintarSolicitudes(j) }
    }

    private fun pintarSolicitudes(j: JSONObject) {
        if (pantallaActual != "lista") return
        lineaEstado?.text = "Actualizado " + SimpleDateFormat("HH:mm:ss", Locale.US).format(java.util.Date())
        val ab = cajaAbiertas ?: return
        ab.removeAllViews()
        val lista = j.optJSONArray("abiertas") ?: JSONArray()
        if (lista.length() == 0) ab.addView(texto("No hay clientes esperando ayuda.", 15f, SUAVE).apply {
            gravity = Gravity.CENTER; background = fondo(PANEL, BORDE, 16); setPadding(dp(16), dp(26), dp(16), dp(26))
        }, lp(arriba = 8))
        for (i in 0 until lista.length()) {
            val s = lista.getJSONObject(i)
            val t = horizontal().apply { background = fondo(PANEL, BORDE, 16); setPadding(dp(14), dp(12), dp(12), dp(12)) }
            t.addView(texto(s.optString("codigo"), 20f, NEON2, true).apply { typeface = Typeface.MONOSPACE; setTypeface(typeface, Typeface.BOLD) })
            val info = vertical()
            val conectado = s.optString("estado") == "conectado"
            info.addView(texto(s.optString("cliente").ifBlank { "Cliente sin nombre" }, 15f, TEXTO, true))
            info.addView(texto((if (conectado) "● En sesión" else "● Esperando") + " · " + hace(s.optString("creado")), 12f, if (conectado) VERDE else AMARILLO))
            info.addView(texto(listOf(s.optString("modelo"), s.optString("android").let { if (it.isBlank()) "" else "Android $it" })
                .filter { it.isNotBlank() }.joinToString(" · "), 12f, SUAVE))
            t.addView(info, lp(0, peso = 1f, izq = 12))
            t.addView(boton("Conectar", principal = true) { conectar(s.optString("codigo")) })
            ab.addView(t, lp(arriba = 8))
        }
        val re = cajaRecientes ?: return
        re.removeAllViews()
        val rec = j.optJSONArray("recientes") ?: JSONArray()
        val motivos = mapOf("cliente" to "la cortó el cliente", "tecnico" to "la cerraste tú", "tiempo" to "se acabó el tiempo",
            "vencida" to "nadie se conectó", "nueva" to "pidió otra")
        if (rec.length() == 0) re.addView(texto("Todavía no hay sesiones.", 14f, SUAVE), lp(arriba = 6))
        for (i in 0 until rec.length()) {
            val s = rec.getJSONObject(i)
            re.addView(texto("${s.optString("cliente").ifBlank { "Cliente" }} · ${s.optString("modelo")}\n" +
                "${hace(s.optString("creado"))} · ${motivos[s.optString("motivo")] ?: s.optString("motivo")}", 13f, SUAVE).apply {
                setPadding(0, dp(8), 0, dp(8))
            })
        }
    }

    private fun hace(iso: String): String {
        val t = try {
            SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US).apply { timeZone = TimeZone.getTimeZone("UTC") }.parse(iso.take(19))?.time
        } catch (_: Exception) { null } ?: return ""
        val s = (System.currentTimeMillis() - t) / 1000
        return when {
            s < 60 -> "recién"
            s < 3600 -> "hace ${s / 60} min"
            s < 86400 -> "hace ${s / 3600} h"
            else -> SimpleDateFormat("dd-MM-yyyy", Locale.US).format(java.util.Date(t))
        }
    }

    // ---------- Sesión en vivo ----------

    private fun conectar(codigo: String) = enHilo {
        val j = api("/v1/tecnico/entrar", JSONObject().put("codigo", codigo))
        main.post {
            main.removeCallbacks(refresco)
            sesion = j; finalizada = false; reintentos = 0; ultimaImagen = null
            appsEquipo = JSONArray(); pestana = "control"; sinControl = false
            armarSesion()
            abrirWs(j.optString("ws"))
        }
    }

    private fun armarSesion() {
        val s = sesion ?: return
        pantallaActual = "sesion"
        val horizontalPantalla = resources.configuration.orientation == Configuration.ORIENTATION_LANDSCAPE
        val raiz = vertical()

        // Barra superior
        val barra = horizontal().apply { setBackgroundColor(PANEL); setPadding(dp(12), dp(8), dp(8), dp(8)) }
        punto = View(this).apply { background = GradientDrawable().apply { shape = GradientDrawable.OVAL; setColor(AMARILLO) } }
        barra.addView(punto, LinearLayout.LayoutParams(dp(10), dp(10)))
        val datos = vertical()
        datos.addView(texto(s.optString("cliente").ifBlank { "Cliente sin nombre" }, 15f, TEXTO, true).apply { isSingleLine = true })
        datos.addView(texto(listOf(s.optString("modelo"), s.optString("android").let { if (it.isBlank()) "" else "Android $it" }, "Código ${s.optString("codigo")}")
            .filter { it.isNotBlank() }.joinToString(" · "), 12f, SUAVE).apply { isSingleLine = true })
        barra.addView(datos, lp(0, peso = 1f, izq = 10))
        barra.addView(boton("Volver") { salirSesion(cerrar = false) })
        barra.addView(boton("Terminar", peligro = true) {
            AlertDialog.Builder(this).setMessage("¿Terminar la sesión con este cliente?")
                .setPositiveButton("Terminar") { _, _ -> salirSesion(cerrar = true) }.setNegativeButton("No", null).show()
        }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 6))
        raiz.addView(barra)

        // Aviso fijo si el cliente no activó el control remoto (Accesibilidad)
        avisoControl = texto("⚠ El control remoto no está activado en el TV: solo puedes ver. Pídele al cliente que en su TV, en la pantalla " +
            "de Soporte remoto, presione «Activar control remoto» y active «Soporte remoto SBC».", 13f, 0xFF1A1200.toInt(), true).apply {
            setBackgroundColor(AMARILLO); setPadding(dp(12), dp(8), dp(12), dp(8))
            visibility = if (sinControl) View.VISIBLE else View.GONE
        }
        raiz.addView(avisoControl)

        // Pantalla del cliente
        val marco = FrameLayout(this).apply { setBackgroundColor(0xFF020408.toInt()) }
        val img = ImageView(this).apply { scaleType = ImageView.ScaleType.FIT_CENTER; ultimaImagen?.let { setImageBitmap(it) } }
        imagen = img
        marco.addView(img, FrameLayout.LayoutParams(-1, -1))
        mensaje = texto("Conectando…\nEsperando la pantalla del cliente", 15f, SUAVE).apply {
            gravity = Gravity.CENTER; visibility = if (ultimaImagen == null) View.VISIBLE else View.GONE
        }
        marco.addView(mensaje, FrameLayout.LayoutParams(-1, -1))
        prepararToques(img)

        // Panel con pestañas
        val lado = vertical().apply { setBackgroundColor(PANEL) }
        val tabs = horizontal()
        val contenido = FrameLayout(this)
        val paneles = mapOf("control" to panelControl(), "apps" to panelApps(), "equipo" to panelEquipo())
        val botonesTab = mutableMapOf<String, TextView>()
        fun elegir(p: String) {
            pestana = p
            for ((k, v) in paneles) v.visibility = if (k == p) View.VISIBLE else View.GONE
            for ((k, b) in botonesTab) b.setTextColor(if (k == p) NEON2 else SUAVE)
        }
        for ((k, nombre) in listOf("control" to "Control", "apps" to "Apps", "equipo" to "Equipo")) {
            val b = texto(nombre, 15f, SUAVE, true).apply {
                gravity = Gravity.CENTER; setPadding(0, dp(12), 0, dp(12))
                setOnClickListener { it.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP); elegir(k) }
            }
            botonesTab[k] = b
            tabs.addView(b, lp(0, peso = 1f))
        }
        for (v in paneles.values) contenido.addView(v, FrameLayout.LayoutParams(-1, -1))
        lado.addView(tabs)
        lado.addView(View(this).apply { setBackgroundColor(BORDE) }, lp(h = dp(1)))
        lado.addView(contenido, lp(h = 0, peso = 1f))
        elegir(pestana)

        if (horizontalPantalla) {
            val cuerpo = horizontal().apply { gravity = Gravity.NO_GRAVITY }
            cuerpo.addView(marco, LinearLayout.LayoutParams(0, -1, 1.7f))
            cuerpo.addView(lado, LinearLayout.LayoutParams(0, -1, 1f))
            raiz.addView(cuerpo, lp(h = 0, peso = 1f))
        } else {
            val alto = (resources.displayMetrics.widthPixels * 9 / 16f).toInt()
            raiz.addView(marco, lp(h = alto))
            raiz.addView(lado, lp(h = 0, peso = 1f))
        }
        setContentView(raiz)
    }

    private fun desplazable(v: View) = ScrollView(this).apply { addView(v); isFillViewport = true }

    private fun panelControl(): View {
        val c = vertical(14)
        val grilla = vertical().apply { gravity = Gravity.CENTER_HORIZONTAL }
        fun tecla(t: String, k: String, ok: Boolean = false) = boton(t) { enviar(JSONObject().put("t", "tecla").put("k", k)) }.apply {
            textSize = if (ok) 16f else 22f
            if (ok) { background = GradientDrawable().apply { shape = GradientDrawable.OVAL; setColor(PANEL2); setStroke(dp(2), NEON) }; setTextColor(NEON2) }
        }
        val t = dp(64)
        fun filaT(vararg v: View?) = horizontal().apply {
            gravity = Gravity.CENTER
            for (x in v) addView(x ?: View(this@MainActivity), LinearLayout.LayoutParams(t, t).apply { setMargins(dp(4), dp(4), dp(4), dp(4)) })
        }
        grilla.addView(filaT(null, tecla("▲", "arriba"), null))
        grilla.addView(filaT(tecla("◀", "izquierda"), tecla("OK", "ok", true), tecla("▶", "derecha")))
        grilla.addView(filaT(null, tecla("▼", "abajo"), null))
        c.addView(grilla)
        val f1 = horizontal()
        f1.addView(boton("↩ Atrás") { enviar(JSONObject().put("t", "tecla").put("k", "atras")) }, lp(0, peso = 1f))
        f1.addView(boton("⌂ Inicio") { enviar(JSONObject().put("t", "tecla").put("k", "inicio")) }, lp(0, peso = 1f, izq = 8))
        c.addView(f1, lp(arriba = 10))
        val f2 = horizontal()
        f2.addView(boton("▣ Recientes") { enviar(JSONObject().put("t", "tecla").put("k", "recientes")) }, lp(0, peso = 1f))
        f2.addView(boton("☰ Menú") { enviar(JSONObject().put("t", "tecla").put("k", "menu")) }, lp(0, peso = 1f, izq = 8))
        c.addView(f2, lp(arriba = 8))

        val f3 = horizontal()
        val campoTexto = campo("Escribir en el TV", InputType.TYPE_CLASS_TEXT)
        f3.addView(campoTexto, lp(0, peso = 1f))
        f3.addView(boton("Enviar") {
            val v = campoTexto.text.toString()
            if (v.isNotEmpty() && enviar(JSONObject().put("t", "texto").put("v", v).put("id", id()))) campoTexto.setText("")
        }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 8))
        c.addView(f3, lp(arriba = 14))

        val f4 = horizontal()
        f4.addView(texto("Calidad", 14f, SUAVE), lp(0, peso = 1f))
        for ((n, v) in listOf("Baja" to "baja", "Normal" to "normal", "Alta" to "alta"))
            f4.addView(boton(n) { enviar(JSONObject().put("t", "calidad").put("v", v)); aviso("Calidad: $n") }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 6))
        c.addView(f4, lp(arriba = 14))
        c.addView(texto("En la imagen: toca = tocar · mantén = presión larga · arrastra = deslizar.", 12f, SUAVE), lp(arriba = 12))
        return desplazable(c)
    }

    private fun panelApps(): View {
        val c = vertical(14)
        val f = horizontal()
        f.addView(texto("Instaladas en el equipo", 15f, TEXTO, true), lp(0, peso = 1f))
        f.addView(boton("Actualizar") {
            if (enviar(JSONObject().put("t", "apps").put("id", id()))) {
                cajaApps?.removeAllViews(); cajaApps?.addView(texto("Pidiendo la lista al equipo…", 14f, SUAVE))
            }
        })
        c.addView(f)
        val buscar = campo("Buscar app…", InputType.TYPE_CLASS_TEXT)
        buscar.setText(filtro)
        buscar.addTextChangedListener(object : TextWatcher {
            override fun afterTextChanged(s: Editable?) { filtro = s.toString(); pintarApps() }
            override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
        })
        c.addView(buscar, lp(arriba = 10))
        cajaApps = vertical()
        c.addView(cajaApps, lp(arriba = 6))
        if (appsEquipo.length() > 0) pintarApps() else cajaApps?.addView(texto("Presiona «Actualizar» para ver las apps del cliente.", 14f, SUAVE))

        val g = horizontal()
        g.addView(texto("Instalar desde la tienda", 15f, TEXTO, true), lp(0, peso = 1f))
        g.addView(boton("Cargar") { cargarCatalogo() })
        c.addView(g, lp(arriba = 24))
        cajaCatalogo = vertical()
        c.addView(cajaCatalogo, lp(arriba = 6))
        return desplazable(c)
    }

    private fun panelEquipo(): View {
        val c = vertical(14)
        val f = horizontal()
        f.addView(texto("Información", 15f, TEXTO, true), lp(0, peso = 1f))
        f.addView(boton("Actualizar") { enviar(JSONObject().put("t", "info").put("id", id())) })
        c.addView(f)
        cajaDatos = vertical()
        cajaDatos?.addView(texto("Sin datos todavía.", 14f, SUAVE))
        c.addView(cajaDatos, lp(arriba = 8))
        c.addView(texto("Abrir ajustes en el TV", 15f, TEXTO, true), lp(arriba = 20))
        val ajustes = listOf("Ajustes" to "general", "Wi-Fi" to "wifi", "Red" to "red", "Aplicaciones" to "apps",
            "Almacenamiento" to "almacenamiento", "Fecha y hora" to "fecha", "Pantalla" to "pantalla", "Sonido" to "sonido",
            "Fuentes desconocidas" to "fuentes", "Accesibilidad" to "accesibilidad", "Desarrollador" to "desarrollador")
        for (par in ajustes.chunked(2)) {
            val fila = horizontal()
            par.forEachIndexed { i, (n, v) ->
                fila.addView(boton(n) { enviar(JSONObject().put("t", "ajustes").put("v", v).put("id", id())) }, lp(0, peso = 1f, izq = if (i == 0) 0 else 8))
            }
            if (par.size == 1) fila.addView(View(this), lp(0, peso = 1f, izq = 8))
            c.addView(fila, lp(arriba = 8))
        }
        return desplazable(c)
    }

    private fun id() = (sigId++).toString()

    /** Toques sobre la imagen → coordenadas de 0 a 1 en la pantalla del TV. */
    private fun prepararToques(img: ImageView) {
        var x0 = 0f; var y0 = 0f; var mantenido = false; var activo = false
        val mantener = Runnable {
            mantenido = true
            coord(img, x0, y0)?.let { (x, y) -> img.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS); enviar(JSONObject().put("t", "mantener").put("x", x).put("y", y)) }
        }
        img.setOnTouchListener { _, e ->
            when (e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    if (coord(img, e.x, e.y) == null) return@setOnTouchListener false
                    x0 = e.x; y0 = e.y; mantenido = false; activo = true
                    main.postDelayed(mantener, 650)
                }
                MotionEvent.ACTION_MOVE -> if (Math.hypot((e.x - x0).toDouble(), (e.y - y0).toDouble()) > dp(12)) main.removeCallbacks(mantener)
                MotionEvent.ACTION_UP -> {
                    main.removeCallbacks(mantener)
                    if (activo && !mantenido) {
                        val a = coord(img, x0, y0); val b = coord(img, e.x, e.y)
                        if (a != null && b != null) {
                            if (Math.hypot(b.first - a.first, b.second - a.second) > 0.03)
                                enviar(JSONObject().put("t", "deslizar").put("x1", a.first).put("y1", a.second).put("x2", b.first).put("y2", b.second))
                            else enviar(JSONObject().put("t", "toque").put("x", a.first).put("y", a.second))
                        }
                    }
                    activo = false
                }
                MotionEvent.ACTION_CANCEL -> { main.removeCallbacks(mantener); activo = false }
            }
            true
        }
    }

    private fun coord(img: ImageView, ex: Float, ey: Float): Pair<Double, Double>? {
        val b = ultimaImagen ?: return null
        val esc = minOf(img.width / b.width.toFloat(), img.height / b.height.toFloat())
        val w = b.width * esc; val h = b.height * esc
        val ox = (img.width - w) / 2; val oy = (img.height - h) / 2
        val x = ((ex - ox) / w).toDouble(); val y = ((ey - oy) / h).toDouble()
        if (x < 0 || x > 1 || y < 0 || y > 1) return null
        return x to y
    }

    private fun estadoSesion(color: Int, msg: String?) {
        (punto?.background as? GradientDrawable)?.setColor(color)
        mensaje?.let { m ->
            if (msg == null) m.visibility = View.GONE else { m.visibility = View.VISIBLE; m.text = msg }
        }
    }

    private fun abrirWs(url: String) {
        estadoSesion(AMARILLO, if (ultimaImagen == null) "Conectando…\nEsperando la pantalla del cliente" else null)
        val c = SoporteWs(url,
            alAbrir = { main.post { reintentos = 0; enviar(JSONObject().put("t", "info").put("id", id())) } },
            alTexto = { t -> main.post { recibir(t) } },
            alBinario = { datos ->
                val bmp = try { BitmapFactory.decodeByteArray(datos, 0, datos.size) } catch (_: Throwable) { null }
                main.post {
                    if (bmp != null) {
                        ultimaImagen = bmp
                        imagen?.setImageBitmap(bmp)
                        estadoSesion(VERDE, null)
                    }
                    enviar(JSONObject().put("t", "ok")) // el TV manda la siguiente
                }
            })
        ws = c
        Thread {
            Thread {
                while (!finalizada && ws === c) { Thread.sleep(25000); if (c.abierto) c.texto("{\"t\":\"ping\"}") }
            }.start()
            try { c.conectar() } catch (_: Exception) {}
            main.post { if (ws === c) cortado() }
        }.start()
    }

    private fun cortado() {
        if (finalizada || pantallaActual != "sesion") return
        val s = sesion ?: return
        if (reintentos++ >= 5) { terminado("No se pudo reconectar con el cliente."); return }
        estadoSesion(ROJO, "Se cortó la conexión\nReconectando…")
        main.postDelayed({
            if (finalizada) return@postDelayed
            enHilo {
                try {
                    val j = api("/v1/tecnico/entrar", JSONObject().put("codigo", s.optString("codigo")))
                    main.post { if (!finalizada) abrirWs(j.optString("ws")) }
                } catch (e: ClaveMala) { throw e } catch (e: Exception) {
                    main.post { terminado(e.message ?: "La sesión terminó.") }
                }
            }
        }, 1500L * reintentos)
    }

    private fun enviar(j: JSONObject): Boolean {
        val c = ws ?: return false
        if (!c.abierto) return false
        val t = j.toString()
        cola.execute { c.texto(t) } // en orden y nunca desde el hilo principal
        return true
    }

    private fun recibir(t: String) {
        val m = try { JSONObject(t) } catch (_: Exception) { return }
        when (m.optString("t")) {
            "estado" -> when {
                !m.optBoolean("tv") -> estadoSesion(AMARILLO, "El TV del cliente no está conectado.\nPuede que se haya cortado su internet. Esperando…")
                ultimaImagen == null -> estadoSesion(AMARILLO, "Cliente conectado\nEsperando la primera imagen…")
                else -> estadoSesion(VERDE, null) // el TV volvió: se quita el aviso
            }
            "hola" -> {
                sinControl = !m.optBoolean("control", true)
                avisoControl?.visibility = if (sinControl) View.VISIBLE else View.GONE
                if (sinControl) avisoControl?.text = "⚠ Control remoto: " + m.optString("controlDetalle").ifBlank { "no activado" } +
                    ". Solo puedes ver. Pídele al cliente que, en la pantalla de Soporte remoto, presione «Activar control remoto» " +
                    "y apague y vuelva a encender «Soporte remoto SBC»."
                else aviso("✓ Control remoto activo")
            }
            "res" -> aviso(m.optString("msg"), !m.optBoolean("ok"))
            "aviso" -> aviso(m.optString("msg"))
            "apps" -> { appsEquipo = m.optJSONArray("lista") ?: JSONArray(); pintarApps() }
            "info" -> pintarInfo(m.optJSONObject("datos") ?: JSONObject())
            "fin" -> terminado(when (m.optString("motivo")) {
                "cliente" -> "El cliente terminó la sesión."
                "tiempo" -> "Se acabó el tiempo de la sesión (60 min)."
                "nueva" -> "El cliente pidió una solicitud nueva."
                else -> "Sesión terminada."
            })
        }
    }

    private fun pintarApps() {
        val caja = cajaApps ?: return
        caja.removeAllViews()
        val lista = (0 until appsEquipo.length()).map { appsEquipo.getJSONObject(it) }
            .filter { filtro.isBlank() || (it.optString("nombre") + " " + it.optString("paquete")).contains(filtro, true) }
            .sortedWith(compareBy({ it.optBoolean("sistema") }, { it.optString("nombre").lowercase() }))
        if (lista.isEmpty()) caja.addView(texto("No hay apps que coincidan.", 14f, SUAVE))
        for (a in lista) {
            val f = horizontal().apply { setPadding(0, dp(8), 0, dp(8)) }
            val d = vertical()
            d.addView(texto(a.optString("nombre") + if (a.optBoolean("sistema")) "  (sistema)" else "", 14f, TEXTO, true).apply { isSingleLine = true })
            d.addView(texto(a.optString("paquete") + a.optString("version").let { if (it.isBlank()) "" else " · $it" }, 11f, SUAVE).apply { isSingleLine = true })
            f.addView(d, lp(0, peso = 1f))
            val paq = a.optString("paquete")
            f.addView(boton("Abrir") { enviar(JSONObject().put("t", "abrir").put("paquete", paq).put("id", id())) }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 4))
            f.addView(boton("Ficha") { enviar(JSONObject().put("t", "detalle").put("paquete", paq).put("id", id())) }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 4))
            if (!a.optBoolean("sistema")) f.addView(boton("Quitar", peligro = true) {
                AlertDialog.Builder(this).setMessage("¿Desinstalar «${a.optString("nombre")}» del equipo del cliente?\nEn el TV aparecerá la confirmación de Android y la aceptas tú.")
                    .setPositiveButton("Desinstalar") { _, _ -> enviar(JSONObject().put("t", "desinstalar").put("paquete", paq).put("id", id())) }
                    .setNegativeButton("No", null).show()
            }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 4))
            caja.addView(f)
        }
    }

    private fun cargarCatalogo() {
        val caja = cajaCatalogo ?: return
        caja.removeAllViews(); caja.addView(texto("Cargando catálogo…", 14f, SUAVE))
        enHilo {
            val apps = JSONObject(leer(CATALOGO + "?t=" + System.currentTimeMillis())).optJSONArray("apps") ?: JSONArray()
            main.post {
                caja.removeAllViews()
                for (i in 0 until apps.length()) {
                    val a = apps.getJSONObject(i)
                    if (a.optString("url").isBlank()) continue
                    val f = horizontal().apply { setPadding(0, dp(8), 0, dp(8)) }
                    val d = vertical()
                    d.addView(texto(a.optString("nombre"), 14f, TEXTO, true).apply { isSingleLine = true })
                    d.addView(texto(listOf(a.optString("version"), a.optString("tamano")).filter { it.isNotBlank() }.joinToString(" · "), 11f, SUAVE))
                    f.addView(d, lp(0, peso = 1f))
                    f.addView(boton("Instalar", principal = true) {
                        val ok = enviar(JSONObject().put("t", "instalar").put("nombre", a.optString("nombre")).put("url", a.optString("url"))
                            .put("sha256", a.optString("sha256")).put("paquete", a.optString("paquete")).put("id", id()))
                        if (ok) aviso("Instalando «${a.optString("nombre")}». Cuando aparezca el instalador en el TV, acéptalo.")
                    }, lp(ViewGroup.LayoutParams.WRAP_CONTENT, izq = 6))
                    caja.addView(f)
                }
                if (caja.childCount == 0) caja.addView(texto("El catálogo está vacío.", 14f, SUAVE))
            }
        }
    }

    private fun pintarInfo(d: JSONObject) {
        val caja = cajaDatos ?: return
        caja.removeAllViews()
        val k = d.keys()
        while (k.hasNext()) {
            val n = k.next()
            val f = horizontal().apply { setPadding(0, dp(6), 0, dp(6)) }
            f.addView(texto(n, 13f, SUAVE), lp(0, peso = 1f))
            f.addView(texto(d.optString(n), 13f, TEXTO).apply { gravity = Gravity.END }, lp(0, peso = 1.3f))
            caja.addView(f)
        }
    }

    private fun salirSesion(cerrar: Boolean) {
        val s = sesion
        val c = ws
        finalizada = true
        ws = null
        Thread {
            if (cerrar) {
                if (c?.abierto == true) c.texto("{\"t\":\"fin\"}")
                else try { api("/v1/tecnico/cerrar", JSONObject().put("codigo", s?.optString("codigo"))) } catch (_: Exception) {}
                Thread.sleep(200)
            }
            c?.cerrar()
        }.start()
        sesion = null
        if (cerrar) aviso("Sesión terminada.")
        verLista()
    }

    private fun terminado(motivo: String) {
        if (pantallaActual != "sesion") return
        finalizada = true
        val c = ws; ws = null
        Thread { c?.cerrar() }.start()
        sesion = null
        aviso(motivo)
        verLista()
    }
}
