package cl.smartboxconnect.boxi.engine.model

/** Un producto o servicio con su precio en pesos (solo números; vacío = se consulta). */
data class Service(var name: String = "", var note: String = "", var price: String = "") {
    val priceText: String
        get() {
            val n = price.filter { it.isDigit() }.trimStart('0')
            return if (n.isEmpty()) "se consulta" else "$" + n.reversed().chunked(3).joinToString(".").reversed()
        }
}
