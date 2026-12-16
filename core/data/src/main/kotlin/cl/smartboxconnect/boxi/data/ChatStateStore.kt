package cl.smartboxconnect.boxi.data

import android.content.Context
import cl.smartboxconnect.boxi.engine.ContactState
import cl.smartboxconnect.boxi.engine.model.BotConfig
import org.json.JSONObject

/**
 * Estado de cada cliente: si Boxi está callado con él, en qué submenú está,
 * cuándo recibió el menú por última vez.
 *
 * Los nombres se comparan con [BotConfig.sameContact], así «+56 9 1234 5678»
 * y «912345678» son el mismo cliente.
 */
class ChatStateStore(context: Context) {

    private val prefs = context.applicationContext.getSharedPreferences("boxi_state", Context.MODE_PRIVATE)

    // ───────────── Silencio ─────────────

    /** Esperando a una persona: pidió hablar con alguien, abriste su chat, o mandó un código. */
    fun pause(name: String, hours: Int) = pauseUntil(name, now() + hours * HOUR)

    fun pauseUntil(name: String, until: Long) = synchronized(this) {
        val map = timed(PAUSED)
        val previous = map.entries.filter { BotConfig.sameContact(it.key, name) }.maxOfOrNull { it.value } ?: 0
        map.keys.removeAll { BotConfig.sameContact(it, name) }
        map[name.trim()] = maxOf(until, previous)
        saveTimed(PAUSED, map)
    }

    fun unpause(name: String) = synchronized(this) {
        val map = timed(PAUSED)
        map.keys.removeAll { BotConfig.sameContact(it, name) }
        saveTimed(PAUSED, map)
    }

    fun isPaused(name: String): Boolean = timed(PAUSED).keys.any { BotConfig.sameContact(it, name) }

    /** Clientes que esperan a una persona, con la hora en que Boxi vuelve a responderles. */
    fun waiting(): Map<String, Long> = timed(PAUSED)

    /** Recién atendido: Boxi descansa con él unas horas (pero no sale en la lista de espera). */
    fun rest(name: String, hours: Int) = synchronized(this) {
        val map = timed(RESTING)
        map.keys.removeAll { BotConfig.sameContact(it, name) }
        if (hours > 0) map[name.trim()] = now() + hours * HOUR
        saveTimed(RESTING, map)
    }

    fun isResting(name: String): Boolean = timed(RESTING).keys.any { BotConfig.sameContact(it, name) }

    fun isSilenced(name: String) = isPaused(name) || isResting(name)

    // ───────────── Submenú ─────────────

    fun setSub(name: String, optionId: String, askedAgain: Boolean) {
        prefs.edit().putString(SUB + name, "${if (askedAgain) 1 else 0}|${now()}|$optionId").apply()
    }

    fun clearSub(name: String) = prefs.edit().remove(SUB + name).apply()

    /** El submenú abierto dura 15 minutos. */
    private fun sub(name: String): Pair<String, Boolean>? {
        val parts = prefs.getString(SUB + name, null)?.split('|', limit = 3) ?: return null
        if (parts.size < 3) return null
        val at = parts[1].toLongOrNull() ?: return null
        if (now() - at > SUB_TTL) return null
        return parts[2] to (parts[0] == "1")
    }

    // ───────────── Menú y persona ─────────────

    fun setLastMenu(name: String) = prefs.edit().putLong(MENU + name, now()).apply()

    fun setHumanAck(name: String) = prefs.edit().putLong(HUMAN + name, now()).apply()

    /** Todo lo que el motor necesita saber de este cliente. */
    fun stateOf(name: String): ContactState {
        val s = sub(name)
        return ContactState(
            silenced = isSilenced(name),
            lastHumanAck = prefs.getLong(HUMAN + name, 0).takeIf { it > 0 },
            openSub = s?.first,
            subAskedAgain = s?.second ?: false,
            lastMenu = prefs.getLong(MENU + name, 0),
        )
    }

    // ───────────── Interno ─────────────

    private fun timed(key: String): MutableMap<String, Long> {
        val out = linkedMapOf<String, Long>()
        val json = runCatching { JSONObject(prefs.getString(key, "{}")!!) }.getOrElse { JSONObject() }
        val t = now()
        json.keys().forEach { k ->
            val until = json.optLong(k)
            if (until > t) out[k] = until // lo vencido se descarta solo
        }
        return out
    }

    private fun saveTimed(key: String, map: Map<String, Long>) {
        val json = JSONObject()
        map.forEach { (k, v) -> json.put(k, v) }
        prefs.edit().putString(key, json.toString()).apply()
    }

    private fun now() = System.currentTimeMillis()

    private companion object {
        const val HOUR = 3_600_000L
        const val SUB_TTL = 15 * 60_000L
        const val PAUSED = "paused"
        const val RESTING = "resting"
        const val SUB = "sub:"
        const val MENU = "menu:"
        const val HUMAN = "human:"
    }
}
