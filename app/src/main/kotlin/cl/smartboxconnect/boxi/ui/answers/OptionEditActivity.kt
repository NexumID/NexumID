package cl.smartboxconnect.boxi.ui.answers

import android.content.Context
import android.content.Intent
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.isVisible
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.databinding.ActivityOptionEditBinding
import cl.smartboxconnect.boxi.engine.Matcher
import cl.smartboxconnect.boxi.engine.Text
import cl.smartboxconnect.boxi.engine.model.AfterReply
import cl.smartboxconnect.boxi.engine.model.BotConfig
import cl.smartboxconnect.boxi.engine.model.BotOption
import cl.smartboxconnect.boxi.ui.onTextChanged
import cl.smartboxconnect.boxi.ui.toast
import com.google.android.material.dialog.MaterialAlertDialogBuilder

/**
 * Edita UNA respuesta (o una sub-opción). Los cambios se guardan solos mientras escribes.
 * La misma pantalla sirve para sub-opciones: se abre con [EXTRA_SUB] y oculta el submenú.
 */
class OptionEditActivity : AppCompatActivity() {

    private lateinit var binding: ActivityOptionEditBinding
    private lateinit var cfg: BotConfig
    private lateinit var option: BotOption
    private var index = 0
    private var subIndex = -1
    private var isNew = false

    private val isSub get() = subIndex >= 0
    private val mainOption: BotOption get() = cfg.options[index]
    private val siblings: MutableList<BotOption> get() = if (isSub) mainOption.subs else cfg.options
    private val position: Int get() = if (isSub) subIndex else index

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityOptionEditBinding.inflate(layoutInflater)
        setContentView(binding.root)

        index = intent.getIntExtra(EXTRA_INDEX, 0)
        subIndex = intent.getIntExtra(EXTRA_SUB, -1)
        isNew = intent.getBooleanExtra(EXTRA_NEW, false)
        if (!reload()) return finish()

        binding.toolbar.title = when {
            isNew && isSub -> "Nueva sub-opción"
            isNew -> "Nueva respuesta"
            isSub -> "Sub-opción de «${mainOption.title}»"
            else -> "Editar respuesta"
        }
        binding.toolbar.setNavigationOnClickListener { finish() }
        binding.toolbar.inflateMenu(R.menu.option_edit)
        binding.toolbar.setOnMenuItemClickListener { onMenu(it.itemId); true }

