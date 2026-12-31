package cl.smartboxconnect.boxi.ui.clients

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.FragmentPausedBinding
import cl.smartboxconnect.boxi.ui.ClientActions

/** Clientes con los que Boxi está callado. */
class PausedFragment : Fragment() {

    private var _binding: FragmentPausedBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentPausedBinding.inflate(inflater, container, false)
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

    private fun render() {
        if (_binding == null) return
        val list = Boxi.state.waiting().entries.sortedBy { it.value }
        binding.pausedList.removeAllViews()
        binding.pausedEmpty.isVisible = list.isEmpty()
        for ((name, until) in list) ClientActions.addRow(layoutInflater, binding.pausedList, name, until) { render() }
    }
}
