package cl.smartboxconnect.boxi.engine

/** Pasa a «usted» lo que el cerebro escribe de «tú», aunque se le pida que no. */
object Formal {

    private val WORDS = mapOf(
        "tienes" to "tiene", "puedes" to "puede", "quieres" to "quiere", "necesitas" to "necesita", "sabes" to "sabe", "debes" to "debe",
        "estás" to "está", "eres" to "es", "deseas" to "desea", "prefieres" to "prefiere", "compraste" to "compró", "actualizaste" to "actualizó",
        "instalaste" to "instaló", "uses" to "use", "usas" to "usa", "ves" to "ve", "quieras" to "quiera", "tengas" to "tenga", "puedas" to "pueda",
        "tu" to "su", "tus" to "sus", "te" to "le", "contigo" to "con usted", "ti" to "usted", "tú" to "usted",
        "actualízalo" to "actualícelo", "actualízala" to "actualícela", "ábrela" to "ábrala", "ábrelo" to "ábralo", "búscala" to "búsquela",
        "instálala" to "instálela", "instálalo" to "instálelo", "reinícialo" to "reinícielo", "avísame" to "avíseme", "avísanos" to "avísenos",
        "dime" to "dígame", "dinos" to "díganos", "cuéntame" to "cuénteme", "escríbenos" to "escríbanos", "asegúrate" to "asegúrese",
    )

    /** Órdenes: solo al comienzo de una frase o después de «y», «luego»… porque «si sigue igual» no es una orden. */
    private val ORDERS = mapOf(
        "verifica" to "verifique", "revisa" to "revise", "intenta" to "intente", "sigue" to "siga", "busca" to "busque", "selecciona" to "seleccione",
        "elimina" to "elimine", "borra" to "borre", "abre" to "abra", "actualiza" to "actualice", "limpia" to "limpie", "prueba" to "pruebe",
        "presiona" to "presione", "toca" to "toque", "instala" to "instale", "descarga" to "descargue", "escribe" to "escriba", "ve" to "vaya",
        "entra" to "entre", "espera" to "espere", "reinicia" to "reinicie", "conecta" to "conecte", "desconecta" to "desconecte", "ingresa" to "ingrese",
        "vuelve" to "vuelva", "pide" to "pida", "cierra" to "cierre", "haz" to "haga",
    )

    private val WORD = Regex("(?<!\\p{L})(${WORDS.keys.joinToString("|")})(?!\\p{L})", RegexOption.IGNORE_CASE)
    private val ORDER = Regex("(^|[.!?:,;)\\n•-]\\s*|(?<!\\p{L})(?:y|luego|después|primero|entonces|por favor)[,]?\\s+)(${ORDERS.keys.joinToString("|")})(?!\\p{L})", RegexOption.IGNORE_CASE)

    fun of(text: String): String {
        val a = WORD.replace(text) { like(it.value, WORDS.getValue(it.value.lowercase())) }
        return ORDER.replace(a) { it.groupValues[1] + like(it.groupValues[2], ORDERS.getValue(it.groupValues[2].lowercase())) }
    }

    private fun like(old: String, new: String) = if (old[0].isUpperCase()) new.replaceFirstChar { it.uppercase() } else new
}
