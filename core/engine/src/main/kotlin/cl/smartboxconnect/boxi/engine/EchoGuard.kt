package cl.smartboxconnect.boxi.engine

import cl.smartboxconnect.boxi.engine.model.BotConfig

/**
 * Evita que Boxi se responda a sí mismo: WhatsApp a veces muestra en la notificación
 * el mensaje que Boxi acaba de enviar.
 */
class EchoGuard(private val maxRemembered: Int = 100) {

    private val sent = ArrayDeque<String>()

    @Synchronized
    fun rememberSent(text: String) {
        sent.addLast(Text.norm(text))
        while (sent.size > maxRemembered) sent.removeFirst()
    }

    @Synchronized
    fun wasSentByBoxi(text: String): Boolean = Text.norm(text) in sent

    /** ¿Este texto es una respuesta de Boxi (y no algo que escribiste tú)? */
    fun isBoxiText(cfg: BotConfig, text: String): Boolean {
        val msg = Text.norm(text)
        if (msg.isEmpty() || wasSentByBoxi(text)) return true
        if (msg.startsWith("no te entendi")) return true
        val footer = Text.norm(cfg.fill(cfg.footer))
        if (footer.isNotEmpty() && msg.contains(footer)) return true
        return knownReplies(cfg).any { r ->
            r.length >= 12 && (msg.startsWith(r) || (r.startsWith(msg) && msg.length > 20))
        }
    }

    companion object {
        /** ¿El mensaje que llegó es idéntico (o el comienzo) de una respuesta de Boxi? */
        fun isOwnReply(cfg: BotConfig, text: String): Boolean {
            val msg = Text.norm(text)
            if (msg.isEmpty()) return false
            return knownReplies(cfg).any { r ->
                r.isNotEmpty() && (r == msg || (r.startsWith(msg) && msg.length > 20))
            }
        }

        private fun knownReplies(cfg: BotConfig): List<String> = buildList {
            add(cfg.menu())
            add(cfg.fill(cfg.humanReply))
            add(cfg.fill(cfg.thanks))
            for (o in cfg.options) {
                add(cfg.fill(o.reply))
                if (o.hasSubs) add(cfg.submenu(o))
                for (s in o.subs) add(cfg.fill(s.reply))
            }
        }.map { Text.norm(it) }
    }
}
