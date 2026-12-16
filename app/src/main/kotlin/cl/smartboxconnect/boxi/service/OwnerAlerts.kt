package cl.smartboxconnect.boxi.service

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.os.Build
import androidx.core.app.NotificationCompat
import cl.smartboxconnect.boxi.R

/** Avisos para ti: un cliente quiere una persona, mandó un código, etc. */
object OwnerAlerts {

    private const val CHANNEL = "esperando"

    fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < 26) return
        val nm = context.getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(CHANNEL) != null) return
        nm.createNotificationChannel(
            NotificationChannel(CHANNEL, "Clientes que esperan a una persona", NotificationManager.IMPORTANCE_HIGH).apply {
                description = "Aviso cuando un cliente escribe 0 o pide hablar con alguien"
            }
        )
    }

    /** @param chat abre el chat de WhatsApp al tocar el aviso (si es null abre WhatsApp). */
    fun show(context: Context, title: String, message: String, contact: String, chat: PendingIntent?) {
        try {
            ensureChannel(context)
            val tap = chat ?: whatsAppIntent(context)
            val n = NotificationCompat.Builder(context, CHANNEL)
                .setSmallIcon(R.drawable.ic_notification)
                .setContentTitle(title)
                .setContentText("Escribió: «$message». Toca para abrir el chat.")
                .setStyle(NotificationCompat.BigTextStyle().bigText("Escribió: «$message». Toca para abrir el chat."))
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setCategory(NotificationCompat.CATEGORY_MESSAGE)
                .setAutoCancel(true)
                .apply { tap?.let { setContentIntent(it) } }
                .build()
            context.getSystemService(NotificationManager::class.java).notify(contact.hashCode(), n)
        } catch (e: SecurityException) {
            // Sin permiso de avisos: no pasa nada, queda en «Clientes que te esperan».
        }
    }

    fun cancel(context: Context, contact: String) {
        context.getSystemService(NotificationManager::class.java).cancel(contact.hashCode())
    }

    private fun whatsAppIntent(context: Context): PendingIntent? {
        val pm = context.packageManager
        val launch = pm.getLaunchIntentForPackage("com.whatsapp.w4b") ?: pm.getLaunchIntentForPackage("com.whatsapp")
        return launch?.let { PendingIntent.getActivity(context, 0, it, PendingIntent.FLAG_IMMUTABLE) }
    }
}
