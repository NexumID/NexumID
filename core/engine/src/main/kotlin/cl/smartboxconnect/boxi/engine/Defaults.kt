package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption

/** Textos de fábrica: los mismos del Boxi Bot 4.0.4. */
object Defaults {

    const val THANKS =
        "Fue un placer atenderte 😊 Cualquier consulta, no dudes en contactarnos. ¡Que tengas un excelente día!"

    fun config(): BotConfig = BotConfig(
        intro = "Hola 👋 Soy *Boxi*, el asistente virtual de Smartboxconnect. Mis respuestas son automáticas.",
        outro = "Si necesitas más información, escribe *0* y espera: una persona te responderá en cuanto esté disponible ({horario}).",
        footer = "🤖 Respuesta automática. Escribe *menu* para ver las opciones o *0* para hablar con una persona.",
        humanWords = "0, persona, humano, asesor, ejecutivo, hablar con alguien, atencion humana",
        humanReply = "Listo ✅ Ya avisamos a nuestro equipo. Por favor espera: una persona te contestará lo antes posible. No hace falta que vuelvas a escribir.",
        thanks = THANKS,
        options = mutableListOf(
            supportOption(),
            BotOption(
                code = "2",
                title = "Precios",
                keywords = "precio, precios, cuanto cuesta, cuanto vale, cuanto sale, cuanto es, valor, valores, costo, costos, tarifa, comprar, venden",
                reply = "Nuestros precios:\n📦 TV box: $34.990\n📺 NexumID IPTV: $3.000/mes\n🔧 Instalación de aplicaciones: $10.000 (el traslado a domicilio se cobra aparte según el lugar)\n\nTodos nuestros productos incluyen soporte por WhatsApp.",
            ),
            BotOption(
                code = "",
                title = "Prueba NexumID",
                keywords = "solicitar una prueba, prueba de nexumid, prueba gratis",
                reply = "Envíanos el código de tu app para poder realizar la activación a la brevedad.",
                mode = AfterReply.QUIET,
            ),
            BotOption(
                code = "3",
                title = "Horario",
                keywords = "horario, horarios, a que hora, abren, cierran, atienden, domingo, direccion, ubicacion, donde estan, donde quedan",
                reply = "Atendemos {horario} (no responderemos fuera de horario, por favor no insista). Domingo se responde durante el día, según disponibilidad.",
            ),
        ),
    )

    private fun supportOption() = BotOption(
        code = "1",
        title = "No me funciona la aplicación",
        keywords = "no funciona, no me funciona, no funcionan, no sirve, no abre, no carga, no anda, no se ve, no tengo señal, se cae, se corta, se pega, error, falla, fallando, bloqueo, bloqueos, bloqueado, bloquearon",
        reply = "Lamentamos el problema 😕",
        subQuestion = "¿Qué te falla? Responde con el número:",
        subs = mutableListOf(
            BotOption(
                code = "1",
                title = "TV box",
                keywords = "tv box, tvbox, box, no prende, no enciende, se reinicia, pantalla negra, sin imagen, no da imagen, control remoto, no conecta al wifi",
                reply = "Prueba esto con tu TV box:\n1. Desconéctalo de la corriente 30 segundos y vuelve a enchufarlo.\n2. Revisa que el cable HDMI esté bien puesto y que la tele esté en la entrada HDMI correcta.\n3. Revisa que esté conectado a tu wifi (Ajustes → Red).\n\nSi sigue igual, escribe *0* y te ayudamos.",
            ),
            BotOption(
                code = "2",
                title = "NexumID IPTV",
                keywords = "nexumid, nexum, iptv, canales, no cargan los canales, no carga la lista, se pega la imagen",
                reply = "Estamos lidiando con bloqueos a nivel nacional y con la actualización de versiones antiguas. No olvides eliminar las aplicaciones que ya no sirven y las que no usas.\n\nAquí tienes una imagen con los pasos a seguir:\nhttps://photos.app.goo.gl/Ce1RqqyNED1YHsDu5",
            ),
            BotOption(
                code = "3",
                title = "Otra aplicación",
                keywords = "otra app, otra aplicacion",
                reply = "Cuéntanos qué aplicación te falla y una persona te ayudará a la brevedad.",
                mode = AfterReply.HANDOFF,
            ),
        ),
    )
}
