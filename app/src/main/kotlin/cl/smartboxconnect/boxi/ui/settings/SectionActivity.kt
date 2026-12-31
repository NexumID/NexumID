package cl.smartboxconnect.boxi.ui.settings

import android.content.Context
import android.content.Intent
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ActivitySectionBinding

/** Un solo tema de Ajustes en pantalla. */
class SectionActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val binding = ActivitySectionBinding.inflate(layoutInflater)
        setContentView(binding.root)
        val section = Section.valueOf(intent.getStringExtra(SECTION) ?: Section.PAUSE.name)
        binding.toolbar.title = section.title
        binding.toolbar.setNavigationOnClickListener { finish() }
        if (savedInstanceState == null) {
            supportFragmentManager.beginTransaction().add(R.id.sectionContainer, SettingsFragment.of(section)).commit()
        }
    }

    companion object {
        private const val SECTION = "section"
        fun intent(c: Context, s: Section): Intent = Intent(c, SectionActivity::class.java).putExtra(SECTION, s.name)
    }
}
