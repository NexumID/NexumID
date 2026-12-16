package cl.smartboxconnect.boxi.ui.answers

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.core.view.isVisible
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ItemOptionBinding
import cl.smartboxconnect.boxi.engine.Text
import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotOption

/** Fila compacta de una respuesta: número, nombre y un resumen de una línea. */
object OptionRow {

    fun add(inflater: LayoutInflater, parent: ViewGroup, o: BotOption, onClick: () -> Unit) {
        val row = ItemOptionBinding.inflate(inflater, parent, true)
        val code = o.code.trim()
        row.badge.text = code.ifEmpty { "—" }
        row.badge.setBackgroundResource(if (code.isEmpty()) R.drawable.bg_badge_off else R.drawable.bg_badge)
        row.title.text = o.title.ifBlank { "(sin nombre)" }
        row.subtitle.text = when {
            o.hasSubs -> "Submenú: " + o.subs.joinToString(" · ") { it.title.ifBlank { it.code } }
            o.reply.isBlank() -> "Sin respuesta todavía"
            else -> o.reply.lineSequence().first { it.isNotBlank() }
        }
        val kw = Text.splitList(o.keywords).size
        val tags = buildList {
            if (code.isEmpty()) add("Solo palabras clave")
            if (kw > 0) add("$kw palabras clave")
            when (o.mode) {
                AfterReply.HANDOFF -> add("Lo atiendo yo")
                AfterReply.QUIET -> add("Solo esta respuesta")
                AfterReply.CONTINUE -> Unit
            }
        }
        row.tag.isVisible = tags.isNotEmpty()
        row.tag.text = tags.joinToString("  ·  ")
        row.root.setOnClickListener { onClick() }
    }
}
