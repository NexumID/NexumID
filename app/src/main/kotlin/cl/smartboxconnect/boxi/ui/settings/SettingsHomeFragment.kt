package cl.smartboxconnect.boxi.ui.settings

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentSettingsHomeBinding
import cl.smartboxconnect.boxi.ui.addRow

/** Lista corta de temas. */
class SettingsHomeFragment : Fragment() {

    private var _binding: FragmentSettingsHomeBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentSettingsHomeBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    override fun onResume() {
        super.onResume()
        render()
    }

    override fun onHiddenChanged(hidden: Boolean) {
        if (!hidden && _binding != null) render()
    }

    private fun render() {
        val c = Boxi.config.get()
        binding.behaviorGroup.removeAllViews()
        binding.techGroup.removeAllViews()
        for (s in Section.values()) {
            if (s == Section.TEST && !Boxi.config.isTestApp) continue
            addRow(layoutInflater, if (s.technical) binding.techGroup else binding.behaviorGroup, s.title, s.detail(c)) {
                startActivity(SectionActivity.intent(requireContext(), s))
            }
        }
    }
}
