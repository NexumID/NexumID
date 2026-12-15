package com.miagenda.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONArray

/** Guarda la lista de avisos que manda la página y los programa en el sistema. */
object Alarms {
    private const val PREF = "alarmas"
    private const val KEY = "lista"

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

    private fun parse(s: String?): JSONArray = try { JSONArray(s ?: "[]") } catch (e: Exception) { JSONArray() }

    private fun intent(ctx: Context, id: String, title: String, text: String): PendingIntent {
        val i = Intent(ctx, ReminderReceiver::class.java)
            .setAction("com.miagenda.app.AVISO.$id")
            .putExtra("id", id)
            .putExtra("title", title)
            .putExtra("text", text)
        return PendingIntent.getBroadcast(
            ctx, id.hashCode(), i,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    private fun cancel(ctx: Context, list: JSONArray) {
        val am = ctx.getSystemService(AlarmManager::class.java)
        for (k in 0 until list.length()) {
            val o = list.optJSONObject(k) ?: continue
            am.cancel(intent(ctx, o.optString("id"), o.optString("title"), o.optString("text")))
        }
    }

    private fun schedule(ctx: Context, list: JSONArray) {
        val am = ctx.getSystemService(AlarmManager::class.java)
        val now = System.currentTimeMillis()
        for (k in 0 until list.length()) {
            val o = list.optJSONObject(k) ?: continue
            val at = o.optLong("at")
            if (at <= now) continue
            val pi = intent(ctx, o.optString("id"), o.optString("title"), o.optString("text"))
            try {
                if (Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms()) {
                    am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
                } else {
                    am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
                }
            } catch (e: SecurityException) {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
            }
        }
    }
}
