package cl.smartboxconnect.boxi.ui.settings

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.ui.MainActivity
import cl.smartboxconnect.boxi.databinding.FragmentSettingsBinding
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.ui.Setup
import cl.smartboxconnect.boxi.ui.copyToClipboard
import cl.smartboxconnect.boxi.ui.onTextChanged
import cl.smartboxconnect.boxi.ui.readClipboard
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.materialswitch.MaterialSwitch

/** Muestra un solo tema ([Section]). Todo se guarda al instante. */
class SettingsFragment : Fragment() {

    private var _binding: FragmentSettingsBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentSettingsBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        val card = Section.valueOf(requireArguments().getString(SECTION)!!).card
        for (s in Section.values()) view.findViewById<View>(s.card).isVisible = s.card == card
        fill(Boxi.config.get())
        bind()
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    // ───────────── Mostrar valores ─────────────

    private fun fill(c: BotConfig) = with(binding) {
        testOnly.isChecked = c.testOnly
        testContacts.setText(c.testContacts)
        aiOn.isChecked = c.aiOn
        aiNotes.setText(c.aiNotes)
        showCode(false)
        openAt.setText(c.openAt)
        closeAt.setText(c.closeAt)
        saturdays.isChecked = c.saturdays
        sundays.isChecked = c.sundays
        noGroups.isChecked = !c.groups
        onlyUnsaved.isChecked = c.onlyUnsaved
        alertMe.isChecked = c.alertMe
        pauseHours.setText(c.pauseHours.toString())
        thanksOn.isChecked = c.thanksOn
        thanks.setText(c.thanks)
        afterAttendedHours.setText(c.afterAttendedHours.toString())
        pauseWhenIOpen.isChecked = c.pauseWhenIOpen
        openChatHours.setText(c.openChatHours.toString())
        codesToMe.isChecked = c.codesToMe
        menuCooldown.setText(c.menuCooldownMin.toString())
        agendaOn.isChecked = c.agendaOn
        agendaCode.setText(c.agendaCode)
        agendaTitle.setText(c.agendaTitle)
        agendaKeywords.setText(c.agendaKeywords)
        hoursPreview.text = "Clientes verán: «${c.hoursText()}»"
    }

    // ───────────── Guardar cambios ─────────────

