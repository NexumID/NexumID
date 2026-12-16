package cl.smartboxconnect.boxi.service

import android.content.Context
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.ui.copyToClipboard

/** Mensajes que TÚ le mandas a un cliente desde la app (confirmar visita, avisar hora libre…). */
object ClientMessenger {

    enum class Result { SENT, COPIED }

    /**
     * Intenta enviarlo solo con el botón «Responder» de su última notificación.
     * Si no se puede (por ejemplo, el teléfono se reinició), lo deja copiado y abre su chat.
     */
    fun sendOrCopy(context: Context, name: String, text: String, logLabel: String): Result {
        if (ReplySender.sendTo(context, name, text)) {
            Boxi.log.add(name, "", logLabel)
            return Result.SENT
        }
        context.copyToClipboard(text)
        ReplySender.openChat(name)
        Boxi.log.add(name, "", "$logLabel (copiado para pegar)")
        return Result.COPIED
    }
}
