package cl.smartboxconnect.boxi.ui.clients

import android.provider.ContactsContract
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import android.widget.BaseAdapter
import androidx.activity.result.contract.ActivityResultContracts
import cl.smartboxconnect.boxi.databinding.FragmentNeverBinding
import cl.smartboxconnect.boxi.databinding.ItemBlockedBinding
import cl.smartboxconnect.boxi.engine.Text
import cl.smartboxconnect.boxi.ui.onTextChanged
import cl.smartboxconnect.boxi.ui.toast
import java.text.Collator
import java.util.Locale

/** A quién nunca responde: lista con buscador, ordenada por nombre. */
class NeverFragment : Fragment() {

    private var names: List<String> = emptyList()

    private var _binding: FragmentNeverBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentNeverBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    /** Al elegir uno se abren de nuevo los contactos, para agregar varios seguidos. */
    private val pickContact = registerForActivityResult(ActivityResultContracts.PickContact()) { uri ->
        if (uri == null) return@registerForActivityResult
        val name = try {
            requireContext().contentResolver
                .query(uri, arrayOf(ContactsContract.Contacts.DISPLAY_NAME), null, null, null)
                ?.use { c -> if (c.moveToFirst()) c.getString(0) else null }
        } catch (e: Exception) {
            null
        }
        if (name.isNullOrBlank()) {
            requireContext().toast("No se pudo leer ese contacto. Escribe el nombre a mano.")
        } else {
            add(name)
            pick()
        }
    }

    private val adapter = object : BaseAdapter() {
        override fun getCount() = names.size
        override fun getItem(position: Int) = names[position]
        override fun getItemId(position: Int) = position.toLong()
        override fun getView(position: Int, convertView: View?, parent: ViewGroup): View {
            val row = convertView?.let { ItemBlockedBinding.bind(it) } ?: ItemBlockedBinding.inflate(layoutInflater, parent, false)
            val name = names[position]
            row.name.text = name
            row.remove.contentDescription = "Quitar a $name"
            row.remove.setOnClickListener {
                Boxi.config.update { it.unblock(name) }
                render()
            }
            return row.root
        }
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.neverList.adapter = adapter
        binding.neverQuery.onTextChanged { render() }
        binding.neverAdd.setOnClickListener {
            val name = binding.neverQuery.text?.toString().orEmpty().trim()
            if (name.isNotEmpty()) {
                add(name)
                binding.neverQuery.setText("")
            }
        }
        binding.neverPick.setOnClickListener { pick() }
    }

    override fun onResume() {
        super.onResume()
        render()
    }

    private fun pick() {
        try {
            pickContact.launch(null)
        } catch (e: Exception) {
            requireContext().toast("No se pudo abrir tus contactos. Escribe el nombre arriba.")
        }
    }

    private fun add(name: String) {
        var added = false
        Boxi.config.update { added = it.block(name) }
        requireContext().toast(if (added) "Boxi ya no responderá a $name" else "$name ya estaba en la lista")
        render()
    }

    private fun render() {
        if (_binding == null) return
        val all = Boxi.config.get().blocked
        val query = binding.neverQuery.text?.toString().orEmpty().trim()
        val q = Text.norm(query)
        names = all.filter { q.isEmpty() || Text.norm(it).contains(q) }.sortedWith(Collator.getInstance(Locale("es")))
        adapter.notifyDataSetChanged()
        binding.neverCount.text = if (q.isEmpty()) "${all.size} personas. Boxi nunca les responde." else "${names.size} de ${all.size}"
        binding.neverEmpty.isVisible = names.isEmpty()
        binding.neverEmpty.text = if (all.isEmpty()) "Nadie todavía." else "«$query» no está en la lista. Toca Agregar para sumarlo."
    }
}
