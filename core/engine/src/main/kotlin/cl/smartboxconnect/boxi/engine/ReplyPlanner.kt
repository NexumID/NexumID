package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig

/** Lo que Boxi sabe de un cliente en este momento. */
data class ContactState(
    /** Boxi está callado con él (pidió persona, abriste su chat, o lo acabas de atender). */
    val silenced: Boolean = false,
    /** Lo atiendes tú ahora: Boxi no contesta nada, ni siquiera si escribe 0. */
    val attending: Boolean = false,
    /** Espera a una persona que todavía no entra al chat: Boxi igual contesta lo que sabe de memoria. */
    val waiting: Boolean = false,
    /** Cuándo se le confirmó por última vez que una persona lo atenderá. */
    val lastHumanAck: Long? = null,
    /** Submenú abierto (id de la opción) o null. */
    val openSub: String? = null,
    /** Ya se le repitió la pregunta del submenú una vez. */
    val subAskedAgain: Boolean = false,
    /** Cuándo se le mandó el menú por última vez. */
    val lastMenu: Long = 0,
    /** Cuándo le respondió por última vez el cerebro. */
    val lastAi: Long = 0,
    /** Último mensaje de Boxi, qué le preguntó y cuántos lleva sin ofrecer el menú. */
    val lastBot: Long = 0,
    val lastAsk: String = "",
    val sinceHint: Int = 0,
)

/** La decisión final para un mensaje. */
sealed class Plan {
    /** No se responde. [reason] va al historial (o null si no vale la pena anotarlo). */
    data class Skip(val reason: String?) : Plan()

    /** Mandó un código: no se responde, se calla y te avisa. */
    data class Code(val result: MatchResult) : Plan()

    /** Preguntarle al cerebro. Si no contesta, se hace [fallback]: lo mismo que sin cerebro. */
    data class Ask(val fallback: Plan) : Plan()

    /** Responder. Si [closeSub] es true, se cierra el submenú antes de seguir. */
    data class Send(val result: MatchResult, val closeSub: Boolean = false) : Plan()
}

/**
 * Junta el [Matcher] con las reglas de silencio, enfriamiento del menú y submenús.
 * Lo usan el servicio que responde en WhatsApp y la pantalla «Probar», así ambos
 * se comportan exactamente igual.
 */
object ReplyPlanner {

    const val HUMAN_ACK_EVERY_MS = 30 * 60 * 1000L

