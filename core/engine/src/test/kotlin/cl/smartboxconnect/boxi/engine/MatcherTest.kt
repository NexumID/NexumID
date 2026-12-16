package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

/** Corre con: ./gradlew :core:engine:test */
class MatcherTest {

    private val cfg = Defaults.config()

    private fun kind(text: String, sub: String? = null, c: BotConfig = cfg) = Matcher.match(c, text, true, sub).kind
    private fun label(text: String, sub: String? = null, c: BotConfig = cfg) = Matcher.match(c, text, true, sub).label

    @Test fun saludoMuestraMenu() = assertEquals(ReplyKind.MENU, kind("Hola"))
    @Test fun pedirMenu() = assertEquals(ReplyKind.MENU_ASKED, kind("menu"))
    @Test fun numeroAbreSubmenu() = assertEquals(ReplyKind.SUBMENU, kind("1"))
    @Test fun opcionConPalabra() = assertTrue(label("opción 2").contains("Precios"))
    @Test fun numeroDentroDeSubmenu() = assertTrue(label("2", sub = "1").contains("NexumID IPTV"))
    @Test fun noEntendioEnSubmenu() = assertEquals(ReplyKind.SUB_AGAIN, kind("nose", sub = "1"))
    @Test fun ceroEsPersona() = assertEquals(ReplyKind.HUMAN, kind("0"))
    @Test fun palabraDePersona() = assertEquals(ReplyKind.HUMAN, kind("quiero hablar con un asesor"))
    @Test fun gracias() = assertEquals(ReplyKind.IGNORE, kind("gracias!!"))
    @Test fun emoji() = assertEquals(ReplyKind.IGNORE, kind("👍"))
    @Test fun codigo() = assertEquals(ReplyKind.CODE, kind("mi codigo es 4821"))
    @Test fun mac() = assertEquals(ReplyKind.CODE, kind("A4:5E:60:C2:11:9F"))
    @Test fun precio() = assertTrue(label("cuanto vale el tv box?").contains("Precios"))

    /** Antes iba a Precios porque «tv box» estaba en las dos respuestas. */
    @Test fun tvBoxNoPrendeVaAlSoporte() {
        val old = Defaults.config().also { it.options[1].keywords += ", tv box, iptv, nexum, nexumid" }
        assertTrue(label("mi tv box no prende", c = old).contains("TV box"))
        assertTrue(label("precio del tv box", c = old).contains("Precios"))
    }

    @Test fun menuNoSeRepite() {
        val now = 10_000_000_000L
        val plan = ReplyPlanner.plan(cfg, "hola", true, ContactState(lastMenu = now - 60_000), now)
        assertTrue(plan is Plan.Skip)
    }

    @Test fun calladoSoloRespondePersona() {
        val now = 10_000_000_000L
        assertTrue(ReplyPlanner.plan(cfg, "hola", true, ContactState(silenced = true), now) is Plan.Skip)
        assertTrue(ReplyPlanner.plan(cfg, "0", true, ContactState(silenced = true), now) is Plan.Send)
    }

    @Test fun configuracionDeFabricaSinAvisos() = assertTrue(ConfigCheck.check(cfg).isEmpty())
}
