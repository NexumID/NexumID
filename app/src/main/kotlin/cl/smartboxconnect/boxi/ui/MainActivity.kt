package cl.smartboxconnect.boxi.ui

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ActivityMainBinding
import cl.smartboxconnect.boxi.ui.agenda.AgendaFragment
import cl.smartboxconnect.boxi.ui.answers.AnswersFragment
import cl.smartboxconnect.boxi.ui.home.HomeFragment
import cl.smartboxconnect.boxi.ui.settings.SettingsFragment
import cl.smartboxconnect.boxi.ui.test.TestFragment

/** Pantalla principal con 5 pestañas: Inicio, Respuestas, Agenda, Probar y Ajustes. */
class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMainBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)

        binding.bottomNav.setOnItemSelectedListener { item ->
            show(item.itemId)
            true
        }
        if (savedInstanceState == null) binding.bottomNav.selectedItemId = R.id.nav_home
    }

    private fun show(itemId: Int) {
        val tag = itemId.toString()
        val fm = supportFragmentManager
        val tx = fm.beginTransaction()
        fm.fragments.forEach { tx.hide(it) }
        val existing = fm.findFragmentByTag(tag)
        if (existing != null) {
            tx.show(existing)
        } else {
            tx.add(binding.container.id, create(itemId), tag)
        }
        tx.commit()
        binding.toolbar.title = when (itemId) {
            R.id.nav_answers -> getString(R.string.nav_answers)
            R.id.nav_agenda -> "Agenda de visitas"
            R.id.nav_test -> "Probar a Boxi"
            R.id.nav_settings -> getString(R.string.nav_settings)
            else -> getString(R.string.app_name)
        }
    }

    private fun create(itemId: Int): Fragment = when (itemId) {
        R.id.nav_answers -> AnswersFragment()
        R.id.nav_agenda -> AgendaFragment()
        R.id.nav_test -> TestFragment()
        R.id.nav_settings -> SettingsFragment()
        else -> HomeFragment()
    }
}
