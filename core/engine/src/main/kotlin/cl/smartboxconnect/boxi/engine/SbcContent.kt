package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption
import cl.smartboxconnect.boxi.engine.model.Service

/** Precios, horario, pasos y políticas de Smart Box Connect, listos para cargar en Boxi. */
object SbcContent {

    fun services() = mutableListOf(
        Service("TV Box", "modelo disponible se consulta por WhatsApp", "34990"),
        Service("Instalación de apps", "no incluye soporte posventa", "6000"),
        Service("Solo acceso a la tienda", "pago único, la instala usted con nuestros pasos", "5000"),
        Service("Tienda de aplicaciones", "la instalamos y le enseñamos a usarla", "10000"),
        Service("Tienda + soporte remoto", "con ayuda técnica a distancia", "20000"),
        Service("Sistema completo SBC", "sistema optimizado, apps, tienda y soporte remoto", "30000"),
    )

    private const val PRICES = "Estos son nuestros precios:\n\n{precios}\n\n" +
        "✅ Si su equipo lo compró con Smart Box Connect, la tienda es gratis.\n" +
        "🏠 La visita a domicilio se cobra aparte y el valor se acuerda según el sector.\n\n" +
        "¿No sabe cuál le conviene? Escriba *0* y le ayudamos."

    private const val HOURS = "Atendemos {horario}.\nSábados, domingos y festivos respondemos según disponibilidad del técnico."

    private const val APP_FAILS = "Casi siempre se soluciona actualizando la aplicación.\n\n" +
        "*¿Tiene instalada nuestra tienda?*\n" +
        "• *Sí:* abra la tienda, busque la aplicación y presione Actualizar. Después ábrala de nuevo.\n" +
        "• *No, o no sabe:* escriba *INSTALAR TIENDA* y le mandamos los pasos.\n\n" +
        "Si actualizó y sigue igual, escriba *0* y le atiende un técnico."

    const val INSTALL = "Le explico paso a paso 👇\n\n" +
        "*Parte 1: instalar Downloader*\n_Es una aplicación gratuita que sirve para descargar nuestra tienda._\n" +
        "1. Encienda su TV Box y revise que tenga internet.\n" +
        "2. Abra la Play Store.\n" +
        "3. En el buscador escriba: Downloader\n" +
        "4. Selecciónela y presione Instalar.\n" +
        "5. Cuando termine, presione Abrir.\n" +
        "6. Si pide permisos, presione Permitir.\n\n" +
        "*Parte 2: descargar la tienda*\n" +
        "7. En el cuadro de texto escriba: *7561199*\n" +
        "8. Presione Ir (puede decir Go).\n" +
        "9. Espere a que termine. No apague el equipo.\n\n" +
        "*Parte 3: instalar la tienda*\n" +
        "10. Si avisa sobre aplicaciones desconocidas, presione Configuración y active el permiso para Downloader. Es normal.\n" +
        "11. Vuelva atrás con el control remoto.\n" +
        "12. Presione Instalar.\n" +
        "13. Cuando termine, presione Abrir.\n" +
        "14. Si la tienda pide un código de acceso, escriba *0* y se lo entregamos. Es personal y distinto del 7561199.\n\n" +
        "¿Se perdió? Dígame en qué número quedó y qué ve en la pantalla."

