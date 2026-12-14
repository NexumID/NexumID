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
    private lateinit var grid: GridView
    private lateinit var buscador: EditText
    private lateinit var categorias: LinearLayout
    private lateinit var estado: TextView
    private lateinit var cargando: ProgressBar
    private val adapter by lazy { AppsAdapter(this) }
    private val main = Handler(Looper.getMainLooper())

    private var todas: List<AppItem> = emptyList()
    private var categoriaActual = TODAS
    private var esTv = false
    private var apkPendiente: File? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        esTv = Modo.esTv(this)

        grid = findViewById(R.id.grid)
        buscador = findViewById(R.id.buscador)
        categorias = findViewById(R.id.categorias)
        estado = findViewById(R.id.estado)
        cargando = findViewById(R.id.cargando)

        aplicarForma()
        grid.adapter = adapter
        grid.setOnItemClickListener { _, _, pos, _ -> mostrarDetalle(adapter.getItem(pos)) }

        buscador.setOnEditorActionListener { _, actionId, event ->
            val enter = event != null && event.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_SEARCH || actionId == EditorInfo.IME_ACTION_DONE || enter) {
                buscar(); true
            } else false
        }
        buscador.addTextChangedListener(object : TextWatcher {
            override fun afterTextChanged(s: Editable?) = filtrar()
            override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
        })

        findViewById<Button>(R.id.btnIr).setOnClickListener { buscar() }
        findViewById<Button>(R.id.btnRecargar).setOnClickListener { cargar() }
        findViewById<Button>(R.id.btnAcceso).setOnClickListener { verAcceso() }
        val wa = findViewById<Button>(R.id.btnWhatsapp)
        if (Config.WHATSAPP.isBlank()) wa.visibility = View.GONE
        else wa.setOnClickListener { abrirUrl("https://wa.me/${Config.WHATSAPP}") }

        cargar()
    }

    override fun onResume() {
        super.onResume()
        if (esTv) Modo.pantallaCompleta(this)
        adapter.notifyDataSetChanged() // refresca "Instalada" / "Actualizar"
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
                todas = r.apps.filter { visible(it) }
                armarCategorias()
                filtrar()
                r.aviso?.let { toast(it) }
                if (esTv && adapter.count > 0) grid.requestFocus()
            }
        }.start()
    }

    /** "plataforma": "tv" solo en TV Box, "movil" solo en celular, "todas" en ambos. */
    private fun visible(app: AppItem) = when (app.plataforma.lowercase(Locale.ROOT)) {
        "tv", "tvbox", "tv box" -> esTv
        "movil", "móvil", "celular", "phone" -> !esTv
        else -> true
    }

    private fun armarCategorias() {
        categorias.removeAllViews()
        val nombres = listOf(TODAS) + todas.map { it.categoria }.filter { it.isNotBlank() }.distinct().sorted()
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
            categorias.addView(chip)
        }
    }

    private fun filtrar() {
        val q = buscador.text.toString().trim().lowercase(Locale.ROOT)
        val lista = todas.filter { a ->
            (categoriaActual == TODAS || a.categoria == categoriaActual) &&
                (q.isEmpty() || a.nombre.lowercase(Locale.ROOT).contains(q) ||
                    a.codigo.equals(q, true) || a.categoria.lowercase(Locale.ROOT).contains(q))
        }.sortedWith(compareByDescending<AppItem> { it.destacada }.thenBy { it.nombre.lowercase(Locale.ROOT) })
        adapter.set(lista)
        estado.text = when {
            todas.isEmpty() -> "Catálogo vacío"
            lista.isEmpty() -> "Sin resultados. Si es un código, presiona Ir."
            lista.size == 1 -> "1 app"
            else -> "${lista.size} apps"
        }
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

    /** Dos formas: TV (pantalla completa, tarjetas grandes, márgenes para el televisor) y celular. */
    private fun aplicarForma() {
        val raiz = findViewById<View>(R.id.raiz)
        val m = Modo.dp(this, if (esTv) 40 else 12)
        raiz.setPadding(m, Modo.dp(this, if (esTv) 24 else 12), m, Modo.dp(this, 8))
        grid.columnWidth = Modo.dp(this, if (esTv) 180 else 140)
        val esp = Modo.dp(this, if (esTv) 16 else 10)
        grid.horizontalSpacing = esp
        grid.verticalSpacing = esp
        adapter.grande = esTv
        buscador.hint = if (esTv) "Buscar app o escribir código (OK para abrir teclado)" else "Buscar app o escribir código"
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
