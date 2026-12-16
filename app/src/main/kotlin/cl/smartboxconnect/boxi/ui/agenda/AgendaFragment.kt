package cl.smartboxconnect.boxi.ui.agenda

import android.app.DatePickerDialog
import android.app.TimePickerDialog
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.text.InputType
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import android.widget.LinearLayout
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentAgendaBinding
import cl.smartboxconnect.boxi.databinding.ItemBlockedBinding
import cl.smartboxconnect.boxi.databinding.ItemDayHeaderBinding
import cl.smartboxconnect.boxi.databinding.ItemSlotBinding
import cl.smartboxconnect.boxi.databinding.ItemVisitBinding
import cl.smartboxconnect.boxi.engine.agenda.AgendaBot
import cl.smartboxconnect.boxi.engine.agenda.AgendaText
import cl.smartboxconnect.boxi.engine.agenda.Visit
import cl.smartboxconnect.boxi.engine.agenda.VisitStatus
import cl.smartboxconnect.boxi.service.ClientMessenger
import cl.smartboxconnect.boxi.service.ReplySender
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import java.time.LocalDate

/** Agenda de visitas a domicilio: pedidos, visitas confirmadas, horas y lista de espera. */
class AgendaFragment : Fragment() {

    private var _binding: FragmentAgendaBinding? = null
    private val binding get() = _binding!!

