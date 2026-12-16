package cl.smartboxconnect.boxi.service

import android.app.Notification
import android.app.PendingIntent
import android.app.RemoteInput
import android.content.Context
import android.content.Intent
import android.os.Bundle
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.engine.model.BotConfig

/**
 * Envía respuestas usando el botón «Responder» de la notificación de WhatsApp.
 * Recuerda ese botón por cliente para poder escribirle más tarde (por ejemplo, el
 * mensaje de cortesía cuando tocas «Ya lo atendí»).
 */
object ReplySender {

    private val replyTo = HashMap<String, Notification.Action>()
    private val chatOf = HashMap<String, PendingIntent>()

    /** Guarda el botón «Responder» y el acceso al chat de este cliente. */
    fun remember(name: String, n: Notification) = synchronized(this) {
        replyAction(n)?.let { replyTo[name] = it }
        n.contentIntent?.let { chatOf[name] = it }
    }

    fun replyAction(n: Notification): Notification.Action? {
        val all = n.actions.orEmpty().toMutableList()
        all += Notification.WearableExtender(n).actions
        return all.firstOrNull { !it.remoteInputs.isNullOrEmpty() && it.actionIntent != null }
    }

    fun send(context: Context, action: Notification.Action, text: String): Boolean = try {
        val inputs = action.remoteInputs
        val results = Bundle().apply { inputs.forEach { putCharSequence(it.resultKey, text) } }
        val intent = Intent()
        RemoteInput.addResultsToIntent(inputs, intent, results)
        action.actionIntent.send(context, 0, intent)
        true
    } catch (e: Exception) {
        false
    }

    /** Escribe a un cliente fuera de una notificación nueva. false si no hay cómo. */
    fun sendTo(context: Context, name: String, text: String): Boolean {
        if (text.isBlank() || Boxi.config.get().skips(name)) return false
        val action = find(replyTo, name) ?: return false
        Boxi.echo.rememberSent(text)
        return send(context, action, text)
    }

    /** Abre el chat de WhatsApp de este cliente. */
    fun openChat(name: String): Boolean = try {
        find(chatOf, name)?.send() != null
    } catch (e: Exception) {
        false
    }

    private fun <T> find(map: Map<String, T>, name: String): T? = synchronized(this) {
        map[name] ?: map.entries.firstOrNull { BotConfig.sameContact(it.key, name) }?.value
    }
}
