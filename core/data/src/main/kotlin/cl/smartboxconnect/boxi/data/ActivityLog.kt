package cl.smartboxconnect.boxi.data

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.util.concurrent.CopyOnWriteArrayList

/** «Lo último que hizo Boxi»: las últimas 40 acciones, la más reciente primero. */
class ActivityLog(context: Context) {

    data class Entry(val time: Long, val contact: String, val message: String, val result: String)

    private val prefs = context.applicationContext.getSharedPreferences("boxi_log", Context.MODE_PRIVATE)
    private val listeners = CopyOnWriteArrayList<() -> Unit>()

    @Synchronized
    fun add(contact: String, message: String, result: String) {
        val old = runCatching { JSONArray(prefs.getString(KEY, "[]")) }.getOrElse { JSONArray() }
        val out = JSONArray()
        out.put(JSONObject().put("t", System.currentTimeMillis()).put("c", contact).put("m", message).put("r", result))
        for (i in 0 until minOf(old.length(), MAX - 1)) out.put(old.get(i))
        prefs.edit().putString(KEY, out.toString()).apply()
        listeners.forEach { it() }
    }

    fun all(): List<Entry> {
        val arr = runCatching { JSONArray(prefs.getString(KEY, "[]")) }.getOrElse { JSONArray() }
        return (0 until arr.length()).map { i ->
            val o = arr.getJSONObject(i)
            Entry(o.optLong("t"), o.optString("c"), o.optString("m"), o.optString("r"))
        }
    }

    fun clear() {
        prefs.edit().putString(KEY, "[]").apply()
        listeners.forEach { it() }
    }

    fun addListener(l: () -> Unit) { listeners.add(l) }
    fun removeListener(l: () -> Unit) { listeners.remove(l) }

    private companion object {
        const val KEY = "log"
        const val MAX = 40
    }
}
