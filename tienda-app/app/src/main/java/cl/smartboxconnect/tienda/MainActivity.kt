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
    private var apkPendiente: File? = null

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
        val pendiente = apkPendiente
        if (pendiente != null && Instalador.puedeInstalar(this)) {
            apkPendiente = null
            instalar(pendiente)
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
            }
        }.start()
    }

    /** "plataforma": "tv" solo en TV Box, "movil" solo en celular, "todas" en ambos. */
    private fun visible(app: AppItem) = when (app.plataforma.lowercase(Locale.ROOT)) {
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
        if (esTv) {
            Modo.efectoFoco(cerrar, 1.08f)
            d.setOnShowListener { cerrar.requestFocus() }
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

    // ---------- Detalle ----------

    private fun mostrarDetalle(app: AppItem) {
        val v = layoutInflater.inflate(R.layout.dialog_detalle, null)
        Imagenes.cargar(v.findViewById<ImageView>(R.id.icono), app.icono)
        v.findViewById<TextView>(R.id.nombre).text = app.nombre
        v.findViewById<TextView>(R.id.meta).text = listOfNotNull(
            app.version.ifBlank { null }?.let { "Versión $it" },
            app.tamano.ifBlank { null },
            app.categoria.ifBlank { null }
        ).joinToString("  ·  ")
        val codigo = v.findViewById<TextView>(R.id.codigo)
        if (app.codigo.isBlank()) codigo.visibility = View.GONE else codigo.text = "Código: ${app.codigo}"
        v.findViewById<TextView>(R.id.descripcion).text = app.descripcion.ifBlank { "Sin descripción." }

        val b = AlertDialog.Builder(this, R.style.Dialogo).setView(v).setNegativeButton("Cerrar", null)
        when (Instalador.estado(this, app)) {
            Estado.INSTALADA -> {
                b.setPositiveButton("Abrir") { _, _ -> if (!Instalador.abrir(this, app.paquete)) toast("No se pudo abrir la app") }
                b.setNeutralButton("Reinstalar") { _, _ -> descargarApp(app) }
            }
            Estado.ACTUALIZAR -> b.setPositiveButton("Actualizar") { _, _ -> descargarApp(app) }
            Estado.NO_INSTALADA -> {
                b.setPositiveButton("Descargar e instalar") { _, _ -> descargarApp(app) }
                if (app.codigo.isNotBlank()) b.setNeutralButton("Copiar código") { _, _ -> copiar(app.codigo) }
            }
        }
        val d = b.show()
        d.getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
    }

    private fun descargarApp(app: AppItem) = descargarEInstalar(app.nombre, app.url, app.id)

    // ---------- Descarga e instalación ----------

    private fun descargarEInstalar(titulo: String, url: String, base: String) {
        if (url.isBlank()) {
            toast("Esta app aún no tiene enlace de descarga"); return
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
            .setNegativeButton("Cancelar") { _, _ -> descarga.cancelar() }
            .show()

        descarga.iniciar(url, base,
            progreso = { leidos, total ->
                if (total > 0) {
                    barra.isIndeterminate = false
                    barra.max = 100
                    barra.progress = (leidos * 100 / total).toInt()
                    detalle.text = "${mb(leidos)} de ${mb(total)}"
                } else detalle.text = "${mb(leidos)} descargados"
            },
            listo = { apk ->
                if (dlg.isShowing) dlg.dismiss()
                instalarOPedirPermiso(apk)
            },
            error = { msg ->
                if (dlg.isShowing) dlg.dismiss()
                alerta("No se pudo descargar", msg)
            })
    }

    private fun instalarOPedirPermiso(apk: File) {
        if (Instalador.puedeInstalar(this)) {
            instalar(apk); return
        }
        apkPendiente = apk
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("Falta un permiso")
            .setMessage("Para instalar apps, activa \"Permitir de esta fuente\" para ${getString(R.string.app_name)} y vuelve atrás. La instalación seguirá sola.")
            .setPositiveButton("Abrir ajustes") { _, _ -> Instalador.pedirPermiso(this) }
            .setNegativeButton("Cancelar") { _, _ -> apkPendiente = null }
            .show()
    }

    private fun instalar(apk: File) {
        try {
            Instalador.instalar(this, apk)
        } catch (e: Exception) {
            alerta("No se pudo abrir el instalador", e.message ?: "Error desconocido")
        }
    }

    // ---------- Código de acceso ----------

    private fun verAcceso() {
        val vence = intent.getStringExtra(EXTRA_VENCE) ?: ""
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("Mi código de acceso")
            .setMessage("Código: ${Acceso.guardado(this)}\nVálido hasta: ${Acceso.fecha(vence)}\nModo: ${if (esTv) "TV Box" else "celular"}")
            .setPositiveButton("Cerrar", null)
            .setNegativeButton(if (esTv) "Usar modo celular" else "Usar modo TV") { _, _ ->
                Modo.guardar(this, if (esTv) Modo.MOVIL else Modo.TV)
                recreate()
            }
            .setNeutralButton("Cambiar código") { _, _ ->
                Acceso.salir(this)
                startActivity(Intent(this, AccesoActivity::class.java))
                finish()
            }
            .show()
    }

    // ---------- Utilidades ----------

    /** Ajustes de cada forma (TV o celular) que no caben en el XML. */
    private fun aplicarForma() {
        adapter.grande = esTv
        val alto = resources.displayMetrics.heightPixels
        portada.altoMax = (alto * if (esTv) 0.46f else 0.28f).toInt()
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
