package cl.smartboxconnect.tienda

import android.content.Context
import android.util.AttributeSet
import android.widget.FrameLayout

/** Tarjeta que mantiene su proporción (alto = ancho × proporcion). */
class Cuadro @JvmOverloads constructor(ctx: Context, attrs: AttributeSet? = null) : FrameLayout(ctx, attrs) {
    var proporcion = 1.1f

    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        val w = MeasureSpec.getSize(widthMeasureSpec)
        super.onMeasure(
            MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
            MeasureSpec.makeMeasureSpec((w * proporcion).toInt(), MeasureSpec.EXACTLY)
        )
    }
}