    private val refresh: () -> Unit = { activity?.runOnUiThread { if (_binding != null) render() } }

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentAgendaBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.addSlot.setOnClickListener { pickDay() }
        binding.copyWeek.setOnClickListener { copyWeek() }
        binding.notifyAll.setOnClickListener { notifyWaitlist() }
    }

    override fun onResume() {
        super.onResume()
        Boxi.agenda.update { it.tidy(System.currentTimeMillis()) } // antes de escuchar cambios
        Boxi.agenda.addListener(refresh)
        render()
    }

    override fun onPause() {
        Boxi.agenda.removeListener(refresh)
        super.onPause()
    }

    override fun onHiddenChanged(hidden: Boolean) {
        if (!hidden && _binding != null) render()
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    private fun render() {
        val now = System.currentTimeMillis()
        val a = Boxi.agenda.get()
        binding.offCard.isVisible = !Boxi.config.get().agendaOn

        // Visitas
        val requested = a.visits.filter { it.status == VisitStatus.REQUESTED }.sortedBy { it.day + it.time }
        val confirmed = a.visits.filter { it.status == VisitStatus.CONFIRMED }.sortedBy { it.day + it.time }
        val history = a.visits.filter { it.status == VisitStatus.DONE || it.status == VisitStatus.CANCELLED }
            .sortedByDescending { it.updatedAt }.take(15)
        fillVisits(binding.requestedList, requested) { row, v ->
            row.primary.text = "Confirmar"
            row.primary.setOnClickListener { confirm(v) }
        }
        fillVisits(binding.confirmedList, confirmed) { row, v ->
            row.primary.text = "Realizada"
            row.primary.setOnClickListener { done(v) }
        }
        fillVisits(binding.historyList, history) { row, _ -> row.actions.isVisible = false }
        binding.requestedEmpty.isVisible = requested.isEmpty()
        binding.confirmedEmpty.isVisible = confirmed.isEmpty()
        binding.historyEmpty.isVisible = history.isEmpty()

        // Horas, agrupadas por día
        val today = LocalDate.now().toString()
        val slots = a.slots.filter { it.day >= today }.sortedBy { it.day + it.time }
        binding.slotsList.removeAllViews()
        binding.slotsEmpty.isVisible = slots.isEmpty()
        binding.copyWeek.isVisible = slots.isNotEmpty()
        var lastDay = ""
        for (s in slots) {
            if (s.day != lastDay) {
                lastDay = s.day
                ItemDayHeaderBinding.inflate(layoutInflater, binding.slotsList, true).dayTitle.text =
                    AgendaText.day(s.day) + if (s.day == today) " (hoy)" else ""
            }
            val row = ItemSlotBinding.inflate(layoutInflater, binding.slotsList, true)
            val taken = a.taken(s, now)
            row.text.text = AgendaText.time(s.time)
            row.taken.text = if (s.capacity == 1) (if (taken > 0) "Tomada" else "Libre") else "$taken de ${s.capacity} cupos"
            row.remove.setOnClickListener { removeSlot(s.id, taken) }
        }

        // Lista de espera
        binding.waitList.removeAllViews()
        binding.waitEmpty.isVisible = a.waitlist.isEmpty()
        binding.notifyAll.isVisible = a.waitlist.isNotEmpty()
        for (name in a.waitlist) {
            val row = ItemBlockedBinding.inflate(layoutInflater, binding.waitList, true)
            row.name.text = "⏳  $name"
            row.remove.setOnClickListener { Boxi.agenda.update { it.waitlist.remove(name) } }
        }
    }

    private fun fillVisits(list: LinearLayout, visits: List<Visit>, bind: (ItemVisitBinding, Visit) -> Unit) {
        list.removeAllViews()
        val today = LocalDate.now().toString()
        for (v in visits) {
            val row = ItemVisitBinding.inflate(layoutInflater, list, true)
            row.whenText.text = AgendaText.whenText(v) + when {
                v.status == VisitStatus.CANCELLED -> " · ❌ cancelada"
                v.status == VisitStatus.DONE -> " · ✅ realizada"
                v.day == today -> " · HOY"
                else -> ""
            }
            row.name.text = v.contact
            row.details.text = buildString {
                append("🏠 ").append(v.address.ifBlank { "Sin dirección" })
                append(if (v.hasLocation) "\n📍 Ubicación enviada en el chat" else "\n📍 Sin ubicación")
                if (v.problem.isNotBlank()) append("\n🔧 ").append(v.problem)
                if (v.note.isNotBlank()) append("\n📝 ").append(v.note)
            }
            row.chat.setOnClickListener {
                if (!ReplySender.openChat(v.contact)) requireContext().toast("Busca el chat de ${v.contact} en WhatsApp")
            }
            row.maps.isVisible = v.address.isNotBlank()
            row.maps.setOnClickListener { openMaps(v.address) }
            row.cancel.setOnClickListener { cancel(v) }
            bind(row, v)
        }
    }

    // ───────────── Acciones ─────────────

    private fun confirm(v: Visit) {
        val text = Boxi.agenda.update { a -> a.visit(v.id)?.let { AgendaBot.confirm(it, System.currentTimeMillis()) } } ?: return
        report(ClientMessenger.sendOrCopy(requireContext(), v.contact, text, "Agenda: confirmaste la visita"), v.contact)
    }

    private fun done(v: Visit) {
        Boxi.agenda.update { a -> a.visit(v.id)?.let { AgendaBot.markDone(it, System.currentTimeMillis()) } }
        Boxi.log.add(v.contact, "", "Agenda: visita realizada")
    }

    private fun cancel(v: Visit) {
        val ctx = requireContext()
        val reason = EditText(ctx).apply {
            hint = "Motivo para el cliente (opcional)"
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
        }
        MaterialAlertDialogBuilder(ctx)
            .setTitle("¿Cancelar la visita de ${v.contact}?")
            .setView(reason)
            .setPositiveButton("Cancelar y avisarle") { _, _ ->
                val text = Boxi.agenda.update { a ->
                    a.visit(v.id)?.let { AgendaBot.cancelByOwner(it, reason.text?.toString().orEmpty(), System.currentTimeMillis()) }
                } ?: return@setPositiveButton
                report(ClientMessenger.sendOrCopy(ctx, v.contact, text, "Agenda: cancelaste la visita"), v.contact)
                offerWaitlist()
            }
            .setNeutralButton("Cancelar sin avisar") { _, _ ->
                Boxi.agenda.update { a -> a.visit(v.id)?.let { AgendaBot.cancelByOwner(it, "", System.currentTimeMillis()) } }
                Boxi.log.add(v.contact, "", "Agenda: cancelaste la visita (sin avisar)")
                offerWaitlist()
            }
            .setNegativeButton("Volver", null)
            .show()
    }

    private fun report(result: ClientMessenger.Result, name: String) {
        requireContext().toast(
            if (result == ClientMessenger.Result.SENT) "Mensaje enviado a $name"
            else "No pude enviarlo solo. Está copiado: mantén presionado y pégalo en el chat."
        )
    }

    private fun openMaps(address: String) {
        val uri = Uri.parse("geo:0,0?q=" + Uri.encode(address))
        try {
            startActivity(Intent(Intent.ACTION_VIEW, uri))
        } catch (e: Exception) {
            requireContext().toast("No encontré una app de mapas")
        }
    }

    // ───────────── Horas ─────────────

    /** Agregar hora: día → hora → cupos. */
    private fun pickDay() {
        val today = LocalDate.now()
        DatePickerDialog(requireContext(), { _, y, m, d ->
            pickTime(LocalDate.of(y, m + 1, d).toString())
        }, today.year, today.monthValue - 1, today.dayOfMonth).apply {
            datePicker.minDate = System.currentTimeMillis() - 1000
        }.show()
    }

    private fun pickTime(day: String) {
        TimePickerDialog(requireContext(), { _, h, min ->
            pickCapacity(day, AgendaText.hhmm(h, min))
        }, 10, 0, true).show()
    }

    private fun pickCapacity(day: String, time: String) {
        val options = arrayOf("1 cliente", "2 clientes (2 técnicos)", "3 clientes", "4 clientes")
        MaterialAlertDialogBuilder(requireContext())
            .setTitle("${AgendaText.whenText(day, time)}: ¿cuántos clientes puedes atender?")
            .setItems(options) { _, which ->
                val added = Boxi.agenda.update { it.addSlot(day, time, which + 1) }
                requireContext().toast(if (added != null) "Hora agregada: ${AgendaText.whenText(day, time)}" else "Esa hora ya existía")
                offerWaitlist()
            }
            .show()
    }

    private fun removeSlot(id: String, taken: Int) {
        if (taken > 0) {
            requireContext().toast("Esta hora tiene una visita. Cancélala primero.")
            return
        }
        Boxi.agenda.update { a -> a.slots.removeAll { it.id == id } }
    }

    /** Copia las horas de los próximos 7 días a la semana siguiente. */
    private fun copyWeek() {
        val today = LocalDate.now()
        val copied = Boxi.agenda.update { a ->
            a.slots.filter { val d = LocalDate.parse(it.day); !d.isBefore(today) && d.isBefore(today.plusDays(7)) }
                .mapNotNull { s -> a.addSlot(LocalDate.parse(s.day).plusDays(7).toString(), s.time, s.capacity) }
                .size
        }
        requireContext().toast(if (copied > 0) "Copiadas $copied horas a la semana siguiente" else "No había horas nuevas que copiar")
    }

    // ───────────── Lista de espera ─────────────

    private fun offerWaitlist() {
        val a = Boxi.agenda.get()
        if (a.waitlist.isEmpty() || a.freeSlots(System.currentTimeMillis()).isEmpty()) return
        MaterialAlertDialogBuilder(requireContext())
            .setTitle("Hay ${a.waitlist.size} esperando una hora")
            .setMessage("¿Les aviso que hay horas libres?")
            .setPositiveButton("Avisar") { _, _ -> notifyWaitlist() }
            .setNegativeButton("Ahora no", null)
            .show()
    }

    private fun notifyWaitlist() {
        val a = Boxi.agenda.get()
        val text = AgendaBot.freedText(a, System.currentTimeMillis())
        if (text == null) {
            requireContext().toast("No hay horas libres en los próximos 7 días. Agrega horas primero.")
            return
        }
        val notified = mutableListOf<String>()
        var copiedTo: String? = null
        for (name in a.waitlist) {
            val r = ClientMessenger.sendOrCopy(requireContext(), name, text, "Agenda: le avisaste una hora libre")
            notified += name
            if (r == ClientMessenger.Result.COPIED) {
                copiedTo = name // se abrió su chat para pegar: los demás, en la próxima
                break
            }
        }
        Boxi.agenda.update { it.waitlist.removeAll { n -> n in notified } }
        val left = a.waitlist.size - notified.size
        requireContext().toast(
            if (copiedTo == null) "Avisé a ${notified.size} cliente(s)"
            else "A $copiedTo pégale el mensaje copiado." + if (left > 0) " Quedan $left: toca «Avisar a todos» otra vez." else ""
        )
    }
}
