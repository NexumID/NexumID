package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption

/** Lo que el cerebro puede afirmar: tus respuestas y tus notas. Si cambias un precio ahí, cambia aquí. */
object Knowledge {

    const val MAX = 12_000

    /** Una respuesta más larga que esto no se le pasa entera al cerebro: la mezclaría con otros temas. */
    private const val LONG = 500

    fun text(cfg: BotConfig): String = buildString {
        val notes = cfg.fill(cfg.aiNotes).trim()
        if (notes.isNotEmpty()) append("## Notas de Gerardo\n").append(notes).append("\n\n")
        for (o in cfg.options) {
            add(cfg, o.displayName, o)
            for (s in o.subs) add(cfg, "${o.displayName} › ${s.displayName}", s)
        }
        if (cfg.services.isNotEmpty()) append("## Lista de precios\n").append(cfg.priceList()).append("\n\n")
        if (cfg.agendaOn) append("## Visita técnica a domicilio\nPara agendar, el cliente escribe *agendar*.\n\n")
        append("## Hablar con una persona\nEl cliente escribe *${cfg.humanCode().ifEmpty { "persona" }}*.\n\n")
    }.trim().take(MAX)

    private fun StringBuilder.add(cfg: BotConfig, title: String, o: BotOption) {
        if (o.reply.contains("{precios}")) return // la lista de precios ya va aparte
        val full = cfg.fill(o.reply).trim()
        if (full.isEmpty()) return
        val byName = full.length > LONG && Matcher.match(cfg, o.title, true).reply.startsWith(full)
        val reply = if (byName) "Son pasos largos. No los expliques: pídele que escriba *${o.title.uppercase()}* y los recibe completos." else full
        append("## ").append(title).append('\n').append(reply)
        if (o.mode != AfterReply.CONTINUE) append("\n(Esto lo termina una persona.)")
        append("\n\n")
    }

    /** Lo que se envía: siempre avisa que es automático y cómo llegar a una persona. */
    fun withFooter(cfg: BotConfig, reply: String, open: Boolean = true, first: Boolean = false): String =
        listOf(
            // La primera vez se presenta y avisa si están fuera de horario.
            if (first) "${cfg.greeting()} 👋 Soy *Boxi*, asistente virtual de Smart Box Connect." else "",
            reply.trim().replace(HELLO, "").replaceFirstChar { it.uppercase() },
            if (first && !open) cfg.closedNote() else "",
            cfg.fill(cfg.footer).trim(),
        ).filter { it.isNotEmpty() }.joinToString("\n\n")

    /** El saludo lo pone Boxi una sola vez: si el cerebro también saluda, se quita. */
    private val HELLO = Regex("^[¡!]?(hola|buenos d[ií]as|buenas tardes|buenas noches|buenas)\\b[^\\p{L}¿]*", RegexOption.IGNORE_CASE)

    /** ¿Es el comienzo de una conversación? (hace más de 6 horas que Boxi no le habla) */
    fun isFirst(state: ContactState, now: Long): Boolean = now - maxOf(state.lastAi, state.lastMenu) > 6 * 3_600_000L
}
