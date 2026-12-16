package cl.smartboxconnect.boxi.engine.agenda

import cl.smartboxconnect.boxi.engine.model.BotConfig
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.LocalTime
import java.time.ZoneId

/** Una hora en que puedes ir a domicilio. [capacity] = cuántos clientes caben (ej. 2 técnicos). */
data class Slot(
    val id: String,
    val day: String,   // "2026-12-18"
    val time: String,  // "10:00"
    var capacity: Int = 1,
)

enum class VisitStatus {
    /** El cliente eligió la hora y está completando sus datos (dura 15 minutos). */
    HOLD,
    /** Pidió la hora: falta que tú la confirmes. */
    REQUESTED,
    CONFIRMED,
    DONE,
    CANCELLED,
}

data class Visit(
    val id: String,
    val contact: String,
    var slotId: String,
    var day: String,
    var time: String,
    var status: VisitStatus,
    var address: String = "",
    var hasLocation: Boolean = false,
    var problem: String = "",
    var holdUntil: Long = 0,
    var note: String = "",
    val createdAt: Long = 0,
    var updatedAt: Long = 0,
) {
    val isActive get() = status == VisitStatus.REQUESTED || status == VisitStatus.CONFIRMED
}

/** En qué paso de la conversación de agendar va un cliente. */
enum class FlowStep { PICK, ADDRESS, PROBLEM }

data class Flow(
    val contact: String,
    var step: FlowStep,
    var offered: List<String> = emptyList(), // ids de horas ofrecidas, en el orden del listado
    var visitId: String? = null,
    var addressTries: Int = 0,
    var updatedAt: Long = 0,
)

/** Todo lo de la agenda: horas, visitas, conversaciones en curso y lista de espera. */
data class Agenda(
    val slots: MutableList<Slot> = mutableListOf(),
    val visits: MutableList<Visit> = mutableListOf(),
    val flows: MutableList<Flow> = mutableListOf(),
    val waitlist: MutableList<String> = mutableListOf(),
    var nextId: Long = 1,
) {

    fun newId(): String = (nextId++).toString()

    fun slot(id: String?): Slot? = slots.firstOrNull { it.id == id }
    fun visit(id: String?): Visit? = visits.firstOrNull { it.id == id }
    fun flowOf(contact: String): Flow? = flows.firstOrNull { BotConfig.sameContact(it.contact, contact) }

    /** Visita pedida o confirmada de este cliente (la más próxima). */
    fun activeVisitOf(contact: String): Visit? =
        visits.filter { it.isActive && BotConfig.sameContact(it.contact, contact) }.minByOrNull { it.day + it.time }

    /** Cupos ocupados en una hora (las reservas de 15 minutos vencidas no cuentan). */
    fun taken(slot: Slot, now: Long, except: String? = null): Int = visits.count {
        it.slotId == slot.id && it.id != except && (
            it.isActive || (it.status == VisitStatus.HOLD && it.holdUntil > now))
    }

    fun isFree(slot: Slot, now: Long, except: String? = null) = taken(slot, now, except) < slot.capacity

    /** Horas libres desde 1 hora más hasta [days] días, ordenadas. */
    fun freeSlots(now: Long, days: Int = SHOW_DAYS, zone: ZoneId = ZoneId.systemDefault()): List<Slot> {
        val from = now + 60 * 60_000L
        val to = now + days * DAY
        return slots.filter { s ->
            val t = millis(s, zone) ?: return@filter false
            t in from..to && isFree(s, now)
        }.sortedBy { it.day + it.time }
    }

    fun addSlot(day: String, time: String, capacity: Int): Slot? {
        if (slots.any { it.day == day && it.time == time }) return null
        return Slot(newId(), day, time, capacity.coerceAtLeast(1)).also { slots += it }
    }

    /** Borra reservas vencidas, conversaciones abandonadas y datos viejos. */
    fun tidy(now: Long, zone: ZoneId = ZoneId.systemDefault()) {
        flows.removeAll { now - it.updatedAt > FLOW_TTL }
        val liveHolds = flows.mapNotNull { it.visitId }.toSet()
        visits.removeAll { it.status == VisitStatus.HOLD && it.id !in liveHolds }
        val today = today(now, zone)
        slots.removeAll { s -> s.day < today && visits.none { it.slotId == s.id } }
        visits.removeAll { (it.status == VisitStatus.DONE || it.status == VisitStatus.CANCELLED) && now - it.updatedAt > 60 * DAY }
    }

    fun deepCopy(): Agenda = Agenda(
        slots.map { it.copy() }.toMutableList(),
        visits.map { it.copy() }.toMutableList(),
        flows.map { it.copy() }.toMutableList(),
        waitlist.toMutableList(),
        nextId,
    )

    companion object {
        const val DAY = 24 * 60 * 60_000L
        const val HOLD_MS = 15 * 60_000L
        const val FLOW_TTL = 30 * 60_000L
        const val SHOW_DAYS = 7

        /** Fecha del día de [now] («2026-12-18»). */
        fun today(now: Long, zone: ZoneId = ZoneId.systemDefault()): String =
            java.time.Instant.ofEpochMilli(now).atZone(zone).toLocalDate().toString()

        fun millis(s: Slot, zone: ZoneId = ZoneId.systemDefault()): Long? = try {
            LocalDateTime.of(LocalDate.parse(s.day), LocalTime.parse(s.time)).atZone(zone).toInstant().toEpochMilli()
        } catch (e: Exception) {
            null
        }
    }
}
