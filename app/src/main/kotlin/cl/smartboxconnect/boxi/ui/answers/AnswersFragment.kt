package cl.smartboxconnect.boxi.ui.answers

import android.content.Intent
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentAnswersBinding
import cl.smartboxconnect.boxi.engine.ConfigCheck
import cl.smartboxconnect.boxi.engine.model.BotOption
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/** Lista compacta de respuestas. Cada una se edita en su propia pantalla. */
class AnswersFragment : Fragment() {

    private var _binding: FragmentAnswersBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentAnswersBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.menuCard.setOnClickListener { startActivity(Intent(requireContext(), TextsActivity::class.java)) }
        binding.pricesCard.setOnClickListener { startActivity(Intent(requireContext(), PricesActivity::class.java)) }
        binding.loadContent.setOnClickListener {
            MaterialAlertDialogBuilder(requireContext())
                .setTitle("¿Cargar precios, horario y pasos?")
                .setMessage("Se guarda una copia de tus respuestas de ahora. A quién no responde y tu agenda no cambian.")
                .setPositiveButton("Cargar") { _, _ ->
                    Boxi.config.loadSbcContent()
                    requireContext().toast("Listo. Pruébalo en la pestaña Probar.")
                    render()
                }
                .setNegativeButton("Cancelar", null)
                .show()
        }
        binding.addOption.setOnClickListener { addOption() }
    }

    override fun onResume() {
        super.onResume()
        render()
    }

    override fun onHiddenChanged(hidden: Boolean) {
        if (!hidden && _binding != null) render()
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    private fun render() {
        val cfg = Boxi.config.get()
        binding.menuPreview.text = cfg.menu()
        binding.contentCard.isVisible = Boxi.config.hasNewContent
        binding.pricesDetail.text = if (cfg.services.isEmpty()) "Todavía no has cargado tus precios"
        else "${cfg.services.size} servicios. Los cambias aquí y Boxi los usa en todas partes"

        val warnings = ConfigCheck.check(cfg)
        binding.warningsCard.isVisible = warnings.isNotEmpty()
        binding.warningsText.text = warnings.joinToString("\n") { "• " + it.text }

        binding.optionsList.removeAllViews()
        cfg.options.forEachIndexed { i, o ->
            OptionRow.add(layoutInflater, binding.optionsList, o) { open(i) }
        }
    }

    private fun addOption() {
        var index = 0
        Boxi.config.update { cfg ->
            cfg.options.add(BotOption(code = OptionEditActivity.nextCode(cfg.options, cfg.humanCode())))
            index = cfg.options.lastIndex
        }
        startActivity(OptionEditActivity.newIntent(requireContext(), index, isNew = true))
    }

    private fun open(index: Int) = startActivity(OptionEditActivity.newIntent(requireContext(), index))
}
