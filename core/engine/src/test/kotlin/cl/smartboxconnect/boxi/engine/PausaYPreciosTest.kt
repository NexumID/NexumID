package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.agenda.Agenda
import cl.smartboxconnect.boxi.engine.agenda.AgendaBot
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDateTime
import java.time.ZoneId
import java.util.Calendar

class PausaYPreciosTest {

    private val zone = ZoneId.of("America/Santiago")
    private val now = LocalDateTime.of(2026, 12, 16, 16, 0).atZone(zone).toInstant().toEpochMilli()
    private val cfg = Defaults.config().also { SbcContent.apply(it) }

    private fun say(a: Agenda, msg: String, silenced: Boolean = false) = AgendaBot.handle(cfg, a, "Ana", msg, silenced, now, zone = zone)
    private fun agenda() = Agenda().apply { addSlot("2026-12-17", "10:00", 1) }

    @Test fun siLoAtiendesTuNoRespondeNiAlCero() {
        for (t in listOf("0", "quiero hablar con un asesor", "precio", "hola"))
            assertTrue(t, ReplyPlanner.plan(cfg, t, true, ContactState(silenced = true, attending = true), now) is Plan.Skip)
    }

    @Test fun laAgendaSeCallaAMitadDeReserva() {
        val a = agenda()
        assertNotNull(say(a, "agendar"))
        assertNull(say(a, "1", silenced = true))
    }

    @Test fun siQuiereCancelarMientrasLoAtiendesTeAvisa() {
        val a = agenda()
        say(a, "agendar"); say(a, "1"); say(a, "Av. Libertad 123, Rengo"); say(a, "no prende la caja")
        val r = say(a, "cancelar", silenced = true)!!
        assertNull(r.text)
        assertNotNull(r.alert)
        assertNotNull(a.activeVisitOf("Ana"))
    }

    @Test fun unSoloLugarParaLosPrecios() {
        val c = cfg.deepCopy()
        c.services.first { it.name == "TV Box" }.price = "39990"
        assertTrue(Matcher.match(c, "precio", true).reply.contains("\$39.990"))
        assertTrue(Knowledge.text(c).contains("\$39.990"))
        assertFalse(Knowledge.text(c).contains("34.990"))
        assertEquals("\$34.990", cfg.services.first().priceText)
    }

    @Test fun mandaLosPasosDeLaTienda() {
        for (t in listOf("INSTALAR TIENDA", "como instalar la tienda"))
            assertTrue(t, Matcher.match(cfg, t, true).reply.contains("7561199"))
    }

    @Test fun siempreDiceQueParaClientesEsGratis() {
        for (t in listOf("precio", "instalar tienda")) assertTrue(t, Matcher.match(cfg, t, true).reply.contains("gratis, sin costo"))
        assertTrue(Knowledge.text(cfg).contains("gratis, sin costo"))
        assertTrue(Matcher.match(cfg, "PRECIOS", true).reply.contains("\$5.000"))
    }

    @Test fun elTvBoxVieneConTodo() {
        assertTrue(Matcher.match(cfg, "cuanto vale el tv box", true).reply.contains("la tienda con acceso libre"))
        assertTrue(Knowledge.text(cfg).contains("viene con todo instalado"))
    }

    @Test fun sinCerebroEntiendeLoDeXuper() {
        for (t in listOf("hola, sabe que xuper no me funciona hace 2 semanas", "chile tv se pega", "el youtube no abre", "no me funciona la aplicación"))
            assertTrue(t, Matcher.match(cfg, t, true).reply.contains("¿Tiene instalada nuestra tienda en el equipo?"))
        assertTrue(Matcher.match(cfg, "tienen xuper?", true).reply.contains("están en la tienda"))
        assertTrue(Matcher.match(cfg, "mi tv box no prende", true).label.contains("TV box"))
    }

