package cl.smartboxconnect.boxi.ui.test

import android.os.Bundle
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import androidx.core.view.isVisible
import androidx.fragment.app.Fragment
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.data.Brain
import cl.smartboxconnect.boxi.databinding.FragmentTestBinding
import cl.smartboxconnect.boxi.databinding.ItemBubbleBinding
import cl.smartboxconnect.boxi.engine.ContactState
import cl.smartboxconnect.boxi.engine.EchoGuard
import cl.smartboxconnect.boxi.engine.Knowledge
import cl.smartboxconnect.boxi.engine.Matcher
import cl.smartboxconnect.boxi.engine.Plan
import cl.smartboxconnect.boxi.engine.ReplyKind
import cl.smartboxconnect.boxi.engine.ReplyPlanner
import cl.smartboxconnect.boxi.engine.Voice
import cl.smartboxconnect.boxi.engine.agenda.Agenda
import cl.smartboxconnect.boxi.engine.agenda.AgendaBot
import cl.smartboxconnect.boxi.engine.model.BotConfig

/**
 * Chat de prueba: usa exactamente el mismo [ReplyPlanner] que el servicio de WhatsApp,
 * con un cliente imaginario que recuerda submenús y silencios.
 */
class TestFragment : Fragment() {

    private var _binding: FragmentTestBinding? = null
    private val binding get() = _binding!!

    private var sim = ContactState()
    private var asking = 0

