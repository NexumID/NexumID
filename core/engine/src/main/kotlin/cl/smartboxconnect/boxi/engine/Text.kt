package cl.smartboxconnect.boxi.engine

import java.text.Normalizer

/** Utilidades de texto compartidas por todo el motor. */
object Text {

    private val MARKS = Regex("\\p{M}+")
    private val NOT_ALNUM = Regex("[^a-z0-9]+")
    private val SPACES = Regex(" +")

    /**
     * Deja un texto listo para comparar: sin tildes, sin emojis ni signos,
     * en minúsculas y con un solo espacio entre palabras.
     * "¡Hola! ¿Cuánto vale el TV-Box?" → "hola cuanto vale el tv box"
     */
    fun norm(text: String?): String {
        if (text == null) return ""
        return Normalizer.normalize(text, Normalizer.Form.NFD)
            .replace(MARKS, "")
            .replace("️", "")
            .replace("⃣", "")
            .lowercase()
            .replace(NOT_ALNUM, " ")
            .trim()
            .replace(SPACES, " ")
    }

    /** ¿El mensaje contiene la palabra o frase completa? (no corta palabras a la mitad) */
    fun hasWord(normalizedMessage: String, word: String): Boolean {
        val w = norm(word)
        if (w.isEmpty()) return false
        return " $normalizedMessage ".contains(" $w ")
    }

    /** Separa una lista escrita con comas: "precio, valor ,  costo" → [precio, valor, costo] */
    fun splitList(list: String?): List<String> =
        list.orEmpty().split(',').map { it.trim() }.filter { it.isNotEmpty() }

    fun isDigits(text: String): Boolean = text.isNotEmpty() && text.all { it in '0'..'9' }
}
