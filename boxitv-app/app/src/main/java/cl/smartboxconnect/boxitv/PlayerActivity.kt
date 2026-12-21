package cl.smartboxconnect.boxitv

import android.graphics.Color
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.KeyEvent
import android.view.View
import android.widget.ImageView
import android.widget.TextView
import androidx.annotation.OptIn
import androidx.appcompat.app.AppCompatActivity
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.ui.PlayerView
import coil.load
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Pantalla completa. ▲▼ o CH+/CH- cambian de canal, OK muestra la información o los controles. */
@OptIn(UnstableApi::class)
class PlayerActivity : AppCompatActivity(), BoxiPlayer.Listener {

    private lateinit var view: PlayerView
    private lateinit var msg: TextView
    private lateinit var osd: View
    private lateinit var player: BoxiPlayer
    private val ui = Handler(Looper.getMainLooper())
    private val temporary by lazy { intent.getBooleanExtra("transientVideo",false) }
    private val failed = mutableSetOf<Int>()
    private var resumeAt = 0L
    private var queue: List<Channel> = emptyList()
    private var index = 0
    private val hhmm = SimpleDateFormat("HH:mm", Locale.getDefault())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Look.fullscreen(this)
        setContentView(R.layout.activity_player)
        view = findViewById(R.id.player)
        msg = findViewById(R.id.msg)
        osd = findViewById(R.id.osd)
        osd.background = Look.card(this, 18f, 200, Color.argb(200, 2, 8, 18))
        view.controllerAutoShow = false
        view.controllerShowTimeoutMs = 4000

        queue = Repo.queue.ifEmpty { Repo.channels }
        val url = intent.getStringExtra("url")
        index = queue.indexOfFirst { it.url == url }.coerceAtLeast(0)
        if (queue.isEmpty() || (temporary && queue[index].url!=url)) { finish(); return }

        player = BoxiPlayer(this, this)
        view.player = player.exo
        view.setOnClickListener { if (isVod()) view.showController() else showOsd() }
        playIndex()
    }

    private fun current() = queue[index]

    private fun isVod(): Boolean {
        val d = player.exo.duration
        return d != C.TIME_UNSET && d > 0 && !player.exo.isCurrentMediaItemLive
    }

    private fun playIndex() {
        val ch = current()
        if (Prefs.mode != "celular" || Repo.config.secciones.any { it.id == ch.section && !it.adulto }) {
            if (!temporary) Prefs.lastChannelUrl = ch.url
        }
        msg.visibility = View.GONE
        player.play(ch)
        if (temporary && resumeAt>0L) player.exo.seekTo(resumeAt)
        showOsd()
    }

    private fun showOsd() {
        val ch = current()
        findViewById<TextView>(R.id.osdNum).apply { text = ch.number.toString(); setTextColor(Look.accent) }
        findViewById<TextView>(R.id.osdName).text = ch.name
        val (now, next) = Epg.nowNext(ch)
        findViewById<TextView>(R.id.osdProg).text = when {
            now != null && next != null -> "Ahora: ${now.title}\n${hhmm.format(Date(next.start))}  ${next.title}"
            now != null -> "Ahora: ${now.title}"
            else -> ch.group
        }
        val logo = findViewById<ImageView>(R.id.osdLogo)
        logo.showChannelIcon(ch)
        osd.visibility = View.VISIBLE
        ui.removeCallbacks(hideOsd)
        ui.postDelayed(hideOsd, 4500)
    }

    private val hideOsd = Runnable { osd.visibility = View.GONE }

    private fun move(delta: Int) {
        if (queue.size < 2) return
        if (temporary) {
            failed.clear()
            resumeAt = player.exo.currentPosition
        }
        index = (index + delta + queue.size) % queue.size
        playIndex()
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (event.action != KeyEvent.ACTION_DOWN) return super.dispatchKeyEvent(event)
        if (view.isControllerFullyVisible && event.keyCode != KeyEvent.KEYCODE_BACK) return super.dispatchKeyEvent(event)
        when (event.keyCode) {
            KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_CHANNEL_UP -> { move(-1); return true }
            KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_CHANNEL_DOWN -> { move(1); return true }
            KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER, KeyEvent.KEYCODE_NUMPAD_ENTER -> {
                if (isVod()) view.showController() else showOsd(); return true
            }
            KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE -> {
                if (isVod()) { view.showController(); return super.dispatchKeyEvent(event) }
                showOsd(); return true
            }
            KeyEvent.KEYCODE_MENU -> {
                if (temporary) {
                    if (queue.size>1) Dialogs.choose(this,"Servidor",queue.map { it.group },index) { move(it-index) }
                    else Dialogs.toast(this,current().group)
                    return true
                }
                val on = Prefs.toggleFav(current().url)
                Dialogs.toast(this, if (on) "♥ Agregado a favoritos" else "Quitado de favoritos"); return true
            }
            KeyEvent.KEYCODE_BACK -> {
                if (view.isControllerFullyVisible) { view.hideController(); return true }
            }
        }
        return super.dispatchKeyEvent(event)
    }

    override fun onLoading(loading: Boolean) { }
    override fun onPlaying() {
        msg.visibility = View.GONE
        if (!temporary) Prefs.remember(current())
    }
    override fun onFailed(message: String) {
        if (temporary) {
            failed.add(index)
            val next = queue.indices.firstOrNull { it !in failed }
            if (next!=null) {
                resumeAt = maxOf(resumeAt,player.exo.currentPosition)
                index = next
                Dialogs.toast(this,"Probando "+current().group)
                playIndex()
                return
            }
            msg.text = "No se pudo reproducir el video. Vuelve a elegir el título para renovar los enlaces."
            msg.visibility = View.VISIBLE
            return
        }
        msg.text = message + if (Look.isTv(this)) "\n\n▲ ▼ para cambiar de canal" else ""
        msg.visibility = View.VISIBLE
    }

    override fun onStart() {
        super.onStart()
        Look.fullscreen(this)
        if (::player.isInitialized && player.exo.playbackState == androidx.media3.common.Player.STATE_IDLE) playIndex()
    }

    override fun onStop() {
        super.onStop()
        if (::player.isInitialized) player.stop()
    }

    override fun onDestroy() {
        super.onDestroy()
        ui.removeCallbacksAndMessages(null)
        if (::player.isInitialized) player.release()
        if (temporary && isFinishing && Repo.queue === queue) Repo.queue = emptyList()
    }
}
