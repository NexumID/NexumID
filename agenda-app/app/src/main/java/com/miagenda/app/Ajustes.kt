package com.miagenda.app

import android.content.Context
import android.media.RingtoneManager
import android.net.Uri
import org.json.JSONArray
import org.json.JSONObject

/** Ajustes del sonido de alarma, guardados en el teléfono. */
object Ajustes {
    private fun p(c: Context) = c.getSharedPreferences("ajustes", Context.MODE_PRIVATE)

    fun uri(c: Context) = p(c).getString("uri", "") ?: ""
    fun name(c: Context) = p(c).getString("name", "") ?: ""
    fun volume(c: Context) = p(c).getInt("volume", 100)
    fun ramp(c: Context) = p(c).getBoolean("ramp", true)
    fun vibrate(c: Context) = p(c).getBoolean("vibrate", true)
    fun minutes(c: Context) = p(c).getInt("minutes", 3)
    fun snooze(c: Context) = p(c).getInt("snooze", 10)

    fun set(c: Context, key: String, value: String) {
        val e = p(c).edit()
        when (key) {
            "volume", "minutes", "snooze" -> e.putInt(key, value.toIntOrNull() ?: return)
            "ramp", "vibrate" -> e.putBoolean(key, value == "true")
            "uri" -> {
                e.putString("uri", value)
                if (value.isEmpty()) e.putString("name", "")
            }
            "name" -> e.putString("name", value)
            else -> return
        }
        e.apply()
    }

    fun json(c: Context): JSONObject = JSONObject()
        .put("uri", uri(c))
        .put("name", name(c))
        .put("volume", volume(c))
        .put("ramp", ramp(c))
        .put("vibrate", vibrate(c))
        .put("minutes", minutes(c))
        .put("snooze", snooze(c))

    /** El tono elegido, o la alarma del teléfono si no se eligió ninguno. */
    fun soundUri(c: Context): Uri? {
        val u = uri(c)
        if (u.isNotEmpty()) return Uri.parse(u)
        return RingtoneManager.getActualDefaultRingtoneUri(c, RingtoneManager.TYPE_ALARM)
            ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
    }
}

/** Lo que pasó con las alarmas mientras la página no estaba abierta (sonó, se pospuso). */
object Eventos {
    private fun p(c: Context) = c.getSharedPreferences("eventos", Context.MODE_PRIVATE)

    @Synchronized
    fun add(c: Context, id: String, a: String, at: Long) {
        val arr = try { JSONArray(p(c).getString("l", "[]")) } catch (e: Exception) { JSONArray() }
        arr.put(JSONObject().put("id", id).put("a", a).put("at", at))
        p(c).edit().putString("l", arr.toString()).commit()
    }

    @Synchronized
    fun take(c: Context): String {
        val s = p(c).getString("l", "[]") ?: "[]"
        p(c).edit().putString("l", "[]").commit()
        return s
    }
}
