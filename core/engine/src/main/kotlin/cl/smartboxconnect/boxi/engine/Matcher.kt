package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption

/** Qué tipo de respuesta eligió Boxi. */
enum class ReplyKind {
    ANSWER,      // respuesta de una opción
    HUMAN,       // pidió una persona
    MENU,        // no coincidió con nada (ej. «Hola») → menú
    MENU_ASKED,  // escribió «menu», «opciones», «inicio»
    IGNORE,      // «gracias», «ok», emojis: no se responde
    SUBMENU,     // abrió un submenú («¿Qué te falla?»)
    SUB_AGAIN,   // estaba en un submenú y no entendió: se repite la pregunta
    CODE,        // parece un código de activación: no responde y te avisa
}

/**
 * @property reply   texto a enviar (vacío si no se responde).
 * @property label   descripción corta para el historial: "1 · Precios (precio)".
 * @property handoff después de responder, Boxi se calla y te avisa.
 * @property quiet   después de responder, Boxi no vuelve a responderle.
 * @property openSub id de la opción cuyo submenú queda abierto para este cliente.
 */
data class MatchResult(
    val kind: ReplyKind,
    val reply: String,
    val label: String,
    val handoff: Boolean = false,
    val quiet: Boolean = false,
    val openSub: String? = null,
)

/**
 * Decide qué responder a un mensaje. Es el mismo orden del Boxi Bot 4.x:
 *
 *  1. Si el cliente está en un submenú y escribe un número de sub-opción → esa sub-opción.
 *  2. Número de una opción del menú → esa opción.
 *  3. Número de «hablar con una persona» → persona.
 *  4. Parece un código (MAC, usuario, activación) → no responde y te avisa.
 *  5. «menu», «opciones», «inicio» → menú.
 *  6. Palabra de persona («asesor», «humano») → persona.
 *  7. Palabra clave de una sub-opción del submenú abierto.
 *  8. Palabra clave más larga entre todas las opciones y sub-opciones.  ← mejora: antes no
 *     miraba las sub-opciones aquí, y «mi tv box no prende» terminaba en Precios.
 *  9. «gracias», «ok», despedidas → no responde.
 * 10. Estaba en un submenú → «No te entendí» + la pregunta otra vez.
 * 11. Nada → menú.
 */
object Matcher {

    private val GREETING = Regex(
        "hola|holi|holis|buenas|buen dia|buenos dias|buenas tardes|buenas noches|hi|hello|alo|saludos"
    )
    private val SHORT_ACK = Regex(
        "(muchas )?gracias( .*)?|ok|okey|oka|okis|vale|listo|ya|dale|perfecto|bueno|buenisimo|genial|si|no|jaja+|ja ja( ja)*"
    )
    private val GOODBYE = Regex(
        ".*\\b(gracias|igualmente|bendiciones|que este bien|que estes bien|chao|adios|hasta luego)\\b.*"
    )
    private val STARTS_WITH_GREETING = Regex("(hola|holi|holis|buenas|buen|buenos|alo|hi|hello)\\b.*")
    private val MENU_WORDS = setOf("menu", "opciones", "inicio", "ver menu")

    /**
     * @param text     mensaje del cliente, tal cual llegó.
     * @param open     si estamos dentro del horario de atención.
     * @param subId    submenú abierto para este cliente (o null).
     */
    fun match(cfg: BotConfig, text: String, open: Boolean, subId: String? = null): MatchResult {
        val msg = Text.norm(text)
        val humanWords = Text.splitList(cfg.humanWords)
        val current = cfg.findById(subId)?.takeIf { it.hasSubs }

        // 1. Número de sub-opción
        current?.subs?.firstOrNull { isCode(msg, it.code) }?.let { return sub(cfg, current, it, null) }

        // 2. Número de opción
        cfg.options.firstOrNull { isCode(msg, it.code) }?.let { return option(cfg, it, null) }

        // 3. Número (o palabra exacta) de persona
        if (humanWords.any { isCode(msg, it) }) return human(cfg, open)

        // 4. Código de activación
        if (cfg.codesToMe && CodeDetector.looksLikeCode(text)) {
            return MatchResult(ReplyKind.CODE, "", "📩 Mandó un código", handoff = true)
        }

        // 5. Pidió el menú
        if (msg in MENU_WORDS) return MatchResult(ReplyKind.MENU_ASKED, cfg.menu(open), "Menú")

        // 6. Palabra de persona dentro del mensaje
        if (humanWords.any { !Text.isDigits(Text.norm(it)) && Text.hasWord(msg, it) }) return human(cfg, open)

        // 7. Palabra clave del submenú abierto
        if (current != null) {
            bestKeyword(current.subs, msg)?.let { (s, kw) -> return sub(cfg, current, s, kw) }
        }

        // 8. Palabra clave más larga entre todas las opciones y sus sub-opciones
        bestOverall(cfg, msg)?.let { hit ->
            val parent = hit.parent
            if (parent != null) return sub(cfg, parent, hit.option, hit.keyword)
            val o = hit.option
            if (o.hasSubs) {
                bestKeyword(o.subs, msg)?.let { (s, kw) -> return sub(cfg, o, s, "${hit.keyword} + $kw") }
            }
            return option(cfg, o, hit.keyword)
        }

        // 9. Agradecimientos, «ok», emojis
        if (msg.isEmpty() || msg.matches(SHORT_ACK)) {
            return MatchResult(ReplyKind.IGNORE, "", "Sin respuesta (gracias, ok o emoji)")
        }
        if (msg.split(' ').size <= 8 && msg.matches(GOODBYE) && !msg.matches(STARTS_WITH_GREETING)) {
            return MatchResult(ReplyKind.IGNORE, "", "Sin respuesta (agradecimiento o despedida)")
        }

        // 10. Estaba en un submenú y no se entendió
        if (current != null) {
            val again = "No te entendí 🙈 " + cfg.subQuestionOf(current) + cfg.subList(current)
            return MatchResult(
                ReplyKind.SUB_AGAIN, again, current.displayName + " · no entendió, preguntó de nuevo",
                openSub = current.id,
            )
        }

        // 11. Menú
        return MatchResult(ReplyKind.MENU, cfg.menu(open), "Menú")
    }

