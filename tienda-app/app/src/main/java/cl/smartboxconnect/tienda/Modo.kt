package cl.smartboxconnect.tienda

import android.app.Activity
import android.app.UiModeManager
import android.content.Context
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.view.View

/** Forma de la tienda elegida por el cliente: "tv" (TV Box) o "movil" (celular). */
object Modo {
    const val TV = "tv"
    const val MOVIL = "movil"
    private const val PREFS = "modo"

    fun elegido(ctx: Context): String =
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("modo", "") ?: ""

    fun guardar(ctx: Context, modo: String) {
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString("modo", modo).apply()
    }

    /** Video de portada encendido (se puede apagar en equipos lentos). */
    fun video(ctx: Context): Boolean = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean("video", true)
    fun guardarVideo(ctx: Context, si: Boolean) {
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean("video", si).apply()
    }

    fun esTv(ctx: Context): Boolean = when (elegido(ctx)) {
        TV -> true
        MOVIL -> false
        else -> pareceTv(ctx)
    }

    /** Solo para sugerir la opción la primera vez. */
    fun pareceTv(ctx: Context): Boolean {
        val ui = ctx.getSystemService(Context.UI_MODE_SERVICE) as UiModeManager
        val pm = ctx.packageManager
        return ui.currentModeType == Configuration.UI_MODE_TYPE_TELEVISION ||
            pm.hasSystemFeature(PackageManager.FEATURE_LEANBACK) ||
            !pm.hasSystemFeature(PackageManager.FEATURE_TOUCHSCREEN)
    }

    /** En TV la tienda va a pantalla completa, sin barras del sistema. */
    @Suppress("DEPRECATION")
    fun pantallaCompleta(act: Activity) {
        act.window.decorView.systemUiVisibility = (View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
            or View.SYSTEM_UI_FLAG_FULLSCREEN
            or View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
            or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
            or View.SYSTEM_UI_FLAG_LAYOUT_STABLE)
    }

    /** Lo enfocado con el control crece un poco y se adelanta: así se sabe exactamente dónde se está. */
    fun efectoFoco(v: View, escala: Float = 1.05f) {
        val previo = v.onFocusChangeListener
        v.setOnFocusChangeListener { x, f ->
            previo?.onFocusChange(x, f)
            enfocar(x, f, escala)
        }
    }

    fun enfocar(x: View, f: Boolean, escala: Float = 1.05f) {
        (x.parent as? android.view.ViewGroup)?.clipChildren = false
        x.animate().scaleX(if (f) escala else 1f).scaleY(if (f) escala else 1f)
            .translationZ(if (f) dp(x.context, 10).toFloat() else 0f)
            .setDuration(140).start()
    }

    fun dp(ctx: Context, v: Int): Int = (v * ctx.resources.displayMetrics.density + 0.5f).toInt()
}
