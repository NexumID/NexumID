package cl.smartboxconnect.boxi.engine

/**
 * Detecta mensajes que parecen un código de activación, una MAC o un usuario:
 * esos los atiendes tú, así que Boxi no responde y te avisa.
 */
object CodeDetector {

    private val CODE_WORD =
        Regex(".*\\b(codigo|code|cod|clave|usuario|user|mac|id|pin|activacion|activar|serial|serie)\\b.*")
    private val HAS_DIGIT = Regex(".*[0-9].*")
    private val MAC = Regex("(?i)([0-9a-f]{2}[:-]){5}[0-9a-f]{2}")

    fun looksLikeCode(text: String?): Boolean {
        val msg = Text.norm(text)
        if (msg.isEmpty()) return false
        val words = msg.split(' ')
        var allHaveDigits = true
        var withDigits = 0
        for (w in words) {
            val digit = w.matches(HAS_DIGIT)
            if (digit) withDigits++ else allHaveDigits = false
            // Palabra larga con números en un mensaje corto ("mi codigo es 48213")
            if (digit && w.length >= 5 && (words.size <= 6 || msg.matches(CODE_WORD))) return true
            if (digit && w.length >= 4 && msg.matches(CODE_WORD)) return true
        }
        // Solo números/letras mezclados en varias partes ("A1B2 C3D4")
        if (allHaveDigits && withDigits >= 2 && msg.replace(" ", "").length >= 6) return true
        return text.orEmpty().trim().matches(MAC)
    }
}
