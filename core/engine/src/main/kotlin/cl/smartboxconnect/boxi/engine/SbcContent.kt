package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption
import cl.smartboxconnect.boxi.engine.model.Service

/** Precios, horario, pasos y políticas de Smart Box Connect, listos para cargar en Boxi. */
object SbcContent {

    /** Súbelo cuando cambie el contenido: la app ofrece cargarlo de nuevo. */
    const val VERSION = 8

    private const val OLD_ACCESS_NOTE = "pago único, la instala usted con nuestros pasos"
    private const val ACCESS_NOTE = "pago único, la instala usted con nuestros pasos; gratis si su equipo es de Smart Box Connect"

    private const val OLD_BOX_NOTE = "modelo disponible se consulta por WhatsApp"
    private const val BOX_NOTE = "viene listo para usar: nuestras aplicaciones instaladas y la tienda con acceso libre. Modelo disponible se consulta"

    private const val FREE = "✅ *¿Ya es cliente y tiene un equipo comprado con nosotros?* El acceso a la tienda es *gratis, sin costo*."

    private const val INTRO = "{saludo} 👋 Soy *Boxi*, asistente virtual de Smart Box Connect.\n" +
        "Yo le atenderé y trataré de resolver sus dudas, problemas o consultas."

    /** Las que más nombran los clientes. Cualquier otra se busca en la tienda. */
    private val APP_NAMES = listOf("xuper", "chile tv", "youtube", "epic mas")

    fun services() = mutableListOf(
        Service("TV Box", BOX_NOTE, "34990"),
        Service("Instalación de apps", "no incluye soporte posventa", "6000"),
        Service("Solo acceso a la tienda", ACCESS_NOTE, "5000"),
        Service("Tienda de aplicaciones", "la instalamos y le enseñamos a usarla", "10000"),
        Service("Tienda + soporte remoto", "con ayuda técnica a distancia", "20000"),
        Service("Sistema completo SBC", "sistema optimizado, apps, tienda y soporte remoto", "30000"),
    )

    private const val PRICES = "Estos son nuestros precios:\n\n{precios}\n\n" +
        FREE + "\n" +
        "🏠 La visita a domicilio se cobra aparte y el valor se acuerda según el sector.\n\n" +
        "¿No sabe cuál le conviene? Escriba *0* y le ayudamos."

    private const val HOURS = "Atendemos {horario}.\nSábados, domingos y festivos respondemos según disponibilidad del técnico."

    private const val T_INSTALLED = "Que se la instalemos"
    private const val T_DISCOUNT = "Descuento"

    /** Aquí se cierra la venta: se contesta siempre lo mismo, sin pasar por el cerebro. */
    val ALWAYS_FIXED = listOf(T_INSTALLED, T_DISCOUNT)

    private const val INSTALLED = "Claro, se la instalamos nosotros. Puede elegir:\n\n" +
        "• *Tienda de aplicaciones: {precio:Tienda de aplicaciones}*\nInstalamos la tienda y le enseñamos a usarla.\n\n" +
        "• *Tienda + soporte remoto: {precio:Tienda + soporte remoto}*\nLo anterior y, si algo falla, un técnico le ayuda a distancia cuando usted lo autoriza.\n\n" +
        "• *Sistema completo SBC: {precio:Sistema completo SBC}*\nSistema optimizado, aplicaciones, tienda y soporte remoto. Todo listo para usar.\n\n" +
        "🏠 La visita a domicilio se cobra aparte, según el sector.\n" +
        "✅ Si su equipo lo compró con nosotros, avísenos: la tienda es gratis y tiene garantía con soporte de nuestras aplicaciones.\n\n" +
        "¿Cuál le acomoda? Para coordinar escriba *0* y le atiende un técnico."

    private const val DISCOUNT = "Entiendo. Nuestros precios son fijos. El TV Box de {precio:TV Box} viene listo para usar: con nuestras aplicaciones instaladas, la tienda con acceso libre y garantía con soporte.\n\n" +
        "Si quiere conversarlo con una persona, escriba *0*."

    private const val APP_FAILS = "Lamento el inconveniente. Lo más probable es que la aplicación necesite una actualización, y eso se hace desde nuestra tienda.\n\n" +
        "¿Tiene instalada nuestra tienda en el equipo?"

    const val INSTALL = FREE + "\nSi no, el acceso tiene un pago único: escriba *PRECIOS* para ver el valor.\n\n" +
        "Le explico paso a paso cómo instalarla 👇\n\n" +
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
        "¿Se queda conectando o no carga? Escriba *DOWNLOADER NO CARGA*.\n" +
        "¿Se perdió? Dígame en qué número quedó y qué ve en la pantalla."

