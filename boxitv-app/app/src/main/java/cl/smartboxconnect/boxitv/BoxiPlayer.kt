package cl.smartboxconnect.boxitv

import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import androidx.annotation.OptIn
import androidx.media3.common.C
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.DefaultDataSource
import androidx.media3.datasource.okhttp.OkHttpDataSource
import androidx.media3.exoplayer.DefaultLoadControl
import androidx.media3.exoplayer.DefaultRenderersFactory
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.hls.HlsMediaSource
import androidx.media3.exoplayer.source.MediaSource
import androidx.media3.exoplayer.source.ProgressiveMediaSource
import androidx.media3.extractor.DefaultExtractorsFactory
import androidx.media3.extractor.ts.DefaultTsPayloadReaderFactory

/**
 * Reproductor de Boxi TV sobre ExoPlayer.
 * Prueba HLS y TS automáticamente y reconecta solo si se corta la señal.
 */
@OptIn(UnstableApi::class)
class BoxiPlayer(private val ctx: Context, private val listener: Listener) {

    interface Listener {
        fun onLoading(loading: Boolean)
        fun onPlaying()
        fun onFailed(message: String)
    }

    val exo: ExoPlayer
    private val main = Handler(Looper.getMainLooper())
    private var current: Channel? = null
    private var kinds: List<String> = emptyList()
    private var kindIdx = 0
    private var reconnects = 0

    init {
        val renderers = DefaultRenderersFactory(ctx)
            .setEnableDecoderFallback(true)
            .setExtensionRendererMode(DefaultRenderersFactory.EXTENSION_RENDERER_MODE_ON)
        // Búfer moderado: arranca rápido y no se come la RAM de TV Box económicos
        val load = DefaultLoadControl.Builder()
            .setBufferDurationsMs(12_000, 40_000, 1_500, 3_000)
            .setPrioritizeTimeOverSizeThresholds(true)
            .build()
        exo = ExoPlayer.Builder(ctx, renderers).setLoadControl(load).build()
        if (Prefs.mode == "celular") {
            val tracks = exo.trackSelectionParameters.buildUpon()
            if (Prefs.audioLang.isNotEmpty()) tracks.setPreferredAudioLanguage(Prefs.audioLang)
            if (Prefs.textLang == "off") tracks.setTrackTypeDisabled(C.TRACK_TYPE_TEXT, true)
            else if (Prefs.textLang.isNotEmpty()) tracks.setPreferredTextLanguage(Prefs.textLang)
            exo.trackSelectionParameters = tracks.build()
        }
        exo.playWhenReady = true
        exo.addListener(object : Player.Listener {
            override fun onPlaybackStateChanged(state: Int) {
                when (state) {
                    Player.STATE_BUFFERING -> listener.onLoading(true)
                    Player.STATE_READY -> { reconnects = 0; listener.onLoading(false); listener.onPlaying() }
                    Player.STATE_ENDED -> {
                        // En vivo (sin duración) un "fin" es un corte: se reconecta
                        if (exo.duration == C.TIME_UNSET || exo.isCurrentMediaItemLive) retrySame() else listener.onLoading(false)
                    }
                    Player.STATE_IDLE -> { }
                }
            }

            override fun onPlayerError(error: PlaybackException) {
                if (error.errorCode == PlaybackException.ERROR_CODE_BEHIND_LIVE_WINDOW) {
                    exo.seekToDefaultPosition(); exo.prepare(); return
                }
                val formatProblem = error.errorCode == PlaybackException.ERROR_CODE_PARSING_CONTAINER_UNSUPPORTED ||
                    error.errorCode == PlaybackException.ERROR_CODE_PARSING_CONTAINER_MALFORMED ||
                    error.errorCode == PlaybackException.ERROR_CODE_PARSING_MANIFEST_MALFORMED ||
                    error.errorCode == PlaybackException.ERROR_CODE_IO_BAD_HTTP_STATUS ||
                    error.errorCode == PlaybackException.ERROR_CODE_IO_UNSPECIFIED
                if (kindIdx < kinds.size - 1 && (formatProblem || reconnects == 0)) {
                    kindIdx++
                    start()
                } else if (reconnects < 3) {
                    retrySame()
                } else {
                    listener.onLoading(false)
                    listener.onFailed(
                        when (error.errorCode) {
                            PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_FAILED,
                            PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_TIMEOUT -> "Sin conexión con el canal.\nRevisa tu internet."
                            PlaybackException.ERROR_CODE_IO_BAD_HTTP_STATUS -> "El canal no está disponible ahora."
                            PlaybackException.ERROR_CODE_DECODER_INIT_FAILED,
                            PlaybackException.ERROR_CODE_DECODING_FORMAT_UNSUPPORTED -> "Este equipo no puede reproducir el formato del canal."
                            else -> "No se pudo reproducir el canal."
                        }
                    )
                }
            }
        })
    }

    private fun retrySame() {
        reconnects++
        listener.onLoading(true)
        main.postDelayed({ if (current != null) start() }, 1500L * reconnects)
    }

    fun play(ch: Channel) {
        main.removeCallbacksAndMessages(null)
        current = ch
        reconnects = 0
        kindIdx = 0
        val u = Repo.playableUrl(ch.url.substringBefore('|')).lowercase()
        kinds = when {
            u.contains(".m3u8") || u.contains("m3u8") -> listOf("hls", "prog")
            u.contains(".ts") || u.contains(".mp4") || u.contains(".mkv") || u.contains(".avi") || u.contains(".mp3") || u.contains(".aac") -> listOf("prog", "hls")
            else -> listOf("hls", "prog")
        }
        start()
    }

    private fun start() {
        val ch = current ?: return
        listener.onLoading(true)
        exo.setMediaSource(source(ch, kinds[kindIdx]))
        exo.prepare()
        exo.play()
    }

    private fun source(ch: Channel, kind: String): MediaSource {
        var url = Repo.playableUrl(ch.url)
        val headers = HashMap<String, String>()
        var ua = ch.userAgent ?: Net.UA
        // Formato Kodi: url|User-Agent=xxx&Referer=yyy
        if (url.contains('|')) {
            val extra = url.substringAfter('|')
            url = url.substringBefore('|')
            extra.split('&').forEach { kv ->
                val k = kv.substringBefore('=').trim()
                val v = Uri.decode(kv.substringAfter('=', "")).trim()
                if (k.equals("user-agent", true)) ua = v else if (k.isNotEmpty() && v.isNotEmpty()) headers[k] = v
            }
        }
        ch.referrer?.let { headers["Referer"] = it }
        ch.origin?.let { headers["Origin"] = it }
        val http = OkHttpDataSource.Factory(Net.client).setUserAgent(ua).setDefaultRequestProperties(headers)
        val dsf = DefaultDataSource.Factory(ctx, http)
        val item = MediaItem.fromUri(url)
        return if (kind == "hls") {
            HlsMediaSource.Factory(dsf).setAllowChunklessPreparation(true).createMediaSource(item)
        } else {
            val ext = DefaultExtractorsFactory()
                .setTsExtractorFlags(DefaultTsPayloadReaderFactory.FLAG_ALLOW_NON_IDR_KEYFRAMES or DefaultTsPayloadReaderFactory.FLAG_DETECT_ACCESS_UNITS)
                .setConstantBitrateSeekingEnabled(true)
            ProgressiveMediaSource.Factory(dsf, ext).createMediaSource(item)
        }
    }

    fun stop() {
        main.removeCallbacksAndMessages(null)
        current = null
        exo.stop()
    }

    fun release() {
        main.removeCallbacksAndMessages(null)
        current = null
        exo.release()
    }
}
