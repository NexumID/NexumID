package cl.smartboxconnect.boxi.ui

import android.content.Context
import android.content.Intent
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ActivityMainBinding
import cl.smartboxconnect.boxi.ui.clients.ClientsFragment
import cl.smartboxconnect.boxi.ui.answers.AnswersFragment
import cl.smartboxconnect.boxi.ui.home.HomeFragment
import cl.smartboxconnect.boxi.ui.settings.SettingsHomeFragment
import cl.smartboxconnect.boxi.ui.test.TestFragment

/** Pantalla principal con 5 pestañas: Inicio, Clientes, Respuestas, Probar y Ajustes. */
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
        binding.toolbar.setOnMenuItemClickListener {
            startActivity(Intent(this, SearchActivity::class.java))
            true
        }
        if (savedInstanceState == null) binding.bottomNav.selectedItemId = R.id.nav_home
        openRequested(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        openRequested(intent)
    }

    private fun openRequested(intent: Intent) {
        val segment = intent.getIntExtra(SEGMENT, 0)
        if (segment == 0) return
        intent.removeExtra(SEGMENT)
        binding.bottomNav.selectedItemId = R.id.nav_clients
        (supportFragmentManager.findFragmentByTag(R.id.nav_clients.toString()) as? ClientsFragment)?.open(segment)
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
        tx.commitNow()
        binding.toolbar.title = when (itemId) {
            R.id.nav_answers -> getString(R.string.nav_answers)
            R.id.nav_clients -> getString(R.string.nav_clients)
            R.id.nav_test -> "Probar a Boxi"
            R.id.nav_settings -> getString(R.string.nav_settings)
            else -> getString(R.string.app_name)
        }
    }

    private fun create(itemId: Int): Fragment = when (itemId) {
        R.id.nav_answers -> AnswersFragment()
        R.id.nav_clients -> ClientsFragment()
        R.id.nav_test -> TestFragment()
        R.id.nav_settings -> SettingsHomeFragment()
        else -> HomeFragment()
    }

    companion object {
        private const val SEGMENT = "segment"

        /** Abre Clientes en una de sus tres listas. */
        fun openClients(c: Context, segment: Int): Intent = Intent(c, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
            .putExtra(SEGMENT, segment)
    }
}
