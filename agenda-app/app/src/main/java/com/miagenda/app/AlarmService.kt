package com.miagenda.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.media.AudioAttributes
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator

/** Hace sonar la alarma hasta que se apague, se posponga o pase el tiempo elegido. */
class AlarmService : Service() {

    companion object {
        const val START = "com.miagenda.app.ALARMA_INICIAR"
        const val STOP = "com.miagenda.app.ALARMA_APAGAR"
        const val SNOOZE = "com.miagenda.app.ALARMA_POSPONER"
        const val DONE = "com.miagenda.app.ALARMA_TERMINADA"
        const val CH = "alarma_sonando"
        private const val NID = 4242

        fun ensureChannel(c: Context) {
            val nm = c.getSystemService(NotificationManager::class.java)
            if (nm.getNotificationChannel(CH) != null) return
            val ch = NotificationChannel(CH, "Alarma sonando", NotificationManager.IMPORTANCE_HIGH)
            ch.description = "Pantalla y controles de la alarma mientras suena"
            ch.setSound(null, null)
            ch.enableVibration(false)
            ch.lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            nm.createNotificationChannel(ch)
        }
    }

    private var snd: Sonido? = null
    private var vib: Vibrator? = null
    private val h = Handler(Looper.getMainLooper())
    private var id = ""
    private var title = ""
    private var text = ""

    override fun onBind(i: Intent?): IBinder? = null

    override fun onStartCommand(i: Intent?, flags: Int, startId: Int): Int {
        when (i?.action) {
            SNOOZE -> {
                val sid = id.ifEmpty { i.getStringExtra("id") ?: "" }
                val st = title.ifEmpty { i.getStringExtra("title") ?: "Recordatorio" }
                val sx = text.ifEmpty { i.getStringExtra("text") ?: "" }
                val at = System.currentTimeMillis() + Ajustes.snooze(this) * 60_000L
                if (sid.isNotEmpty()) {
                    Alarms.snooze(this, sid, st, sx, at)
                    Eventos.add(this, sid, "snooze", at)
                }
                finishAlarm()
            }
            STOP -> finishAlarm()
            else -> if (i != null) ring(i) else finishAlarm()
        }
        return START_NOT_STICKY
    }

    private fun extras(x: Intent) = x.putExtra("id", id).putExtra("title", title).putExtra("text", text)

    private fun ring(i: Intent) {
        id = i.getStringExtra("id") ?: "x"
        title = i.getStringExtra("title") ?: "Recordatorio"
        text = i.getStringExtra("text") ?: ""
        ensureChannel(this)
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val full = PendingIntent.getActivity(
            this, 7,
            extras(Intent(this, AlarmActivity::class.java))
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_USER_ACTION),
            flags
        )
        val stopPi = PendingIntent.getService(this, 8, extras(Intent(this, AlarmService::class.java).setAction(STOP)), flags)
        val snzPi = PendingIntent.getService(this, 9, extras(Intent(this, AlarmService::class.java).setAction(SNOOZE)), flags)

        val n = Notification.Builder(this, CH)
            .setSmallIcon(R.drawable.ic_notif)
            .setContentTitle(title)
            .setContentText(text.ifBlank { "Alarma" })
            .setCategory(Notification.CATEGORY_ALARM)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setColor(0xFF38E1FF.toInt())
            .setOngoing(true)
            .setFullScreenIntent(full, true)
            .setContentIntent(full)
            .addAction(Notification.Action.Builder(null, "Apagar", stopPi).build())
            .addAction(Notification.Action.Builder(null, "Posponer ${Ajustes.snooze(this)} min", snzPi).build())
            .build()

        if (Build.VERSION.SDK_INT >= 29) startForeground(NID, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
        else startForeground(NID, n)

        if (id != "prueba") Eventos.add(this, id, "fired", 0)

        snd?.stop()
        snd = Sonido(this).also { it.start(true, Ajustes.ramp(this)) }

        vib?.cancel()
        if (Ajustes.vibrate(this)) {
            vib = getSystemService(Vibrator::class.java)
            try {
                @Suppress("DEPRECATION")
                vib?.vibrate(
                    VibrationEffect.createWaveform(longArrayOf(0, 800, 600), 0),
                    AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM).build()
                )
            } catch (_: Exception) {
            }
        }

        h.removeCallbacksAndMessages(null)
        h.postDelayed({ finishAlarm() }, Ajustes.minutes(this) * 60_000L)
    }

    private fun finishAlarm() {
        h.removeCallbacksAndMessages(null)
        snd?.stop(); snd = null
        vib?.cancel(); vib = null
        sendBroadcast(Intent(DONE).setPackage(packageName))
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    override fun onDestroy() {
        h.removeCallbacksAndMessages(null)
        snd?.stop()
        vib?.cancel()
        super.onDestroy()
    }
}
