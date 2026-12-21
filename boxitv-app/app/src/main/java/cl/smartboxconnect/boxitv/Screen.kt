package cl.smartboxconnect.boxitv

import android.content.ActivityNotFoundException
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.Typeface
import android.net.Uri
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import com.google.zxing.BarcodeFormat
import com.google.zxing.EncodeHintType
import com.google.zxing.qrcode.QRCodeWriter

/** Base de las pantallas secundarias (Ajustes, Ayuda, Plugins) con el mismo estilo de la principal. */
abstract class Screen : AppCompatActivity() {
    protected lateinit var body: LinearLayout
    private lateinit var bg: ImageView
    private lateinit var shade: View
    protected val MATCH = ViewGroup.LayoutParams.MATCH_PARENT
    protected val WRAP = ViewGroup.LayoutParams.WRAP_CONTENT

    protected fun dp(v: Int) = Look.dpi(this, v)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Look.fullscreen(this)
        Look.orientation(this)
        val root = FrameLayout(this)
        bg = ImageView(this).apply { scaleType = ImageView.ScaleType.CENTER_CROP }
        shade = View(this)
        root.addView(bg, FrameLayout.LayoutParams(MATCH, MATCH))
        root.addView(shade, FrameLayout.LayoutParams(MATCH, MATCH))
        val col = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            if (isPhone()) setPadding(dp(12), dp(10), dp(12), dp(10)) else setPadding(dp(28), dp(16), dp(28), dp(16))
        }
        val header = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL }
        header.addView(ImageView(this).apply { setImageResource(R.drawable.boxi_logo) }, LinearLayout.LayoutParams(dp(42), dp(42)))
        header.addView(TextView(this).apply {
            text = screenTitle(); textSize = 24f; setTextColor(Color.WHITE); setTypeface(null, Typeface.BOLD)
            setPadding(dp(12), 0, 0, 0)
        })
        col.addView(header)
        col.addView(View(this).apply { background = Look.glowLine() }, LinearLayout.LayoutParams(MATCH, dp(2)).apply { topMargin = dp(8); bottomMargin = dp(12) })
        body = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        col.addView(body, LinearLayout.LayoutParams(MATCH, 0, 1f))
        root.addView(col, FrameLayout.LayoutParams(MATCH, MATCH))
        setContentView(root)
        Look.applyBackground(this, bg, shade)
        build()
    }

    override fun onResume() {
        super.onResume()
        Look.fullscreen(this)
    }

    protected fun isPhone() = !Look.isTv(this)

    abstract fun screenTitle(): String
    abstract fun build()

    protected fun restyle() {
        Look.applyBackground(this, bg, shade)
        recreate()
    }

    protected fun scroll(content: LinearLayout): ScrollView = ScrollView(this).apply {
        isFillViewport = true
        addView(content, FrameLayout.LayoutParams(MATCH, WRAP))
    }

    protected fun column() = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }

    /** Fila que se recorre con el control remoto. */
    protected fun row(parent: LinearLayout, titleText: String, sub: String = "", icon: Int = 0, onClick: (() -> Unit)?): LinearLayout {
        val r = LinearLayout(this).apply {
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(16), dp(12), dp(16), dp(12))
            background = Look.focusable(this@Screen, 14f)
            isFocusable = onClick != null; isClickable = onClick != null
            if (onClick != null) setOnClickListener { onClick() }
        }
        if (icon != 0) {
            r.addView(ImageView(this).apply { setImageResource(icon); Look.tint(this) }, LinearLayout.LayoutParams(dp(28), dp(28)).apply { rightMargin = dp(14) })
        }
        val texts = column()
        texts.addView(TextView(this).apply { text = titleText; textSize = 19f; setTextColor(Color.WHITE) })
        if (sub.isNotEmpty()) texts.addView(TextView(this).apply { text = sub; textSize = 14f; setTextColor(Color.parseColor("#FFA9BCD0")) })
        r.addView(texts, LinearLayout.LayoutParams(0, WRAP, 1f))
        parent.addView(r, LinearLayout.LayoutParams(MATCH, WRAP).apply { bottomMargin = dp(6) })
        return r
    }

    protected fun label(parent: LinearLayout, t: String, size: Float = 15f, color: Int = Color.parseColor("#FFA9BCD0"), bold: Boolean = false): TextView {
        val tv = TextView(this).apply {
            text = t; textSize = size; setTextColor(color)
            if (bold) setTypeface(null, Typeface.BOLD)
            setLineSpacing(0f, 1.2f)
        }
        parent.addView(tv, LinearLayout.LayoutParams(MATCH, WRAP).apply { bottomMargin = dp(8) })
        return tv
    }

    fun qr(text: String, size: Int = dp(150)): Bitmap? = try {
        val m = QRCodeWriter().encode(text, BarcodeFormat.QR_CODE, size, size, mapOf(EncodeHintType.MARGIN to 1))
        val px = IntArray(size * size)
        for (y in 0 until size) for (x in 0 until size) px[y * size + x] = if (m.get(x, y)) Color.BLACK else Color.WHITE
        Bitmap.createBitmap(px, size, size, Bitmap.Config.RGB_565)
    } catch (_: Exception) { null }

    /** Abre un enlace en el navegador; si el TV Box no tiene uno, lo abre dentro de la app. */
    fun openLink(url: String) {
        if (url.isBlank()) return
        try {
            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
        } catch (_: ActivityNotFoundException) {
            if (url.startsWith("http")) startActivity(Intent(this, WebActivity::class.java).putExtra("url", url))
            else Dialogs.toast(this, "Escanea el código QR con tu celular.")
        }
    }
}
