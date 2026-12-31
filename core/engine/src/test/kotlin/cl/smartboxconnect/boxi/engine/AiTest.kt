package cl.smartboxconnect.boxi.engine

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class AiTest {

    private val now = 10_000_000_000L
    private val cfg = Defaults.config().also { it.aiOn = true }

    private fun asks(text: String, s: ContactState = ContactState(), on: Boolean = true) =
        ReplyPlanner.plan(cfg.copy(aiOn = on), text, true, s, now) is Plan.Ask

    @Test fun loLibreVaAlCerebro() {
        assertTrue(asks("puedo ver netflix en un tele antiguo?"))
        assertTrue(asks("compre un tv box la semana pasada y ahora no prende"))
        assertTrue(asks("nose cual es", ContactState(openSub = "1")))
    }

    @Test fun lasReglasSiguenIgual() {
        for (t in listOf("hola", "Hola buenas tardes", "1", "7", "opción 2", "menu", "0", "quiero hablar con un asesor", "precio", "gracias!!", "👍",
            "mi codigo es 4821", "quiero solicitar una prueba de nexumid para mi tele")) assertFalse(t, asks(t))
    }

    @Test fun despuesDelMenuNoSeQuedaCallado() = assertTrue(asks("tengo una duda con el equipo", ContactState(lastMenu = now - 60_000)))
    @Test fun calladoNoPregunta() = assertFalse(asks("tengo una duda con el equipo", ContactState(silenced = true)))
    @Test fun apagadoEsComoAntes() = assertFalse(asks("tengo una duda con el equipo", on = false))

    @Test fun siSoloCuentaSiVeniaConversando() {
        assertFalse(asks("si"))
        assertTrue(asks("si", ContactState(lastAi = now - 60_000)))
        assertFalse(asks("gracias", ContactState(lastAi = now - 60_000)))
    }

    @Test fun enPruebaSoloRespondeALosElegidos() {
        val c = Defaults.config()
        assertTrue(c.skips("+56 9 1234 5678"))
        c.testContacts = "Pareja, 912345678"
        assertFalse(c.skips("+56 9 1234 5678"))
        assertTrue(c.skips("+56 9 8765 4321"))
        c.testOnly = false
        assertFalse(c.skips("+56 9 8765 4321"))
    }

    @Test fun sabeTusPreciosYNotas() {
        val k = Knowledge.text(Defaults.config().also { it.aiNotes = "Local en Rancagua" })
        assertTrue(k.contains("\$34.990") && k.contains("Rancagua") && !k.contains("{horario}"))
    }
}
