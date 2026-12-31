package cl.smartboxconnect.boxi.ui

import android.content.Intent
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ActivitySearchBinding
import cl.smartboxconnect.boxi.engine.Text
import cl.smartboxconnect.boxi.ui.answers.OptionEditActivity
import cl.smartboxconnect.boxi.ui.answers.PricesActivity
import cl.smartboxconnect.boxi.ui.answers.TextsActivity
import cl.smartboxconnect.boxi.ui.settings.Section
import cl.smartboxconnect.boxi.ui.settings.SectionActivity

/** Escribes qué quieres cambiar y te lleva directo. */
class SearchActivity : AppCompatActivity() {

    private class Hit(val title: String, val where: String, words: String, val open: Intent) {
        val text = Text.norm("$title $words")
    }

    private lateinit var binding: ActivitySearchBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivitySearchBinding.inflate(layoutInflater)
        setContentView(binding.root)
        binding.toolbar.setNavigationOnClickListener { finish() }
        binding.searchQuery.onTextChanged { render() }
        binding.searchQuery.requestFocus()
    }

    override fun onResume() {
        super.onResume()
        render()
    }

    private fun hits(): List<Hit> {
        val c = Boxi.config.get()
        return buildList {
            add(Hit("Precios y servicios", "Respuestas", c.services.joinToString(" ") { it.name + " " + it.note } + " valor cuanto cuesta", Intent(this@SearchActivity, PricesActivity::class.java)))
            add(Hit("Nunca responder", "Clientes", "lista bloquear excluir familia contacto", MainActivity.openClients(this@SearchActivity, R.id.segNever)))
            add(Hit("Clientes en pausa", "Clientes", "callado reactivar atendido", MainActivity.openClients(this@SearchActivity, R.id.segPaused)))
            add(Hit("Visitas y horas libres", "Clientes", "agenda domicilio cupo confirmar", MainActivity.openClients(this@SearchActivity, R.id.segVisits)))
            add(Hit("Saludo, pie y textos fijos", "Respuestas", "menu nota final persona bienvenida", Intent(this@SearchActivity, TextsActivity::class.java)))
            c.options.forEachIndexed { i, o ->
                add(Hit(o.displayName, "Respuestas", o.keywords + " " + o.reply + " " + o.subs.joinToString(" ") { it.title + " " + it.keywords }, OptionEditActivity.newIntent(this@SearchActivity, i)))
            }
            for (s in Section.values()) {
                if (s != Section.TEST || Boxi.config.isTestApp) add(Hit(s.title, "Ajustes", s.words, SectionActivity.intent(this@SearchActivity, s)))
            }
        }
    }

    private fun render() {
        val words = Text.norm(binding.searchQuery.text?.toString()).split(' ').filter { it.isNotEmpty() }
        binding.searchResults.removeAllViews()
        val found = hits().filter { h -> words.all { h.text.contains(it) } }
        for (h in found) addRow(layoutInflater, binding.searchResults, h.title, h.where) { startActivity(h.open) }
        if (found.isEmpty()) addRow(layoutInflater, binding.searchResults, "No encontré nada", "Prueba con otra palabra") {}
    }
}
