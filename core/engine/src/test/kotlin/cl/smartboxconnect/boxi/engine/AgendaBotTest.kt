package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.agenda.Agenda
import cl.smartboxconnect.boxi.engine.agenda.AgendaBot
import cl.smartboxconnect.boxi.engine.agenda.VisitStatus
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDateTime
import java.time.ZoneId

class AgendaBotTest {

    private val zone = ZoneId.of("America/Santiago")
    private val cfg = Defaults.config()
    private val now = LocalDateTime.of(2026, 12, 16, 16, 0).atZone(zone).toInstant().toEpochMilli()

    private fun agenda() = Agenda().apply {
        addSlot("2026-12-17", "10:00", 1)
        addSlot("2026-12-17", "15:00", 2)
    }

    private fun say(a: Agenda, who: String, msg: String, t: Long = now) =
        AgendaBot.handle(cfg, a, who, msg, false, t, zone = zone)

    @Test fun reservaCompleta() {
        val a = agenda()
        assertTrue(say(a, "Ana", "4")!!.text!!.contains("Jue 17/12 a las 10:00"))
        assertTrue(say(a, "Ana", "1")!!.text!!.contains("te reservamos"))
        assertTrue(say(a, "Ana", "Av. Pajaritos 1234, Maipú")!!.text!!.contains("Por último"))
        val done = say(a, "Ana", "no enciende el tv box")!!
        assertTrue(done.text!!.contains("Recibimos tu solicitud"))
        assertEquals(VisitStatus.REQUESTED, a.activeVisitOf("Ana")!!.status)
    }

    @Test fun horaTomadaNoSeOfrece() {
        val a = agenda()
        say(a, "Ana", "4"); say(a, "Ana", "1")
        assertTrue(!say(a, "Beto", "agendar")!!.text!!.contains("10:00"))
    }

    @Test fun mensajeNormalNoEsAgenda() = assertNull(say(agenda(), "Ana", "hola"))

    @Test fun reservaAbandonadaSeLibera() {
        val a = agenda()
        say(a, "Ana", "4"); say(a, "Ana", "1")
        a.tidy(now + 31 * 60_000, zone)
        assertTrue(a.visits.isEmpty())
    }

    @Test fun sinHorasOfreceAviso() =
        assertTrue(say(Agenda(), "Ana", "4")!!.text!!.contains("AVÍSAME"))
}
