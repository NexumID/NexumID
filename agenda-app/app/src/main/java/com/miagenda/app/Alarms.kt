package com.miagenda.app

import android.Manifest
import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioAttributes
import android.media.AudioManager
import android.media.RingtoneManager
import android.os.Build
import android.os.PowerManager
import org.json.JSONArray
import org.json.JSONObject

/** Guarda la lista de avisos que manda la página y los programa en el sistema. */
object Alarms {
    private const val PREF = "alarmas"
    private const val KEY = "lista"
    const val CANAL = "avisos_agenda"

    @Synchronized
    fun setAll(ctx: Context, json: String) {
        val p = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE)
        cancel(ctx, parse(p.getString(KEY, "[]")))
        p.edit().putString(KEY, json).apply()
        schedule(ctx, parse(json))
    }

    fun reschedule(ctx: Context) {
        val p = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE)
        schedule(ctx, parse(p.getString(KEY, "[]")))
    }

    /** Programa un aviso de prueba que pasa por el mismo camino que los reales. */
    fun test(ctx: Context) {
        val at = System.currentTimeMillis() + 10_000
        set(ctx, at, intent(ctx, "prueba", "Alarma de prueba", "Si suena, los recordatorios funcionan", true))
    }

    /** Vuelve a programar una alarma pospuesta desde la pantalla de alarma. */
    fun snooze(ctx: Context, id: String, title: String, text: String, at: Long) {
        set(ctx, at, intent(ctx, id, title, text, true))
    }

    fun status(ctx: Context): JSONObject {
        val nm = ctx.getSystemService(NotificationManager::class.java)
        val am = ctx.getSystemService(AlarmManager::class.java)
        val pm = ctx.getSystemService(PowerManager::class.java)
        val perm = Build.VERSION.SDK_INT < 33 ||
            ctx.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED
        val ch = nm.getNotificationChannel(CANAL)
        val now = System.currentTimeMillis()
        val list = parse(ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE).getString(KEY, "[]"))
        var count = 0
        var next = 0L
        for (k in 0 until list.length()) {
            val at = list.optJSONObject(k)?.optLong("at") ?: continue
            if (at > now) { count++; if (next == 0L || at < next) next = at }
        }
        return JSONObject()
            .put("notif", perm && nm.areNotificationsEnabled())
            .put("channel", ch == null || ch.importance != NotificationManager.IMPORTANCE_NONE)
            .put("exact", Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms())
            .put("battery", pm.isIgnoringBatteryOptimizations(ctx.packageName))
            .put("count", count)
            .put("next", next)
            .put("fullscreen", Build.VERSION.SDK_INT < 34 || nm.canUseFullScreenIntent())
            .put("alarmVol", ctx.getSystemService(AudioManager::class.java).getStreamVolume(AudioManager.STREAM_ALARM))
            .put("maker", Build.MANUFACTURER ?: "")
            .put("sdk", Build.VERSION.SDK_INT)
    }

    fun ensureChannel(ctx: Context) {
        val nm = ctx.getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(CANAL) != null) return
        val ch = NotificationChannel(CANAL, "Recordatorios", NotificationManager.IMPORTANCE_HIGH)
        ch.description = "Avisos de citas, tareas y recordatorios"
        ch.enableVibration(true)
        ch.vibrationPattern = longArrayOf(0, 400, 200, 400)
        ch.enableLights(true)
        ch.setSound(
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION),
            AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_NOTIFICATION_EVENT)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build()
        )
        nm.createNotificationChannel(ch)
    }

    private fun parse(s: String?): JSONArray = try { JSONArray(s ?: "[]") } catch (e: Exception) { JSONArray() }

    private fun intent(ctx: Context, id: String, title: String, text: String, alarm: Boolean): PendingIntent {
        val i = Intent(ctx, ReminderReceiver::class.java)
            .setAction("com.miagenda.app.AVISO.$id")
            .putExtra("id", id)
            .putExtra("title", title)
            .putExtra("text", text)
            .putExtra("alarm", alarm)
        return PendingIntent.getBroadcast(
            ctx, id.hashCode(), i,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    private fun cancel(ctx: Context, list: JSONArray) {
        val am = ctx.getSystemService(AlarmManager::class.java)
        for (k in 0 until list.length()) {
            val o = list.optJSONObject(k) ?: continue
            am.cancel(intent(ctx, o.optString("id"), o.optString("title"), o.optString("text"), true))
        }
    }

    private fun schedule(ctx: Context, list: JSONArray) {
        val now = System.currentTimeMillis()
        for (k in 0 until list.length()) {
            val o = list.optJSONObject(k) ?: continue
            val at = o.optLong("at")
            if (at <= now) continue
            set(ctx, at, intent(ctx, o.optString("id"), o.optString("title"), o.optString("text"), o.optBoolean("alarm", true)))
        }
    }

    /**
     * setAlarmClock es el tipo de alarma que usan las apps de reloj: el sistema no la
     * retrasa por ahorro de energía y la mayoría de marcas la respeta.
     */
    private fun set(ctx: Context, at: Long, pi: PendingIntent) {
        val am = ctx.getSystemService(AlarmManager::class.java)
        val show = PendingIntent.getActivity(
            ctx, 1, Intent(ctx, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        try {
            if (Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms()) {
                am.setAlarmClock(AlarmManager.AlarmClockInfo(at, show), pi)
                return
            }
        } catch (_: SecurityException) {
        }
        am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
    }
}