    @Test fun saludaSegunLaHoraYSePresenta() {
        fun at(h: Int) = Calendar.getInstance().apply { set(Calendar.HOUR_OF_DAY, h) }
        assertEquals(listOf("Buenos días", "Buenas tardes", "Buenas noches", "Buenas noches"), listOf(9, 15, 21, 2).map { cfg.greeting(at(it)) })
        val open = Matcher.match(cfg, "hola", true).reply
        assertTrue(open.contains("asistente virtual de Smart Box Connect") && !open.contains("{saludo}") && !open.contains("fuera de horario"))
        assertTrue(Matcher.match(cfg, "hola", false).reply.contains("fuera de horario"))
        val ai = Voice.dress(cfg, "Hola, ¿tiene instalada nuestra tienda?", false, ContactState(), now, "x")
        assertTrue(ai, ai.contains("asistente virtual") && ai.contains("fuera de horario") && !ai.contains("Hola") && ai.contains("¿Tiene instalada"))
    }

    /** Conversación completa, con y sin cerebro: pregunta por la tienda, manda los pasos y no repite el pie. */
    @Test fun conversacionDeXuper() {
        for (ai in listOf(true, false)) {
            val c = cfg.deepCopy().also { it.aiOn = ai }
            var st = ContactState(); var t = now
            fun say(m: String): MatchResult {
                t += 60_000
                val r = (ReplyPlanner.plan(c, m, true, st, t) as Plan.Send).result
                st = Voice.after(c, st, r.reply, t)
                return r
            }
            val one = say("hola, sabe que xuper no me funciona hace 2 semanas").reply
            assertTrue(one, one.contains("Soy *Boxi*") && one.contains("¿Tiene instalada nuestra tienda") && !one.contains("*menu*"))
            val saved = st
            val steps = say("no").reply
            assertTrue(steps, steps.contains("7561199") && !steps.contains("Soy *Boxi*") && !steps.contains("*menu*"))
            st = saved
            assertTrue(say("si la tengo").reply.contains("Presione Actualizar"))
            val asked = st
            assertEquals(ReplyKind.HUMAN, say("no").kind)
            st = asked
            assertEquals(ReplyKind.HUMAN, say("ya la actualicé y sigue igual").kind)
        }
    }

    @Test fun elPieSaleSoloDeVezEnCuando() {
        var s = ContactState(lastBot = now)
        val seen = (1..12).count { Voice.dress(cfg, "Listo", true, s, now, "ok").also { r -> s = Voice.after(cfg, s, r, now) }.contains("*menu*") }
        assertEquals(2, seen)
        assertTrue(Voice.dress(cfg, "Listo", true, ContactState(lastBot = now, sinceHint = 2), now, "no entiendo nada").contains("*menu*"))
    }

    @Test fun siElCerebroPideEscribirMandaLosPasos() =
        assertTrue(Voice.expand(cfg, "Escriba *INSTALAR TIENDA* y le mandamos los pasos").contains("7561199"))

    /** Lo que pasó el 31-12: «Hola mi amor» lo derivó y después no contestó «No me funciona xuper». */
    @Test fun unSaludoNoDejaCalladoABoxi() {
        val c = cfg.deepCopy().also { it.aiOn = true }
        for (t in listOf("Hola mi amor", "buenas, una consulta", "hola como esta todo")) {
            val p = ReplyPlanner.plan(c, t, false, ContactState(), now)
            assertTrue(t, p is Plan.Send && p.result.kind == ReplyKind.MENU)
        }
        val waiting = ContactState(silenced = true, waiting = true, lastBot = now - 60_000)
        val r = (ReplyPlanner.plan(c, "No me funciona xuper", false, waiting, now) as Plan.Send).result.reply
        assertTrue(r, r.contains("¿Tiene instalada nuestra tienda"))
        assertTrue(ReplyPlanner.plan(c, "ok gracias", false, waiting, now) is Plan.Skip)
        // Si ya entraste tú, silencio total.
        assertTrue(ReplyPlanner.plan(c, "No me funciona xuper", false, ContactState(silenced = true, attending = true), now) is Plan.Skip)
        val h = Voice.handOff(c, false, ContactState(), now)
        assertTrue(h, h.contains("asistente virtual") && h.contains("fuera de horario"))
    }

