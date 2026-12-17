package cl.smartboxconnect.boxi.ui.home

import android.Manifest
import android.os.Build
import android.os.Bundle
import android.text.format.DateUtils
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentHomeBinding
import cl.smartboxconnect.boxi.databinding.ItemLogBinding
import cl.smartboxconnect.boxi.databinding.ItemWaitingBinding
import cl.smartboxconnect.boxi.service.OwnerAlerts
import cl.smartboxconnect.boxi.service.ReplySender
import cl.smartboxconnect.boxi.ui.Setup
import cl.smartboxconnect.boxi.ui.copyToClipboard
import cl.smartboxconnect.boxi.ui.dayHourMinute
import cl.smartboxconnect.boxi.ui.hourMinute
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/** Inicio: estado de Boxi, clientes que esperan y lo último que hizo. */
class HomeFragment : Fragment() {

    private var _binding: FragmentHomeBinding? = null
    private val binding get() = _binding!!

    private val refresh: () -> Unit = { activity?.runOnUiThread { if (_binding != null) render() } }

    private val notifyPermission = registerForActivityResult(ActivityResultContracts.RequestPermission()) { render() }

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentHomeBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.enabledSwitch.setOnCheckedChangeListener { _, on ->
            if (on != Boxi.config.get().enabled) Boxi.config.update { it.enabled = on }
            renderStatus()
        }
        binding.clearLog.setOnClickListener {
            MaterialAlertDialogBuilder(requireContext())
                .setMessage("¿Borrar el historial?")
                .setPositiveButton("Borrar") { _, _ -> Boxi.log.clear() }
                .setNegativeButton("Cancelar", null)
                .show()
        }
    }

    override fun onResume() {
        super.onResume()
        Boxi.log.addListener(refresh)
        render()
    }

    override fun onPause() {
        Boxi.log.removeListener(refresh)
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
        binding.enabledSwitch.isChecked = Boxi.config.get().enabled
        renderStatus()
        renderSetup()
        renderWaiting()
        renderLog()
    }

    // ───────────── Estado ─────────────

    private fun renderStatus() {
        val ctx = requireContext()
        val cfg = Boxi.config.get()
        val missing = !Setup.hasNotificationAccess(ctx)
        binding.statusTitle.text = when {
            !cfg.enabled -> "⏸️  Boxi está apagado"
            missing -> "⚠️  Falta un paso"
            else -> "✅  Boxi está respondiendo"
        }
        binding.statusHelp.text = when {
            !cfg.enabled -> "Enciéndelo para que conteste a tus clientes."
            missing -> "Dale permiso para leer las notificaciones."
            cfg.pauseWhenIOpen && !Setup.watcherOn(ctx) ->
                "⚠️ No sabe qué chats abres: si atiendes a alguien, Boxi podría responderle igual."
            cfg.pauseWhenIOpen -> watcherText()
            cfg.isOpen() -> "Horario de atención: ${cfg.hoursText()}"
            else -> "Fuera de horario (${cfg.hoursText()}). Boxi responde igual y avisa."
        }
    }

    /** Qué vio el detector de chats: sirve para comprobar que reconoce los chats que abres. */
    private fun watcherText(): String {
        val (seenAt, chat, chatAt) = Boxi.state.watcherStatus()
        return when {
            seenAt == 0L -> "Detector de chats activo. Abre un chat de cliente para probarlo."
            chat == null -> "⚠️ El detector ve WhatsApp, pero todavía no reconoce ningún chat. Abre el chat de un cliente que ya te haya escrito."
            else -> "Detector de chats ✅ Último chat reconocido: $chat (${dayHourMinute(chatAt)}). Boxi se calla ${Boxi.config.get().openChatHours} h desde que lo abres."
        }
    }

    // ───────────── Pasos pendientes ─────────────

    private fun renderSetup() {
        val ctx = requireContext()
        val step = Setup.nextStep(ctx)
        binding.setupCard.isVisible = step != null
        binding.setupSecondary.isVisible = false
        when (step) {
            null -> Unit
            Setup.Step.OLD_APPS -> {
                val pkg = Setup.otherBots(ctx).first()
                val isOld = Setup.isOldBoxi(pkg)
                binding.setupTitle.text = if (isOld) "Apaga el Boxi Bot anterior" else "Quita AutoResponder"
                binding.setupText.text = if (isOld) {
                    "Si los dos Boxi están activos, tus clientes recibirán dos respuestas. Antes de desinstalarlo, " +
                        "en el Boxi anterior toca «Copiar configuración» y pégala aquí en Ajustes → Respaldo."
                } else {
                    "Si AutoResponder y Boxi están activos a la vez, tus clientes recibirán dos respuestas."
                }
                binding.setupPrimary.text = "Desinstalar"
                binding.setupPrimary.setOnClickListener { Setup.uninstall(ctx, pkg) }
                binding.setupSecondary.isVisible = true
                binding.setupSecondary.text = "Ya lo apagué"
                binding.setupSecondary.setOnClickListener { Setup.mark(ctx, "others_ok"); render() }
            }
            Setup.Step.NOTIFICATION_ACCESS -> {
                binding.setupTitle.text = "Paso 1: deja que Boxi lea tus mensajes"
                binding.setupText.text = "Toca el botón, busca «Boxi Bot» en la lista y actívalo. Luego vuelve aquí.\n\n" +
                    "¿Android dice «Configuración restringida»? Toca «Información de la app», luego ⋮ arriba a la derecha → " +
                    "«Permitir configuración restringida», y vuelve a «Dar permiso»."
                binding.setupPrimary.text = "Dar permiso"
                binding.setupPrimary.setOnClickListener {
                    if (!Setup.openNotificationAccess(ctx)) ctx.toast("Abre Ajustes y busca «Acceso a notificaciones».")
                }
                binding.setupSecondary.isVisible = true
                binding.setupSecondary.text = "Información de la app"
                binding.setupSecondary.setOnClickListener { Setup.openAppInfo(ctx) }
            }
            Setup.Step.CHAT_WATCHER -> {
                binding.setupTitle.text = "Paso 2: que Boxi sepa qué chat abres"
                binding.setupText.text = "Sin esto, Boxi solo se calla si abres el chat desde la notificación. " +
                    "Actívalo para que deje de responderle a un cliente apenas entras a su chat o le escribes. " +
                    "Solo mira el nombre del chat: no lee tus mensajes ni otras apps.\n\n" +
                    "Toca el botón → «Apps instaladas» → «Boxi Bot: saber qué chat abro» → actívalo."
                binding.setupPrimary.text = "Activar"
                binding.setupPrimary.setOnClickListener {
                    if (!Setup.openAccessibility(ctx)) ctx.toast("Abre Ajustes → Accesibilidad → Boxi Bot.")
                }
                binding.setupSecondary.isVisible = true
                binding.setupSecondary.text = "Ahora no"
                binding.setupSecondary.setOnClickListener { Setup.skipWatcherForToday(ctx); render() }
            }
            Setup.Step.NOTIFY -> {
                binding.setupTitle.text = "Paso 3: avisos para ti"
                binding.setupText.text = "Así Boxi te avisa cuando un cliente quiere hablar con una persona."
                binding.setupPrimary.text = "Permitir avisos"
                binding.setupPrimary.setOnClickListener {
                    Setup.mark(ctx, "notify_asked")
                    if (Build.VERSION.SDK_INT >= 33) notifyPermission.launch(Manifest.permission.POST_NOTIFICATIONS)
                }
            }
            Setup.Step.BATTERY -> {
                binding.setupTitle.text = "Último paso: que Android no apague a Boxi"
                binding.setupText.text = "Toca el botón y elige «Permitir». Así Boxi sigue respondiendo con la pantalla apagada."
                binding.setupPrimary.text = "Permitir"
                binding.setupPrimary.setOnClickListener {
                    Setup.mark(ctx, "battery_asked")
                    Setup.askBattery(ctx)
                }
            }
        }
    }

    // ───────────── Clientes que esperan ─────────────

    private fun renderWaiting() {
        val waiting = Boxi.state.waiting().entries.sortedBy { it.value }
        binding.waitingList.removeAllViews()
        binding.waitingEmpty.isVisible = waiting.isEmpty()
        for ((name, until) in waiting) {
            val row = ItemWaitingBinding.inflate(layoutInflater, binding.waitingList, true)
            row.name.text = name
            val forever = until - System.currentTimeMillis() > 30L * DateUtils.DAY_IN_MILLIS
            row.detail.text = if (forever) {
                "Boxi no le responde hasta que toques «Ya lo atendí»"
            } else {
                "Boxi vuelve a responderle a las ${hourMinute(until)}"
            }
            row.attended.setOnClickListener { attended(name) }
            row.openChat.setOnClickListener {
                if (!ReplySender.openChat(name)) requireContext().toast("Busca el chat de $name en WhatsApp")
            }
            row.never.setOnClickListener { neverReply(name) }
        }
    }

    /** «Ya lo atendí»: Boxi vuelve a responderle y, si quieres, le manda un mensaje de cortesía. */
    private fun attended(name: String) {
        val ctx = requireContext()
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
        render()
    }

    private fun neverReply(name: String) {
        MaterialAlertDialogBuilder(requireContext())
            .setTitle("¿No responderle nunca a $name?")
            .setMessage("Puedes quitarlo después en Ajustes → A quién no responde.")
            .setPositiveButton("No responderle") { _, _ ->
                Boxi.config.update { it.block(name) }
                Boxi.state.unpause(name)
                requireContext().toast("Boxi ya no responderá a $name")
                render()
            }
            .setNegativeButton("Cancelar", null)
            .show()
    }

    // ───────────── Historial ─────────────

    private fun renderLog() {
        val entries = Boxi.log.all()
        binding.logList.removeAllViews()
        binding.logEmpty.isVisible = entries.isEmpty()
        for (e in entries) {
            val row = ItemLogBinding.inflate(layoutInflater, binding.logList, true)
            row.header.text = "${dayHourMinute(e.time)} · ${e.contact}"
            row.message.isVisible = e.message.isNotBlank()
            row.message.text = "«${e.message}»"
            row.result.text = "→ ${e.result}"
            if (e.contact.isNotBlank() && e.contact != "Boxi") {
                row.root.setOnLongClickListener { neverReply(e.contact); true }
            }
        }
    }
}
