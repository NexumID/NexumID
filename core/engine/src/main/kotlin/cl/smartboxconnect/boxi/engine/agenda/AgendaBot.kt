package cl.smartboxconnect.boxi.engine.agenda

import cl.smartboxconnect.boxi.engine.Matcher
import cl.smartboxconnect.boxi.engine.Text
import cl.smartboxconnect.boxi.engine.model.BotConfig
import java.time.ZoneId

/**
 * Lo que la agenda decidió para un mensaje.
 * @property text   lo que se le responde al cliente (null = no responder).
 * @property log    descripción para el historial.
 * @property alert  si no es null, te llega un aviso con este título.
 * @property handoff Boxi se calla con este cliente (le toca a una persona).
 */
data class AgendaReply(
    val text: String?,
    val log: String,
    val alert: String? = null,
    val handoff: Boolean = false,
)

/**
 * Conversación para agendar una visita técnica a domicilio:
 *
 *  1. El cliente escribe el número de la agenda (o «agendar», «visita técnica»…).
 *  2. Boxi muestra las horas libres de los próximos 7 días y el cliente elige una.
 *  3. Esa hora queda reservada 15 minutos mientras deja dirección, ubicación y qué revisar.
 *  4. Queda «por confirmar»: te llega un aviso y la confirmas desde la app.
 *
 * Con una visita pedida o confirmada, Boxi solo responde a CANCELAR y CAMBIAR HORA.
 */
object AgendaBot {

    private val MENU_WORDS = setOf("menu", "opciones", "inicio", "ver menu", "salir")
    private val CANCEL_WORDS = setOf("cancelar", "cancela", "cancelar visita", "cancelar hora", "cancelar la visita", "anular", "anular visita")
    private val CHANGE_WORDS = setOf("cambiar hora", "cambiar la hora", "cambiar visita", "cambiar la visita", "reagendar", "cambiar")
    private val WAIT_WORDS = setOf("avisame", "avisenme", "aviseme", "avisar")
    private const val MAX_LISTED = 12