    /** El texto exacto que recibe el cliente cuando elige esta opción (para la vista previa). */
    fun replyFor(cfg: BotConfig, o: BotOption): String =
        if (o.hasSubs) cfg.submenu(o) else answer(cfg, o, "").reply

    fun human(cfg: BotConfig, open: Boolean): MatchResult {
        var text = Formal.of(cfg.fill(cfg.humanReply).trim())
        if (!open) {
            text += "\n\n🌙 En este momento estamos fuera de horario (${cfg.hoursText()}). Le responderemos apenas podamos."
        }
        return MatchResult(ReplyKind.HUMAN, text, "Pidió hablar con una persona")
    }

    fun isHumanRequest(cfg: BotConfig, text: String): Boolean {
        val msg = Text.norm(text)
        return msg.isNotEmpty() && Text.splitList(cfg.humanWords).any { isCode(msg, it) }
    }

    /** «1», «opción 1», «el 1», «nro 1» elige la opción 1. */
    fun isCode(normalizedMessage: String, code: String): Boolean {
        val c = Text.norm(code)
        if (c.isEmpty()) return false
        if (normalizedMessage == c) return true
        return normalizedMessage.matches(Regex("(opcion|la|el|numero|nro|n) ?" + Regex.escape(c)))
    }

    // ───────────── Respuestas ─────────────

    private fun option(cfg: BotConfig, o: BotOption, keyword: String?): MatchResult {
        val label = if (keyword == null) o.displayName else "${o.displayName} ($keyword)"
        if (o.hasSubs) {
            return MatchResult(ReplyKind.SUBMENU, cfg.submenu(o), "$label · preguntó qué falla", openSub = o.id)
        }
        return answer(cfg, o, label)
    }

    private fun sub(cfg: BotConfig, parent: BotOption, s: BotOption, keyword: String?): MatchResult {
        val base = "${parent.displayName} › ${s.displayName}"
        return answer(cfg, s, if (keyword == null) base else "$base ($keyword)")
    }

    private fun answer(cfg: BotConfig, o: BotOption, label: String): MatchResult {
        var text = cfg.fill(o.reply).trim()
        val footer = cfg.fill(cfg.footer).trim()
        val quiet = o.mode == AfterReply.QUIET
        if (footer.isNotEmpty() && !quiet) text = "$text\n\n$footer"
        return MatchResult(
            ReplyKind.ANSWER, text, label,
            handoff = o.mode != AfterReply.CONTINUE,
            quiet = quiet,
        )
    }

    // ───────────── Palabras clave ─────────────

    private class Hit(val option: BotOption, val parent: BotOption?, val keyword: String, val length: Int)

    /** Palabras clave que no sirven: vacías o saludos (todos dicen «hola»). */
    private fun usable(keyword: String): String? {
        val n = Text.norm(keyword)
        return if (n.isEmpty() || n.matches(GREETING)) null else n
    }

    private fun bestKeyword(list: List<BotOption>, msg: String): Pair<BotOption, String>? {
        var best: Pair<BotOption, String>? = null
        var bestLen = 0
        for (o in list) for (kw in Text.splitList(o.keywords)) {
            val n = usable(kw) ?: continue
            if (Text.hasWord(msg, kw) && n.length > bestLen) {
                bestLen = n.length
                best = o to kw
            }
        }
        return best
    }

    private fun bestOverall(cfg: BotConfig, msg: String): Hit? {
        var best: Hit? = null
        fun consider(o: BotOption, parent: BotOption?) {
            for (kw in Text.splitList(o.keywords)) {
                val n = usable(kw) ?: continue
                // Con empate gana la opción principal (se revisa primero).
                if (Text.hasWord(msg, kw) && n.length > (best?.length ?: 0)) best = Hit(o, parent, kw, n.length)
            }
        }
        for (o in cfg.options) consider(o, null)
        for (o in cfg.options) for (s in o.subs) consider(s, o)
        return best
    }
}