    @Test fun elMenuVaEnOrdenYDeUsted() {
        val c = cfg.deepCopy().also { it.outro = "Si necesitas más información, escribe *0* y espera: una persona te responderá." }
        val m = c.menu()
        assertEquals(listOf("1", "2", "3", "4", "5", "0"), Regex("\n\\*(\\d+)\\* ·").findAll(m).map { it.groupValues[1] }.toList())
        assertTrue(m, m.endsWith("Si necesita más información, escriba *0* y espere: una persona le responderá."))
    }

    @Test fun ofreceLosPlanesYNoLosPasos() {
        val c = cfg.deepCopy().also { it.aiOn = true }
        for (t in listOf("quiero que me instalen la tienda y me ayuden si algo falla", "me la pueden instalar ustedes por favor?")) {
            val r = (ReplyPlanner.plan(c, t, true, ContactState(), now) as Plan.Send).result.reply
            assertTrue(r, r.contains("\$20.000") && r.contains("\$30.000") && !r.contains("7561199"))
        }
        val d = (ReplyPlanner.plan(c, "me hace un descuento en el tv box? esta muy caro", true, ContactState(), now) as Plan.Send).result.reply
        assertTrue(d, d.contains("precios son fijos") && d.contains("\$34.990"))
        assertTrue(Matcher.match(c, "como instalar la tienda", true).reply.contains("7561199"))
    }

    @Test fun siempreDeUsted() {
        assertEquals(
            "Primero, verifique si Downloader tiene actualizaciones y actualícelo. Si sigue igual, escriba *0* y le ayudamos. Limpie la carpeta de su equipo.",
            Formal.of("Primero, verifica si Downloader tiene actualizaciones y actualízalo. Si sigue igual, escribe *0* y te ayudamos. Limpia la carpeta de tu equipo."))
        assertEquals("1. Vaya a Ajustes.\n2. Busque Descargas. ¿Tiene la tienda?", Formal.of("1. Ve a Ajustes.\n2. Busca Descargas. ¿Tienes la tienda?"))
        val ok = "¿Tiene instalada nuestra tienda en el equipo? Abra la tienda y, si no abre, escriba *0*."
        assertEquals(ok, Formal.of(ok))
    }

    @Test fun lePreguntanPorOtrasAplicaciones() {
        for (t in listOf("hay otras aplicaciones?", "que apps tienen")) assertTrue(t, Matcher.match(cfg, t, true).reply.contains("están en la tienda"))
    }

    /** El cerebro recibe primero qué hacer si falla una app, y no los pasos largos que lo confundían. */
    @Test fun elCerebroNoRecibeLosPasosLargos() {
        val k = Knowledge.text(cfg)
        assertTrue(k.indexOf("SI FALLA UNA APLICACIÓN") in 0..60)
        assertFalse(k.contains("En el cuadro de texto escriba"))
        assertTrue(k.contains("pídele que escriba *INSTALAR LA TIENDA*"))
        java.io.File("build").mkdirs()
        java.io.File("build/sabe.txt").writeText(k)
    }

    @Test fun downloaderNoCargaTieneSuSolucion() {
        for (t in listOf("no me carga el downloader", "DOWNLOADER NO CARGA", "se queda conectando", "el downloader se queda pegado"))
            assertTrue(t, Matcher.match(cfg, t, true).reply.contains("Actualice Downloader"))
    }

    @Test fun cargarDosVecesNoDuplica() {
        val c = cfg.deepCopy().also { SbcContent.apply(it) }
        assertEquals(cfg.options.size, c.options.size)
        assertEquals(cfg.services.size, c.services.size)
        assertTrue(ConfigCheck.check(c).joinToString { it.text }, ConfigCheck.check(c).isEmpty())
        assertTrue(Knowledge.text(c).length < Knowledge.MAX)
    }

    @Test fun conservaLaMensualidadIptv() = assertTrue(cfg.priceList().contains("*NexumID IPTV*: \$3.000"))

    @Test fun sabadoCerrado() {
        assertEquals("de lunes a viernes, 9:00 a 21:00", cfg.hoursText())
        val sat = Calendar.getInstance().apply { set(2026, Calendar.DECEMBER, 19, 12, 0) }
        assertFalse(cfg.isOpen(sat))
    }
}