    fun plan(cfg: BotConfig, text: String, open: Boolean, state: ContactState, now: Long): Plan {
        if (EchoGuard.isOwnReply(cfg, text)) return Plan.Skip(null)

        if (state.attending) return Plan.Skip(null)

        val wantsHuman = Matcher.isHumanRequest(cfg, text)
        if (state.waiting && !wantsHuman) {
            val m = Text.norm(text)
            val known = Voice.followUp(cfg, m, open, state, now) ?: Matcher.match(cfg, text, open, state.openSub)
            val useful = (known.kind == ReplyKind.ANSWER || known.kind == ReplyKind.SUBMENU) && !known.handoff && !known.quiet && known.reply.isNotBlank()
            return if (useful) Plan.Send(dressed(cfg, known, open, state, now, text)) else if (known.kind == ReplyKind.CODE) Plan.Code(known) else Plan.Skip(null)
        }
        if (state.silenced) {
            // Callado: solo se le vuelve a confirmar si pide una persona (máximo cada 30 min).
            if (!wantsHuman) return Plan.Skip(null)
            val last = state.lastHumanAck
            if (last != null && now - last < HUMAN_ACK_EVERY_MS) return Plan.Skip(null)
        }

        val msg = Text.norm(text)
        Voice.followUp(cfg, msg, open, state, now)?.let { return Plan.Send(dressed(cfg, it, open, state, now, text), closeSub = true) }

        var closeSub = false
        var result = Matcher.match(cfg, text, open, state.openSub)
        if (result.kind == ReplyKind.SUB_AGAIN && state.subAskedAgain) {
            // Ya se le repitió la pregunta: se cierra el submenú y se trata como mensaje nuevo.
            closeSub = true
            result = Matcher.match(cfg, text, open, null)
        }
        if (wantsHuman) result = Matcher.human(cfg, open)

        // Falla una aplicación: preguntar por la tienda es siempre lo primero, y no hace falta esperar al cerebro.
        val asksStore = result.kind == ReplyKind.ANSWER && result.reply.contains("¿Tiene instalada nuestra tienda")
        val alreadyAsked = Voice.askedRecently(state, now, Voice.STORE) || Voice.askedRecently(state, now, Voice.WORKED)
        if (asksStore && alreadyAsked && !cfg.aiOn) result = Matcher.human(cfg, open)
        val fixed = result.kind == ReplyKind.ANSWER && SbcContent.ALWAYS_FIXED.any { result.label.startsWith(it) }
        val direct = fixed || asksStore && !alreadyAsked && !msg.contains("tienda") && !msg.contains("actualic") && !msg.contains("actualizad")

        val normal = when {
            result.kind == ReplyKind.IGNORE -> Plan.Skip(result.label)
            result.kind == ReplyKind.CODE -> Plan.Code(result)
            result.kind == ReplyKind.MENU && now - state.lastMenu < cfg.menuCooldownMin * 60_000L ->
                Plan.Skip("Menú ya enviado hace poco")
            result.reply.isBlank() -> Plan.Skip(result.label)
            else -> Plan.Send(dressed(cfg, result, open, state, now, text), closeSub)
        }
        return if (cfg.aiOn && !direct && isForAi(text, result, state, now)) Plan.Ask(normal) else normal
    }

    private fun dressed(cfg: BotConfig, r: MatchResult, open: Boolean, s: ContactState, now: Long, text: String): MatchResult =
        if (r.quiet || (r.kind != ReplyKind.ANSWER && r.kind != ReplyKind.SUBMENU)) r
        else r.copy(reply = Voice.dress(cfg, r.reply, open, s, now, text))

    private const val AI_TALK_MS = 20 * 60_000L
    private val SHORT_ANSWERS = setOf("si", "no", "ya", "listo", "dale", "bueno", "ok", "ninguno", "ninguna")
    /** «Hola mi amor», «buenas, una consulta»: todavía no pide nada, se le muestra el menú. */
    private val HELLO_THERE = Regex("(hola|holi|holis|buenas|buen dia|buenos dias|hi|hello|alo|saludos)\\b.*")
    private val GREETING = Regex(
        "(hola|holi|holis|buenas|buen dia|buenos dias|buenas tardes|buenas noches|hi|hello|alo|saludos)( (hola|boxi|amigo|amiga|que tal|como estas?|como estan|buenas|buen dia|buenos dias|buenas tardes|buenas noches))*"
    )

    /**
     * Al cerebro va solo lo escrito libremente. Números del menú, códigos, «menu», saludos
     * solos y pedir una persona siguen con las reglas de siempre, que son inmediatas.
     */
    private fun isForAi(text: String, r: MatchResult, state: ContactState, now: Long): Boolean {
        val msg = Text.norm(text)
        val talking = now - state.lastAi < AI_TALK_MS
        if (msg.isEmpty()) return false
        return when (r.kind) {
            ReplyKind.MENU, ReplyKind.SUB_AGAIN -> !Text.isDigits(msg) && !msg.matches(GREETING) && !(msg.matches(HELLO_THERE) && msg.split(' ').size <= 5)
            // Una pregunta corta («precio») tiene su respuesta fija; una explicación larga, no.
            ReplyKind.ANSWER, ReplyKind.SUBMENU -> !r.handoff && !r.quiet && msg.split(' ').size > (if (talking) 2 else 5)
            // «sí» o «ya» después de una pregunta del cerebro es una respuesta, no un agradecimiento.
            ReplyKind.IGNORE -> talking && msg in SHORT_ANSWERS
            else -> false
        }
    }
}