    /**
     * @return null si el mensaje no tiene que ver con la agenda (sigue el menú normal).
     */
    fun handle(
        cfg: BotConfig,
        a: Agenda,
        contact: String,
        text: String,
        silenced: Boolean,
        now: Long,
        openSub: String? = null,
        zone: ZoneId = ZoneId.systemDefault(),
    ): AgendaReply? {
        if (!cfg.agendaOn) return null
        a.tidy(now, zone)
        val msg = Text.norm(text)
        if (msg.isEmpty() && !isLocation(text)) return null

        // Lo atiendes tú: la agenda no contesta. Si quiere cancelar o cambiar su visita, te avisa.
        if (silenced) {
            val v = a.activeVisitOf(contact) ?: return null
            if (msg !in CANCEL_WORDS && !isChange(msg)) return null
            val what = if (msg in CANCEL_WORDS) "cancelar" else "cambiar"
            return AgendaReply(null, "Agenda: quiere $what su visita · te toca a ti", alert = "📅 $contact quiere $what su visita del ${AgendaText.whenText(v)}")
        }

        // Conversación de agendar en curso
        val flow = a.flowOf(contact)
        val changingVisit = flow != null && a.visit(flow.visitId)?.isActive == true
        if (flow != null && msg in CANCEL_WORDS && changingVisit) {
            // Estaba cambiando la hora y escribe CANCELAR: se trata como cancelar la visita.
            a.flows.remove(flow)
        } else if (flow != null) {
            if (Matcher.isHumanRequest(cfg, text) || msg in MENU_WORDS) {
                dropFlow(a, flow)
                return null // sigue el flujo normal: persona o menú
            }
            if (msg in CANCEL_WORDS) {
                dropFlow(a, flow)
                return AgendaReply("Listo, no agendamos nada 👍 Si quieres otra cosa, escribe *menu*.", "Agenda: salió sin agendar")
            }
            flow.updatedAt = now
            return when (flow.step) {
                FlowStep.PICK -> pick(cfg, a, flow, msg, now, zone)
                FlowStep.ADDRESS -> address(a, flow, text, now)
                FlowStep.PROBLEM -> problem(cfg, a, flow, text, now, zone)
            }
        }

        // Ya tiene una visita
        val visit = a.activeVisitOf(contact)
        if (visit != null) {
            if (Matcher.isHumanRequest(cfg, text)) return null
            val today = Agenda.today(now, zone)
            return when {
                msg in CANCEL_WORDS && visit.day <= today -> todayChange(visit, "cancelar")
                msg in CANCEL_WORDS -> {
                    visit.status = VisitStatus.CANCELLED
                    visit.updatedAt = now
                    visit.note = "Cancelada por el cliente"
                    val waiting = if (a.waitlist.isNotEmpty()) " · ${a.waitlist.size} en lista de espera" else ""
                    AgendaReply(
                        "❌ Listo, cancelaste tu visita del *${AgendaText.whenText(visit)}*. Si quieres agendar otra, escribe *AGENDAR*.",
                        "Agenda: canceló la visita",
                        alert = "❌ $contact canceló su visita$waiting",
                    )
                }
                isChange(msg) && visit.day <= today -> todayChange(visit, "cambiar")
                isChange(msg) -> {
                    val free = a.freeSlots(now, zone = zone)
                    if (free.isEmpty()) {
                        AgendaReply(
                            "Por ahora no tenemos otras horas disponibles 😕 Tu visita sigue para el *${AgendaText.whenText(visit)}*.",
                            "Agenda: quiso cambiar, no había horas",
                        )
                    } else {
                        a.flows += Flow(contact, FlowStep.PICK, free.take(MAX_LISTED).map { it.id }, visit.id, updatedAt = now)
                        AgendaReply(
                            "Tu visita sigue para el *${AgendaText.whenText(visit)}* hasta que elijas otra.\n\n" + listText(free),
                            "Agenda: mostró horas para cambiar",
                        )
                    }
                }
                isStart(cfg, msg, openSub) -> AgendaReply(
                    "Ya tienes una visita para el *${AgendaText.whenText(visit)}*" +
                        (if (visit.status == VisitStatus.REQUESTED) " (por confirmar)" else "") +
                        ". Si quieres cambiarla escribe *CAMBIAR HORA*; para anularla, *CANCELAR*.",
                    "Agenda: ya tenía visita",
                )
                // Con visita agendada Boxi no se mete: le responde una persona.
                else -> AgendaReply(null, "Tiene visita agendada · Boxi no respondió")
            }
        }

        if (msg in WAIT_WORDS) {
            if (a.waitlist.none { BotConfig.sameContact(it, contact) }) a.waitlist += contact
            return AgendaReply("Listo, te avisaremos si se libera una hora 👍", "Agenda: pidió aviso de hora libre", alert = "⏳ $contact pidió aviso cuando se libere una hora")
        }
        if (isStart(cfg, msg, openSub)) return start(a, contact, now, zone)
        return null
    }

    // ───────────── Pasos ─────────────

    private fun start(a: Agenda, contact: String, now: Long, zone: ZoneId): AgendaReply {
        val free = a.freeSlots(now, zone = zone)
        if (free.isEmpty()) return AgendaReply(NO_HOURS, "Agenda: no había horas")
        a.flows += Flow(contact, FlowStep.PICK, free.take(MAX_LISTED).map { it.id }, updatedAt = now)
        return AgendaReply(listText(free), "Agenda: mostró horas")
    }

