package com.miagenda.app

import android.content.Context
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.os.Handler
import android.os.Looper
import android.os.PowerManager

/** Reproduce el tono de alarma por el canal de alarmas, en bucle y subiendo de a poco si se pide. */
class Sonido(private val ctx: Context) {
    private var mp: MediaPlayer? = null
    private val h = Handler(Looper.getMainLooper())
    private var max = 1f
    private var cur = 1f

    fun start(loop: Boolean, ramp: Boolean) {
        stop()
        max = (Ajustes.volume(ctx) / 100f).coerceIn(0.05f, 1f)
        cur = if (ramp) max * 0.15f else max
        val attrs = AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()
        val tries = listOf(
            Ajustes.soundUri(ctx),
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM),
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE),
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
        )
        for (u in tries) {
            if (u == null) continue
            try {
                val m = MediaPlayer()
                m.setAudioAttributes(attrs)
                m.setDataSource(ctx, u)
                m.isLooping = loop
                m.setWakeMode(ctx, PowerManager.PARTIAL_WAKE_LOCK)
                m.prepare()
                m.setVolume(cur, cur)
                m.start()
                mp = m
                break
            } catch (_: Exception) {
            }
        }
        if (ramp && mp != null) {
            h.postDelayed(object : Runnable {
                override fun run() {
                    val m = mp ?: return
                    cur = minOf(max, cur + max * 0.06f)
                    try { m.setVolume(cur, cur) } catch (_: Exception) {}
                    if (cur < max) h.postDelayed(this, 1000)
                }
            }, 1000)
        }
    }

    fun stop() {
        h.removeCallbacksAndMessages(null)
        mp?.let {
            try { it.stop() } catch (_: Exception) {}
            it.release()
        }
        mp = null
    }
}

/** Prueba corta del tono desde los ajustes. */
object Prueba {
    private var s: Sonido? = null
    private val h = Handler(Looper.getMainLooper())

    fun play(ctx: Context) {
        h.post {
            stop()
            s = Sonido(ctx.applicationContext).also { it.start(true, false) }
            h.postDelayed({ stop() }, 6000)
        }
    }

    fun stop() {
        h.removeCallbacksAndMessages(null)
        s?.stop()
        s = null
    }
}