    private fun bind() = with(binding) {
        testOnly.setOnClickListener {
            if (testOnly.isChecked) change { it.testOnly = true }
            else MaterialAlertDialogBuilder(requireContext())
                .setTitle("¿Responder a todos tus clientes?")
                .setMessage("Esta app empezará a contestarle a cualquiera que escriba. Antes apaga el otro Boxi Bot: si están los dos, el cliente recibe dos respuestas.")
                .setPositiveButton("Responder a todos") { _, _ -> change { it.testOnly = false } }
                .setNegativeButton("Cancelar") { _, _ -> testOnly.isChecked = true }
                .setOnCancelListener { testOnly.isChecked = true }
                .show()
        }
        testContacts.onTextChanged { v -> change { it.testContacts = v } }
        aiOn.onToggle { v -> change { it.aiOn = v } }
        aiNotes.onTextChanged { v -> change { it.aiNotes = v } }
        aiConnect.setOnClickListener {
            val code = aiCode.text?.toString().orEmpty().trim()
            val error = if (code.isNotEmpty()) Boxi.brain.connect(code) else null
            if (error != null) aiStatus.text = error
            else {
                aiCode.setText("")
                showCode(false)
                checkBrain()
            }
        }
        aiChange.setOnClickListener { showCode(true) }
        netOn.setOnCheckedChangeListener { _, on ->
            if (on == Boxi.red.activada()) return@setOnCheckedChangeListener
            if (on) Boxi.red.activar() else Boxi.red.desactivar(false)
            renderNet()
        }
        netAuthorize.setOnClickListener {
            val page = Boxi.red.pagina()
            if (page.isEmpty() || !Setup.start(requireContext(), Intent(Intent.ACTION_VIEW, Uri.parse(page)))) {
                requireContext().toast("Espera un momento y toca de nuevo")
            }
        }

        openAt.onTextChanged { v -> change { it.openAt = v.trim() } }
        closeAt.onTextChanged { v -> change { it.closeAt = v.trim() } }
        saturdays.onToggle { v -> change { it.saturdays = v } }
        sundays.onToggle { v -> change { it.sundays = v } }
        noGroups.onToggle { v -> change { it.groups = !v } }
        onlyUnsaved.onToggle { v -> change { it.onlyUnsaved = v } }
        alertMe.onToggle { v -> change { it.alertMe = v } }
        pauseHours.onNumber(1) { v -> change { it.pauseHours = v } }
        thanksOn.onToggle { v -> change { it.thanksOn = v } }
        thanks.onTextChanged { v -> change { it.thanks = v } }
        afterAttendedHours.onNumber(0) { v -> change { it.afterAttendedHours = v } }
        pauseWhenIOpen.onToggle { v -> change { it.pauseWhenIOpen = v } }
        openChatHours.onNumber(1) { v -> change { it.openChatHours = v } }
        codesToMe.onToggle { v -> change { it.codesToMe = v } }
        menuCooldown.onNumber(0) { v -> change { it.menuCooldownMin = v } }
        agendaOn.onToggle { v -> change { it.agendaOn = v } }
        agendaCode.onTextChanged { v -> change { it.agendaCode = v.trim() } }
        agendaTitle.onTextChanged { v -> change { it.agendaTitle = v } }
        agendaKeywords.onTextChanged { v -> change { it.agendaKeywords = v } }

        openNever.text = "Ver la lista «Nunca» (${Boxi.config.get().blocked.size})"
        openNever.setOnClickListener { startActivity(MainActivity.openClients(requireContext(), R.id.segNever)) }
        undoContent.isVisible = Boxi.config.canUndoContent
        undoContent.setOnClickListener {
            MaterialAlertDialogBuilder(requireContext())
                .setTitle("¿Volver a tus respuestas anteriores?")
                .setMessage("Se quitan los precios, el horario y los pasos que cargaste, y lo que cambiaste después.")
                .setPositiveButton("Volver atrás") { _, _ ->
                    Boxi.config.undoContent()
                    fill(Boxi.config.get())
                    undoContent.isVisible = false
                    requireContext().toast("Volvieron tus respuestas anteriores")
                }
                .setNegativeButton("Cancelar", null)
                .show()
        }

        copyConfig.setOnClickListener {
            requireContext().copyToClipboard(Boxi.config.exportJson())
            requireContext().toast("Configuración copiada. Pégala en tus notas.")
        }
        pasteConfig.setOnClickListener { pasteConfig() }
        restoreDefaults.setOnClickListener {
            MaterialAlertDialogBuilder(requireContext())
                .setTitle("¿Restaurar textos originales?")
                .setMessage("Se reemplazan todas tus respuestas por las de fábrica. A quién no responde se mantiene.")
                .setPositiveButton("Restaurar") { _, _ ->
                    Boxi.config.restoreDefaults()
                    fill(Boxi.config.get())
                    requireContext().toast("Textos originales restaurados")
                }
                .setNegativeButton("Cancelar", null)
                .show()
        }

        permNotifications.setOnClickListener { Setup.openNotificationAccess(requireContext()) }
        permWatcher.setOnClickListener { Setup.openAccessibility(requireContext()) }
        permBattery.setOnClickListener { Setup.askBattery(requireContext()) }
    }

    // ───────────── Conexión con el cerebro ─────────────

    private val handler = Handler(Looper.getMainLooper())
    private var lastPhase = ""
    private val watchNet = object : Runnable {
        override fun run() {
            renderNet()
            handler.postDelayed(this, 1_000)
        }
    }

