package cl.smartboxconnect.boxitv

import android.content.Context
import android.content.SharedPreferences
import org.json.JSONArray
import org.json.JSONObject

/** Ajustes guardados en el equipo. Nada de esto se pierde al actualizar la app. */
object Prefs {
    private lateinit var sp: SharedPreferences

    fun init(c: Context) {
        sp = c.getSharedPreferences("boxi", Context.MODE_PRIVATE)
    }

    private fun str(k: String, d: String = "") = sp.getString(k, d) ?: d
    private fun put(k: String, v: String) = sp.edit().putString(k, v).apply()

    /** "" = todavía no se eligió (se pregunta al primer arranque) | tv | celular */
    var mode: String get() = str("mode"); set(v) = put("mode", v)
    var needsRecreate: Boolean get() = sp.getBoolean("recreate", false); set(v) = sp.edit().putBoolean("recreate", v).apply()

    /** "" = usar la paleta que manda el panel */
    var paletteId: String get() = str("palette"); set(v) = put("palette", v)

    /** panel | degradado | galeria | url | dispositivo */
    var bgMode: String get() = str("bgMode", "panel"); set(v) = put("bgMode", v)
    var bgValue: String get() = str("bgValue"); set(v) = put("bgValue", v)

    var pin: String get() = str("pin", "0000"); set(v) = put("pin", v)

    /** auto | hls | ts */
    var liveFormat: String get() = str("liveFormat", "auto"); set(v) = put("liveFormat", v)

    var lastChannelUrl: String get() = str("lastCh"); set(v) = put("lastCh", v)
    var lastSection: String get() = str("lastSec", "live"); set(v) = put("lastSec", v)

    /** Servidor de configuración alternativo (si el repo se muda) */
    var configUrlOverride: String get() = str("cfgUrl"); set(v) = put("cfgUrl", v)
    var updateUrlOverride: String get() = str("updUrl"); set(v) = put("updUrl", v)

    var seenNotice: String get() = str("seenNotice"); set(v) = put("seenNotice", v)
    var cachedConfig: String get() = str("cfgCache"); set(v) = put("cfgCache", v)
    var skippedVersion: Int get() = sp.getInt("skipVer", 0); set(v) = sp.edit().putInt("skipVer", v).apply()
    var lastUpdateCheck: Long get() = sp.getLong("updChk", 0); set(v) = sp.edit().putLong("updChk", v).apply()

    /** Marca para que la pantalla principal recargue listas al volver */
    var needsReload: Boolean get() = sp.getBoolean("reload", false); set(v) = sp.edit().putBoolean("reload", v).apply()
    var needsRestyle: Boolean get() = sp.getBoolean("restyle", false); set(v) = sp.edit().putBoolean("restyle", v).apply()

    var nickname: String get() = str("phoneNickname", "Mi perfil"); set(v) = put("phoneNickname", v)
    var audioLang: String get() = str("phoneAudio"); set(v) = put("phoneAudio", v)
    var textLang: String get() = str("phoneSub"); set(v) = put("phoneSub", v)

    // Solo identificadores locales. Evita duplicar enlaces de las listas en el historial.
    fun history(): List<String> = str("phoneHistory").split(',').filter { it.isNotEmpty() }
    fun historyKey(ch: Channel) = java.util.UUID.nameUUIDFromBytes(ch.url.toByteArray()).toString()
    fun remember(ch: Channel) {
        if (Repo.config.secciones.none { it.id == ch.section && !it.adulto }) return
        put("phoneHistory", (listOf(historyKey(ch)) + history()).distinct().take(40).joinToString(","))
    }
    fun clearHistory() = put("phoneHistory", "")

    // ---------- Favoritos ----------
    fun favorites(): Set<String> = sp.getStringSet("favs", emptySet())?.toSet() ?: emptySet()
    fun isFav(url: String) = favorites().contains(url)
    fun toggleFav(url: String): Boolean {
        val s = favorites().toMutableSet()
        val now = if (s.contains(url)) { s.remove(url); false } else { s.add(url); true }
        sp.edit().putStringSet("favs", s).apply()
        return now
    }

    // ---------- Listas propias del equipo ----------
    fun localLists(): List<ListSource> {
        val out = ArrayList<ListSource>()
        try {
            val arr = JSONArray(str("localLists", "[]"))
            for (i in 0 until arr.length()) {
                val o = arr.getJSONObject(i)
                out.add(ListSource(o.optString("nombre"), o.optString("url"), o.optString("seccion", "auto"), true))
            }
        } catch (_: Exception) { }
        return out
    }

    fun saveLocalLists(list: List<ListSource>) {
        val arr = JSONArray()
        list.forEach {
            arr.put(JSONObject().put("nombre", it.nombre).put("url", it.url).put("seccion", it.seccion))
        }
        put("localLists", arr.toString())
    }
}
