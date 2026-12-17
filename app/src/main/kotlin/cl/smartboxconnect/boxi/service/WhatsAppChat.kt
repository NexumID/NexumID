package cl.smartboxconnect.boxi.service

import android.app.Notification
import android.app.Person
import android.os.Build
import android.os.Bundle
import android.service.notification.StatusBarNotification

/** Cómo leer una notificación de WhatsApp: de quién es, si es grupo, si el mensaje es tuyo. */
object WhatsAppChat {

    val PACKAGES = setOf("com.whatsapp", "com.whatsapp.w4b")

    fun isWhatsApp(sbn: StatusBarNotification) = sbn.packageName in PACKAGES

    /** Nombre del chat como sale en WhatsApp, o null si la notificación no es de un chat. */
    fun contactOf(extras: Bundle): String? {
        val title = cleanName(extras.getCharSequence(Notification.EXTRA_TITLE)?.toString())
        if (title.isEmpty() || title == "WhatsApp" || title == "WhatsApp Business") return null
        return title
    }

    /** Con varios mensajes WhatsApp pone «David Guzman (3 mensajes)»: queda solo el nombre. */
    private val COUNT_SUFFIX = Regex("\\s*\\(\\d+\\s+(mensajes?|mensajes nuevos|messages?|new messages)\\)\\s*$", RegexOption.IGNORE_CASE)
    private val INVISIBLE = Regex("[\\u200E\\u200F\\u202A-\\u202E\\u2066-\\u2069]")

    fun cleanName(raw: String?): String =
        raw.orEmpty().replace(INVISIBLE, "").replace(COUNT_SUFFIX, "").trim()

    private fun chatId(sbn: StatusBarNotification, n: Notification): String = buildString {
        if (Build.VERSION.SDK_INT >= 26) n.shortcutId?.let { append(it).append(' ') }
        sbn.tag?.let { append(it) }
    }

    fun shortcutId(n: Notification): String? = if (Build.VERSION.SDK_INT >= 26) n.shortcutId else null

    /** Estados, difusiones y canales: nunca se responden. */
    fun isSpecial(sbn: StatusBarNotification, n: Notification): Boolean {
        val id = chatId(sbn, n)
        return id.contains("@broadcast") || id.contains("@newsletter")
    }

    fun isGroup(sbn: StatusBarNotification, n: Notification): Boolean {
        if (chatId(sbn, n).contains("@g.us")) return true
        val extras = n.extras
        if (Build.VERSION.SDK_INT >= 28 && extras.getBoolean(Notification.EXTRA_IS_GROUP_CONVERSATION, false)) return true
        val conv = extras.getCharSequence(Notification.EXTRA_CONVERSATION_TITLE)
        val title = extras.getCharSequence(Notification.EXTRA_TITLE)
        return conv != null && title != null && conv.toString() != title.toString()
    }

    /** ¿Este mensaje lo escribiste tú (o Boxi) desde este teléfono? */
    fun isMine(extras: Bundle, message: Bundle): Boolean {
        var sender = message.getCharSequence("sender")?.toString()
        if (Build.VERSION.SDK_INT >= 28) {
            @Suppress("DEPRECATION")
            (message.getParcelable<android.os.Parcelable>("sender_person") as? Person)?.name?.let { sender = it.toString() }
        }
        if (sender == null) return true
        val self = extras.getCharSequence(Notification.EXTRA_SELF_DISPLAY_NAME)?.toString()
        if (self != null && sender == self) return true
        if (Build.VERSION.SDK_INT >= 28) {
            @Suppress("DEPRECATION")
            val user = extras.getParcelable<android.os.Parcelable>(Notification.EXTRA_MESSAGING_PERSON) as? Person
            if (user?.name != null && sender == user.name.toString()) return true
        }
        return false
    }
}
