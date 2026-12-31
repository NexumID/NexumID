package cl.smartboxconnect.boxi.ui.settings

import android.os.Bundle
import android.provider.ContactsContract
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentSettingsBinding
import cl.smartboxconnect.boxi.databinding.ItemBlockedBinding
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.ui.Setup
import cl.smartboxconnect.boxi.ui.copyToClipboard
import cl.smartboxconnect.boxi.ui.onTextChanged
import cl.smartboxconnect.boxi.ui.readClipboard
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.materialswitch.MaterialSwitch

/** Ajustes agrupados por tema. Todo se guarda al instante. */
class SettingsFragment : Fragment() {

    private var _binding: FragmentSettingsBinding? = null
    private val binding get() = _binding!!

    /** Elegir un contacto de la agenda para no responderle. */
    private val pickContact = registerForActivityResult(ActivityResultContracts.PickContact()) { uri ->
        if (uri == null) return@registerForActivityResult
        val name = try {
            requireContext().contentResolver
                .query(uri, arrayOf(ContactsContract.Contacts.DISPLAY_NAME), null, null, null)
                ?.use { c -> if (c.moveToFirst()) c.getString(0) else null }
        } catch (e: Exception) {
            null
        }
        if (name.isNullOrBlank()) requireContext().toast("No se pudo leer ese contacto. Escribe el nombre a mano.")
        else block(name)
    }

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentSettingsBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        fill(Boxi.config.get())
        bind()
    }

    override fun onHiddenChanged(hidden: Boolean) {
        if (!hidden && _binding != null) renderBlocked()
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
        aiStatus.text = if (Boxi.brain.connected) "Código guardado. Toca «Probar conexión»." else "Falta el código de conexión."
        openAt.setText(c.openAt)
        closeAt.setText(c.closeAt)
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
        renderBlocked()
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
            if (error != null) {
                aiStatus.text = error
            } else {
                aiCode.setText("")
                aiStatus.text = "Probando…"
                Boxi.brain.status { t -> _binding?.aiStatus?.text = t }
            }
        }

        openAt.onTextChanged { v -> change { it.openAt = v.trim() } }
        closeAt.onTextChanged { v -> change { it.closeAt = v.trim() } }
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

        blockAdd.setOnClickListener {
            val name = blockName.text?.toString().orEmpty().trim()
            if (name.isNotEmpty()) {
                block(name)
                blockName.setText("")
            }
        }
        blockPick.setOnClickListener {
            try {
                pickContact.launch(null)
            } catch (e: Exception) {
                requireContext().toast("No se pudo abrir tus contactos. Escribe el nombre arriba.")
            }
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

    // ───────────── Bloqueados ─────────────

    private fun block(name: String) {
        var added = false
        Boxi.config.update { added = it.block(name) }
        requireContext().toast(if (added) "Boxi ya no responderá a $name" else "$name ya estaba en la lista")
        renderBlocked()
    }

    private fun renderBlocked() {
        val list = Boxi.config.get().blocked
        binding.blockedList.removeAllViews()
        binding.blockedEmpty.isVisible = list.isEmpty()
        for (name in list) {
            val row = ItemBlockedBinding.inflate(layoutInflater, binding.blockedList, true)
            row.name.text = "🚫  $name"
            row.remove.setOnClickListener {
                Boxi.config.update { it.unblock(name) }
                renderBlocked()
            }
        }
    }

    // ───────────── Ayudas ─────────────

    private fun MaterialSwitch.onToggle(onChange: (Boolean) -> Unit) =
        setOnCheckedChangeListener { _, checked -> onChange(checked) }

    /** Campo numérico: si queda vacío o inválido usa [min]. */
    private fun EditText.onNumber(min: Int, onChange: (Int) -> Unit) =
        onTextChanged { v -> onChange((v.trim().toIntOrNull() ?: min).coerceAtLeast(min)) }
}
