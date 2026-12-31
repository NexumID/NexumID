package cl.smartboxconnect.boxi.ui.home

import android.Manifest
import android.os.Build
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.ui.ClientActions
import cl.smartboxconnect.boxi.databinding.FragmentHomeBinding
import cl.smartboxconnect.boxi.databinding.ItemLogBinding
import cl.smartboxconnect.boxi.ui.Setup
import cl.smartboxconnect.boxi.ui.dayHourMinute
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/** Inicio: estado de Boxi, clientes que esperan y lo último que hizo. */
class HomeFragment : Fragment() {

    private var _binding: FragmentHomeBinding? = null
    private var allLog = false
    private val binding get() = _binding!!

    private val refresh: () -> Unit = { activity?.runOnUiThread { if (_binding != null) render() } }

    private val notifyPermission = registerForActivityResult(ActivityResultContracts.RequestPermission()) { render() }

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentHomeBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.toggleBoxi.setOnClickListener {
            Boxi.config.update { it.enabled = !it.enabled }
            renderStatus()
        }
        binding.moreLog.setOnClickListener {
            allLog = !allLog
            renderLog()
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
            !cfg.enabled -> "Boxi está en pausa"
            missing -> "Falta un paso"
            else -> "Boxi está atendiendo"
        }
        binding.toggleBoxi.text = if (cfg.enabled) "Pausar a Boxi" else "Volver a activar"
        binding.statusCard.setCardBackgroundColor(ctx.getColor(if (cfg.enabled && !missing) R.color.boxi_hero else R.color.boxi_hero_off))
        binding.statusHelp.text = when {
            !cfg.enabled -> "No le contesta a nadie."
            missing -> "Dale permiso para leer las notificaciones."
            cfg.testOnly -> "Modo prueba: solo responde a tus contactos de prueba."
            cfg.pauseWhenIOpen && !Setup.watcherOn(ctx) ->
                "No sabe qué chats abres: si atiendes a alguien, Boxi podría responderle igual."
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
            chat == null -> "El detector ve WhatsApp, pero todavía no reconoce ningún chat. Abre el chat de un cliente que ya te haya escrito."
            else -> "Último chat reconocido: $chat (${dayHourMinute(chatAt)}). Boxi se calla ${Boxi.config.get().openChatHours} h desde que lo abres."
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
        val waiting = Boxi.state.waiting().entries.filter { Boxi.state.needsYou(it.key) }.sortedBy { it.value }
        binding.waitingList.removeAllViews()
        binding.waitingEmpty.isVisible = waiting.isEmpty()
        for ((name, until) in waiting) ClientActions.addRow(layoutInflater, binding.waitingList, name, until) { render() }
    }

    // ───────────── Historial ─────────────

    private fun renderLog() {
        val entries = Boxi.log.all()
        binding.logList.removeAllViews()
        binding.logEmpty.isVisible = entries.isEmpty()
        binding.moreLog.isVisible = entries.size > SHORT_LOG
        binding.moreLog.text = if (allLog) "Ver menos" else "Ver todo"
        for (e in if (allLog) entries else entries.take(SHORT_LOG)) {
            val row = ItemLogBinding.inflate(layoutInflater, binding.logList, true)
            row.header.text = "${dayHourMinute(e.time)} · ${e.contact}"
            row.message.isVisible = e.message.isNotBlank()
            row.message.text = "«${e.message}»"
            row.result.text = "→ ${e.result}"
            if (e.contact.isNotBlank() && e.contact != "Boxi") {
                row.root.setOnLongClickListener { ClientActions.neverReply(requireContext(), e.contact) { render() }; true }
            }
        }
    }

    private companion object {
        const val SHORT_LOG = 4
    }
}
