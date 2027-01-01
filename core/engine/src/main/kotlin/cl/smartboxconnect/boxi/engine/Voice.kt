package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig

/** Cómo suena Boxi en la conversación: se presenta una vez, y ofrece el menú solo cuando ayuda. */
object Voice {

    const val STORE = "store"
    const val WORKED = "worked"
    private const val HINT_EVERY = 5
    private const val RECENT_MS = 30 * 60_000L

    const val HAS_STORE = "Bien. Entonces siga estos pasos:\n\n1. Abra nuestra tienda.\n2. Busque la aplicación que le falla.\n" +
        "3. Presione Actualizar y espere a que termine.\n4. Abra la aplicación de nuevo.\n\n¿Le funcionó?"

    private val HELLO = Regex("^[¡!]?(hola|buenos d[ií]as|buenas tardes|buenas noches|buenas)\\b[^\\p{L}¿]*", RegexOption.IGNORE_CASE)
    private val STRUGGLING = Regex(".*\\b(no entiendo|no entendi|no se como|no me resulta|no me resulto|no puedo|no pude|sigue igual|sigue sin|tampoco|no funciono|me perdi|complicado|dificil|no me sale)\\b.*")
    private val NO = Regex("(no|nop|nope)( (no|la tengo|tengo|lo tengo|esta|se|tengo la tienda|la tengo instalada|tengo esa tienda|tengo ninguna tienda|sabria decirle))*|no se|creo que no|parece que no|(cual|que) tienda|que es eso|que es la tienda")
    private val YES = Regex("(si|sip|claro|correcto|obvio|ya)( (si|claro|la tengo|tengo|lo tengo|esta|esta instalada|la tengo instalada|tengo la tienda|por supuesto))*|la tengo|la tengo instalada|tengo la tienda")
    private val ALREADY = Regex(".*\\b(actualice|actualizada|actualizado)\\b.*\\b(sigue|igual|no|nada|tampoco|misma|mismo)\\b.*")
    private val SEND_STEPS = Regex("escrib\\p{L}*.{0,14}instalar (la )?tienda", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL))

    /** El cerebro no supo: avisa que lo verá una persona, sin cerrarle la puerta. */
    fun handOff(cfg: BotConfig, open: Boolean, s: ContactState, now: Long): String {
        val body = "Eso se lo confirma una persona. Ya avisamos a nuestro equipo y le contestará lo antes posible.\n\nMientras tanto, puede seguir escribiéndome si tiene otra consulta."
        val text = dress(cfg, body, open, s, now, "")
        return if (open || isFirst(s, now)) text else "$text\n\n🌙 Estamos fuera de horario (atendemos ${cfg.hoursText()}), por lo que puede demorar un poco más."
    }

    fun isFirst(s: ContactState, now: Long): Boolean = now - maxOf(s.lastAi, s.lastMenu, s.lastBot) > 6 * 3_600_000L

    /** Lo que se envía: presentación la primera vez, y el pie solo si le está costando o cada varios mensajes. */
    fun dress(cfg: BotConfig, reply: String, open: Boolean, s: ContactState, now: Long, clientSaid: String): String {
        val first = isFirst(s, now)
        val hint = !first && (s.sinceHint >= HINT_EVERY || (s.sinceHint >= 2 && Text.norm(clientSaid).matches(STRUGGLING)))
        val body = bare(cfg, reply).replace(HELLO, "").replaceFirstChar { it.uppercase() }.replace(Regex("^¿\\p{Ll}")) { it.value.uppercase() }
        return listOf(
            if (first) "${cfg.greeting()} 👋 Soy *Boxi*, asistente virtual de Smart Box Connect." else "",
            body,
            if (first && !open) cfg.closedNote() else "",
            if (hint) footer(cfg) else "",
        ).filter { it.isNotEmpty() }.joinToString("\n\n")
    }

    /** Cómo queda el cliente después de que Boxi le mandó [sent]. */
    fun after(cfg: BotConfig, s: ContactState, sent: String, now: Long): ContactState {
        val f = footer(cfg)
        val ask = when {
            sent.contains("Entonces siga estos pasos") -> WORKED
            Text.norm(sent).contains("instalada nuestra tienda") && !sent.contains("7561199") -> STORE
            else -> ""
        }
        return s.copy(lastBot = now, lastAsk = ask, sinceHint = if (f.isNotEmpty() && sent.contains(f)) 0 else s.sinceHint + 1)
    }

    fun askedRecently(s: ContactState, now: Long, what: String) = s.lastAsk == what && now - s.lastBot < RECENT_MS

    /** Respuesta inmediata a «¿tiene la tienda?» o «¿le funcionó?», sin esperar al cerebro. */
    fun followUp(cfg: BotConfig, msg: String, open: Boolean, s: ContactState, now: Long): MatchResult? = when {
        askedRecently(s, now, STORE) && msg.matches(NO) -> steps(cfg)
        askedRecently(s, now, STORE) && msg.matches(YES) -> MatchResult(ReplyKind.ANSWER, HAS_STORE, "Tiene la tienda: le explicó cómo actualizar")
        // Ya la actualizó y no resultó: lo ve una persona, sin darle más vueltas.
        (askedRecently(s, now, WORKED) && (msg.matches(NO) || msg.matches(STRUGGLING))) ||
            ((askedRecently(s, now, STORE) || askedRecently(s, now, WORKED)) && msg.matches(ALREADY)) -> Matcher.human(cfg, open).copy(label = "Actualizó desde la tienda y sigue fallando")
        else -> null
    }

    /** Los pasos para instalar la tienda, completos. */
    private fun steps(cfg: BotConfig): MatchResult? =
        cfg.options.firstOrNull { Text.norm(it.title) == "instalar la tienda" }
            ?.let { MatchResult(ReplyKind.ANSWER, cfg.fill(it.reply).trim(), "No tiene la tienda: le mandó los pasos") }

    /** Si el cerebro le pide escribir INSTALAR TIENDA, mejor se le mandan los pasos al tiro. */
    fun expand(cfg: BotConfig, reply: String): String =
        if (SEND_STEPS.containsMatchIn(reply)) steps(cfg)?.reply ?: Formal.of(reply) else Formal.of(reply)

    fun bare(cfg: BotConfig, reply: String): String = reply.trim().removeSuffix(footer(cfg)).trim()

    private fun footer(cfg: BotConfig) = cfg.fill(cfg.footer).trim()
}
