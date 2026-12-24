package cl.smartboxconnect.tienda

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Handler
import android.os.Looper
import android.util.LruCache
import android.widget.ImageView
import java.util.concurrent.Executors

/** Carga simple de íconos desde URL con caché en memoria. */
object Imagenes {
    private val cache = object : LruCache<String, Bitmap>((Runtime.getRuntime().maxMemory() / 8).toInt()) {
        override fun sizeOf(key: String, value: Bitmap) = value.byteCount
    }
    private val hilos = Executors.newFixedThreadPool(3)
    private val main = Handler(Looper.getMainLooper())

    fun cargar(iv: ImageView, url: String, maxAncho: Int = 256) {
        iv.tag = url
        if (url.isBlank()) {
            iv.setImageResource(R.drawable.ic_app_default); return
        }
        val enCache = cache.get(url)
        if (enCache != null) {
            iv.setImageBitmap(enCache); return
        }
        iv.setImageResource(R.drawable.ic_app_default)
        hilos.execute {
            try {
                val c = Red.conectar(url, 15000)
                val opciones = BitmapFactory.Options().apply { inPreferredConfig = Bitmap.Config.ARGB_8888 }
                val bmp = try { c.inputStream.use { BitmapFactory.decodeStream(it, null, opciones) } } finally { c.disconnect() }
                if (bmp != null) {
                    val chico = if (bmp.width > maxAncho) Bitmap.createScaledBitmap(bmp, maxAncho, maxAncho * bmp.height / bmp.width, true) else bmp
                    cache.put(url, chico)
                    main.post { if (iv.tag == url) iv.setImageBitmap(chico) }
                }
            } catch (_: Exception) {
            }
        }
    }
}
