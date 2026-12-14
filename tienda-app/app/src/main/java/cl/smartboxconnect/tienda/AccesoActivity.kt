package cl.smartboxconnect.tienda

import android.app.Activity
import android.content.Context
import android.content.Intent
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

/**
 * Primera pantalla.
 * 1) La primera vez pregunta si la tienda se usará en TV Box o en celular.
 * 2) Pide el código de acceso y lo valida en cada inicio.
 */
class AccesoActivity : Activity() {
    private lateinit var campo: EditText
    private lateinit var boton: Button
    private lateinit var mensaje: TextView
    private lateinit var cargando: ProgressBar
    private val main = Handler(Looper.getMainLooper())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_acceso)
        campo = findViewById(R.id.codigo)
        boton = findViewById(R.id.entrar)
        mensaje = findViewById(R.id.mensaje)
        cargando = findViewById(R.id.cargando)

        // Tarjeta centrada y de ancho cómodo en pantallas grandes
        val ancho = resources.displayMetrics.widthPixels
        if (ancho > Modo.dp(this, 600)) findViewById<View>(R.id.tarjeta).layoutParams.width = Modo.dp(this, 520)

        boton.setOnClickListener { entrar(campo.text.toString()) }
        campo.setOnEditorActionListener { _, actionId, event ->
            val enter = event != null && event.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_GO || actionId == EditorInfo.IME_ACTION_DONE || enter) {
                entrar(campo.text.toString()); true
            } else false
        }
        findViewById<Button>(R.id.btnTv).setOnClickListener { elegirModo(Modo.TV) }
        findViewById<Button>(R.id.btnMovil).setOnClickListener { elegirModo(Modo.MOVIL) }
        if (Modo.esTv(this)) for (id in intArrayOf(R.id.btnTv, R.id.btnMovil, R.id.entrar)) Modo.efectoFoco(findViewById(id), 1.05f)

        if (Modo.elegido(this).isBlank() || intent.getBooleanExtra(EXTRA_ELEGIR_MODO, false)) mostrarModo()
        else mostrarCodigo()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus && Modo.elegido(this) == Modo.TV) Modo.pantallaCompleta(this)
    }

    private fun mostrarModo() {
        findViewById<View>(R.id.bloqueModo).visibility = View.VISIBLE
        findViewById<View>(R.id.bloqueCodigo).visibility = View.GONE
        // Deja marcada la opción que parece correcta para este equipo
        findViewById<Button>(if (Modo.pareceTv(this)) R.id.btnTv else R.id.btnMovil).requestFocus()
    }

    private fun elegirModo(modo: String) {
        Modo.guardar(this, modo)
        if (modo == Modo.TV) Modo.pantallaCompleta(this)
        mostrarCodigo()
    }

    private fun mostrarCodigo() {
        findViewById<View>(R.id.bloqueModo).visibility = View.GONE
        findViewById<View>(R.id.bloqueCodigo).visibility = View.VISIBLE
        val guardado = Acceso.guardado(this)
        if (guardado.isNotBlank()) entrar(guardado, automatico = true) else campo.requestFocus()
    }

    private fun entrar(texto: String, automatico: Boolean = false) {
        val codigo = Acceso.normalizar(texto)
        if (codigo.length < 6) {
            mostrar("Escribe tu código de acceso completo.", true); return
        }
        (getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager).hideSoftInputFromWindow(campo.windowToken, 0)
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
                        if (automatico) campo.setText(formatear(codigo))
                        mostrar(r.motivo.ifBlank { "Ingresa tu código de acceso." }, r.motivo.isNotBlank())
                        campo.requestFocus()
                    }
                }
            }
        }.start()
    }

    private fun formatear(c: String) = if (c.length == 8) c.substring(0, 4) + "-" + c.substring(4) else c

    private fun ocupado(si: Boolean) {
        cargando.visibility = if (si) View.VISIBLE else View.INVISIBLE
        boton.isEnabled = !si
        campo.isEnabled = !si
    }

    @Suppress("DEPRECATION")
    private fun mostrar(t: String, error: Boolean) {
        mensaje.text = t
        mensaje.setTextColor(resources.getColor(if (error) R.color.error else R.color.gris))
    }

    companion object {
        const val EXTRA_ELEGIR_MODO = "elegir_modo"
    }
}
