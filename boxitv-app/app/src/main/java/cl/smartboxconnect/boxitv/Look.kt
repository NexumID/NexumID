package cl.smartboxconnect.boxitv

import android.app.Activity
import android.app.UiModeManager
import android.content.Context
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.net.Uri
import android.os.Build
import android.util.TypedValue
import android.view.View
import android.view.WindowManager
import android.widget.ImageView
import coil.load

data class Paleta(val id: String, val nombre: String, val accent: Int, val accent2: Int, val bgTop: Int, val bgBottom: Int)

/** Paletas de color y fondos. Todo el estilo visual sale de aquí. */
object Look {
    private fun c(v: Long) = v.toInt()

    val paletas = listOf(
        Paleta("cian", "Cian eléctrico", c(0xFF00E5FF), c(0xFF0A84FF), c(0xFF020B18), c(0xFF062347)),
        Paleta("azul", "Azul neón", c(0xFF2F7BFF), c(0xFF00C8FF), c(0xFF020818), c(0xFF0A1E52)),
        Paleta("rosado", "Rosado neón", c(0xFFFF3FA4), c(0xFFFF8AD0), c(0xFF14030D), c(0xFF3A0A2A)),
        Paleta("verde", "Verde neón", c(0xFF00FFA3), c(0xFF00C2FF), c(0xFF02120D), c(0xFF06342A)),
        Paleta("dorado", "Dorado premium", c(0xFFFFC23D), c(0xFFFF8A00), c(0xFF110C02), c(0xFF33240A)),
        Paleta("rojo", "Rojo fuego", c(0xFFFF3D5A), c(0xFFFF8A3D), c(0xFF140306), c(0xFF3D0A12)),
        Paleta("naranjo", "Naranjo", c(0xFFFF8A1F), c(0xFFFFC23D), c(0xFF140A02), c(0xFF3D1F06)),
        Paleta("plata", "Plata metálico", c(0xFFDCE6F0), c(0xFF7FA6C9), c(0xFF0A0D12), c(0xFF26303C)),
    )

    private fun custom(hex: String): Paleta? = try {
        val a = Color.parseColor(hex.trim())
        val hsv = FloatArray(3); Color.colorToHSV(a, hsv)
        val top = Color.HSVToColor(floatArrayOf(hsv[0], 0.8f, 0.07f))
        val bottom = Color.HSVToColor(floatArrayOf(hsv[0], 0.75f, 0.22f))
        val a2 = Color.HSVToColor(floatArrayOf((hsv[0] + 25f) % 360f, hsv[1], 1f))
        Paleta("personalizado", "Personalizada del panel", a, a2, top, bottom)
    } catch (_: Exception) { null }

    fun current(): Paleta {
        val id = Prefs.paletteId.ifEmpty { Repo.config.paleta }
        if (id == "personalizado") custom(Repo.config.colorPersonalizado)?.let { return it }
        return paletas.firstOrNull { it.id == id } ?: paletas[0]
    }

    fun allWithCustom(): List<Paleta> {
        val l = ArrayList(paletas)
        custom(Repo.config.colorPersonalizado)?.let { l.add(it) }
        return l
    }

    val accent get() = current().accent
    fun alpha(color: Int, a: Int) = Color.argb(a, Color.red(color), Color.green(color), Color.blue(color))