    private fun pick(cfg: BotConfig, a: Agenda, flow: Flow, msg: String, now: Long, zone: ZoneId): AgendaReply {
        val chosen = flow.offered.indices.firstOrNull { Matcher.isCode(msg, (it + 1).toString()) }
        if (chosen == null) {
            val free = a.freeSlots(now, zone = zone)
            if (free.isEmpty()) {
                dropFlow(a, flow)
                return AgendaReply(NO_HOURS, "Agenda: no había horas")
            }
            flow.offered = free.take(MAX_LISTED).map { it.id }
            return AgendaReply("No te entendí 🙈 " + listText(free), "Agenda: no entendió la hora")
        }
        val existing = a.visit(flow.visitId)
        val slot = a.slot(flow.offered[chosen])
        if (slot == null || !a.isFree(slot, now, except = existing?.id)) {
            val free = a.freeSlots(now, zone = zone)
            if (free.isEmpty()) {
                dropFlow(a, flow)
                return AgendaReply("Esa hora se acaba de tomar 😕\n$NO_HOURS", "Agenda: no había horas")
            }
            flow.offered = free.take(MAX_LISTED).map { it.id }
            return AgendaReply("Esa hora se acaba de tomar 😕 Estas son las que quedan:\n" + listItems(free) + PICK_HINT, "Agenda: la hora se tomó")
        }

        // Cambio de hora de una visita que ya tenía datos: se mueve y listo.
        if (existing != null && existing.isActive) {
            val before = AgendaText.whenText(existing)
            moveTo(existing, slot, now)
            existing.status = VisitStatus.REQUESTED
            a.flows.remove(flow)
            return AgendaReply(
                "✅ Cambiamos tu visita al *${AgendaText.whenText(existing)}*. Te confirmaremos a la brevedad.\n\n" +
                    "Si necesitas cancelar, escribe *CANCELAR*.",
                "Agenda: cambió la hora al ${AgendaText.whenText(existing)}",
                alert = "🔄 ${flow.contact} cambió su visita de $before a ${AgendaText.whenText(existing)}",
            )
        }

        val visit = existing ?: Visit(a.newId(), flow.contact, slot.id, slot.day, slot.time, VisitStatus.HOLD, createdAt = now)
            .also { a.visits += it; flow.visitId = it.id }
        moveTo(visit, slot, now)
        visit.holdUntil = now + Agenda.HOLD_MS
        if (visit.address.isNotBlank() && visit.problem.isNotBlank()) return finish(cfg, a, flow, visit, now, zone)
        flow.step = if (visit.address.isBlank()) FlowStep.ADDRESS else FlowStep.PROBLEM
        return AgendaReply(
            "Perfecto, te reservamos el *${AgendaText.whenText(slot)}* por 15 minutos mientras completas tus datos.\n\n" + ASK_ADDRESS,
            "Agenda: eligió ${AgendaText.whenText(slot)}",
        )
    }

    private fun address(a: Agenda, flow: Flow, text: String, now: Long): AgendaReply {
        val visit = a.visit(flow.visitId) ?: return lost(a, flow)
        if (isLocation(text)) {
            visit.hasLocation = true
            return AgendaReply(
                "Recibimos tu ubicación ✅ Ahora escribe tu *dirección completa* (calle, número, depto o casa y comuna).",
                "Agenda: envió ubicación",
            )
        }
        if (!looksLikeAddress(text)) {
            flow.addressTries++
            if (flow.addressTries >= 3) {
                // No logró escribirla: queda pedida para que la completes tú.
                visit.status = VisitStatus.REQUESTED
                visit.note = "No logró escribir la dirección"
                visit.updatedAt = now
                a.flows.remove(flow)
                return AgendaReply(
                    "Una persona te ayudará a completar la reserva 🙏",
                    "Agenda: no entendió la dirección · te toca a ti",
                    alert = "📅 ${flow.contact} no pudo escribir la dirección. Escríbele para completar la visita.",
                    handoff = true,
                )
            }
            return AgendaReply(
                "No logré entender la dirección 🙈 Escríbela así: *Av. Pajaritos 1234, depto 502, Maipú*",
                "Agenda: no entendió la dirección",
            )
        }
        visit.address = text.trim()
        flow.step = FlowStep.PROBLEM
        val ask = if (visit.hasLocation) "" else "Si puedes, envía también tu *ubicación* 📍 (📎 → Ubicación → Enviar tu ubicación actual).\n\n"
        return AgendaReply("Gracias ✅ $ask$ASK_PROBLEM", "Agenda: dejó la dirección")
    }