    const val STUCK = "Si Downloader se queda conectando o no carga, haga esto en orden 👇\n\n" +
        "*1. Actualice Downloader*\n" +
        "Abra la Play Store, busque Downloader y vea si aparece el botón Actualizar. Si aparece, presiónelo. Después abra Downloader y pruebe de nuevo.\n\n" +
        "*2. Si ya estaba actualizado, limpie las descargas*\n" +
        "Abra la carpeta de descargas del equipo y elimine los archivos de instalación antiguos. Ocupan espacio y pueden impedir la descarga. No borre fotos ni videos que quiera conservar. Después pruebe de nuevo.\n\n" +
        "*3. Si sigue igual*\n" +
        "Escriba *0* y le atiende un técnico."

    private const val APPS = "Sí. Todas nuestras aplicaciones están en la tienda: ahí las ve, las instala y las actualiza usted mismo.\n\n" +
        FREE + "\n\n" +
        "Para instalarla escriba *INSTALAR TIENDA*. Si busca una aplicación y no la encuentra ahí, escriba *0* y lo vemos."

    const val NOTES = "SI FALLA UNA APLICACIÓN (es lo que más preguntan)\n" +
        "Vale para cualquier aplicación que nombre el cliente, aunque no la conozcas (la principal es Xuper; también Chile TV, YouTube, Epic Más y otras): no funciona, no abre, no carga, se cae, se pega o pide actualizar.\n" +
        "Todas nuestras aplicaciones están en la tienda, y casi siempre se arregla actualizándola ahí. Sigue este orden:\n" +
        "1. Lo primero es preguntar: ¿Tiene instalada nuestra tienda en el equipo?\n" +
        "2. Si la tiene: que la abra, busque esa aplicación, la actualice y la abra de nuevo.\n" +
        "3. Si no la tiene o no sabe: que escriba *INSTALAR TIENDA*.\n" +
        "4. Si ya la actualizó y sigue igual: lo ve una persona.\n" +
        "En este caso no hables de Downloader ni de códigos.\n" +
        "Ejemplo. Cliente: hola, xuper no me funciona hace 2 semanas. Respuesta: Lamento el inconveniente. Lo más probable es que Xuper necesite una actualización, y eso se hace desde nuestra tienda. ¿Tiene instalada nuestra tienda en el equipo?\n\n" +
        "SI PREGUNTAN QUÉ APLICACIONES HAY O SI HAY OTRAS\n" +
        "Sí hay más: todas están en la tienda, y ahí mismo se instalan y se actualizan. Las más pedidas son Xuper, Chile TV, YouTube y Epic Más. Si pregunta por otra, que la busque en la tienda; si no la encuentra, lo ve una persona.\n\n" +
        "TIENDA\n" +
        "Es como la Play Store, pero nuestra: ahí se encuentran nuestras aplicaciones y se actualizan.\n" +
        "REGLA: cuando hables del precio, del acceso o de cómo instalarla, di que si ya es cliente y tiene un equipo comprado con nosotros, el acceso es gratis, sin costo. Si no, se paga. Antes de dar el precio, pregunta: ¿Su equipo lo compró con nosotros?\n" +
        "Si necesita instalarla, pídele que escriba *INSTALAR TIENDA*: recibirá los pasos completos.\n" +
        "7561199 es solo para descargar la tienda en Downloader. El código de acceso es otro, sirve para un solo equipo y lo entrega una persona.\n\n" +
        "QUÉ RECOMENDAR\n" +
        "Solo quiere aplicaciones: Instalación de apps. Avisa siempre que no incluye soporte posventa.\n" +
        "Quiere la tienda y se atreve solo: Solo acceso a la tienda.\n" +
        "Quiere que se la instalen y le enseñen: Tienda de aplicaciones.\n" +
        "Quiere además ayuda a distancia: Tienda + soporte remoto. Un técnico maneja el equipo por internet, solo cuando el cliente lo autoriza.\n" +
        "Quiere todo listo: Sistema completo SBC.\n" +
        "Si pide que se la instalen o que le ayuden cuando algo falle, ofrece estos planes con su precio; no le mandes los pasos para hacerlo solo.\n" +
        "Si pide descuento: los precios son fijos. Dilo con amabilidad y cuenta qué incluye.\n" +
        "Trata siempre de usted: \"escriba\", \"abra\", \"su equipo\". Nunca \"escribe\", \"abre\" ni \"tu equipo\".\n\n" +
        "TV BOX\n" +
        "REGLA: cuando pregunten por el TV Box, di que viene con todo instalado: nuestras aplicaciones y la tienda con acceso libre, sin pagar aparte. Nunca digas que el precio incluye solo el equipo. Lo único que se cobra aparte es la visita a domicilio, si la pide.\n" +
        "Los modelos van cambiando: el disponible lo confirma una persona. Los equipos comprados con nosotros tienen garantía con soporte de nuestras aplicaciones y nuestra tienda.\n\n" +
        "DOMICILIO\n" +
        "Se cobra aparte y el valor se acuerda según el sector: no des un monto. Zona habitual: de Rengo a San Francisco de Mostazal. Fuera de esa zona depende de la disponibilidad del técnico. Pregunta la comuna.\n\n" +
        "SI DOWNLOADER SE QUEDA CONECTANDO O NO CARGA\n" +
        "No hables de aplicaciones desconocidas: ese permiso es para instalar, no para descargar. Sigue este orden, un paso a la vez, y pregunta si funcionó. " +
        "Primero: ver en la Play Store si Downloader tiene una actualización pendiente y actualizarlo. " +
        "Segundo, si ya está actualizado: limpiar la carpeta de descargas del equipo, porque puede estar saturado. " +
        "Tercero, si sigue igual: lo ve una persona.\n\n" +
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
        c.services.filter { it.note == OLD_ACCESS_NOTE }.forEach { it.note = ACCESS_NOTE }
        c.services.filter { it.note == OLD_BOX_NOTE }.forEach { it.note = BOX_NOTE }
        c.openAt = "9:00"; c.closeAt = "21:00"; c.saturdays = false; c.sundays = false