    fun dp(ctx: Context, v: Float) = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, ctx.resources.displayMetrics)
    fun dpi(ctx: Context, v: Int) = dp(ctx, v.toFloat()).toInt()

    /** Modo elegido por el usuario; si aún no elige, se detecta el equipo. */
    fun isTv(ctx: Context): Boolean = when (Prefs.mode) {
        "tv" -> true
        "celular" -> false
        else -> detectTv(ctx)
    }

    fun detectTv(ctx: Context): Boolean {
        val ui = ctx.getSystemService(Context.UI_MODE_SERVICE) as? UiModeManager
        if (ui?.currentModeType == Configuration.UI_MODE_TYPE_TELEVISION) return true
        val pm = ctx.packageManager
        return pm.hasSystemFeature("android.software.leanback") || !pm.hasSystemFeature("android.hardware.touchscreen")
    }

    /** Panel semitransparente con borde fino del color de la paleta. */
    fun card(ctx: Context, radius: Float = 18f, strokeAlpha: Int = 110, fill: Int = Color.argb(150, 4, 12, 26)): GradientDrawable =
        GradientDrawable().apply {
            cornerRadius = dp(ctx, radius)
            setColor(fill)
            setStroke(dpi(ctx, 1).coerceAtLeast(1), alpha(accent, strokeAlpha))
        }

    /** Fondo para elementos que se recorren con el control: brillan al tener el foco. */
    fun focusable(ctx: Context, radius: Float = 12f, selected: Boolean = false): Drawable {
        val p = current()
        val focused = GradientDrawable().apply {
            cornerRadius = dp(ctx, radius)
            colors = intArrayOf(alpha(p.accent, 120), alpha(p.accent2, 60))
            orientation = GradientDrawable.Orientation.LEFT_RIGHT
            setStroke(dpi(ctx, 2), p.accent)
        }
        val sel = GradientDrawable().apply {
            cornerRadius = dp(ctx, radius)
            setColor(alpha(p.accent, 45))
            setStroke(dpi(ctx, 1), alpha(p.accent, 140))
        }
        return StateListDrawable().apply {
            addState(intArrayOf(android.R.attr.state_focused), focused)
            addState(intArrayOf(android.R.attr.state_pressed), focused)
            addState(intArrayOf(android.R.attr.state_selected), sel)
            addState(intArrayOf(), if (selected) sel else ColorDrawable(Color.TRANSPARENT))
        }
    }

    fun pill(ctx: Context, color: Int, radius: Float = 6f): GradientDrawable = GradientDrawable().apply {
        cornerRadius = dp(ctx, radius); setColor(color)
    }

    fun outline(ctx: Context, color: Int, radius: Float = 6f): GradientDrawable = GradientDrawable().apply {
        cornerRadius = dp(ctx, radius); setColor(Color.TRANSPARENT); setStroke(dpi(ctx, 1), color)
    }

    fun glowLine(): GradientDrawable {
        val p = current()
        return GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, intArrayOf(alpha(p.accent, 0), p.accent, p.accent2, alpha(p.accent, 0)))
    }

    fun tint(iv: ImageView, color: Int = accent) { iv.imageTintList = ColorStateList.valueOf(color) }

    /** Fondo: lo que eligió el usuario o, por defecto, el que manda el panel (distinto para TV y celular). */
    fun applyBackground(act: Activity, iv: ImageView, shade: View) {
        val p = current()
        val gradient = GradientDrawable(GradientDrawable.Orientation.TL_BR, intArrayOf(p.bgTop, p.bgBottom, p.bgTop))
        val cfg = Repo.config
        val panelUrl = if (isTv(act)) cfg.fondoTv.ifEmpty { cfg.fondoCelular } else cfg.fondoCelular.ifEmpty { cfg.fondoTv }
        val target: Any? = when (Prefs.bgMode) {
            "degradado" -> null
            "galeria", "url" -> Prefs.bgValue.ifEmpty { null }
            "dispositivo" -> Prefs.bgValue.ifEmpty { null }?.let { Uri.parse(it) }
            else -> panelUrl.ifEmpty { null }
        }
        if (target == null) {
            iv.setImageDrawable(gradient)
        } else {
            iv.load(target) {
                placeholder(gradient); error(gradient); crossfade(400)
            }
        }
        // Velo oscuro para que el texto siempre se lea sobre cualquier imagen
        shade.background = GradientDrawable(
            GradientDrawable.Orientation.TOP_BOTTOM,
            intArrayOf(Color.argb(170, 0, 4, 12), Color.argb(110, 0, 4, 12), Color.argb(190, 0, 4, 12))
        )
    }

    /** TV: siempre horizontal. Celular: libre (vertical u horizontal). */
    fun orientation(act: Activity) {
        act.requestedOrientation = if (isTv(act)) android.content.pm.ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        else android.content.pm.ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED
    }

    fun fullscreen(act: Activity) {
        act.window.addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN)
        @Suppress("DEPRECATION")
        act.window.decorView.systemUiVisibility = (View.SYSTEM_UI_FLAG_LAYOUT_STABLE
            or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            or View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_FULLSCREEN
            or View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY)
        if (Build.VERSION.SDK_INT >= 28) {
            act.window.attributes.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
        }
    }
}
