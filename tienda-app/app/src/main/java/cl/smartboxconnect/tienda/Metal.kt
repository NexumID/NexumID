package cl.smartboxconnect.tienda

import android.graphics.LinearGradient
import android.graphics.Shader
import android.widget.TextView

/** Letras metalizadas (plateado con brillo) para títulos y números destacados. */
object Metal {
    private val COLORES = intArrayOf(
        0xFFFFFFFF.toInt(), 0xFFE4EAF1.toInt(), 0xFF9AA8B8.toInt(),
        0xFFF4F7FA.toInt(), 0xFFB4C0CD.toInt(), 0xFF7C8898.toInt()
    )
    private val POSICIONES = floatArrayOf(0f, 0.35f, 0.5f, 0.62f, 0.82f, 1f)

    fun aplicar(vararg vistas: TextView) {
        for (tv in vistas) {
            tv.setTextColor(0xFFFFFFFF.toInt())
            tv.setShadowLayer(6f, 0f, 3f, 0xAA000000.toInt())
            tv.addOnLayoutChangeListener { v, _, top, _, bottom, _, _, _, _ ->
                val t = v as TextView
                val alto = (bottom - top).toFloat().coerceAtLeast(1f)
                t.paint.shader = LinearGradient(0f, 0f, 0f, alto, COLORES, POSICIONES, Shader.TileMode.CLAMP)
                t.invalidate()
            }
            tv.requestLayout()
        }
    }
}
