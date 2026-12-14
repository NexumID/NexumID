package cl.smartboxconnect.tienda

import android.content.Context
import android.graphics.Matrix
import android.graphics.SurfaceTexture
import android.media.MediaPlayer
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.util.AttributeSet
import android.view.Surface
import android.view.TextureView
import android.view.ViewOutlineProvider
import android.widget.FrameLayout
import android.widget.ImageView
import java.io.File
import java.security.MessageDigest

/**
 * Portada de la tienda: video en bucle, sin sonido, con esquinas redondeadas.
 * Usa el video incluido en la app y, si el catálogo trae otro, lo descarga una vez y lo usa.
 */
class Portada @JvmOverloads constructor(ctx: Context, attrs: AttributeSet? = null) :
    FrameLayout(ctx, attrs), TextureView.SurfaceTextureListener {

    private val textura = TextureView(ctx)
    private val poster = ImageView(ctx)
    private var mp: MediaPlayer? = null
    private var superficie: Surface? = null
    private var fuente: Uri = Uri.parse("android.resource://${ctx.packageName}/${R.raw.portada}")
    private var activa = true

    var proporcion = 1280f / 560f
    var altoMax = 0

    /** Si está apagado se muestra solo la imagen fija. */
    var videoActivo = true
        set(v) {
            field = v
            if (!v) { liberar(); poster.alpha = 1f } else if (textura.isAvailable && activa) iniciar()
        }

    /** Dónde se recorta si sobra alto: 0 = solo abajo, 0.5 = parejo. Protege el logo de arriba. */
    var anclaY = 0.25f

    init {
        poster.scaleType = ImageView.ScaleType.MATRIX
        poster.setImageResource(R.drawable.portada)
        addView(textura, LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT))
        addView(poster, LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT))
        textura.surfaceTextureListener = this
        setBackgroundResource(R.drawable.redondeado)
        outlineProvider = ViewOutlineProvider.BACKGROUND
        clipToOutline = true
        foreground = context.resources.getDrawable(R.drawable.marco_portada, null)
    }

    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        val w = MeasureSpec.getSize(widthMeasureSpec)
        var h = (w / proporcion).toInt()
        if (altoMax in 1 until h) h = altoMax
        super.onMeasure(
            MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
            MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY)
        )
    }

    override fun onSizeChanged(w: Int, h: Int, oldw: Int, oldh: Int) {
        super.onSizeChanged(w, h, oldw, oldh)
        mp?.let { ajustar(it.videoWidth, it.videoHeight) }
        poster.drawable?.let { d ->
            val dw = d.intrinsicWidth.toFloat(); val dh = d.intrinsicHeight.toFloat()
            if (dw > 0 && dh > 0 && w > 0 && h > 0) {
                val e = maxOf(w / dw, h / dh)
                val m = Matrix()
                m.setScale(e, e)
                m.postTranslate((w - dw * e) / 2f, (h - dh * e) * anclaY)
                poster.imageMatrix = m
            }
        }
    }

    /** Cambia a un video descargado (desde el catálogo). */
    fun usarArchivo(f: File) {
        val nueva = Uri.fromFile(f)
        if (nueva == fuente) return
        fuente = nueva
        if (textura.isAvailable && activa) iniciar()
    }

    fun pausar() {
        activa = false
        liberar()
    }

    fun reanudar() {
        activa = true
        if (textura.isAvailable && mp == null) iniciar()
    }

    private fun iniciar() {
        liberar()
        if (!videoActivo) return
        val st = textura.surfaceTexture ?: return
        val s = Surface(st)
        superficie = s
        try {
            mp = MediaPlayer().apply {
                setDataSource(context, fuente)
                setSurface(s)
                isLooping = true
                setVolume(0f, 0f)
                setOnPreparedListener {
                    ajustar(it.videoWidth, it.videoHeight)
                    it.start()
                }
                setOnInfoListener { _, what, _ ->
                    if (what == MediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START) poster.animate().alpha(0f).setDuration(400).start()
                    false
                }
                setOnErrorListener { _, _, _ ->
                    poster.alpha = 1f
                    true
                }
                prepareAsync()
            }
        } catch (e: Exception) {
            poster.alpha = 1f
            liberar()
        }
    }

    /** Recorta el video para llenar el recuadro sin deformarlo. */
    private fun ajustar(vw: Int, vh: Int) {
        if (vw <= 0 || vh <= 0 || width == 0 || height == 0) return
        val escala = maxOf(width.toFloat() / vw, height.toFloat() / vh)
        val m = Matrix()
        m.setScale(vw * escala / width, vh * escala / height, width / 2f, height * anclaY)
        textura.setTransform(m)
    }

    private fun liberar() {
        mp?.let { try { it.release() } catch (_: Exception) {} }
        mp = null
        superficie?.release()
        superficie = null
    }

    override fun onSurfaceTextureAvailable(st: SurfaceTexture, w: Int, h: Int) {
        if (activa) iniciar()
    }

    override fun onSurfaceTextureSizeChanged(st: SurfaceTexture, w: Int, h: Int) {
        mp?.let { ajustar(it.videoWidth, it.videoHeight) }
    }

    override fun onSurfaceTextureDestroyed(st: SurfaceTexture): Boolean {
        liberar()
        return true
    }

    override fun onSurfaceTextureUpdated(st: SurfaceTexture) {}

    companion object {
        private val main = Handler(Looper.getMainLooper())

        /** Descarga el video del catálogo una sola vez y lo guarda en el equipo. */
        fun descargar(ctx: Context, url: String, listo: (File) -> Unit) {
            Thread {
                try {
                    val nombre = "portada_" + MessageDigest.getInstance("SHA-1").digest(url.toByteArray())
                        .joinToString("") { "%02x".format(it) }.take(16) + ".mp4"
                    val destino = File(ctx.filesDir, nombre)
                    if (!destino.exists()) {
                        val tmp = File(ctx.filesDir, "$nombre.part")
                        val c = Red.conectar(url, 30000)
                        try {
                            c.inputStream.use { i -> tmp.outputStream().use { o -> i.copyTo(o) } }
                        } finally {
                            c.disconnect()
                        }
                        if (tmp.length() < 1000 || !tmp.renameTo(destino)) {
                            tmp.delete(); return@Thread
                        }
                        ctx.filesDir.listFiles()?.filter { it.name.startsWith("portada_") && it.name != nombre }?.forEach { it.delete() }
                    }
                    main.post { listo(destino) }
                } catch (_: Exception) {
                }
            }.start()
        }
    }
}
