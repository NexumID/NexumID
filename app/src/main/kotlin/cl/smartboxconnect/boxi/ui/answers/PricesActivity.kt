package cl.smartboxconnect.boxi.ui.answers

import android.os.Bundle
import android.text.InputType
import android.widget.EditText
import android.widget.LinearLayout
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.isVisible
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.ActivityPricesBinding
import cl.smartboxconnect.boxi.databinding.ItemPriceBinding
import cl.smartboxconnect.boxi.engine.model.Service
import cl.smartboxconnect.boxi.ui.onTextChanged
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/** Todos los precios en un solo lugar. */
class PricesActivity : AppCompatActivity() {

    private lateinit var binding: ActivityPricesBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityPricesBinding.inflate(layoutInflater)
        setContentView(binding.root)
        binding.toolbar.setNavigationOnClickListener { finish() }
        binding.addPrice.setOnClickListener { edit(null) }
        render()
    }

    private fun render() {
        binding.priceList.removeAllViews()
        Boxi.config.get().services.forEachIndexed { i, s ->
            val row = ItemPriceBinding.inflate(layoutInflater, binding.priceList, true)
            row.priceName.text = s.name
            row.priceNote.text = s.note
            row.priceNote.isVisible = s.note.isNotBlank()
            // Las filas comparten id: sin esto Android restauraría el mismo precio en todas.
            row.priceValue.isSaveEnabled = false
            row.priceValue.setText(s.price)
            row.priceValue.onTextChanged { v ->
                Boxi.config.update { c -> c.services.getOrNull(i)?.price = v.filter { it.isDigit() } }
                preview()
            }
            row.priceInfo.setOnClickListener { edit(i) }
        }
        preview()
    }

    private fun preview() {
        val c = Boxi.config.get()
        binding.pricePreview.text = c.priceList().ifEmpty { "Todavía no hay servicios." }
        val used = c.options.any { o -> o.reply.contains("{precios}") || o.subs.any { it.reply.contains("{precios}") } }
        binding.priceWarning.isVisible = !used
        binding.priceWarning.text = "Ninguna respuesta usa esta lista todavía. Escribe {precios} dentro de tu respuesta de Precios donde quieras que aparezca."
    }

    private fun edit(index: Int?) {
        val old = index?.let { Boxi.config.get().services.getOrNull(it) } ?: Service()
        fun field(label: String, value: String) = EditText(this).apply {
            hint = label
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
            setText(value)
        }
        val name = field("Nombre", old.name)
        val note = field("Qué incluye", old.note)
        val pad = (20 * resources.displayMetrics.density).toInt()
        val box = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(pad, pad / 2, pad, 0)
            addView(name)
            addView(note)
        }
        val dialog = MaterialAlertDialogBuilder(this)
            .setTitle(if (index == null) "Nuevo servicio" else "Editar servicio")
            .setView(box)
            .setPositiveButton("Guardar") { _, _ ->
                val n = name.text.toString().trim()
                if (n.isNotEmpty()) {
                    val s = Service(n, note.text.toString().trim(), old.price)
                    Boxi.config.update { c -> if (index == null) c.services.add(s) else if (index in c.services.indices) c.services[index] = s }
                    render()
                }
            }
            .setNegativeButton("Cancelar", null)
        if (index != null) dialog.setNeutralButton("Eliminar") { _, _ ->
            Boxi.config.update { c -> if (index in c.services.indices) c.services.removeAt(index) }
            render()
        }
        dialog.show()
    }
}
