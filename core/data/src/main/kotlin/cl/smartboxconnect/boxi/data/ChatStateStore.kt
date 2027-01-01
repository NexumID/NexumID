package cl.smartboxconnect.boxi.data

import android.content.Context
import cl.smartboxconnect.boxi.engine.ContactState
import cl.smartboxconnect.boxi.engine.Voice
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
        setWaiting(name, 0)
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
        val needs = timed(NEEDS)
        needs.keys.removeAll { BotConfig.sameContact(it, name) }
        saveTimed(NEEDS, needs)
        setWaiting(name, 0)
    }

    private fun setWaiting(name: String, until: Long) {
        val map = timed(WAITING)
        val had = map.keys.removeAll { BotConfig.sameContact(it, name) }
        if (until > 0) map[name.trim()] = until
        if (had || until > 0) saveTimed(WAITING, map)
    }

    /** Espera a una persona, pero tú todavía no entras a su chat. */
    fun isWaiting(name: String): Boolean = timed(WAITING).keys.any { BotConfig.sameContact(it, name) }

    /** Ya lo estás atendiendo tú (o mandó algo que solo ves tú): Boxi no contesta nada. */
    fun isAttending(name: String): Boolean = isPaused(name) && !isWaiting(name)

    /** Boxi vuelve a responderle desde ahora. */
    fun reactivate(name: String) {
        unpause(name)
        rest(name, 0)
        clearSub(name)
    }

    /** Pausa porque el cliente te necesita (pidió una persona, mandó un código…): sale en Inicio. */
    fun needYou(name: String, hours: Int, keepHelping: Boolean = false) = synchronized(this) {
        pause(name, hours)
        if (keepHelping) setWaiting(name, now() + hours * HOUR)
        val needs = timed(NEEDS)
        needs.keys.removeAll { BotConfig.sameContact(it, name) }
        needs[name.trim()] = now() + hours * HOUR
        saveTimed(NEEDS, needs)
    }

    fun needsYou(name: String): Boolean = timed(NEEDS).keys.any { BotConfig.sameContact(it, name) }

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

    /** Boxi le mandó [text]: se recuerda para no repetir la presentación ni el pie. */
    fun botSaid(name: String, cfg: BotConfig, text: String) {
        val s = Voice.after(cfg, stateOf(name), text, now())
        prefs.edit().putString(SAID + name, "${s.lastBot}|${s.sinceHint}|${s.lastAsk}").apply()
    }

    fun setAi(name: String) = prefs.edit().putLong(AI + name, now()).apply()

    /** Todo lo que el motor necesita saber de este cliente. */
    fun stateOf(name: String): ContactState {
        val s = sub(name)
        val said = prefs.getString(SAID + name, null)?.split('|').orEmpty()
        return ContactState(
            silenced = isSilenced(name),
            attending = isAttending(name),
            waiting = isPaused(name) && isWaiting(name),
            lastHumanAck = prefs.getLong(HUMAN + name, 0).takeIf { it > 0 },
            openSub = s?.first,
            subAskedAgain = s?.second ?: false,
            lastMenu = prefs.getLong(MENU + name, 0),
            lastAi = prefs.getLong(AI + name, 0),
            lastBot = said.getOrNull(0)?.toLongOrNull() ?: 0,
            sinceHint = said.getOrNull(1)?.toIntOrNull() ?: 0,
            lastAsk = said.getOrNull(2).orEmpty(),
        )
    }

    // ───────────── Clientes conocidos y detector de chats ─────────────

    @Volatile
    private var knownCache: MutableList<String>? = null

    /** Recuerda a un cliente que escribió (para reconocer su chat cuando lo abres). */
    fun rememberContact(name: String) = synchronized(this) {
        val list = known()
        if (list.firstOrNull() == name) return@synchronized
        list.removeAll { BotConfig.sameContact(it, name) }
        list.add(0, name.trim())
        while (list.size > 300) list.removeAt(list.lastIndex)
        prefs.edit().putString(KNOWN, org.json.JSONArray(list).toString()).apply()
    }

    fun knownContacts(): List<String> = synchronized(this) { known().toList() }

    private fun known(): MutableList<String> = knownCache ?: run {
        val arr = runCatching { org.json.JSONArray(prefs.getString(KNOWN, "[]")) }.getOrElse { org.json.JSONArray() }
        MutableList(arr.length()) { arr.optString(it) }.also { knownCache = it }
    }

    /** El detector de chats vio WhatsApp en pantalla (para saber que está funcionando). */
    fun watcherSaw(chat: String?) {
        val e = prefs.edit().putLong(WATCH_AT, now())
        if (chat != null) e.putString(WATCH_CHAT, chat).putLong(WATCH_CHAT_AT, now())
        e.apply()
    }

    /** (última vez que vio WhatsApp, último chat que reconoció, cuándo lo reconoció) */
    fun watcherStatus(): Triple<Long, String?, Long> =
        Triple(prefs.getLong(WATCH_AT, 0), prefs.getString(WATCH_CHAT, null), prefs.getLong(WATCH_CHAT_AT, 0))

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
        const val WAITING = "waiting_person"
        const val NEEDS = "needs_you"
        const val RESTING = "resting"
        const val SUB = "sub:"
        const val MENU = "menu:"
        const val HUMAN = "human:"
        const val AI = "ai:"
        const val SAID = "said:"
        const val KNOWN = "known_contacts"
        const val WATCH_AT = "watch_at"
        const val WATCH_CHAT = "watch_chat"
        const val WATCH_CHAT_AT = "watch_chat_at"
    }
}