    /** Copia de la agenda solo para la prueba: lo que se agende aquí no se guarda. */
    private var testAgenda: Agenda? = null

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, state: Bundle?): View {
        _binding = FragmentTestBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        binding.send.setOnClickListener { send() }
        binding.input.setOnEditorActionListener { _, action, _ ->
            if (action == EditorInfo.IME_ACTION_SEND) { send(); true } else false
        }
        binding.reset.setOnClickListener { reset() }
    }

    override fun onDestroyView() {
        _binding = null
        super.onDestroyView()
    }

    private fun reset() {
        asking++
        if (Boxi.brain.connected) Boxi.brain.forget(TEST_CONTACT)
        sim = ContactState()
        testAgenda = null
        val hint = binding.hint
        binding.chat.removeAllViews()
        binding.chat.addView(hint)
        hint.isVisible = true
    }

    private fun send() {
        val text = binding.input.text?.toString().orEmpty()
        if (text.isBlank()) return
        binding.input.setText("")
        binding.hint.isVisible = false
        bubble(text, fromClient = true, note = null)

        val cfg = Boxi.config.get()
        asking++
        val now = System.currentTimeMillis()
        val open = !binding.closedSwitch.isChecked

        if (cfg.agendaOn && !EchoGuard.isOwnReply(cfg, text)) {
            val agenda = testAgenda ?: Boxi.agenda.get().also { testAgenda = it }
            val ar = AgendaBot.handle(cfg, agenda, TEST_CONTACT, text, sim.silenced, now, sim.openSub)
            if (ar != null) {
                sim = sim.copy(openSub = null, subAskedAgain = false)
                var note = "Regla: ${ar.log} (prueba, no se guarda nada)"
                if (ar.alert != null) note += "\nTe llegaría un aviso: ${ar.alert}"
                if (ar.handoff) {
                    sim = sim.copy(silenced = true, attending = true)
                    note += "\nBoxi se calla ${cfg.pauseHours} h con este cliente."
                }
                if (ar.text == null) bubble(null, fromClient = false, note = "🔇 Boxi no responde · ${ar.log}")
                else bubble(ar.text, fromClient = false, note = note)
                binding.scroll.post { binding.scroll.fullScroll(View.FOCUS_DOWN) }
                return
            }
        }

        show(cfg, text, open, now, ReplyPlanner.plan(cfg, text, open, sim, now))
    }

    private fun ask(cfg: BotConfig, text: String, open: Boolean, plan: Plan.Ask) {
        val id = asking
        bubble(null, fromClient = false, note = "🧠 Pensando…")
        val thinking = binding.chat.getChildAt(binding.chat.childCount - 1)
        val start = System.currentTimeMillis()
        Boxi.brain.ask(TEST_CONTACT, text, Knowledge.text(cfg), cfg.hoursText(), open) reply@{ a ->
            if (_binding == null) return@reply
            binding.chat.removeView(thinking)
            if (id != asking) return@reply
            val now = System.currentTimeMillis()
            when (a) {
                is Brain.Answer.Reply -> {
                    Boxi.brain.confirm(a.turn)
                    val reply = Voice.dress(cfg, Voice.expand(cfg, a.text), open, sim, now, text)
                    sim = sim.copy(openSub = null, subAskedAgain = false, lastAi = now).let { Voice.after(cfg, it, reply, now) }
                    bubble(reply, fromClient = false, note = "🧠 Respondió el cerebro en ${(now - start) / 1000} s")
                }
                is Brain.Answer.Person -> {
                    val reply = Voice.handOff(cfg, open, sim, now)
                    sim = Voice.after(cfg, sim.copy(silenced = true, waiting = true, openSub = null), reply, now)
                    bubble(reply, fromClient = false, note = "🧠 Te pasa el cliente: ${a.reason}\nTe llega un aviso. Mientras no abras su chat, Boxi sigue contestando lo que sabe de memoria.")
                }
                is Brain.Answer.Failed -> {
                    bubble(null, fromClient = false, note = "🧠 El cerebro no contestó: ${a.reason}. Sigue el menú:")
                    show(cfg, text, open, now, plan.fallback)
                }
            }
            binding.scroll.post { _binding?.scroll?.fullScroll(View.FOCUS_DOWN) }
        }
    }

    private fun show(cfg: BotConfig, text: String, open: Boolean, now: Long, plan: Plan) {
        when (plan) {
            is Plan.Ask -> ask(cfg, text, open, plan)
            is Plan.Skip -> {
                val why = when {
                    sim.silenced -> "Boxi está callado con este cliente (pidió una persona o le toca a un humano)."
                    plan.reason != null -> plan.reason
                    else -> "Es igual a una respuesta de Boxi."
                }
                bubble(null, fromClient = false, note = "🔇 Boxi no responde · $why")
            }
            is Plan.Code -> {
                sim = sim.copy(silenced = true, attending = true, openSub = null)
                bubble(null, fromClient = false, note = "🔑 Parece un código: Boxi NO responde, te avisa y se calla ${cfg.pauseHours} h.")
            }
            is Plan.Send -> {
                val r = plan.result
                var s = if (plan.closeSub) sim.copy(openSub = null, subAskedAgain = false) else sim
                if (r.kind == ReplyKind.MENU || r.kind == ReplyKind.MENU_ASKED) s = s.copy(lastMenu = now)
                s = s.copy(openSub = r.openSub, subAskedAgain = r.kind == ReplyKind.SUB_AGAIN)
                val after = when {
                    r.kind == ReplyKind.HUMAN -> {
                        s = s.copy(silenced = true, waiting = true, lastHumanAck = now)
                        "\nTe llega un aviso y Boxi se calla ${cfg.pauseHours} h con este cliente."
                    }
                    r.quiet -> {
                        s = s.copy(silenced = true, attending = true)
                        "\nTe llega un aviso y Boxi NO le vuelve a responder hasta que toques «Ya lo atendí»."
                    }
                    r.handoff -> {
                        s = s.copy(silenced = true, attending = true)
                        "\nTe llega un aviso y Boxi se calla ${cfg.pauseHours} h con este cliente."
                    }
                    r.openSub != null -> "\nEspera que el cliente responda con un número."
                    else -> ""
                }
                sim = Voice.after(cfg, s, r.reply, now)
                bubble(r.reply, fromClient = false, note = "Regla: ${r.label}$after")
            }
        }
        binding.scroll.post { binding.scroll.fullScroll(View.FOCUS_DOWN) }
    }

    private companion object {
        const val TEST_CONTACT = "Cliente de prueba"
    }

    private fun bubble(text: String?, fromClient: Boolean, note: String?) {
        val b = ItemBubbleBinding.inflate(layoutInflater, binding.chat, true)
        b.row.gravity = if (fromClient) Gravity.END else Gravity.START
        b.bubble.isVisible = text != null
        b.bubble.text = text
        b.bubble.setBackgroundResource(if (fromClient) R.drawable.bg_bubble_client else R.drawable.bg_bubble_boxi)
        b.note.isVisible = note != null
        b.note.text = note
    }
}