    private fun problem(cfg: BotConfig, a: Agenda, flow: Flow, text: String, now: Long, zone: ZoneId): AgendaReply {
        val visit = a.visit(flow.visitId) ?: return lost(a, flow)
        if (isLocation(text)) {
            visit.hasLocation = true
            return AgendaReply("Recibimos tu ubicación ✅ $ASK_PROBLEM", "Agenda: envió ubicación")
        }
        visit.problem = text.trim()
        return finish(cfg, a, flow, visit, now, zone)
    }

    private fun finish(cfg: BotConfig, a: Agenda, flow: Flow, visit: Visit, now: Long, zone: ZoneId): AgendaReply {
        val slot = a.slot(visit.slotId)
        if (slot == null || !a.isFree(slot, now, except = visit.id)) {
            // Alguien tomó la hora mientras completaba los datos.
            val free = a.freeSlots(now, zone = zone)
            if (free.isEmpty()) {
                dropFlow(a, flow)
                return AgendaReply("Esa hora se tomó mientras completabas los datos 😕\n$NO_HOURS", "Agenda: se tomó la hora")
            }
            flow.step = FlowStep.PICK
            flow.offered = free.take(MAX_LISTED).map { it.id }
            return AgendaReply(
                "Esa hora se tomó mientras completabas los datos 😕 Elige otra:\n" + listItems(free) + PICK_HINT,
                "Agenda: se tomó la hora, eligió de nuevo",
            )
        }
        visit.status = VisitStatus.REQUESTED
        visit.holdUntil = 0
        visit.updatedAt = now
        a.flows.remove(flow)
        a.waitlist.removeAll { BotConfig.sameContact(it, flow.contact) }
        return AgendaReply(
            "✅ Recibimos tu solicitud para el *${AgendaText.whenText(visit)}*. Te confirmaremos la visita a la brevedad.\n\n" +
                "Si necesitas cancelar o cambiar la hora, escribe *CANCELAR* o *CAMBIAR HORA* (hasta el día anterior).",
            "Agenda: pidió visita para ${AgendaText.whenText(visit)}",
            alert = "📅 ${flow.contact} pidió visita: ${AgendaText.whenText(visit)}",
        )
    }

    private fun todayChange(visit: Visit, what: String) = AgendaReply(
        "Como tu visita es hoy, una persona te escribirá para coordinar 🙏",
        "Agenda: quiere $what la visita de hoy · te toca a ti",
        alert = "📅 ${visit.contact} quiere $what la visita de hoy",
        handoff = true,
    )

    private fun lost(a: Agenda, flow: Flow): AgendaReply {
        a.flows.remove(flow)
        return AgendaReply("Se nos perdió tu reserva 😕 Escribe *AGENDAR* para elegir una hora otra vez.", "Agenda: reserva vencida")
    }

    // ───────────── Acciones tuyas desde la app ─────────────

    /** Confirmas una visita pedida. Devuelve el mensaje para el cliente. */
    fun confirm(visit: Visit, now: Long): String {
        visit.status = VisitStatus.CONFIRMED
        visit.updatedAt = now
        return "✅ ¡Hora confirmada! Estaremos en tu domicilio el *${AgendaText.whenText(visit)}*.\n" +
            "Si necesitas otra hora, escribe *CAMBIAR HORA*; para anularla, *CANCELAR*."
    }

    /** Cancelas tú. Devuelve el mensaje para el cliente. */
    fun cancelByOwner(visit: Visit, reason: String, now: Long): String {
        visit.status = VisitStatus.CANCELLED
        visit.updatedAt = now
        visit.note = "Cancelada por ti" + if (reason.isNotBlank()) ": $reason" else ""
        val why = if (reason.isNotBlank()) " ${reason.trim().trimEnd('.')}." else ""
        return "❌ Tuvimos que cancelar tu visita del *${AgendaText.whenText(visit)}*.$why\nEscribe *AGENDAR* para elegir otra hora."
    }