        if (prices != null) prices.reply = PRICES
        else c.options.add(BotOption(nextCode(c), "Precios", "precio, precios, cuanto cuesta, cuanto vale, valor", PRICES))

        c.options.firstOrNull { Text.norm(it.title).startsWith("horario") }?.reply = HOURS
        c.options.flatMap { it.subs }.firstOrNull { Text.norm(it.title).startsWith("otra aplicacion") }?.let {
            it.reply = APP_FAILS
            // Para que lo entienda también sin el cerebro: «xuper no me funciona» llega directo aquí.
            val known = Text.splitList(it.keywords).map { k -> Text.norm(k) }
            it.keywords = (Text.splitList(it.keywords) + (APP_NAMES + listOf("shuper", "super tv", "chiletv", "you tube", "epic", "aplicacion", "aplicaciones", "app"))
                .filter { k -> Text.norm(k) !in known }).joinToString(", ")
            it.mode = AfterReply.CONTINUE
        }
        if (c.options.none { Text.norm(it.title) == "instalar la tienda" }) {
            c.options.add(BotOption(nextCode(c), "Instalar la tienda",
                "instalar tienda, instalar la tienda, descargar la tienda, bajar la tienda, tienda nueva, downloader", INSTALL))
        }
        c.options.firstOrNull { Text.norm(it.title) == "instalar la tienda" }?.reply = INSTALL
        if (c.options.none { Text.norm(it.title) == "downloader no carga" }) {
            c.options.add(BotOption("", "Downloader no carga",
                "downloader no carga, downloader no me carga, no carga downloader, no carga el downloader, no me carga downloader, no me carga el downloader, " +
                    "downloader se queda, downloader queda conectando, se queda conectando, queda conectando, no descarga la tienda, no baja la tienda", STUCK))
        }
        if (c.options.none { Text.norm(it.title) == "que aplicaciones hay" }) {
            c.options.add(BotOption("", "Qué aplicaciones hay",
                "que aplicaciones tienen, que aplicaciones hay, que apps tienen, que apps hay, otras aplicaciones, otras apps, mas aplicaciones, mas apps, " +
                    APP_NAMES.joinToString(", ") { a -> "tienen $a, tiene $a, viene con $a, trae $a, hay $a" }, APPS))
        }
        for ((title, words, reply) in listOf(
            Triple(T_INSTALLED, "que me instalen, me instalen, me instalan, me la instalan, me la instalen, me lo instalan, me lo instalen, instalen la tienda, instalan la tienda, " +
                "me la pueden instalar, me pueden instalar, me puede instalar, soporte remoto, ayuda a distancia, soporte a distancia", INSTALLED),
            Triple(T_DISCOUNT, "descuento, descuentos, rebaja, rebajas, mas barato, muy caro, esta caro, un poco caro, ultimo precio, menos precio", DISCOUNT),
        )) if (c.options.none { it.title == title }) c.options.add(BotOption("", title, words, reply))
        c.aiNotes = NOTES

        // Trato de usted, solo en los textos que nunca cambiaste.
        c.intro = INTRO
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
