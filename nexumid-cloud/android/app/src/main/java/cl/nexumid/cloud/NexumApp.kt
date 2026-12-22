package cl.nexumid.cloud

import android.app.Application
import cl.nexumid.cloud.datos.Almacen
import cl.nexumid.cloud.datos.Base
import cl.nexumid.cloud.datos.Medios
import cl.nexumid.cloud.red.Immich
import cl.nexumid.cloud.red.Nextcloud
import coil.ImageLoader
import coil.ImageLoaderFactory
import coil.disk.DiskCache
import kotlinx.coroutines.flow.MutableStateFlow
import okhttp3.OkHttpClient

class NexumApp : Application(), ImageLoaderFactory {
    val almacen by lazy { Almacen(this) }
    val medios by lazy { Medios(this) }
    val base by lazy { Base.crear(this) }
    val immich by lazy { Immich(OkHttpClient()) { almacen.sesion.value } }
    val nube by lazy { Nextcloud(OkHttpClient()) { almacen.nube.value } }

    /** Aumenta cuando una subida termina, para refrescar la carpeta visible. */
    val cambiosNube = MutableStateFlow(0)

    override fun newImageLoader() = ImageLoader.Builder(this)
        .okHttpClient { immich.http.newBuilder().addNetworkInterceptor(nube.credenciales).build() }
        .diskCache { DiskCache.Builder().directory(cacheDir.resolve("fotos")).maxSizeBytes(300L * 1024 * 1024).build() }
        .respectCacheHeaders(false)
        .crossfade(true)
        .build()
}