    const val NOTES = "TIENDA\n" +
        "Es como la Play Store, pero nuestra: ahí se encuentran nuestras aplicaciones y se actualizan.\n" +
        "Es gratis si el equipo lo compró con Smart Box Connect. Si no, se paga. Antes de dar el precio, pregunta: ¿Su equipo lo compró con nosotros?\n" +
        "Si necesita instalarla, pídele que escriba *INSTALAR TIENDA*: recibirá los pasos completos.\n" +
        "7561199 es solo para descargar la tienda en Downloader. El código de acceso es otro, sirve para un solo equipo y lo entrega una persona.\n\n" +
        "QUÉ RECOMENDAR\n" +
        "Solo quiere aplicaciones: Instalación de apps. Avisa siempre que no incluye soporte posventa.\n" +
        "Quiere la tienda y se atreve solo: Solo acceso a la tienda.\n" +
        "Quiere que se la instalen y le enseñen: Tienda de aplicaciones.\n" +
        "Quiere además ayuda a distancia: Tienda + soporte remoto. Un técnico maneja el equipo por internet, solo cuando el cliente lo autoriza.\n" +
        "Quiere todo listo: Sistema completo SBC.\n\n" +
        "TV BOX\n" +
        "Los modelos van cambiando: el disponible lo confirma una persona. Los equipos comprados con nosotros tienen garantía con soporte de nuestras aplicaciones y nuestra tienda.\n\n" +
        "DOMICILIO\n" +
        "Se cobra aparte y el valor se acuerda según el sector: no des un monto. Zona habitual: de Rengo a San Francisco de Mostazal. Fuera de esa zona depende de la disponibilidad del técnico. Pregunta la comuna.\n\n" +
        "SI FALLA UNA APLICACIÓN\n" +
        "Casi siempre está desactualizada. Pregunta si tiene nuestra tienda. Si la tiene, que la abra, busque la aplicación y la actualice. Si actualizó y sigue fallando, lo ve una persona.\n\n" +
        "FINES DE SEMANA\n" +
        "Sábados, domingos y festivos se responde según disponibilidad del técnico.\n\n" +
        "WhatsApp de soporte: +56 9 2609 7948"

    private val IPTV = Regex("NexumID IPTV: *\\$ *([\\d.]+)")

    /** Se puede repetir. No toca a quién no responde, la agenda ni las demás respuestas. */
    fun apply(c: BotConfig) {
        val prices = c.options.firstOrNull { Text.norm(it.title).startsWith("precio") }
        val iptv = prices?.let { IPTV.find(it.reply)?.groupValues?.get(1) }
        if (c.services.isEmpty()) {
            c.services.addAll(services())
            // La mensualidad que ya tenías escrita en tu respuesta de precios se conserva.
            if (iptv != null) c.services.add(Service("NexumID IPTV", "mensual", iptv.filter { it.isDigit() }))
        }
        c.openAt = "9:00"; c.closeAt = "21:00"; c.saturdays = false; c.sundays = false

        if (prices != null) prices.reply = PRICES
        else c.options.add(BotOption(nextCode(c), "Precios", "precio, precios, cuanto cuesta, cuanto vale, valor", PRICES))

        c.options.firstOrNull { Text.norm(it.title).startsWith("horario") }?.reply = HOURS
        c.options.flatMap { it.subs }.firstOrNull { Text.norm(it.title).startsWith("otra aplicacion") }?.let {
            it.reply = APP_FAILS
            it.mode = AfterReply.CONTINUE
        }
        if (c.options.none { Text.norm(it.title) == "instalar la tienda" }) {
            c.options.add(BotOption(nextCode(c), "Instalar la tienda",
                "instalar tienda, instalar la tienda, descargar la tienda, bajar la tienda, tienda nueva, downloader", INSTALL))
        }
        c.aiNotes = NOTES

        // Trato de usted, solo en los textos que nunca cambiaste.
        val d = Defaults.config()
        if (c.outro == d.outro) c.outro = "Si necesita más información, escriba *0* y espere: una persona le responderá en cuanto esté disponible ({horario})."
        if (c.footer == d.footer) c.footer = "🤖 Respuesta automática. Escriba *menu* para ver las opciones o *0* para hablar con una persona."
        if (c.humanReply == d.humanReply) c.humanReply = "Listo ✅ Ya avisamos a nuestro equipo. Por favor espere: una persona le contestará lo antes posible. No hace falta que vuelva a escribir."
    }

    private fun nextCode(c: BotConfig): String {
        val used = c.options.map { it.code.trim() } + c.agendaCode.trim() + c.humanCode()
        return (1..99).first { it.toString() !in used }.toString()
    }
}
