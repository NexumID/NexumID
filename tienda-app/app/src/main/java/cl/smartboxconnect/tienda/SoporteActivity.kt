package cl.smartboxconnect.tienda

import android.app.Activity
import android.app.AlertDialog
import android.content.ActivityNotFoundException
import android.content.Intent
import android.media.projection.MediaProjectionConfig
import android.media.projection.MediaProjectionManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.View
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast

/**
 * Pantalla "Soporte remoto" del cliente. Pasos:
 *  1. (Una sola vez) activar el control remoto en Accesibilidad.
 *  2. "Solicitar ayuda" → Android pregunta si comparte la pantalla → "Iniciar ahora".
 *  3. Aparece un código de 6 dígitos para dictarlo a Smart Box Connect.
 *  4. Técnico conectado. El cliente puede terminar cuando quiera.
 */
class SoporteActivity : Activity() {

    companion object {
        private const val PEDIR_PANTALLA = 7301
        /** Para el diagnóstico: ¿la pantalla de soporte está al frente? */
        @Volatile var visible = false
    }

    private lateinit var estado: TextView
    private lateinit var codigo: TextView
    private lateinit var pasos: TextView
    private lateinit var principal: Button
    private lateinit var secundario: Button
    private lateinit var ayuda: Button
    private var esTv = false
    /** El cliente eligió seguir sin activar el control (el técnico solo podrá ver). */
    private var soloVer = false
    private val oyente: () -> Unit = { pintar() }
    private var pedidoEn = 0L
    private var cancelados = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        esTv = Modo.esTv(this)
        if (esTv) Modo.pantallaCompleta(this)
        setContentView(R.layout.activity_soporte)
        estado = findViewById(R.id.estado)
        codigo = findViewById(R.id.codigo)
        pasos = findViewById(R.id.pasos)
        principal = findViewById(R.id.principal)
        secundario = findViewById(R.id.secundario)
        ayuda = findViewById(R.id.ayuda)
        if (!esTv) {
            // En celular los botones van uno debajo del otro
            val caja = findViewById<LinearLayout>(R.id.botones)
            caja.orientation = LinearLayout.VERTICAL
            caja.layoutParams = caja.layoutParams.apply { width = LinearLayout.LayoutParams.MATCH_PARENT }
            for (b in listOf(principal, secundario)) {
                b.layoutParams = (b.layoutParams as LinearLayout.LayoutParams).apply {
                    width = LinearLayout.LayoutParams.MATCH_PARENT; leftMargin = 0
                    if (b === secundario) topMargin = Modo.dp(this@SoporteActivity, 12)
                }
            }
            codigo.textSize = 52f
        } else {
            for (b in listOf(principal, secundario, ayuda)) Modo.efectoFoco(b, 1.06f)
        }
    }

    override fun onResume() {
        super.onResume()
        if (esTv) Modo.pantallaCompleta(this)
        visible = true
        Soporte.escuchar(oyente)
        pintar()
    }

    override fun onPause() {
        visible = false
        Soporte.dejar(oyente)
        super.onPause()
    }

    // ---------- Pasos ----------

    private fun pintar() {
        if (isFinishing) return
        codigo.visibility = View.GONE
        pasos.visibility = View.GONE
        ayuda.visibility = View.GONE
        secundario.visibility = View.VISIBLE
        principal.isEnabled = true

        if (!Soporte.disponible()) {
            estado.text = "El soporte remoto necesita Android 7 o más nuevo.\nEste equipo tiene ${Instalador.nombreAndroid(Build.VERSION.SDK_INT)}.\n\nEscríbenos por WhatsApp y te ayudamos."
            boton(principal, "Volver") { finish() }
            secundario.visibility = View.GONE
            return foco(principal)
        }


        when (Soporte.fase) {
            Soporte.Fase.INACTIVO -> {
                val aviso = Soporte.aviso
                if (!Soporte.controlActivo(this) && !soloVer && !Soporte.puedeAutoActivar(this)) {
                    estado.text = (if (aviso.isNotBlank()) "$aviso\n\n" else "") +
                        "Paso 1 de 2 (solo la primera vez): activa el control remoto para que Smart Box Connect pueda manejar tu equipo."
                    pasos.visibility = View.VISIBLE
                    pasos.text = if (Soporte.controlEnAjustes(this)) "Aparece encendido, pero Android no lo está usando:\n" +
                        "1.  Presiona «Activar».\n2.  Entra a «${getString(R.string.soporte_acc_nombre)}».\n3.  APÁGALO y vuelve a ENCENDERLO.\n4.  Vuelve con Atrás."
                    else "1.  Presiona «Activar».\n" +
                        "2.  En la lista, entra a «${getString(R.string.soporte_acc_nombre)}».\n" +
                        "3.  Actívalo y presiona «Aceptar» o «Permitir».\n" +
                        "4.  La tienda vuelve sola (si no, presiona Atrás)."
                    boton(principal, "Activar") { abrirAccesibilidad() }
                    boton(secundario, "Seguir sin activar") {
                        AlertDialog.Builder(this, R.style.Dialogo)
                            .setTitle("¿Seguir sin el control?")
                            .setMessage("Sin el control remoto, Smart Box Connect solo podrá VER tu pantalla y te irá diciendo qué presionar.")
                            .setPositiveButton("Seguir así") { _, _ -> soloVer = true; pintar() }
                            .setNegativeButton("Mejor lo activo", null)
                            .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
                    }
                    if (Build.VERSION.SDK_INT >= 33) {
                        ayuda.text = "¿No te deja activarlo?"
                        ayuda.visibility = View.VISIBLE
                        ayuda.setOnClickListener { ayudaRestringido() }
                    }
                } else {
                    val listo = if (Soporte.controlActivo(this)) "✓ Control remoto activado.\n\n" else ""
                    estado.text = (if (aviso.isNotBlank()) "$aviso\n\n" else "") + listo +
                        "Presiona «Solicitar ayuda». Android te preguntará si quieres compartir la pantalla: elige «Iniciar ahora»."
                    boton(principal, "Solicitar ayuda") { pedirPantalla() }
                    boton(secundario, "Volver") { finish() }
                }
                Soporte.limpiarAviso()
                foco(principal)
            }
            Soporte.Fase.PIDIENDO -> {
                estado.text = "Preparando el soporte…"
                boton(principal, "Cancelar") { SoporteServicio.terminar(this) }
                principal.isEnabled = true
                secundario.visibility = View.GONE
                foco(principal)
            }
            Soporte.Fase.ESPERANDO -> {
                val extra = Soporte.aviso.let { if (it.isNotBlank()) "\n\n$it" else "" }
                estado.text = "Dicta este código a Smart Box Connect:"
                codigo.visibility = View.VISIBLE
                codigo.text = Soporte.formatear(Soporte.codigo)
                pasos.visibility = View.VISIBLE
                pasos.text = "Esperando al técnico…\nPuedes volver a la tienda: el soporte sigue activo mientras veas el aviso en la barra de notificaciones.$extra" +
                    sinControl()
                botonActivarControl()
                if (esTv) {
                    boton(principal, "Cancelar") { cancelar() }
                    boton(secundario, "Volver a la tienda") { finish() }
                } else {
                    boton(principal, "Enviar código por WhatsApp") { whatsapp() }
                    boton(secundario, "Cancelar") { cancelar() }
                }
                foco(principal)
            }
            Soporte.Fase.CONECTADO -> {
                if (Soporte.controlActivo(this)) {
                    estado.text = "✓ Técnico conectado\n\nSmart Box Connect está manejando tu equipo. Puedes soltar el control y esperar."
                } else {
                    estado.text = "✓ Técnico conectado\n\nSmart Box Connect ve tu pantalla, pero para que pueda manejar tu equipo falta activar el control remoto."
                    pasos.visibility = View.VISIBLE
                    pasos.text = sinControl().trim()
                }
                botonActivarControl()
                boton(principal, "Terminar soporte") { cancelar() }
                boton(secundario, "Volver a la tienda") { finish() }
                foco(secundario) // así un toque accidental de OK no corta el soporte
            }
        }
    }

    private fun sinControl(): String = when {
        Soporte.controlActivo(this) || Soporte.puedeAutoActivar(this) -> ""
        Soporte.controlEnAjustes(this) ->
            "\n\n⚠ El control remoto aparece encendido, pero Android no lo está usando.\nPresiona «Activar control remoto», entra a «${getString(R.string.soporte_acc_nombre)}», APÁGALO y vuelve a ENCENDERLO."
        else ->
            "\n\n⚠ El control remoto no está activado: el técnico solo puede ver.\nPresiona «Activar control remoto», entra a «${getString(R.string.soporte_acc_nombre)}», actívalo y vuelve con Atrás."
    }

    /** En plena sesión: botón para activar el control si falta (el soporte sigue mientras tanto). */
    private fun botonActivarControl() {
        if (Soporte.controlActivo(this) || Soporte.puedeAutoActivar(this)) return
        ayuda.text = "Activar control remoto"
        ayuda.visibility = View.VISIBLE
        ayuda.setOnClickListener { abrirAccesibilidad() }
    }

    private fun boton(b: Button, texto: String, accion: () -> Unit) {
        b.text = texto
        b.visibility = View.VISIBLE
        b.setOnClickListener { accion() }
    }

    private fun foco(b: View) {
        if (esTv) b.post { if (b.visibility == View.VISIBLE) b.requestFocus() }
    }

    private fun abrirAccesibilidad() {
        try {
            Soporte.volverTrasActivar = true
            startActivity(SoporteRegistro.sinPreguntar(this, Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)))
        } catch (e: ActivityNotFoundException) {
            AlertDialog.Builder(this, R.style.Dialogo)
                .setTitle("Ábrelo a mano")
                .setMessage("Ve a Ajustes › Preferencias del dispositivo › Accesibilidad y activa «${getString(R.string.soporte_acc_nombre)}».")
                .setPositiveButton("Entendido", null).show()
        }
    }

    /** Android 13+: las apps instaladas fuera de Google Play necesitan «Permitir configuración restringida». */
    private fun ayudaRestringido() {
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("Si dice «Configuración restringida»")
            .setMessage("Android protege este ajuste en apps instaladas fuera de Google Play.\n\n" +
                "1.  Presiona «Abrir ficha».\n" +
                "2.  Abre el menú (⋮ arriba a la derecha) y elige «Permitir configuración restringida».\n" +
                "3.  Vuelve aquí y presiona «Activar» otra vez.")
            .setPositiveButton("Abrir ficha") { _, _ ->
                try {
                    startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName")))
                } catch (_: Exception) {}
            }
            .setNegativeButton("Cerrar", null)
            .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
    }

    private fun pedirPantalla() {
        val mpm = getSystemService(android.content.Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
        val i = if (Build.VERSION.SDK_INT >= 34) mpm.createScreenCaptureIntent(MediaProjectionConfig.createConfigForDefaultDisplay())
        else mpm.createScreenCaptureIntent()
        try {
            pedidoEn = android.os.SystemClock.elapsedRealtime()
            startActivityForResult(i, PEDIR_PANTALLA)
        } catch (e: Exception) {
            ofrecerAlterna()
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != PEDIR_PANTALLA) return
        if (resultCode == Activity.RESULT_OK && data != null) {
            SoporteServicio.iniciar(this, resultCode, data)
        } else if (android.os.SystemClock.elapsedRealtime() - pedidoEn < 1500 || ++cancelados >= 2) {
            // Nadie alcanza a leer y responder tan rápido: el equipo canceló solo la pregunta de Android
            ofrecerAlterna()
        } else {
            Toast.makeText(this, "Para que te ayudemos debes elegir «Iniciar ahora».", Toast.LENGTH_LONG).show()
            pintar()
        }
    }

    /** El equipo no muestra la pregunta de Android: se pide el consentimiento aquí y se usa el control remoto. */
    private fun ofrecerAlterna() {
        if (isFinishing) return
        pintar()
        if (!Soporte.controlActivo(this)) {
            Soporte.autoActivar(this)
            soloVer = false
            pintar()
            AlertDialog.Builder(this, R.style.Dialogo)
                .setTitle("Falta activar el control remoto")
                .setMessage("Este equipo no permite compartir la pantalla de la forma normal. Activa el control remoto y vuelve a presionar «Solicitar ayuda».")
                .setPositiveButton("Entendido", null).show()
            return
        }
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("¿Permitir que veamos tu pantalla?")
            .setMessage("Smart Box Connect podrá ver y manejar tu equipo solo durante este soporte. " +
                "Verás un aviso mientras esté conectado y puedes terminar cuando quieras.")
            .setPositiveButton("Permitir") { _, _ -> SoporteServicio.iniciarAlterna(this) }
            .setNegativeButton("No", null)
            .show().getButton(AlertDialog.BUTTON_POSITIVE)?.requestFocus()
    }

    private fun cancelar() {
        AlertDialog.Builder(this, R.style.Dialogo)
            .setTitle("¿Terminar el soporte?")
            .setMessage("Smart Box Connect dejará de ver y manejar tu equipo.")
            .setPositiveButton("Sí, terminar") { _, _ -> SoporteServicio.terminar(this) }
            .setNegativeButton("No", null)
            .show().getButton(AlertDialog.BUTTON_NEGATIVE)?.requestFocus()
    }

    private fun whatsapp() {
        val msg = Uri.encode("Hola, necesito soporte remoto. Mi código es ${Soporte.formatear(Soporte.codigo)}")
        try {
            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://wa.me/${Config.WHATSAPP}?text=$msg")))
        } catch (_: Exception) {
            Toast.makeText(this, "No se pudo abrir WhatsApp", Toast.LENGTH_SHORT).show()
        }
    }
}
