package cl.smartboxconnect.boxi.engine.model

import cl.smartboxconnect.boxi.engine.Formal
import cl.smartboxconnect.boxi.engine.Text
import java.util.Calendar

/**
 * Toda la configuración de Boxi. Los nombres de los campos son los mismos
 * del Boxi Bot 4.x, así la configuración copiada desde la app anterior se puede pegar aquí.
 */
data class BotConfig(
    var enabled: Boolean = true,

    // ── Menú ──
    var intro: String = "",
    var outro: String = "",
    var footer: String = "",
    val options: MutableList<BotOption> = mutableListOf(),
    /** Precios en un solo lugar: se usan en {precios} y en lo que sabe el cerebro. */
    val services: MutableList<Service> = mutableListOf(),

    // ── Hablar con una persona ──
    var humanWords: String = "",
    var humanReply: String = "",
    var alertMe: Boolean = true,

    // ── Horario ──
    var openAt: String = "9:00",
    var closeAt: String = "21:00",
    var sundays: Boolean = false,
    var saturdays: Boolean = true,

    // ── A quién responde ──
    var groups: Boolean = false,
    var onlyUnsaved: Boolean = false,
    val blocked: MutableList<String> = mutableListOf(),

    // ── Comportamiento ──
    var pauseHours: Int = 3,
    var menuCooldownMin: Int = 10,
    var pauseWhenIOpen: Boolean = true,
    /** Horas que Boxi se calla cuando abres el chat de un cliente o le escribes tú. */
    var openChatHours: Int = 3,
    var codesToMe: Boolean = true,

    // ── Después de atender ──
    var thanksOn: Boolean = true,
    var thanks: String = "",
    var afterAttendedHours: Int = 1,

    // ── Agenda de visitas a domicilio ──
    var agendaOn: Boolean = true,
    var agendaCode: String = "4",
    var agendaTitle: String = "Agendar visita técnica a domicilio",
    var agendaKeywords: String = "agendar, agenda, agendar hora, tomar hora, reservar hora, reservar una hora, visita a domicilio, tecnico a domicilio, asistencia a domicilio, visita tecnica",

    // ── Cerebro (IA) ──
    /** El cerebro contesta lo que el menú no entiende. */
    var aiOn: Boolean = false,
    /** Lo que Boxi debe saber además de las respuestas. */
    var aiNotes: String = "",
    /** Versión de prueba: solo se responde a [testContacts]. */
    var testOnly: Boolean = true,
    var testContacts: String = "",

    /** Campos de versiones anteriores (agenda, etc.) que esta versión guarda sin tocar. */
    var legacyJson: String = "{}",
) {

    // ───────────── Horario ─────────────

    fun hoursText(): String {
        val days = when {
            saturdays && sundays -> "todos los días"
            saturdays -> "de lunes a sábado"
            sundays -> "de lunes a viernes y domingos"
            else -> "de lunes a viernes"
        }
        return "$days, ${clock(minutes(openAt, 540))} a ${clock(minutes(closeAt, 1260))}"
    }

    fun isOpen(now: Calendar = Calendar.getInstance()): Boolean {
        if (!sundays && now.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) return false
        if (!saturdays && now.get(Calendar.DAY_OF_WEEK) == Calendar.SATURDAY) return false
        val m = now.get(Calendar.HOUR_OF_DAY) * 60 + now.get(Calendar.MINUTE)
        return m >= minutes(openAt, 540) && m < minutes(closeAt, 1260)
    }

    /** Cambia {horario} por el horario de atención y {precios} por la lista de precios. */
    fun fill(text: String?): String = text.orEmpty().replace("{horario}", hoursText()).replace("{precios}", priceList()).replace("{saludo}", greeting())
        .replace(ONE_PRICE) { m -> services.firstOrNull { Text.norm(it.name) == Text.norm(m.groupValues[1]) }?.priceText ?: "se consulta" }

    /** «Buenos días», «Buenas tardes» o «Buenas noches», según la hora. */
    fun greeting(now: Calendar = Calendar.getInstance()): String = when (now.get(Calendar.HOUR_OF_DAY)) {
        in 5..11 -> "Buenos días"
        in 12..19 -> "Buenas tardes"
        else -> "Buenas noches"
    }

    /** Lo que se agrega cuando escriben fuera de horario. */
    fun closedNote(): String = "🌙 En este momento estamos fuera de horario (atendemos ${hoursText()}). Yo le ayudo ahora mismo y, si necesita a una persona, le responderá apenas pueda."

    fun priceList(): String = services.filter { it.name.isNotBlank() }.joinToString("\n") { s ->
        "• *${s.name.trim()}*: ${s.priceText}" + if (s.note.isBlank()) "" else " (${s.note.trim()})"
    }

    // ───────────── Menús ─────────────

    /** El número que lleva a una persona ("0"), tomado de las palabras de persona. */
    fun humanCode(): String = Text.splitList(humanWords).firstOrNull { Text.isDigits(it) }.orEmpty()

    fun menu(open: Boolean = true): String = buildString {
        append(fill(intro).trim())
        if (!open) append("\n\n").append(closedNote())
        append("\n\nResponda con el número de lo que necesita:")
        appendList(options, withAgenda = true)
        val out = Formal.of(fill(outro).trim())
        if (out.isNotEmpty()) append("\n\n").append(out)
    }

    fun submenu(option: BotOption): String = buildString {
        val reply = fill(option.reply).trim()
        if (reply.isNotEmpty()) append(reply).append("\n\n")
        append(subQuestionOf(option))
        appendList(option.subs)
    }

    fun subQuestionOf(option: BotOption): String =
        option.subQuestion.trim().ifEmpty { "Responda con el número:" }.let { fill(it).trim() }

    fun subList(option: BotOption): String = buildString { appendList(option.subs) }

    private fun StringBuilder.appendList(list: List<BotOption>, withAgenda: Boolean = false) {
        val rows = mutableListOf<Pair<String, String>>()
        for (o in list) {
            val c = o.code.trim()
            if (Text.isDigits(c)) rows += c to o.title.trim().ifEmpty { "Opción $c" }
        }
        val ac = agendaCode.trim()
        if (withAgenda && agendaOn && Text.isDigits(ac)) rows += ac to agendaTitle.trim().ifEmpty { "Agendar visita" }
        // Siempre de menor a mayor, aunque las respuestas se hayan creado en otro orden.
        for ((c, t) in rows.sortedBy { it.first.toIntOrNull() ?: Int.MAX_VALUE }) append("\n*").append(c).append("* · ").append(t)
        val hc = humanCode()
        if (hc.isNotEmpty()) append("\n*").append(hc).append("* · Hablar con una persona")
    }

    fun findById(id: String?): BotOption? =
        if (id == null) null else options.firstOrNull { it.id == id }

    // ───────────── Contactos ─────────────

    fun isBlocked(name: String?): Boolean =
        Text.norm(name).isNotEmpty() && blocked.any { sameContact(it, name) }

    /** ¿Boxi debe ignorar este chat? (bloqueado, o contacto guardado si solo atiende números nuevos) */
    fun skips(name: String?): Boolean =
        isBlocked(name) || (testOnly && !isTestContact(name)) || (!testOnly && onlyUnsaved && !looksLikeNumber(name))

    fun isTestContact(name: String?): Boolean = Text.splitList(testContacts).any { sameContact(it, name) }

    fun block(name: String): Boolean {
        val n = name.trim()
        if (n.isEmpty() || isBlocked(n)) return false
        blocked.add(n)
        return true
    }

    fun unblock(name: String) {
        blocked.removeAll { Text.norm(it) == Text.norm(name) }
    }

    fun deepCopy(): BotConfig = copy(
        options = options.map { it.deepCopy() }.toMutableList(),
        blocked = blocked.toMutableList(),
        services = services.map { it.copy() }.toMutableList(),
    )

    companion object {
        /** {precio:TV Box} muestra solo ese precio. */
        private val ONE_PRICE = Regex("\\{precio:([^}]+)\\}")

        fun minutes(text: String?, default: Int): Int = try {
            val parts = text.orEmpty().trim().split(Regex("[:.]"))
            val h = parts[0].trim().toInt()
            val m = if (parts.size > 1) parts[1].trim().toInt() else 0
            if (h in 0..24 && m in 0..59) h * 60 + m else default
        } catch (e: NumberFormatException) {
            default
        }

        fun clock(min: Int): String = "${min / 60}:${(min % 60).toString().padStart(2, '0')}"

        /** Un chat sin guardar aparece en WhatsApp como número: 7 dígitos o más. */
        fun looksLikeNumber(name: String?): Boolean = name.orEmpty().count { it.isDigit() } >= 7

        /** Mismo contacto aunque esté escrito distinto ("+56 9 1234 5678" = "912345678"). */
        fun sameContact(a: String?, b: String?): Boolean {
            val na = Text.norm(a)
            val nb = Text.norm(b)
            if (na.isEmpty() || nb.isEmpty()) return false
            if (na == nb) return true
            val da = a.orEmpty().filter { it.isDigit() }
            val db = b.orEmpty().filter { it.isDigit() }
            return da.length >= 8 && db.length >= 8 && da.takeLast(8) == db.takeLast(8)
        }
    }
}
