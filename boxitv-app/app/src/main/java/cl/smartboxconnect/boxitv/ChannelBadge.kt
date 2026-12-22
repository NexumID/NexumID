package cl.smartboxconnect.boxitv

import android.graphics.*
import android.graphics.drawable.Drawable
import android.widget.ImageView
import coil.load

internal fun ImageView.showChannelIcon(ch: Channel) = showChannelIcon(ch.name, ch.logo)

/** Logo del canal; si no hay o no carga, se muestra el logo de respaldo de Boxi TV (nunca letras genéricas). */
internal fun ImageView.showChannelIcon(name: String, url: String) {
    val backup = R.drawable.boxi_logo
    scaleType = ImageView.ScaleType.FIT_CENTER
    if (!url.startsWith("http", ignoreCase = true)) {
        setImageResource(backup)
        return
    }
    load(url) {
        size(180, 140)
        crossfade(true)
        placeholder(backup)
        fallback(backup)
        error(backup)
    }
}

private class ChannelBadge(name: String) : Drawable() {
    private val label = ChannelIcons.badge(name)
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.DEFAULT_BOLD
        textAlign = Paint.Align.CENTER
        textSize = if (label.length > 2) 36f else 46f
    }
    private val tintColor = Color.HSVToColor(floatArrayOf(175f + (name.hashCode() and 47), .91f, .64f))
    override fun getIntrinsicWidth() = 100
    override fun getIntrinsicHeight() = 100
    override fun draw(canvas: Canvas) {
        val save = canvas.save()
        canvas.translate(bounds.exactCenterX(), bounds.exactCenterY())
        val scale = minOf(bounds.width(), bounds.height()) / 100f
        canvas.scale(scale, scale)
        paint.color = tintColor
        canvas.drawRoundRect(-50f,-50f,50f,50f,20f,20f,paint)
        paint.color = Color.WHITE
        canvas.drawText(label,0f,-(paint.ascent()+paint.descent()) / 2f,paint)
        canvas.restoreToCount(save)
    }
    override fun setAlpha(alpha: Int) { paint.alpha = alpha }
    override fun setColorFilter(filter: ColorFilter?) { paint.colorFilter = filter }
    override fun getOpacity() = PixelFormat.TRANSLUCENT
}
