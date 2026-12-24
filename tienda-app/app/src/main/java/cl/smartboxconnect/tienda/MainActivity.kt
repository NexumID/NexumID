package cl.smartboxconnect.tienda

import android.app.Activity
import android.app.AlertDialog
import android.app.UiModeManager
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.Editable
import android.text.TextWatcher
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.Button
import android.widget.EditText
import android.widget.GridView
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast
import java.io.File
import java.util.Locale

class MainActivity : Activity() {
    private var grid: GridView? = null
    private var lista: LinearLayout? = null
    private lateinit var buscador: EditText
    private lateinit var categorias: LinearLayout
    private lateinit var estado: TextView
    private lateinit var cargando: ProgressBar
    private lateinit var titulo: TextView
    private lateinit var vacio: TextView
    private lateinit var portada: Portada
    private val adapter by lazy { AppsAdapter(this) }
    private val main = Handler(Looper.getMainLooper())

    private var todas: List<AppItem> = emptyList()
    private var categoriaActual = TODAS
    private var esTv = false
    private var plataforma = Modo.MOVIL
    private var whatsapp = ""
    private var soporteMsg = ""
    private var qrSoporte = ""
    /** APK que espera el permiso de instalación. Se guarda por si Android cierra la tienda mientras se da el permiso. */
    private var apkPendiente: File?
        get() = getSharedPreferences("instalacion", MODE_PRIVATE).getString("pendiente", null)?.let { File(it) }?.takeIf { it.exists() }
        set(v) { getSharedPreferences("instalacion", MODE_PRIVATE).edit().putString("pendiente", v?.absolutePath).apply() }
    private var volvioDelInstalador = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        esTv = Modo.esTv(this)
        plataforma = if (esTv) Modo.TV else Modo.MOVIL
        setContentView(if (esTv) R.layout.activity_main_tv else R.layout.activity_main_movil)

        grid = findViewById(R.id.grid)
        lista = findViewById(R.id.lista)
        buscador = findViewById(R.id.buscador)
        categorias = findViewById(R.id.categorias)
        estado = findViewById(R.id.estado)
        cargando = findViewById(R.id.cargando)
        titulo = findViewById(R.id.titulo)
        vacio = findViewById(R.id.vacio)
        portada = findViewById(R.id.portada)

        aplicarForma()
        grid?.adapter = adapter
        grid?.setOnItemClickListener { _, _, pos, _ -> mostrarDetalle(adapter.getItem(pos)) }
        adapter.alAccionar = { accionDirecta(it) }
        if (esTv) prepararFocoTv()
        val limpiar = findViewById<View>(R.id.btnLimpiar)
        limpiar.setOnClickListener { buscador.setText(""); buscador.requestFocus() }
        findViewById<View>(R.id.verTodas)?.setOnClickListener { verTodas() }

