package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig

/** Lo que Boxi sabe de un cliente en este momento. */
data class ContactState(
    /** Boxi está callado con él (pidió persona, abriste su chat, o lo acabas de atender). */
    val silenced: Boolean = false,
    /** Cuándo se le confirmó por última vez que una persona lo atenderá. */
    val lastHumanAck: Long? = null,
    /** Submenú abierto (id de la opción) o null. */
    val openSub: String? = null,
    /** Ya se le repitió la pregunta del submenú una vez. */
    val subAskedAgain: Boolean = false,
    /** Cuándo se le mandó el menú por última vez. */
    val lastMenu: Long = 0,
)

/** La decisión final para un mensaje. */
sealed class Plan {
    /** No se responde. [reason] va al historial (o null si no vale la pena anotarlo). */
    data class Skip(val reason: String?) : Plan()

    /** Mandó un código: no se responde, se calla y te avisa. */
    data class Code(val result: MatchResult) : Plan()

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

        val wantsHuman = Matcher.isHumanRequest(cfg, text)
        if (state.silenced) {
            // Callado: solo se le vuelve a confirmar si pide una persona (máximo cada 30 min).
            if (!wantsHuman) return Plan.Skip(null)
            val last = state.lastHumanAck
            if (last != null && now - last < HUMAN_ACK_EVERY_MS) return Plan.Skip(null)
        }

        var closeSub = false
        var result = Matcher.match(cfg, text, open, state.openSub)
        if (result.kind == ReplyKind.SUB_AGAIN && state.subAskedAgain) {
            // Ya se le repitió la pregunta: se cierra el submenú y se trata como mensaje nuevo.
            closeSub = true
            result = Matcher.match(cfg, text, open, null)
        }
        if (wantsHuman) result = Matcher.human(cfg, open)

        return when {
            result.kind == ReplyKind.IGNORE -> Plan.Skip(result.label)
            result.kind == ReplyKind.CODE -> Plan.Code(result)
            result.kind == ReplyKind.MENU && now - state.lastMenu < cfg.menuCooldownMin * 60_000L ->
                Plan.Skip("Menú ya enviado hace poco")
            result.reply.isBlank() -> Plan.Skip(result.label)
            else -> Plan.Send(result, closeSub)
        }
    }
}
