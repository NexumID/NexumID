package cl.nexumid.cloud

import android.app.Activity
import android.app.Application
import android.os.Bundle
import cl.nexumid.cloud.datos.Almacen
import cl.nexumid.cloud.datos.Base
import cl.nexumid.cloud.datos.Medios
import cl.nexumid.cloud.red.Conexion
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
    val conexion: Conexion by lazy {
        Conexion(this, almacen).also { x -> x.alCambiarRed = { listOf(http, immich.http).forEach { it.connectionPool.evictAll() } } }
    }
    private val http: OkHttpClient by lazy { OkHttpClient.Builder().socketFactory(conexion.fabrica).build() }
    val immich: Immich by lazy { Immich(http) { almacen.sesion.value } }
    val nube: Nextcloud by lazy { Nextcloud(http) { almacen.nube.value } }

    /** Aumenta cuando una subida termina, para refrescar la carpeta visible. */
    val cambiosNube = MutableStateFlow(0)

    override fun onCreate() {
        super.onCreate()
        registerActivityLifecycleCallbacks(object : ActivityLifecycleCallbacks {
            private var n = 0
            override fun onActivityStarted(a: Activity) { if (++n == 1) conexion.enPantalla(true) }
            override fun onActivityStopped(a: Activity) { if (--n == 0) conexion.enPantalla(false) }
            override fun onActivityCreated(a: Activity, b: Bundle?) = Unit
            override fun onActivityResumed(a: Activity) = Unit
            override fun onActivityPaused(a: Activity) = Unit
            override fun onActivitySaveInstanceState(a: Activity, b: Bundle) = Unit
            override fun onActivityDestroyed(a: Activity) = Unit
        })
    }

    override fun newImageLoader() = ImageLoader.Builder(this)
        .okHttpClient { immich.http.newBuilder().addNetworkInterceptor(nube.credenciales).build() }
        .diskCache { DiskCache.Builder().directory(cacheDir.resolve("fotos")).maxSizeBytes(300L * 1024 * 1024).build() }
        .respectCacheHeaders(false)
        .crossfade(true)
        .build()
}