        buscador.setOnEditorActionListener { _, actionId, event ->
            val enter = event != null && event.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_SEARCH || actionId == EditorInfo.IME_ACTION_DONE || enter) {
                buscar(); true
            } else false
        }
        buscador.addTextChangedListener(object : TextWatcher {
            override fun afterTextChanged(s: Editable?) {
                limpiar.visibility = if (s.isNullOrEmpty()) View.GONE else View.VISIBLE
                filtrar()
            }
            override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
        })

        findViewById<View>(R.id.btnRecargar).setOnClickListener { cargar() }
        findViewById<Button>(R.id.btnAcceso).setOnClickListener { verAcceso() }
        findViewById<View>(R.id.secTv).setOnClickListener { elegirSeccion(Modo.TV) }
        findViewById<View>(R.id.secMovil).setOnClickListener { elegirSeccion(Modo.MOVIL) }
        findViewById<View>(R.id.secSoporte).setOnClickListener { verSoporte() }
        marcarSeccion()
        portada.videoActivo = Modo.video(this)
        findViewById<View>(R.id.actualizarTodas).setOnClickListener { actualizarTodas() }
        if (esTv) Modo.efectoFoco(findViewById(R.id.actualizarTodas), 1.06f)

        cargar()
    }

    override fun onPause() {
        super.onPause()
        portada.pausar()
    }

    override fun onResume() {
        super.onResume()
        portada.reanudar()
        if (esTv) Modo.pantallaCompleta(this)
        adapter.notifyDataSetChanged() // refresca "Instalada" / "Actualizar"
        pintarLista()
        pintarActualizarTodas()
        val pendiente = apkPendiente
        if (pendiente != null && Instalador.puedeInstalar(this)) {
            apkPendiente = null
            instalar(pendiente)
        } else {
            if (volvioDelInstalador && pendiente == null) {
                // Ya pasó por el instalador: se borra el APK para no llenar el equipo
                volvioDelInstalador = false
                Instalador.limpiar(this)
            }
            if (esperandoInstalador) {
                // Sigue con la próxima app de "Actualizar todas"
                esperandoInstalador = false
                main.postDelayed({ if (!isFinishing) siguienteDeCola() }, 700)
            }
        }
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus && esTv) Modo.pantallaCompleta(this)
    }

    // ---------- Catálogo ----------

    private fun cargar() {
        cargando.visibility = View.VISIBLE
        estado.text = "Cargando catálogo…"
        Thread {
            val r = Catalogo.cargar(applicationContext)
            main.post {
                if (isFinishing) return@post
                cargando.visibility = View.GONE
                todas = r.apps
                whatsapp = r.whatsapp.ifBlank { Config.WHATSAPP }
                soporteMsg = r.soporte
                qrSoporte = r.qr
                if (r.portada.isNotBlank()) Portada.descargar(applicationContext, r.portada) { portada.usarArchivo(it) }
                armarCategorias()
                filtrar()
                if (r.aviso != null && todas.isNotEmpty()) toast(r.aviso)
                if (esTv && adapter.count > 0) grid?.requestFocus()
                pintarActualizarTodas()
                avisarVencimiento()
                revisarActualizacionTienda()
            }
        }.start()
    }

    /** "plataforma": "tv" solo en TV Box, "movil" solo en celular, "todas" en ambos. */
    private fun visible(app: AppItem) = app.paquete != packageName && when (app.plataforma.lowercase(Locale.ROOT)) {
        "tv", "tvbox", "tv box" -> plataforma == Modo.TV
        "movil", "móvil", "celular", "phone" -> plataforma == Modo.MOVIL
        else -> true
    }

    private fun visibles() = todas.filter { visible(it) }

    // ---------- Secciones (Apps de TV / Apps de celular / Soporte) ----------

    private fun elegirSeccion(p: String) {
        if (p == plataforma) {
            if (adapter.count > 0) grid?.requestFocus(); return
        }
        plataforma = p
        categoriaActual = TODAS
        marcarSeccion()
        armarCategorias()
        filtrar()
    }

    private fun marcarSeccion() {
        titulo.text = if (plataforma == Modo.TV) "Apps de TV" else "Apps de celular"
        findViewById<View>(R.id.secTv).isSelected = plataforma == Modo.TV
        findViewById<View>(R.id.secMovil).isSelected = plataforma == Modo.MOVIL
    }

    /** Ventana de soporte técnico con el WhatsApp y un QR que abre el chat. */
    private fun verSoporte() {
        val d = android.app.Dialog(this)
        d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE)
        d.setContentView(if (esTv) R.layout.dialogo_soporte_tv else R.layout.dialogo_soporte_movil)
        d.window?.setBackgroundDrawable(android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT))
        val ancho = resources.displayMetrics.widthPixels
        d.window?.setLayout((ancho * if (esTv) 0.88f else 0.94f).toInt(), android.view.ViewGroup.LayoutParams.WRAP_CONTENT)

        val numero = whatsapp.ifBlank { Config.WHATSAPP }
        d.findViewById<TextView>(R.id.mensaje).text =
            soporteMsg.ifBlank { "¿Problemas con una app o con tu código?\nEscríbenos por WhatsApp." }
        d.findViewById<TextView>(R.id.numero).text = formatearNumero(numero)

        val qr = d.findViewById<ImageView>(R.id.qr)
        when {
            qrSoporte.isNotBlank() -> Imagenes.cargar(qr, qrSoporte)
            numero == Config.WHATSAPP -> qr.setImageResource(R.drawable.qr_whatsapp)
            else -> {
                qr.visibility = View.GONE
                d.findViewById<View>(R.id.qrTexto).visibility = View.GONE
            }
        }

        val abrir = View.OnClickListener {
            val msg = Uri.encode("Hola, necesito ayuda con la Tienda SBC. Mi código es ${Acceso.guardado(this)}")
            abrirUrl("https://wa.me/$numero?text=$msg")
        }
        d.findViewById<View>(R.id.abrir)?.setOnClickListener(abrir)
        if (!esTv) d.findViewById<View>(R.id.pildora).setOnClickListener(abrir)
        val cerrar = d.findViewById<View>(R.id.cerrar)
        cerrar.setOnClickListener { d.dismiss() }
        // Soporte remoto: solo desde Android 7
        val remoto = d.findViewById<View>(R.id.remoto)
        if (Soporte.disponible()) {
            remoto.setOnClickListener { d.dismiss(); startActivity(Intent(this, SoporteActivity::class.java)) }
        } else remoto.visibility = View.GONE
        if (esTv) {
            Modo.efectoFoco(cerrar, 1.08f)
            if (Soporte.disponible()) Modo.efectoFoco(remoto, 1.04f)
            d.setOnShowListener { (if (Soporte.disponible()) remoto else cerrar).requestFocus() }
        }
        d.show()
    }

    /** 56926097948 -> +56 9 2609 7948 */
    private fun formatearNumero(n: String): String =
        if (n.length == 11 && n.startsWith("569")) "+56 9 ${n.substring(3, 7)} ${n.substring(7)}" else "+$n"

    private fun armarCategorias() {
        categorias.removeAllViews()
        val nombres = listOf(TODAS) + visibles().map { it.categoria }.filter { it.isNotBlank() }.distinct().sorted()
        if (categoriaActual !in nombres) categoriaActual = TODAS
        for (n in nombres) {
            val chip = layoutInflater.inflate(R.layout.chip, categorias, false) as TextView
            chip.text = n
            chip.isSelected = n == categoriaActual
            chip.setOnClickListener {
                categoriaActual = n
                for (i in 0 until categorias.childCount) {
                    val c = categorias.getChildAt(i) as TextView
                    c.isSelected = c.text == n
                }
                filtrar()
            }
            if (esTv) Modo.efectoFoco(chip, 1.08f)
            categorias.addView(chip)
        }
    }

    private fun filtrar() {
        val q = buscador.text.toString().trim().lowercase(Locale.ROOT)
        val lista = visibles().filter { a ->
            (categoriaActual == TODAS || a.categoria == categoriaActual) &&
                (q.isEmpty() || a.nombre.lowercase(Locale.ROOT).contains(q) ||
                    a.codigo.equals(q, true) || a.categoria.lowercase(Locale.ROOT).contains(q))
        }.sortedWith(compareByDescending<AppItem> { it.destacada }.thenBy { it.nombre.lowercase(Locale.ROOT) })
        adapter.set(lista)
        pintarLista()
        estado.text = when {
            lista.isEmpty() -> ""
            esTv -> if (lista.size == 1) "1 app" else "${lista.size} apps"
            else -> if (lista.size == 1) "1 resultado" else "${lista.size} resultados"
        }
        findViewById<View>(R.id.verTodas)?.visibility =
            if (q.isNotEmpty() || categoriaActual != TODAS) View.VISIBLE else View.GONE
        vacio.text = when {
            todas.isEmpty() && cargando.visibility == View.VISIBLE -> ""
            todas.isEmpty() -> "Todavía no hay apps publicadas."
            visibles().isEmpty() -> if (plataforma == Modo.TV) "Aún no hay apps de TV." else "Aún no hay apps de celular."
            lista.isEmpty() -> "Sin resultados. Si es un código, presiona Buscar en el teclado."
            else -> ""
        }
        vacio.visibility = if (vacio.text.isEmpty()) View.GONE else View.VISIBLE
    }

    /** TV: marca con claridad lo que está enfocado con el control remoto. */
    private fun prepararFocoTv() {
        val g = grid ?: return
        (g.parent as? android.view.ViewGroup)?.clipChildren = false
        g.clipChildren = false
        g.onItemSelectedListener = object : android.widget.AdapterView.OnItemSelectedListener {
            override fun onItemSelected(p: android.widget.AdapterView<*>?, v: View?, pos: Int, id: Long) {
                if (g.hasFocus()) moverFoco(pos)
            }
            override fun onNothingSelected(p: android.widget.AdapterView<*>?) = moverFoco(-1)
        }
        g.setOnFocusChangeListener { _, f -> moverFoco(if (f) g.selectedItemPosition else -1) }
        for (id in intArrayOf(R.id.secTv, R.id.secMovil, R.id.secSoporte)) Modo.efectoFoco(findViewById(id), 1.04f)
        Modo.efectoFoco(findViewById(R.id.btnAcceso), 1.08f)
        Modo.efectoFoco(findViewById(R.id.btnRecargar), 1.12f)
        Modo.efectoFoco(buscador, 1.02f)
    }

    private fun moverFoco(pos: Int) {
        val g = grid ?: return
        adapter.enfocado = pos
        for (i in 0 until g.childCount) adapter.marcar(g.getChildAt(i), g.firstVisiblePosition + i == pos)
    }

    /** En celular las tarjetas van dentro de la pantalla que se desliza completa. */
    private fun pintarLista() {
        val cont = lista ?: return
        cont.removeAllViews()
        for (i in 0 until adapter.count) {
            val v = adapter.getView(i, null, cont)
            val app = adapter.getItem(i)
            v.setOnClickListener { mostrarDetalle(app) }
            val lp = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
            lp.topMargin = Modo.dp(this, 12)
            cont.addView(v, lp)
        }
    }

    private fun verTodas() {
        buscador.setText("")
        categoriaActual = TODAS
        armarCategorias()
        filtrar()
    }

    /** Botón de la tarjeta: abre si está instalada, si no descarga e instala. */
    private fun accionDirecta(app: AppItem) {
        if (Instalador.estado(this, app) == Estado.INSTALADA) {
            if (!Instalador.abrir(this, app.paquete)) toast("No se pudo abrir la app")
        } else descargarApp(app)
    }

    /** Buscar por nombre o por código (el código abre la app directo). */
    private fun buscar() {
        val q = buscador.text.toString().trim()
        if (q.isEmpty()) return
        ocultarTeclado()
        val porCodigo = todas.firstOrNull { it.codigo.isNotBlank() && it.codigo.equals(q, true) }
        if (porCodigo != null) {
            mostrarDetalle(porCodigo); return
        }
        filtrar()
        if (adapter.count == 1) {
            mostrarDetalle(adapter.getItem(0)); return
        }
        if (Config.CODIGOS_EXTERNOS && q.length >= 4 && q.all { it.isDigit() }) {
            AlertDialog.Builder(this, R.style.Dialogo)
                .setTitle("Código $q")
                .setMessage("Este código no está en la tienda. ¿Quieres intentar descargarlo directo como código Downloader?")
                .setPositiveButton("Descargar") { _, _ ->
                    descargarEInstalar("código $q", Config.URL_CODIGO.replace("{codigo}", q), "codigo_$q")
                }
                .setNegativeButton("Cancelar", null)
                .show()
        } else if (adapter.count == 0) {
            toast("No encontré apps con \"$q\"")
        }
    }

    // ---------- Ficha de la app ----------

    private fun dialogo(layout: Int, ancho: Float): android.app.Dialog {
        val d = android.app.Dialog(this)
        d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE)
        d.setContentView(layout)
        d.window?.setBackgroundDrawable(android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT))
        d.window?.setLayout((resources.displayMetrics.widthPixels * ancho).toInt(), android.view.ViewGroup.LayoutParams.WRAP_CONTENT)
        return d
    }

    private fun mostrarDetalle(app: AppItem) {
        val d = dialogo(R.layout.dialogo_app, if (esTv) 0.70f else 0.94f)
        val ic = d.findViewById<ImageView>(R.id.icono)
        ic.outlineProvider = android.view.ViewOutlineProvider.BACKGROUND
        ic.clipToOutline = true
        Imagenes.cargar(ic, app.icono)
        d.findViewById<View>(R.id.destacada).visibility = if (app.destacada) View.VISIBLE else View.GONE
        d.findViewById<TextView>(R.id.nombre).text = app.nombre
        d.findViewById<TextView>(R.id.meta).text = listOfNotNull(
            app.version.ifBlank { null }?.let { "Versión $it" },
            app.tamano.ifBlank { null },
            app.categoria.ifBlank { null }
        ).joinToString("  •  ")
        val codigo = d.findViewById<TextView>(R.id.codigo)
        if (app.codigo.isBlank()) codigo.visibility = View.GONE else codigo.text = "Código Downloader: ${app.codigo}"
        d.findViewById<TextView>(R.id.descripcion).text = app.descripcion.ifBlank { "Sin descripción." }
        if (app.novedades.isBlank()) d.findViewById<View>(R.id.bloqueNovedades).visibility = View.GONE
        else {
            d.findViewById<TextView>(R.id.tituloNovedades).text = if (app.version.isBlank()) "Novedades" else "Novedades de la versión ${app.version}"
            d.findViewById<TextView>(R.id.novedades).text = app.novedades
        }
        val caps = d.findViewById<LinearLayout>(R.id.capturas)
        if (app.capturas.isEmpty()) d.findViewById<View>(R.id.bloqueCapturas).visibility = View.GONE
        for (u in app.capturas) {
            val iv = ImageView(this)
            iv.scaleType = ImageView.ScaleType.CENTER_CROP
            iv.setBackgroundResource(R.drawable.redondeado)
            iv.outlineProvider = android.view.ViewOutlineProvider.BACKGROUND
            iv.clipToOutline = true
            val lp = LinearLayout.LayoutParams(Modo.dp(this, if (esTv) 280 else 230), Modo.dp(this, if (esTv) 158 else 130))
            lp.rightMargin = Modo.dp(this, 10)
            caps.addView(iv, lp)
            Imagenes.cargar(iv, u, 720)
        }

        val principal = d.findViewById<View>(R.id.principal)
        val texto = d.findViewById<TextView>(R.id.principalTexto)
        val icono = d.findViewById<ImageView>(R.id.principalIcono)
        val secundario = d.findViewById<Button>(R.id.secundario)
        when (Instalador.estado(this, app)) {
            Estado.INSTALADA -> {
                texto.text = "Abrir"; icono.setImageResource(R.drawable.ic_abrir_blanco)
                principal.setOnClickListener { d.dismiss(); if (!Instalador.abrir(this, app.paquete)) toast("No se pudo abrir la app") }
                secundario.text = "Reinstalar"
                secundario.setOnClickListener { d.dismiss(); descargarApp(app) }
            }
            Estado.ACTUALIZAR -> {
                texto.text = "Actualizar"; icono.setImageResource(R.drawable.ic_actualizar_blanco)
                principal.setOnClickListener { d.dismiss(); descargarApp(app) }
                secundario.text = "Abrir"
                secundario.setOnClickListener { d.dismiss(); Instalador.abrir(this, app.paquete) }
            }
            Estado.NO_INSTALADA -> {
                texto.text = "Descargar e instalar"; icono.setImageResource(R.drawable.ic_descargar_blanco)
                principal.setOnClickListener { d.dismiss(); descargarApp(app) }
                if (app.codigo.isNotBlank()) {
                    secundario.text = "Copiar código"
                    secundario.setOnClickListener { copiar(app.codigo) }
                } else secundario.visibility = View.GONE
            }
        }
        val cerrar = d.findViewById<View>(R.id.cerrar)
        cerrar.setOnClickListener { d.dismiss() }
        if (esTv) {
            for (v in listOf(principal, secundario, cerrar)) Modo.efectoFoco(v, 1.05f)
            d.setOnShowListener { principal.requestFocus() }
        }
        d.show()
    }

    private fun descargarApp(app: AppItem) =
        descargarEInstalar(app.nombre, Acceso.urlDescarga(this, app.url), app.id, app.sha256)

    // ---------- Actualizar todas ----------

    private val cola = ArrayDeque<AppItem>()
    private var esperandoInstalador = false

    private fun conActualizacion() = todas.filter { it.paquete != packageName && Instalador.estado(this, it) == Estado.ACTUALIZAR }

    private fun pintarActualizarTodas() {
        val b = findViewById<TextView>(R.id.actualizarTodas) ?: return
        val n = conActualizacion().size
        b.visibility = if (n > 0) View.VISIBLE else View.GONE
        b.text = if (n == 1) "Actualizar 1 app" else "Actualizar todas ($n)"
    }

    private fun actualizarTodas() {
        cola.clear()
        cola.addAll(conActualizacion())
        if (cola.isEmpty()) { toast("Todas tus apps están al día"); return }
        toast("Se actualizarán ${cola.size} apps, una por una")
        siguienteDeCola()
    }

    private fun siguienteDeCola() {
        val app = cola.removeFirstOrNull() ?: return
        descargarApp(app)
    }

    // ---------- Descarga e instalación ----------

    private fun descargarEInstalar(titulo: String, url: String, base: String, sha256: String = "") {
        if (url.isBlank()) {
            toast("Esta app aún no tiene enlace de descarga"); cola.clear(); return
        }
        val v = layoutInflater.inflate(R.layout.dialog_progreso, null)
        val barra = v.findViewById<ProgressBar>(R.id.barra)
        val detalle = v.findViewById<TextView>(R.id.detalle)
        v.findViewById<TextView>(R.id.titulo).text = "Descargando $titulo"
        barra.isIndeterminate = true
        detalle.text = "Conectando…"

        val descarga = Descarga(applicationContext)
        val dlg = AlertDialog.Builder(this, R.style.Dialogo)
            .setView(v)
            .setCancelable(false)
            .setNegativeButton("Cancelar") { _, _ -> descarga.cancelar(); cola.clear() }
            .show()

        descarga.iniciar(url, base, sha256,
            progreso = { leidos, total ->
                if (total > 0) {
                    barra.isIndeterminate = false
                    barra.max = 100
                    barra.progress = (leidos * 100 / total).toInt()
                    detalle.text = "${mb(leidos)} de ${mb(total)}"
                } else detalle.text = "${mb(leidos)} descargados"
            },
            estado = { detalle.text = it },
            listo = { apk ->
                if (dlg.isShowing) dlg.dismiss()
                instalarOPedirPermiso(apk)
            },
            error = { msg ->
                if (dlg.isShowing) dlg.dismiss()
                cola.clear()
                alerta("No se pudo descargar", msg)
            })
    }

    private fun instalarOPedirPermiso(apk: File) {
        Instalador.revisar(this, apk)?.let { problema ->
            apk.delete(); cola.clear()
            alerta("No se puede instalar", problema); return
        }
        if (Instalador.puedeInstalar(this)) {
            instalar(apk); return
        }
        apkPendiente = apk
        val nombre = if (android.os.Build.VERSION.SDK_INT >= 26) "«Permitir de esta fuente»" else "«Orígenes desconocidos»"
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("Falta un permiso")
            .setMessage("Para instalar apps, Android pide activar $nombre una sola vez.\n\n" +
                "Presiona «Abrir ajustes», actívalo y vuelve atrás: la instalación seguirá sola.\n\n" +
                "Si no se abre el ajuste, búscalo así:\n${Instalador.pasosPermiso(this, esTv)}")
            .setPositiveButton("Abrir ajustes") { _, _ ->
                if (!Instalador.pedirPermiso(this)) alerta("Abre los ajustes a mano", Instalador.pasosPermiso(this, esTv))
            }
            .setNegativeButton("Cancelar") { _, _ -> apkPendiente = null; cola.clear() }
            .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
    }

    private fun instalar(apk: File) {
        try {
            Instalador.instalar(this, apk)
            volvioDelInstalador = true
            esperandoInstalador = cola.isNotEmpty()
        } catch (e: Exception) {
            cola.clear()
            alerta("No se pudo abrir el instalador", e.message ?: "Error desconocido")
        }
    }

    // ---------- Vencimiento y actualización de la tienda ----------

    private fun mensajeRenovar() = "Hola, quiero renovar mi acceso a la Tienda SBC. Mi código es ${Acceso.guardado(this)}"

    private fun renovar() = abrirUrl("https://wa.me/${whatsapp.ifBlank { Config.WHATSAPP }}?text=" + Uri.encode(mensajeRenovar()))

    /** Avisa una vez al día cuando quedan 5 días o menos. */
    private fun avisarVencimiento() {
        val vence = Acceso.vence(this).ifBlank { intent.getStringExtra(EXTRA_VENCE) ?: "" }
        val dias = Acceso.diasRestantes(vence) ?: return
        if (dias !in 0..5) return
        val p = getSharedPreferences("avisos", MODE_PRIVATE)
        if (p.getString("vence", "") == Acceso.hoy()) return
        p.edit().putString("vence", Acceso.hoy()).apply()
        val cuando = when (dias) { 0 -> "vence hoy"; 1 -> "vence mañana"; else -> "vence en $dias días" }
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("Tu acceso $cuando")
            .setMessage("Tu acceso a la Tienda SBC vence el ${Acceso.fecha(vence)}. Renuévalo para seguir descargando y actualizando tus apps.")
            .setPositiveButton("Renovar por WhatsApp") { _, _ -> renovar() }
            .setNegativeButton("Después", null)
            .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
    }

    private var revisadaActualizacion = false

    /** La tienda revisa si hay una versión nueva de sí misma. */
    @Suppress("DEPRECATION")
    private fun revisarActualizacionTienda() {
        if (revisadaActualizacion) return
        revisadaActualizacion = true
        if (packageName.endsWith(".prueba")) return // la versión de prueba no se reemplaza por la tienda real
        Thread {
            try {
                val j = org.json.JSONObject(Red.texto(Config.ACTUALIZACION_URL + "?t=" + System.currentTimeMillis() / 60000))
                val nueva = j.optLong("versionCode")
                val pi = packageManager.getPackageInfo(packageName, 0)
                val actual = if (android.os.Build.VERSION.SDK_INT >= 28) pi.longVersionCode else pi.versionCode.toLong()
                if (nueva > actual) main.post {
                    if (isFinishing) return@post
                    AlertDialog.Builder(this, R.style.Dialogo)
                        .setTitle("Nueva versión de la tienda")
                        .setMessage("Hay una versión nueva de la Tienda SBC (${j.optString("version")}). Actualízala para tener las últimas mejoras.")
                        .setPositiveButton("Actualizar ahora") { _, _ ->
                            descargarEInstalar("Tienda SBC", j.optString("url"), "sbc-tienda", j.optString("sha256"))
                        }
                        .setNegativeButton("Después", null)
                        .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
                }
            } catch (_: Exception) {
            }
        }.start()
    }

    // ---------- Mi código ----------

    private fun verAcceso() {
        val d = dialogo(R.layout.dialogo_cuenta, if (esTv) 0.45f else 0.94f)
        val vence = Acceso.vence(this).ifBlank { intent.getStringExtra(EXTRA_VENCE) ?: "" }
        d.findViewById<TextView>(R.id.codigo).text = Acceso.guardado(this)
        val dias = Acceso.diasRestantes(vence)
        d.findViewById<TextView>(R.id.vence).text = "Válido hasta: ${Acceso.fecha(vence)}" + when {
            dias == null -> ""
            dias == 0 -> " (vence hoy)"
            dias == 1 -> " (queda 1 día)"
            dias in 2..30 -> " (quedan $dias días)"
            else -> ""
        }
        if (Acceso.api(this).isBlank()) d.findViewById<View>(R.id.nota).visibility = View.GONE
        d.findViewById<View>(R.id.renovar).setOnClickListener { d.dismiss(); renovar() }
        val modo = d.findViewById<Button>(R.id.modo)
        modo.text = if (esTv) "Cambiar a modo celular" else "Cambiar a modo TV Box"
        modo.setOnClickListener {
            d.dismiss()
            Modo.guardar(this, if (esTv) Modo.MOVIL else Modo.TV)
            recreate()
        }
        val video = d.findViewById<Button>(R.id.video)
        fun pintarVideo() { video.text = if (Modo.video(this)) "Video de portada: encendido" else "Video de portada: apagado" }
        pintarVideo()
        video.setOnClickListener {
            Modo.guardarVideo(this, !Modo.video(this))
            portada.videoActivo = Modo.video(this)
            pintarVideo()
        }
        d.findViewById<View>(R.id.cambiar).setOnClickListener {
            d.dismiss()
            Acceso.salir(this)
            startActivity(Intent(this, AccesoActivity::class.java))
            finish()
        }
        val cerrar = d.findViewById<View>(R.id.cerrar)
        cerrar.setOnClickListener { d.dismiss() }
        if (esTv) {
            for (id in intArrayOf(R.id.renovar, R.id.modo, R.id.video, R.id.cambiar, R.id.cerrar)) Modo.efectoFoco(d.findViewById(id), 1.04f)
            d.setOnShowListener { cerrar.requestFocus() }
        }
        d.show()
    }

    // ---------- Utilidades ----------

    /** Ajustes de cada forma (TV o celular) que no caben en el XML. */
    private fun aplicarForma() {
        adapter.grande = esTv
        val alto = resources.displayMetrics.heightPixels
        // En TV la portada deja espacio para al menos 2 o 3 filas de apps completas
        // Sin la barra de ayuda de abajo hay espacio para un video casi completo y 2 filas de apps
        portada.altoMax = (alto * if (esTv) 0.44f else 0.28f).toInt()
        if (esTv) portada.anclaY = 0.30f
        if (esTv) {
            // Espacio para que las categorías enfocadas crezcan sin cortarse
            categorias.setPadding(Modo.dp(this, 6), Modo.dp(this, 6), Modo.dp(this, 6), Modo.dp(this, 6))
            categorias.clipChildren = false
        }
        // Tarjetas de secciones con esquinas redondeadas; en TV son anchas, en celular casi cuadradas
        for (id in intArrayOf(R.id.secTv, R.id.secMovil, R.id.secSoporte)) {
            val v = findViewById<Cuadro>(id)
            v.proporcion = if (esTv) 0.30f else 1.1f
            v.setBackgroundResource(R.drawable.redondeado)
            v.outlineProvider = android.view.ViewOutlineProvider.BACKGROUND
            v.clipToOutline = true
        }
    }

    private fun ocultarTeclado() {
        (getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager)
            .hideSoftInputFromWindow(buscador.windowToken, 0)
    }

    private fun copiar(texto: String) {
        (getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager)
            .setPrimaryClip(ClipData.newPlainText("codigo", texto))
        toast("Código $texto copiado")
    }

    private fun abrirUrl(url: String) {
        try {
            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
        } catch (e: ActivityNotFoundException) {
            toast("No hay app para abrir el enlace")
        }
    }

    private fun alerta(titulo: String, msg: String) {
        AlertDialog.Builder(this, R.style.Dialogo).setTitle(titulo).setMessage(msg)
            .setPositiveButton("Entendido", null).show()
    }

    private fun toast(msg: String) = Toast.makeText(this, msg, Toast.LENGTH_LONG).show()

    private fun mb(bytes: Long) = String.format(Locale.US, "%.1f MB", bytes / 1048576.0)

    companion object {
        private const val TODAS = "Todas"
        const val EXTRA_VENCE = "vence"
    }
}
