package cl.smartboxconnect.boxi.engine.model

import cl.smartboxconnect.boxi.engine.Text

/**
 * Una respuesta del menú (o una sub-opción dentro de un submenú).
 *
 * @property code     número con que el cliente la elige ("1", "2"...). Vacío = no sale en el menú
 *                    y solo responde a sus palabras clave.
 * @property title    nombre que se ve en el menú.
 * @property keywords palabras o frases que la activan, separadas por comas.
 * @property reply    texto que Boxi envía.
 * @property mode     qué hace Boxi después de responder.
 * @property subQuestion pregunta del submenú (si tiene sub-opciones).
 * @property subs     sub-opciones ("¿Qué te falla? 1, 2, 3…").
 */
data class BotOption(
    var code: String = "",
    var title: String = "",
    var keywords: String = "",
    var reply: String = "",
    var mode: AfterReply = AfterReply.CONTINUE,
    var subQuestion: String = "",
    val subs: MutableList<BotOption> = mutableListOf(),
) {
    val hasSubs: Boolean get() = subs.isNotEmpty()

    /** Identificador estable para recordar en qué submenú está un cliente. */
    val id: String get() = code.trim().ifEmpty { "t:" + Text.norm(title) }

    /** "1 · Precios", "Precios" u "Opción 1". */
    val displayName: String
        get() {
            val c = code.trim()
            val t = title.trim()
            return when {
                t.isEmpty() -> "Opción $c"
                c.isEmpty() -> t
                else -> "$c · $t"
            }
        }

    fun deepCopy(): BotOption = copy(subs = subs.map { it.deepCopy() }.toMutableList())
}

/** Qué hace Boxi con ese cliente después de enviar la respuesta. */
enum class AfterReply {
    /** Sigue respondiendo normalmente. */
    CONTINUE,

    /** Responde, se calla unas horas y te avisa ("lo atiendo yo"). */
    HANDOFF,

    /** Responde solo esto y no vuelve a responderle hasta que toques «Ya lo atendí». */
    QUIET,
}
