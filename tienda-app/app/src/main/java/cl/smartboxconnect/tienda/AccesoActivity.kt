package cl.smartboxconnect.tienda

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.Button
import android.widget.EditText
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast

/**
 * Primera pantalla.
 * 1) La primera vez pregunta si la tienda se usará en TV Box o en celular.
 * 2) Pide el código de acceso (con el contacto y un QR de WhatsApp para pedir uno) y lo valida en cada inicio.
 */
class AccesoActivity : Activity() {
    private var campo: EditText? = null
    private var boton: Button? = null
    private var mensaje: TextView? = null
    private var cargando: ProgressBar? = null
    private val main = Handler(Looper.getMainLooper())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Modo.elegido(this).isBlank() || intent.getBooleanExtra(EXTRA_ELEGIR_MODO, false)) mostrarModo()
        else mostrarCodigo()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus && Modo.elegido(this) == Modo.TV) Modo.pantallaCompleta(this)
    }

    // ---------- Paso 1: ¿TV o celular? ----------

    private fun mostrarModo() {
        setContentView(R.layout.activity_modo)
        if (resources.displayMetrics.widthPixels > Modo.dp(this, 600)) findViewById<View>(R.id.tarjeta).layoutParams.width = Modo.dp(this, 520)
        val tv = findViewById<Button>(R.id.btnTv)
        val movil = findViewById<Button>(R.id.btnMovil)
        tv.setOnClickListener { elegirModo(Modo.TV) }
        movil.setOnClickListener { elegirModo(Modo.MOVIL) }
        if (Modo.pareceTv(this)) for (b in listOf(tv, movil)) Modo.efectoFoco(b, 1.05f)
        (if (Modo.pareceTv(this)) tv else movil).requestFocus()
    }

    private fun elegirModo(modo: String) {
        Modo.guardar(this, modo)
        if (modo == Modo.TV) Modo.pantallaCompleta(this)
        mostrarCodigo()
    }

    // ---------- Paso 2: código de acceso ----------

    private fun mostrarCodigo() {
        val esTv = Modo.esTv(this)
        setContentView(if (esTv) R.layout.activity_acceso_tv else R.layout.activity_acceso_movil)
        val c = findViewById<EditText>(R.id.codigo)
        val b = findViewById<Button>(R.id.entrar)
        campo = c; boton = b
        mensaje = findViewById(R.id.mensaje)
        cargando = findViewById(R.id.cargando)

        Metal.aplicar(findViewById(R.id.titulo), findViewById(R.id.contactoTitulo), findViewById(R.id.numero))
        findViewById<TextView>(R.id.numero).text = formatearNumero(Config.WHATSAPP)
        if (esTv && resources.displayMetrics.widthPixels > Modo.dp(this, 1100))
            findViewById<View>(R.id.tarjeta).layoutParams.width = Modo.dp(this, 1040)

        b.setOnClickListener { entrar(c.text.toString()) }
        c.setOnEditorActionListener { _, actionId, event ->
            val enter = event != null && event.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_GO || actionId == EditorInfo.IME_ACTION_DONE || enter) {
                entrar(c.text.toString()); true
            } else false
        }
        if (!esTv) findViewById<View>(R.id.pildora).setOnClickListener { pedirCodigo() }
        if (esTv) for (v in listOf<View>(b, c)) Modo.efectoFoco(v, 1.04f)

        val guardado = Acceso.guardado(this)
        if (guardado.isNotBlank()) entrar(guardado, automatico = true) else c.requestFocus()
    }

    /** Abre WhatsApp con el mensaje para pedir un código (en celular). */
    private fun pedirCodigo() {
        val txt = Uri.encode("Hola, quiero un código de acceso para la Tienda SBC")
        try {
            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://wa.me/${Config.WHATSAPP}?text=$txt")))
        } catch (e: ActivityNotFoundException) {
            Toast.makeText(this, "Escríbenos al ${formatearNumero(Config.WHATSAPP)}", Toast.LENGTH_LONG).show()
        }
    }

    private fun entrar(texto: String, automatico: Boolean = false) {
        val c = campo ?: return
        val codigo = Acceso.normalizar(texto)
        if (codigo.length < 6) {
            mostrar("Escribe tu código de acceso completo.", true); return
        }
        (getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager).hideSoftInputFromWindow(c.windowToken, 0)
        ocupado(true)
        mostrar(if (automatico) "Verificando tu acceso…" else "Activando código en este equipo…", false)
        Thread {
            val r = if (automatico) Acceso.revisar(applicationContext) else Acceso.activar(applicationContext, codigo)
            main.post {
                if (isFinishing) return@post
                ocupado(false)
                when (r) {
                    is Acceso.Resultado.Valido -> {
                        startActivity(Intent(this, MainActivity::class.java).putExtra(MainActivity.EXTRA_VENCE, r.vence))
                        finish()
                    }
                    is Acceso.Resultado.Rechazado -> {
                        if (automatico) c.setText(Acceso.formatear(codigo))
                        mostrar(r.motivo.ifBlank { "Ingresa tu código de acceso." }, r.motivo.isNotBlank())
                        c.requestFocus()
                    }
                }
            }
        }.start()
    }

    private fun ocupado(si: Boolean) {
        cargando?.visibility = if (si) View.VISIBLE else View.INVISIBLE
        boton?.isEnabled = !si
        campo?.isEnabled = !si
    }

    @Suppress("DEPRECATION")
    private fun mostrar(t: String, error: Boolean) {
        val m = mensaje ?: return
        m.text = t
        m.setTextColor(resources.getColor(if (error) R.color.error else R.color.gris))
    }

    /** 56926097948 -> +56 9 2609 7948 */
    private fun formatearNumero(n: String): String =
        if (n.length == 11 && n.startsWith("569")) "+56 9 ${n.substring(3, 7)} ${n.substring(7)}" else "+$n"

    companion object {
        const val EXTRA_ELEGIR_MODO = "elegir_modo"
    }
}
