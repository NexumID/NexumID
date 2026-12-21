package com.miagenda.app

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.media.AudioAttributes
import android.media.RingtoneManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build

class ReminderReceiver : BroadcastReceiver() {

    override fun onReceive(ctx: Context, intent: Intent) {
        val id = intent.getStringExtra("id") ?: return
        val title = intent.getStringExtra("title") ?: "Recordatorio"
        val text = intent.getStringExtra("text").orEmpty().ifBlank { "Tienes un recordatorio" }

        // La alarma suena aunque falte el permiso de notificaciones (el sonido no lo necesita).
        if (intent.getBooleanExtra("alarm", false)) {
            try {
                ctx.startForegroundService(
                    Intent(ctx, AlarmService::class.java).setAction(AlarmService.START)
                        .putExtra("id", id).putExtra("title", title).putExtra("text", text)
                )
                return
            } catch (_: Exception) {
                // Si el sistema no deja iniciar el servicio, se avisa con una notificación que repite el sonido.
                insistent(ctx, id, title, text)
                return
            }
        }

        if (Build.VERSION.SDK_INT >= 33 &&
            ctx.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) return

        Alarms.ensureChannel(ctx)
        val nm = ctx.getSystemService(NotificationManager::class.java)

        val open = PendingIntent.getActivity(
            ctx, 0,
            Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val n = Notification.Builder(ctx, Alarms.CANAL)
            .setSmallIcon(R.drawable.ic_notif)
            .setContentTitle(title)
            .setContentText(text)
            .setStyle(Notification.BigTextStyle().bigText(text))
            .setCategory(Notification.CATEGORY_REMINDER)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setColor(0xFF38E1FF.toInt())
            .setContentIntent(open)
            .setAutoCancel(true)
            .setShowWhen(true)
            .build()

        try {
            nm.notify(id.hashCode(), n)
        } catch (_: SecurityException) {
        }
    }

    private fun insistent(ctx: Context, id: String, title: String, text: String) {
        val nm = ctx.getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(RESPALDO) == null) {
            val ch = NotificationChannel(RESPALDO, "Alarma (respaldo)", NotificationManager.IMPORTANCE_HIGH)
            ch.setSound(
                Ajustes.soundUri(ctx) ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM),
                AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build()
            )
            ch.enableVibration(true)
            ch.vibrationPattern = longArrayOf(0, 800, 600, 800)
            nm.createNotificationChannel(ch)
        }
        val open = PendingIntent.getActivity(
            ctx, 0,
            Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val n = Notification.Builder(ctx, RESPALDO)
            .setSmallIcon(R.drawable.ic_notif)
            .setContentTitle(title)
            .setContentText(text.ifBlank { "Alarma" })
            .setCategory(Notification.CATEGORY_ALARM)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setContentIntent(open)
            .setAutoCancel(true)
            .build()
        n.flags = n.flags or Notification.FLAG_INSISTENT
        try {
            nm.notify(id.hashCode(), n)
        } catch (_: SecurityException) {
        }
        if (id != "prueba") Eventos.add(ctx, id, "fired", 0)
    }

    companion object {
        private const val RESPALDO = "alarma_respaldo"
    }
}