    private val showsBrain get() = arguments?.getString(SECTION) == Section.BRAIN.name

    override fun onResume() {
        super.onResume()
        if (!showsBrain) return
        Boxi.red.enPantalla(true)
        if (Boxi.brain.connected) checkBrain()
        handler.post(watchNet)
    }

    override fun onPause() {
        handler.removeCallbacks(watchNet)
        if (showsBrain) Boxi.red.enPantalla(false)
        super.onPause()
    }

    private fun renderNet() {
        val b = _binding ?: return
        val on = Boxi.red.activada()
        val phase = Boxi.red.fase()
        b.netOn.isChecked = on
        b.netAuthorize.isVisible = on && phase == "AUTORIZAR"
        b.netStatus.text = when {
            !on -> "Llega a tu servidor desde cualquier parte, sin abrir la app de Tailscale."
            phase == "AUTORIZAR" -> "Falta autorizar este teléfono. Es una sola vez: entra con tu cuenta de Tailscale y vuelve aquí."
            phase == "LISTA" -> "Lista ✅"
            phase == "ERROR" -> "No pudo iniciar. Apágala y enciéndela de nuevo."
            phase == "APAGADA" -> "Autorizada. Se enciende sola cuando Boxi la necesita."
            else -> "Conectando…"
        }
        // Recién autorizada: se prueba el cerebro sin tener que tocar nada.
        if (on && phase == "LISTA" && lastPhase.isNotEmpty() && lastPhase != "LISTA" && Boxi.brain.connected) checkBrain()
        lastPhase = phase
    }

    /** El código queda guardado: el campo solo aparece si falta o si quieres cambiarlo. */
    private fun showCode(edit: Boolean) = with(binding) {
        val show = edit || !Boxi.brain.connected
        aiCodeBox.isVisible = show
        aiChange.isVisible = !show
        aiConnect.text = if (show) "Guardar y probar" else "Probar conexión"
        aiStatus.text = if (Boxi.brain.connected) "Código guardado." else "Falta el código de conexión."
    }

    private fun checkBrain() {
        binding.aiStatus.text = "Código guardado. Probando…"
        Boxi.brain.status { t -> _binding?.aiStatus?.text = "Código guardado. $t" }
    }

    private fun change(edit: (BotConfig) -> Unit) {
        Boxi.config.update(edit)
        _binding?.hoursPreview?.text = "Clientes verán: «${Boxi.config.get().hoursText()}»"
    }

    private fun pasteConfig() {
        val ctx = requireContext()
        val text = ctx.readClipboard()
        if (text.isNullOrBlank()) return ctx.toast("No hay nada copiado")
        MaterialAlertDialogBuilder(ctx)
            .setTitle("¿Reemplazar la configuración?")
            .setMessage("Se cambian todas tus respuestas y ajustes por lo que copiaste.")
            .setPositiveButton("Reemplazar") { _, _ ->
                if (Boxi.config.importJson(text)) {
                    fill(Boxi.config.get())
                    ctx.toast("Configuración cargada ✅")
                } else {
                    ctx.toast("Lo copiado no es una configuración de Boxi")
                }
            }
            .setNegativeButton("Cancelar", null)
            .show()
    }

    // ───────────── Ayudas ─────────────

    private fun MaterialSwitch.onToggle(onChange: (Boolean) -> Unit) =
        setOnCheckedChangeListener { _, checked -> onChange(checked) }

    /** Campo numérico: si queda vacío o inválido usa [min]. */
    private fun EditText.onNumber(min: Int, onChange: (Int) -> Unit) =
        onTextChanged { v -> onChange((v.trim().toIntOrNull() ?: min).coerceAtLeast(min)) }

    companion object {
        private const val SECTION = "section"
        fun of(s: Section) = SettingsFragment().apply { arguments = Bundle().apply { putString(SECTION, s.name) } }
    }
}
