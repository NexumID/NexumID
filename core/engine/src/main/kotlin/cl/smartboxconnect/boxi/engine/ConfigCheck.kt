package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption

/** Revisa la configuración y avisa de choques antes de que confundan a un cliente. */
object ConfigCheck {

    data class Warning(val text: String)

    fun check(cfg: BotConfig): List<Warning> {
        val out = mutableListOf<Warning>()
        val humanCodes = Text.splitList(cfg.humanWords).map { Text.norm(it) }.filter { Text.isDigits(it) }

        // Números repetidos en el menú
        cfg.options.filter { it.code.isNotBlank() }.groupBy { it.code.trim() }
            .filter { it.value.size > 1 }
            .forEach { (code, list) ->
                out += Warning("El número $code lo usan ${list.joinToString(" y ") { "«${it.title}»" }}.")
            }
        cfg.options.filter { Text.norm(it.code) in humanCodes }.forEach {
            out += Warning("«${it.title}» usa el número ${it.code}, que es el de hablar con una persona.")
        }
        for (o in cfg.options) {
            o.subs.filter { it.code.isNotBlank() }.groupBy { it.code.trim() }.filter { it.value.size > 1 }
                .forEach { (code, _) -> out += Warning("En el submenú de «${o.title}» el número $code está repetido.") }
            if (o.hasSubs && o.mode != cl.smartboxconnect.boxi.engine.model.AfterReply.CONTINUE) {
                out += Warning("«${o.title}» tiene submenú: «lo atiendo yo» y «solo esta respuesta» no se aplican en la opción principal, sino en cada sub-opción.")
            }
        }

        // Palabras clave repetidas en distintas respuestas
        val owners = linkedMapOf<String, MutableList<String>>()
        fun collect(o: BotOption, name: String) {
            for (kw in Text.splitList(o.keywords)) {
                val n = Text.norm(kw)
                if (n.isNotEmpty()) owners.getOrPut(n) { mutableListOf() }.add(name)
            }
        }
        for (o in cfg.options) {
            collect(o, o.title.ifBlank { "Opción ${o.code}" })
            for (s in o.subs) collect(s, "${o.title} › ${s.title}")
        }
        owners.filter { it.value.distinct().size > 1 }.forEach { (kw, names) ->
            out += Warning("«$kw» está en ${names.distinct().joinToString(" y ") { "«$it»" }}. Gana la palabra más larga del mensaje; si empatan, gana la primera.")
        }

        // Palabras que nunca funcionan
        for (o in cfg.options) for (kw in Text.splitList(o.keywords)) {
            if (Text.norm(kw) in setOf("hola", "buenas", "buenos dias", "buenas tardes", "buenas noches")) {
                out += Warning("«$kw» en «${o.title}» no se usa: los saludos siempre muestran el menú.")
            }
        }
        if (cfg.agendaOn && cfg.agendaCode.isNotBlank()) {
            val ac = cfg.agendaCode.trim()
            cfg.options.filter { it.code.trim() == ac }.forEach {
                out += Warning("El número $ac es el de la agenda y también lo usa «${it.title}».")
            }
            if (Text.norm(ac) in humanCodes) out += Warning("El número $ac es el de la agenda y también el de hablar con una persona.")
        }
        if (cfg.options.none { Text.isDigits(it.code.trim()) }) {
            out += Warning("Ninguna respuesta tiene número: el menú sale vacío.")
        }
        return out
    }
}
