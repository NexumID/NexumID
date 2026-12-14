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

/** Primera pantalla: pide el código de acceso y lo valida en cada inicio. */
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

        boton.setOnClickListener { entrar(campo.text.toString()) }
        campo.setOnEditorActionListener { _, actionId, event ->
            val enter = event != null && event.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_GO || actionId == EditorInfo.IME_ACTION_DONE || enter) {
                entrar(campo.text.toString()); true
            } else false
        }

        val aviso = intent.getStringExtra(EXTRA_AVISO)
        val guardado = Acceso.guardado(this)
        if (aviso != null) mostrar(aviso, true)
        else if (guardado.isNotBlank()) entrar(guardado, automatico = true)
    }

    private fun entrar(texto: String, automatico: Boolean = false) {
        val codigo = Acceso.normalizar(texto)
        if (codigo.length < 6) {
            mostrar("Escribe tu código de acceso completo.", true); return
        }
        (getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager).hideSoftInputFromWindow(campo.windowToken, 0)
        ocupado(true)
        mostrar(if (automatico) "Verificando tu acceso…" else "Validando código…", false)
        Thread {
            val r = Acceso.verificar(applicationContext, codigo)
            main.post {
                if (isFinishing) return@post
                ocupado(false)
                when (r) {
                    is Acceso.Resultado.Valido -> {
                        Acceso.guardar(this, codigo)
                        startActivity(Intent(this, MainActivity::class.java).putExtra(MainActivity.EXTRA_VENCE, r.vence))
                        finish()
                    }
                    is Acceso.Resultado.Rechazado -> {
                        if (automatico) campo.setText(formatear(codigo))
                        mostrar(r.motivo, true)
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
        const val EXTRA_AVISO = "aviso"
    }
}
