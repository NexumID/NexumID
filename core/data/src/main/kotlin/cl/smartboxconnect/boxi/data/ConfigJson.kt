package cl.smartboxconnect.boxi.data

import cl.smartboxconnect.boxi.engine.Defaults
import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption
import cl.smartboxconnect.boxi.engine.model.Service
import org.json.JSONArray
import org.json.JSONObject

/**
 * Convierte la configuración a texto JSON y de vuelta.
 * Es compatible con «Copiar configuración» del Boxi Bot 4.x: se puede pegar
 * la configuración vieja aquí, y la nueva también se puede pegar en la app vieja.
 */
object ConfigJson {

    private const val VERSION = 3

    private val KNOWN = setOf(
        "version", "enabled", "groups", "intro", "outro", "footer", "options", "humanWords", "humanReply",
        "alertMe", "openAt", "closeAt", "sundays", "onlyUnsaved", "blocked", "pauseHours", "menuCooldownMin",
        "pauseWhenIOpen", "openChatHours", "codesToMe", "thanksOn", "thanks", "afterAttendedHours",
        "agendaOn", "agendaCode", "agendaTitle", "agendaKeywords",
        "aiOn", "aiNotes", "testOnly", "testContacts", "saturdays", "services",
    )

    fun toJson(c: BotConfig): String {
        val o = runCatching { JSONObject(c.legacyJson) }.getOrElse { JSONObject() }
        o.put("version", VERSION)
        o.put("enabled", c.enabled)
        o.put("groups", c.groups)
        o.put("intro", c.intro)
        o.put("outro", c.outro)
        o.put("footer", c.footer)
        o.put("humanWords", c.humanWords)
        o.put("humanReply", c.humanReply)
        o.put("alertMe", c.alertMe)
        o.put("openAt", c.openAt)
        o.put("closeAt", c.closeAt)
        o.put("sundays", c.sundays)
        o.put("onlyUnsaved", c.onlyUnsaved)
        o.put("blocked", JSONArray(c.blocked))
        o.put("pauseHours", c.pauseHours)
        o.put("menuCooldownMin", c.menuCooldownMin)
        o.put("pauseWhenIOpen", c.pauseWhenIOpen)
        o.put("openChatHours", c.openChatHours)
        o.put("codesToMe", c.codesToMe)
        o.put("thanksOn", c.thanksOn)
        o.put("thanks", c.thanks)
        o.put("afterAttendedHours", c.afterAttendedHours)
        o.put("agendaOn", c.agendaOn)
        o.put("agendaCode", c.agendaCode)
        o.put("agendaTitle", c.agendaTitle)
        o.put("agendaKeywords", c.agendaKeywords)
        o.put("saturdays", c.saturdays)
        o.put("services", JSONArray().apply {
            c.services.forEach { put(JSONObject().put("name", it.name).put("note", it.note).put("price", it.price)) }
        })
        o.put("aiOn", c.aiOn)
        o.put("aiNotes", c.aiNotes)
        o.put("testOnly", c.testOnly)
        o.put("testContacts", c.testContacts)
        o.put("options", JSONArray().apply { c.options.forEach { put(optionToJson(it, true)) } })
        return o.toString()
    }

    /** @throws org.json.JSONException si el texto no es una configuración de Boxi. */
    fun fromJson(text: String): BotConfig {
        val o = JSONObject(text.trim())
        val options = o.getJSONArray("options") // obligatorio: así sabemos que es de Boxi
        val d = Defaults.config()
        val c = BotConfig(
            enabled = o.optBoolean("enabled", true),
            groups = o.optBoolean("groups", false),
            intro = o.optString("intro", d.intro),
            outro = o.optString("outro", d.outro),
            footer = o.optString("footer", d.footer),
            humanWords = o.optString("humanWords", d.humanWords),
            humanReply = o.optString("humanReply", d.humanReply),
            alertMe = o.optBoolean("alertMe", true),
            openAt = o.optString("openAt", d.openAt),
            closeAt = o.optString("closeAt", d.closeAt),
            sundays = o.optBoolean("sundays", false),
            onlyUnsaved = o.optBoolean("onlyUnsaved", false),
            pauseHours = o.optInt("pauseHours", 3),
            menuCooldownMin = o.optInt("menuCooldownMin", 10),
            pauseWhenIOpen = o.optBoolean("pauseWhenIOpen", true),
            openChatHours = o.optInt("openChatHours", 3),
            codesToMe = o.optBoolean("codesToMe", true),
            thanksOn = o.optBoolean("thanksOn", true),
            thanks = o.optString("thanks", d.thanks),
            afterAttendedHours = o.optInt("afterAttendedHours", 1),
            agendaOn = o.optBoolean("agendaOn", d.agendaOn),
            agendaCode = o.optString("agendaCode", d.agendaCode),
            agendaTitle = o.optString("agendaTitle", d.agendaTitle),
            agendaKeywords = o.optString("agendaKeywords", d.agendaKeywords),
            saturdays = o.optBoolean("saturdays", true),
            aiOn = o.optBoolean("aiOn", false),
            aiNotes = o.optString("aiNotes", ""),
            testOnly = o.optBoolean("testOnly", true),
            testContacts = o.optString("testContacts", ""),
        )
        o.optJSONArray("blocked")?.let { arr -> for (i in 0 until arr.length()) c.block(arr.optString(i)) }
        o.optJSONArray("services")?.let { arr ->
            for (i in 0 until arr.length()) arr.optJSONObject(i)?.let {
                c.services.add(Service(it.optString("name"), it.optString("note"), it.optString("price")))
            }
        }
        for (i in 0 until options.length()) c.options.add(optionFromJson(options.getJSONObject(i), true))

        // Lo que no conocemos (agenda, cotizaciones…) se guarda para no perderlo.
        val legacy = JSONObject()
        o.keys().forEach { k -> if (k !in KNOWN) legacy.put(k, o.get(k)) }
        c.legacyJson = legacy.toString()
        return c
    }

    private fun optionToJson(o: BotOption, withSubs: Boolean): JSONObject = JSONObject().apply {
        put("code", o.code)
        put("title", o.title)
        put("keywords", o.keywords)
        put("reply", o.reply)
        // Se guardan los dos interruptores de la versión 4.x para seguir siendo compatibles.
        put("handoff", o.mode != AfterReply.CONTINUE)
        put("quiet", o.mode == AfterReply.QUIET)
        if (withSubs && o.hasSubs) {
            put("subQuestion", o.subQuestion)
            put("subs", JSONArray().apply { o.subs.forEach { put(optionToJson(it, false)) } })
        }
    }

    private fun optionFromJson(j: JSONObject, withSubs: Boolean): BotOption {
        val o = BotOption(
            code = j.optString("code", ""),
            title = j.optString("title", ""),
            keywords = j.optString("keywords", ""),
            reply = j.optString("reply", ""),
            mode = when {
                j.optBoolean("quiet", false) -> AfterReply.QUIET
                j.optBoolean("handoff", false) -> AfterReply.HANDOFF
                else -> AfterReply.CONTINUE
            },
        )
        if (withSubs) {
            o.subQuestion = j.optString("subQuestion", "")
            j.optJSONArray("subs")?.let { arr ->
                for (i in 0 until arr.length()) o.subs.add(optionFromJson(arr.getJSONObject(i), false))
            }
        }
        return o
    }
}