        fillFields()
        bindFields()
        render()
    }

    override fun onResume() {
        super.onResume()
        // Una sub-opción editada en otra pantalla cambia la configuración: se vuelve a leer.
        if (reload()) render() else finish()
    }

    override fun onPause() {
        if (isFinishing) dropIfEmpty()
        super.onPause()
    }

    // ───────────── Datos ─────────────

    private fun reload(): Boolean {
        cfg = Boxi.config.get()
        val main = cfg.options.getOrNull(index) ?: return false
        option = if (isSub) main.subs.getOrNull(subIndex) ?: return false else main
        return true
    }

    private fun save() {
        Boxi.config.save(cfg)
        render()
    }

    /** Una respuesta nueva que dejaste en blanco no se guarda. */
    private fun dropIfEmpty() {
        if (!isNew || !reload()) return
        val o = option
        if (o.title.isBlank() && o.reply.isBlank() && o.keywords.isBlank() && !o.hasSubs) {
            siblings.removeAt(position)
            Boxi.config.save(cfg)
        }
    }

    // ───────────── Campos ─────────────

    private fun fillFields() {
        binding.code.setText(option.code)
        binding.title.setText(option.title)
        binding.keywords.setText(option.keywords)
        binding.reply.setText(option.reply)
        binding.subQuestion.setText(option.subQuestion)
        binding.afterGroup.check(
            when (option.mode) {
                AfterReply.CONTINUE -> R.id.afterContinue
                AfterReply.HANDOFF -> R.id.afterHandoff
                AfterReply.QUIET -> R.id.afterQuiet
            }
        )
        binding.titleLayout.hint = if (isSub) "Nombre en el submenú" else "Nombre en el menú"
        binding.subCard.isVisible = !isSub
        if (isSub) binding.keywordsLayout.helperText =
            "Separadas por comas. Funcionan cuando el cliente está en este submenú, y también desde el inicio si son la frase más larga del mensaje."
    }

    private fun bindFields() {
        binding.code.onTextChanged { option.code = it.trim(); save() }
        binding.title.onTextChanged { option.title = it; save() }
        binding.keywords.onTextChanged { option.keywords = it; save() }
        binding.reply.onTextChanged { option.reply = it; save() }
        binding.subQuestion.onTextChanged { option.subQuestion = it; save() }
        binding.afterGroup.setOnCheckedChangeListener { _, id ->
            option.mode = when (id) {
                R.id.afterHandoff -> AfterReply.HANDOFF
                R.id.afterQuiet -> AfterReply.QUIET
                else -> AfterReply.CONTINUE
            }
            save()
        }
        binding.addSub.setOnClickListener { addSub() }
        binding.removeSubs.setOnClickListener {
            MaterialAlertDialogBuilder(this)
                .setMessage("¿Quitar el submenú y sus ${option.subs.size} sub-opciones?")
                .setPositiveButton("Quitar") { _, _ ->
                    option.subs.clear()
                    option.subQuestion = ""
                    binding.subQuestion.setText("")
                    save()
                }
                .setNegativeButton("Cancelar", null)
                .show()
        }
    }

    /** Lo que cambia según el contenido: vista previa, avisos y lista de sub-opciones. */
    private fun render() {
        binding.preview.text = Matcher.replyFor(cfg, option).ifBlank { "(Escribe la respuesta arriba)" }
        renderKeywordWarning()

        binding.afterCard.isVisible = !option.hasSubs
        if (isSub) return
        binding.subQuestionLayout.isVisible = option.hasSubs
        binding.removeSubs.isVisible = option.hasSubs
        binding.subHelp.text = if (option.hasSubs) {
            "El cliente elige con un número. «Después de responder» se configura en cada sub-opción."
        } else {
            "Después de la respuesta, Boxi hace una pregunta y el cliente elige con un número (¿Qué te falla? 1, 2, 3…)."
        }
        binding.subList.removeAllViews()
        option.subs.forEachIndexed { i, s ->
            OptionRow.add(layoutInflater, binding.subList, s) { startActivity(newIntent(this, index, i)) }
        }
    }

    /** Avisa si alguna palabra clave también está en otra respuesta. */
    private fun renderKeywordWarning() {
        val mine = Text.splitList(option.keywords).map { Text.norm(it) }.filter { it.isNotEmpty() }.toSet()
        val clashes = mutableListOf<String>()
        for (o in cfg.options) {
            if (o !== option) Text.splitList(o.keywords).filter { Text.norm(it) in mine }
                .forEach { clashes += "«$it» también está en «${o.title}»" }
            for (s in o.subs) if (s !== option) Text.splitList(s.keywords).filter { Text.norm(it) in mine }
                .forEach { clashes += "«$it» también está en «${o.title} › ${s.title}»" }
        }
        val dupCode = option.code.isNotBlank() && siblings.any { it !== option && it.code.trim() == option.code.trim() }
        if (dupCode) clashes.add(0, "El número ${option.code} ya lo usa otra opción")
        if (!isSub && Text.norm(option.code).isNotEmpty() && Text.norm(option.code) == Text.norm(cfg.humanCode())) {
            clashes.add(0, "El número ${option.code} es el de hablar con una persona")
        }
        binding.keywordWarning.isVisible = clashes.isNotEmpty()
        binding.keywordWarning.text = "⚠️ " + clashes.distinct().joinToString("\n⚠️ ") +
            if (clashes.any { it.startsWith("«") }) "\nSi un mensaje calza con las dos, gana la palabra más larga." else ""
    }

    // ───────────── Acciones ─────────────

    private fun addSub() {
        if (!option.hasSubs && option.subQuestion.isBlank()) {
            option.subQuestion = "¿Qué te falla? Responde con el número:"
            binding.subQuestion.setText(option.subQuestion)
        }
        option.subs.add(BotOption(code = nextCode(option.subs, cfg.humanCode())))
        save()
        startActivity(newIntent(this, index, option.subs.lastIndex, isNew = true))
    }

    private fun onMenu(id: Int) {
        when (id) {
            R.id.action_up -> move(-1)
            R.id.action_down -> move(+1)
            R.id.action_duplicate -> {
                val copy = option.deepCopy().apply {
                    code = nextCode(siblings, cfg.humanCode())
                    title = "$title (copia)"
                }
                siblings.add(position + 1, copy)
                Boxi.config.save(cfg)
                toast("Copia creada")
                startActivity(if (isSub) newIntent(this, index, subIndex + 1) else newIntent(this, index + 1))
                finish()
            }
            R.id.action_delete -> MaterialAlertDialogBuilder(this)
                .setMessage("¿Eliminar «${option.title.ifBlank { "esta respuesta" }}»?")
                .setPositiveButton("Eliminar") { _, _ ->
                    isNew = false
                    siblings.removeAt(position)
                    Boxi.config.save(cfg)
                    finish()
                }
                .setNegativeButton("Cancelar", null)
                .show()
        }
    }

    private fun move(delta: Int) {
        val to = position + delta
        if (to !in siblings.indices) return
        siblings.add(to, siblings.removeAt(position))
        if (isSub) subIndex = to else index = to
        Boxi.config.save(cfg)
        toast(if (delta < 0) "Subió al puesto ${to + 1}" else "Bajó al puesto ${to + 1}")
    }

    companion object {
        private const val EXTRA_INDEX = "index"
        private const val EXTRA_SUB = "sub"
        private const val EXTRA_NEW = "new"

        fun newIntent(c: Context, index: Int, sub: Int = -1, isNew: Boolean = false): Intent =
            Intent(c, OptionEditActivity::class.java)
                .putExtra(EXTRA_INDEX, index)
                .putExtra(EXTRA_SUB, sub)
                .putExtra(EXTRA_NEW, isNew)

        /** El número libre más bajo (sin usar el de «hablar con una persona»). */
        fun nextCode(list: List<BotOption>, humanCode: String): String {
            val used = list.map { it.code.trim() }.toSet() + humanCode
            return generateSequence(1) { it + 1 }.map { it.toString() }.first { it !in used }
        }
    }
}