    fun markDone(visit: Visit, now: Long) {
        visit.status = VisitStatus.DONE
        visit.updatedAt = now
    }

    /** Mensaje para quienes pidieron aviso de hora libre. */
    fun freedText(a: Agenda, now: Long, zone: ZoneId = ZoneId.systemDefault()): String? {
        val free = a.freeSlots(now, zone = zone)
        if (free.isEmpty()) return null
        return "Hola 👋 Se liberaron horas para visita técnica a domicilio. La más próxima: *${AgendaText.whenText(free.first())}*.\n" +
            "Si la quieres, escribe *AGENDAR*."
    }

    // ───────────── Ayudas ─────────────

    private fun moveTo(visit: Visit, slot: Slot, now: Long) {
        visit.slotId = slot.id
        visit.day = slot.day
        visit.time = slot.time
        visit.updatedAt = now
    }

    private fun dropFlow(a: Agenda, flow: Flow) {
        a.flows.remove(flow)
        a.visit(flow.visitId)?.let { if (it.status == VisitStatus.HOLD) a.visits.remove(it) }
    }

    /** ¿El mensaje pide agendar? Número de la agenda o una de sus palabras clave. */
    fun isStart(cfg: BotConfig, msg: String, openSub: String? = null): Boolean {
        val code = cfg.agendaCode.trim()
        if (code.isNotEmpty() && Matcher.isCode(msg, code)) {
            // Si el cliente está en un submenú que usa ese número, gana el submenú.
            val sub = cfg.findById(openSub)
            return sub == null || sub.subs.none { Matcher.isCode(msg, it.code) }
        }
        if (Text.isDigits(msg)) return false
        return Text.splitList(cfg.agendaKeywords).any { Text.hasWord(msg, it) }
    }

    private fun isChange(msg: String) = msg in CHANGE_WORDS || CHANGE_WORDS.any { it.contains(' ') && Text.hasWord(msg, it) }

    /** WhatsApp muestra «📍 Ubicación» cuando el cliente manda su ubicación. */
    fun isLocation(text: String): Boolean {
        val n = Text.norm(text)
        return text.contains("📍") || n in setOf("ubicacion", "ubicacion actual", "ubicacion en tiempo real", "location", "live location") ||
            text.contains("maps.google") || text.contains("goo.gl/maps") || text.contains("maps.app.goo.gl")
    }

    fun looksLikeAddress(text: String): Boolean {
        val n = Text.norm(text)
        return n.length >= 8 && n.any { it.isDigit() } && n.count { it.isLetter() } >= 4
    }

    private fun listItems(free: List<Slot>): String = free.take(MAX_LISTED).mapIndexed { i, s ->
        "*${i + 1}* · ${AgendaText.whenText(s)}"
    }.joinToString("\n")

    private fun listText(free: List<Slot>) =
        "📅 Horas disponibles para visita técnica a domicilio:\n" + listItems(free) + PICK_HINT

    private const val PICK_HINT = "\n\nResponde con el número de la hora que prefieras. Para salir, escribe *menu*."

    private const val NO_HOURS =
        "Por ahora no tenemos horas disponibles para los próximos días 😕\nEscribe *AVÍSAME* y te contactaremos si se libera una."

    private const val ASK_ADDRESS =
        "Escribe tu *dirección completa* (calle, número, depto o casa y comuna) y envía tu *ubicación* 📍\n" +
            "(En WhatsApp: 📎 → Ubicación → Enviar tu ubicación actual)"

    private const val ASK_PROBLEM =
        "Por último, ¿qué necesitas que revisemos? (por ejemplo: el TV box no enciende, instalar aplicaciones)"
}
