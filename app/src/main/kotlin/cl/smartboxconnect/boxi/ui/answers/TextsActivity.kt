package cl.smartboxconnect.boxi.ui.answers

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.databinding.ActivityTextsBinding
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.ui.onTextChanged

/** Saludo, nota final, pie de respuesta y «hablar con una persona». Se guarda solo. */
class TextsActivity : AppCompatActivity() {

    private lateinit var binding: ActivityTextsBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityTextsBinding.inflate(layoutInflater)
        setContentView(binding.root)
        binding.toolbar.setNavigationOnClickListener { finish() }

        val c = Boxi.config.get()
        binding.intro.setText(c.intro)
        binding.outro.setText(c.outro)
        binding.footer.setText(c.footer)
        binding.humanWords.setText(c.humanWords)
        binding.humanReply.setText(c.humanReply)
        preview()

        binding.intro.onTextChanged { v -> change { it.intro = v } }
        binding.outro.onTextChanged { v -> change { it.outro = v } }
        binding.footer.onTextChanged { v -> change { it.footer = v } }
        binding.humanWords.onTextChanged { v -> change { it.humanWords = v } }
        binding.humanReply.onTextChanged { v -> change { it.humanReply = v } }
    }

    private fun change(edit: (BotConfig) -> Unit) {
        Boxi.config.update(edit)
        preview()
    }

    private fun preview() {
        binding.menuPreview.text = Boxi.config.get().menu()
    }
}
