package cl.smartboxconnect.boxi.ui.clients

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.FragmentClientsBinding
import cl.smartboxconnect.boxi.ui.agenda.AgendaFragment

/** Clientes: en pausa, visitas a domicilio y a quién nunca responde. */
class ClientsFragment : Fragment() {

    private var _binding: FragmentClientsBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentClientsBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    override fun onViewStateRestored(savedInstanceState: Bundle?) {
        super.onViewStateRestored(savedInstanceState)
        binding.segments.addOnButtonCheckedListener { _, id, checked -> if (checked) show(id) }
        pending?.let { binding.segments.check(it) }
        pending = null
        show(binding.segments.checkedButtonId)
    }

    override fun onHiddenChanged(hidden: Boolean) {
        if (!hidden && _binding != null) show(binding.segments.checkedButtonId)
    }

    private var pending: Int? = null

    /** Abre una de las tres listas desde otra pantalla. */
    fun open(segment: Int) {
        if (_binding == null) pending = segment else binding.segments.check(segment)
    }

    private fun show(id: Int) {
        val f = when (id) {
            R.id.segVisits -> AgendaFragment()
            R.id.segNever -> NeverFragment()
            else -> PausedFragment()
        }
        childFragmentManager.beginTransaction().replace(R.id.clientsContainer, f).commitAllowingStateLoss()
    }
}
