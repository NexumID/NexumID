package cl.smartboxconnect.boxi.service

import android.app.Notification
import android.app.PendingIntent
import android.content.ComponentName
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.Parcelable
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.data.Brain
import cl.smartboxconnect.boxi.engine.EchoGuard
import cl.smartboxconnect.boxi.engine.Knowledge
import cl.smartboxconnect.boxi.engine.MatchResult
import cl.smartboxconnect.boxi.engine.Matcher
import cl.smartboxconnect.boxi.engine.Plan
import cl.smartboxconnect.boxi.engine.ReplyKind
import cl.smartboxconnect.boxi.engine.ReplyPlanner
import cl.smartboxconnect.boxi.engine.Voice
import cl.smartboxconnect.boxi.engine.agenda.AgendaBot
import cl.smartboxconnect.boxi.engine.agenda.AgendaReply
import cl.smartboxconnect.boxi.engine.model.BotConfig

/**
 * Lee las notificaciones de WhatsApp y responde con el botón «Responder».
 * La decisión de qué contestar la toma [ReplyPlanner]; aquí solo se lee el
 * mensaje, se espera un momento y se envía.
 */
class WhatsAppListener : NotificationListenerService() {

    private val handler = Handler(Looper.getMainLooper())
    private val seen = LinkedHashSet<String>()
    private val lastBotAction = HashMap<String, Long>()
    private val pending = HashMap<String, Runnable>()
    /** Última pregunta al cerebro por cliente: si escribe de nuevo, la anterior ya no vale. */
    private val asking = HashMap<String, Long>()
    private val pendingPause = HashMap<String, Runnable>()

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        try {
            handle(sbn)
        } catch (e: Exception) {
            Boxi.log.add("Boxi", "", "Error: ${e.javaClass.simpleName}")
        }
    }

    override fun onListenerDisconnected() {
        try {
            requestRebind(ComponentName(this, WhatsAppListener::class.java))
        } catch (_: Exception) {
        }
    }

    // ───────────── Mensaje nuevo ─────────────

    private fun handle(sbn: StatusBarNotification) {
        if (!WhatsAppChat.isWhatsApp(sbn)) return
        val cfg = Boxi.config.get()
        if (!cfg.enabled) return

        val n = sbn.notification
        if ((n.flags and Notification.FLAG_GROUP_SUMMARY) != 0) return
        if (n.category == Notification.CATEGORY_CALL || n.category == "missed_call") return
        if (WhatsAppChat.isSpecial(sbn, n)) return
        if (WhatsAppChat.isGroup(sbn, n) && !cfg.groups) return

        val extras = n.extras
        val name = WhatsAppChat.contactOf(extras) ?: return
        if (cfg.skips(name)) return

        ReplySender.remember(name, n)
        Boxi.state.rememberContact(name)
        pendingPause.remove(name)?.let { handler.removeCallbacks(it) }

        // El último mensaje del chat
        var postTime = sbn.postTime
        val text: String
        val messages = extras.getParcelableArray(Notification.EXTRA_MESSAGES)
        val last = messages?.lastOrNull() as? Bundle
        if (messages != null && last != null) {
            if (cfg.pauseWhenIOpen) noticeYourMessages(cfg, name, extras, messages)
            if (WhatsAppChat.isMine(extras, last)) return
            text = last.getCharSequence("text")?.toString() ?: return
            last.getLong("time", 0).takeIf { it > 0 }?.let { postTime = it }
        } else {
            text = extras.getCharSequence(Notification.EXTRA_TEXT)?.toString() ?: return
        }
        if (text.isBlank()) return
        if (text.length > 20 && Boxi.echo.wasSentByBoxi(text)) return // es lo que Boxi acaba de mandar
        val now = System.currentTimeMillis()
        if (now - postTime > MAX_AGE_MS) return

        // WhatsApp repite la misma notificación varias veces: se responde una sola.
        val key = "${WhatsAppChat.shortcutId(n) ?: name}|$postTime|$text"
        if (!seen.add(key)) return
        while (seen.size > 300) seen.remove(seen.first())

        asking.remove(name)
        val state = Boxi.state.stateOf(name)

        // Agenda de visitas: si el mensaje es de agendar (o el cliente está agendando), responde ella.
        if (cfg.agendaOn && !EchoGuard.isOwnReply(cfg, text)) {
            val ar = Boxi.agenda.update { AgendaBot.handle(cfg, it, name, text, state.silenced, now, state.openSub) }
            if (ar != null) {
                handleAgenda(cfg, name, text, ar, n)
                return
            }
        }

        follow(cfg, name, text, ReplyPlanner.plan(cfg, text, cfg.isOpen(), state, now), n)
    }

    private fun follow(cfg: BotConfig, name: String, text: String, plan: Plan, n: Notification) {
        val now = System.currentTimeMillis()
        when (plan) {
            is Plan.Skip -> Unit

            is Plan.Ask -> ask(cfg, name, text, plan, n)

            is Plan.Code -> {
                pending.remove(name)?.let { handler.removeCallbacks(it) }
                Boxi.state.needYou(name, cfg.pauseHours)
                Boxi.state.clearSub(name)
                Boxi.log.add(name, text, plan.result.label + " · Boxi no respondió, te toca a ti")
                if (cfg.alertMe) OwnerAlerts.show(this, "📩 $name te mandó un código", text, name, n.contentIntent)
            }

            is Plan.Send -> {
                if (plan.closeSub) Boxi.state.clearSub(name)
                val action = ReplySender.replyAction(n) ?: return
                lastBotAction[name] = now
                pending.remove(name)?.let { handler.removeCallbacks(it) }
                val job = Runnable { deliver(name, plan.result, text, action, n.contentIntent) }
                pending[name] = job
                // Una pausa corta: si abres el chat justo ahora, Boxi no se mete.
                handler.postDelayed(job, REPLY_DELAY_MS)
            }
        }
    }

    /** Le pregunta al cerebro sin detener a Boxi. Si falla, sigue con la respuesta normal. */
    private fun ask(cfg: BotConfig, name: String, text: String, plan: Plan.Ask, n: Notification) {
        val action = ReplySender.replyAction(n) ?: return
        val id = System.nanoTime()
        asking[name] = id
        lastBotAction[name] = System.currentTimeMillis()
        pending.remove(name)?.let { handler.removeCallbacks(it) }
        // El identificador de WhatsApp no mezcla a dos clientes con el mismo nombre.
        val client = WhatsAppChat.shortcutId(n) ?: name
        Boxi.brain.ask(client, text, Knowledge.text(cfg), cfg.hoursText(), cfg.isOpen()) reply@{ a ->
            if (asking[name] != id) return@reply // escribió otra cosa mientras tanto
            asking.remove(name)
            val current = Boxi.config.get()
            when {
                !current.enabled || current.skips(name) -> Unit
                Boxi.state.isAttending(name) -> Boxi.log.add(name, text, "Abriste el chat antes de que Boxi respondiera · no respondió")
                a is Brain.Answer.Reply -> {
                    val reply = Voice.dress(current, Voice.expand(current, a.text), current.isOpen(), Boxi.state.stateOf(name), System.currentTimeMillis(), text)
                    Boxi.echo.rememberSent(reply)
                    lastBotAction[name] = System.currentTimeMillis()
                    if (ReplySender.send(this, action, reply)) {
                        Boxi.brain.confirm(a.turn)
                        Boxi.state.clearSub(name)
                        Boxi.state.setAi(name)
                        Boxi.state.botSaid(name, current, reply)
                        Boxi.log.add(name, text, "🧠 Respondió el cerebro: ${a.text}")
                    } else {
                        Boxi.log.add(name, text, "No se pudo responder")
                    }
                }
                a is Brain.Answer.Person -> {
                    val r = MatchResult(ReplyKind.ANSWER, Voice.handOff(current, current.isOpen(), Boxi.state.stateOf(name), System.currentTimeMillis()), "🧠 ${a.reason}", handoff = true)
                    deliver(name, r, text, action, n.contentIntent, keepHelping = true)
                }
                a is Brain.Answer.Failed -> {
                    Boxi.log.add(name, text, "🧠 El cerebro no contestó (${a.reason}) · siguió el menú")
                    follow(current, name, text, plan.fallback, n)
                }
            }
        }
    }

    private fun deliver(name: String, r: MatchResult, text: String, action: Notification.Action, chat: PendingIntent?, keepHelping: Boolean = false) {
        pending.remove(name)
        val cfg = Boxi.config.get()
        val state = Boxi.state
        if (state.isAttending(name)) {
            Boxi.log.add(name, text, "Abriste el chat antes de que Boxi respondiera · no respondió")
            return
        }
        Boxi.echo.rememberSent(r.reply)
        val ok = ReplySender.send(this, action, r.reply)
        lastBotAction[name] = System.currentTimeMillis()
        if (!ok) {
            Boxi.log.add(name, text, "No se pudo responder")
            return
        }

        state.botSaid(name, cfg, r.reply)
        if (r.kind == ReplyKind.MENU || r.kind == ReplyKind.MENU_ASKED) state.setLastMenu(name)
        val sub = r.openSub
        if (sub != null) state.setSub(name, sub, r.kind == ReplyKind.SUB_AGAIN) else state.clearSub(name)

        val shortLabel = r.label.replace(Regex(" \\(.*\\)$"), "")
        when {
            r.kind == ReplyKind.HUMAN -> {
                state.setHumanAck(name)
                state.needYou(name, cfg.pauseHours, keepHelping = true)
                Boxi.log.add(name, text, r.label + " · te toca a ti")
                if (cfg.alertMe) OwnerAlerts.show(this, "🙋 $name quiere hablar con una persona", text, name, chat)
            }
            r.quiet -> {
                state.needYou(name, FOREVER_HOURS)
                Boxi.log.add(name, text, r.label + " · Boxi no le vuelve a responder")
                if (cfg.alertMe) OwnerAlerts.show(this, "🙋 $name: $shortLabel", text, name, chat)
            }
            r.handoff -> {
                state.needYou(name, cfg.pauseHours, keepHelping)
                Boxi.log.add(name, text, r.label + " · te toca a ti")
                if (cfg.alertMe) OwnerAlerts.show(this, "🙋 $name: $shortLabel", text, name, chat)
            }
            else -> Boxi.log.add(name, text, r.label)
        }
    }

    private fun handleAgenda(cfg: BotConfig, name: String, text: String, ar: AgendaReply, n: Notification) {
        Boxi.state.clearSub(name)
        ar.alert?.let { if (cfg.alertMe) OwnerAlerts.show(this, it, text, name, n.contentIntent) }
        val reply = ar.text
        if (reply == null) {
            if (ar.handoff || ar.alert != null) Boxi.state.needYou(name, cfg.pauseHours)
            Boxi.log.add(name, text, ar.log)
            return
        }
        val action = ReplySender.replyAction(n) ?: return
        lastBotAction[name] = System.currentTimeMillis()
        pending.remove(name)?.let { handler.removeCallbacks(it) }
        val job = Runnable {
            pending.remove(name)
            if (Boxi.state.isPaused(name)) {
                Boxi.log.add(name, text, "Abriste el chat antes de que Boxi respondiera · no respondió")
                return@Runnable
            }
            if (ar.handoff) Boxi.state.needYou(name, cfg.pauseHours)
            Boxi.echo.rememberSent(reply)
            val ok = ReplySender.send(this, action, reply)
            lastBotAction[name] = System.currentTimeMillis()
            if (ok) Boxi.state.botSaid(name, cfg, reply)
            Boxi.log.add(name, text, if (ok) ar.log else "No se pudo responder")
        }
        pending[name] = job
        handler.postDelayed(job, REPLY_DELAY_MS)
    }

    // ───────────── Tú le escribiste al cliente ─────────────

    /** Si en el chat hay mensajes tuyos recientes (no de Boxi), Boxi se calla con ese cliente. */
    private fun noticeYourMessages(cfg: BotConfig, name: String, extras: Bundle, messages: Array<Parcelable>) {
        var latest = 0L
        for (m in messages) {
            if (m !is Bundle || !WhatsAppChat.isMine(extras, m)) continue
            val t = m.getCharSequence("text")?.toString() ?: continue
            if (Boxi.echo.isBoxiText(cfg, t)) continue
            latest = maxOf(latest, m.getLong("time", 0))
        }
        if (latest == 0L) return
        val until = latest + cfg.openChatHours * HOUR_MS
        if (until <= System.currentTimeMillis()) return
        val wasPaused = Boxi.state.isPaused(name)
        Boxi.state.pauseUntil(name, until)
        if (!wasPaused && !cfg.isBlocked(name)) Boxi.log.add(name, "", "Le escribiste tú · Boxi se calla ${cfg.openChatHours} h")
    }

    // ───────────── Abriste el chat ─────────────

    override fun onNotificationRemoved(sbn: StatusBarNotification, rankingMap: NotificationListenerService.RankingMap, reason: Int) {
        try {
            if (!WhatsAppChat.isWhatsApp(sbn)) return
            val n = sbn.notification
            if ((n.flags and Notification.FLAG_GROUP_SUMMARY) != 0) return
            // Tocaste la notificación (1) o WhatsApp la quitó porque abriste el chat (8, 9).
            if (reason != NotificationListenerService.REASON_CLICK && reason != NotificationListenerService.REASON_APP_CANCEL &&
                reason != NotificationListenerService.REASON_APP_CANCEL_ALL) return
            val cfg = Boxi.config.get()
            if (!cfg.enabled || !cfg.pauseWhenIOpen) return
            if (WhatsAppChat.isSpecial(sbn, n)) return
            if (WhatsAppChat.isGroup(sbn, n) && !cfg.groups) return
            val name = WhatsAppChat.contactOf(n.extras) ?: return
            if (cfg.skips(name) || Boxi.state.isAttending(name)) return
            // Si Boxi acaba de responder, WhatsApp borra la notificación por eso, no porque la abriste.
            // Si la tocaste tú, no hay duda.
            if (reason != NotificationListenerService.REASON_CLICK) lastBotAction[name]?.let { if (System.currentTimeMillis() - it < 30_000) return }

            val hours = cfg.openChatHours
            val job = Runnable {
                pendingPause.remove(name)
                if (Boxi.state.isAttending(name)) return@Runnable
                Boxi.state.pause(name, hours)
                Boxi.log.add(name, "", "Abriste el chat · Boxi se calla $hours h")
                OwnerAlerts.cancel(this, name)
            }
            pendingPause.remove(name)?.let { handler.removeCallbacks(it) }
            if (reason == NotificationListenerService.REASON_CLICK) {
                job.run()
            } else {
                pendingPause[name] = job
                handler.postDelayed(job, 4_000)
            }
        } catch (_: Exception) {
        }
    }

    private companion object {
        const val REPLY_DELAY_MS = 1_500L
        const val MAX_AGE_MS = 3 * 60_000L
        const val HOUR_MS = 3_600_000L
        const val FOREVER_HOURS = 24 * 365
    }
}
