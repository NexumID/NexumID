package cl.smartboxconnect.boxi.ui

import android.content.Context
import android.text.format.DateUtils
import android.view.LayoutInflater
import android.view.ViewGroup
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.ItemWaitingBinding
import cl.smartboxconnect.boxi.service.OwnerAlerts
import cl.smartboxconnect.boxi.service.ReplySender
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/** Lo que puedes hacer con un cliente en pausa. Lo usan Inicio y Clientes. */
object ClientActions {

    fun addRow(inflater: LayoutInflater, parent: ViewGroup, name: String, until: Long, onDone: () -> Unit) {
        val ctx = parent.context
        val row = ItemWaitingBinding.inflate(inflater, parent, true)
        row.name.text = name
        val forever = until - System.currentTimeMillis() > 30L * DateUtils.DAY_IN_MILLIS
        row.detail.text = if (Boxi.state.isWaiting(name)) "Espera a una persona. Boxi contesta lo que sabe hasta que abras su chat"
        else if (forever) "Boxi no le responde hasta que toques «Ya lo atendí»"
        else "Boxi vuelve a responderle a las ${hourMinute(until)}"
        row.attended.setOnClickListener { attended(ctx, name); onDone() }
        row.openChat.setOnClickListener {
            if (!ReplySender.openChat(name)) ctx.toast("Busca el chat de $name en WhatsApp")
        }
        row.reactivate.setOnClickListener {
            Boxi.state.reactivate(name)
            OwnerAlerts.cancel(ctx, name)
            Boxi.log.add(name, "", "Reactivado · Boxi vuelve a responderle")
            ctx.toast("Boxi vuelve a responderle a $name")
            onDone()
        }
        row.never.setOnClickListener { neverReply(ctx, name, onDone) }
    }

    /** «Ya lo atendí»: termina la espera y, si quieres, le manda un mensaje de cortesía. */
    private fun attended(ctx: Context, name: String) {
        val cfg = Boxi.config.get()
        Boxi.state.unpause(name)
        Boxi.state.clearSub(name)
        Boxi.state.rest(name, cfg.afterAttendedHours)
        OwnerAlerts.cancel(ctx, name)
        var result = "Atendido · Boxi se calla ${cfg.afterAttendedHours} h"
        val thanks = cfg.fill(cfg.thanks).trim()
        if (cfg.thanksOn && thanks.isNotEmpty()) {
            if (ReplySender.sendTo(ctx, name, thanks)) {
                result += " · mensaje de cortesía enviado"
                ctx.toast("Mensaje de cortesía enviado a $name")
            } else {
                ctx.copyToClipboard(thanks)
                ReplySender.openChat(name)
                ctx.toast("No pude enviarlo solo. Está copiado: mantén presionado y pégalo.")
                result += " (copiado para pegar)"
            }
        }
        Boxi.log.add(name, "", result)
    }

    fun neverReply(ctx: Context, name: String, onDone: () -> Unit) {
        MaterialAlertDialogBuilder(ctx)
            .setTitle("¿No responderle nunca a $name?")
            .setMessage("Puedes quitarlo después en Clientes, Nunca.")
            .setPositiveButton("No responderle") { _, _ ->
                Boxi.config.update { it.block(name) }
                Boxi.state.unpause(name)
                ctx.toast("Boxi ya no responderá a $name")
                onDone()
            }
            .setNegativeButton("Cancelar", null)
            .show()
    }
}
