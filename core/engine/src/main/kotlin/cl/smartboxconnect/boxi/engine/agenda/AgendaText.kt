package cl.smartboxconnect.boxi.engine.agenda

import java.time.LocalDate
import java.time.LocalTime

/** Fechas en castellano, cortas: «Lun 18/12 a las 10:00». */
object AgendaText {

    private val DAYS = arrayOf("Lun", "Mar", "Mié", "Jue", "Vie", "Sáb", "Dom")

    fun day(day: String): String = try {
        val d = LocalDate.parse(day)
        "${DAYS[d.dayOfWeek.value - 1]} ${d.dayOfMonth.toString().padStart(2, '0')}/${d.monthValue.toString().padStart(2, '0')}"
    } catch (e: Exception) {
        day
    }

    fun time(time: String): String = try {
        val t = LocalTime.parse(time)
        "${t.hour}:${t.minute.toString().padStart(2, '0')}"
    } catch (e: Exception) {
        time
    }

    fun whenText(day: String, time: String) = "${day(day)} a las ${time(time)}"
    fun whenText(s: Slot) = whenText(s.day, s.time)
    fun whenText(v: Visit) = whenText(v.day, v.time)

    /** «10:00» desde horas y minutos. */
    fun hhmm(hour: Int, minute: Int) = "${hour.toString().padStart(2, '0')}:${minute.toString().padStart(2, '0')}"
}
