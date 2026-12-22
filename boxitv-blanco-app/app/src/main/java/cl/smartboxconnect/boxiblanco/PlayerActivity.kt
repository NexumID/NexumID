package cl.smartboxconnect.boxiblanco

import android.app.Activity
import android.os.Bundle
import android.view.KeyEvent
import android.view.WindowManager
import android.widget.Toast
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.datasource.DefaultHttpDataSource
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory
import androidx.media3.ui.PlayerView

class PlayerActivity : Activity() {
    private var player: ExoPlayer? = null
    private lateinit var vista: PlayerView
    private var posicion = 0

    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        vista = PlayerView(this)
        setContentView(vista)
        posicion = intent.getIntExtra("posicion", 0)
    }

    override fun onStart() { super.onStart(); reproducir() }
    override fun onStop() { super.onStop(); soltar() }

    private fun soltar() { player?.release(); player = null }

    private fun reproducir() {
        soltar()
        val item = Datos.cola.getOrNull(posicion) ?: return finish()
        val http = DefaultHttpDataSource.Factory()
            .setUserAgent(item.userAgent ?: "BoxiTV")
            .setAllowCrossProtocolRedirects(true)
        val p = ExoPlayer.Builder(this)
            .setMediaSourceFactory(DefaultMediaSourceFactory(this).setDataSourceFactory(http))
            .build()
        p.addListener(object : Player.Listener {
            override fun onPlayerError(error: PlaybackException) {
                Toast.makeText(this@PlayerActivity, "No se pudo reproducir", Toast.LENGTH_SHORT).show()
            }
        })
        vista.player = p
        p.setMediaItem(MediaItem.fromUri(item.url))
        p.prepare()
        p.play()
        player = p
        Toast.makeText(this, item.nombre, Toast.LENGTH_SHORT).show()
    }

    // Canal siguiente y anterior con el control remoto
    override fun dispatchKeyEvent(e: KeyEvent): Boolean {
        val paso = when (e.keyCode) {
            KeyEvent.KEYCODE_CHANNEL_UP, KeyEvent.KEYCODE_DPAD_UP -> 1
            KeyEvent.KEYCODE_CHANNEL_DOWN, KeyEvent.KEYCODE_DPAD_DOWN -> -1
            else -> 0
        }
        if (paso == 0 || Datos.cola.isEmpty()) return super.dispatchKeyEvent(e)
        if (e.action == KeyEvent.ACTION_DOWN) {
            posicion = (posicion + paso + Datos.cola.size) % Datos.cola.size
            reproducir()
        }
        return true
    }
}
