package cl.smartboxconnect.boxi.service

import android.accessibilityservice.AccessibilityService
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
import cl.smartboxconnect.boxi.Boxi
import cl.smartboxconnect.boxi.engine.model.BotConfig

/**
 * Mira solo el NOMBRE del chat que tienes abierto en WhatsApp (no lee mensajes ni otras apps).
 *
 * Boxi se calla [BotConfig.openChatHours] horas con un cliente cuando:
 *  - abres su chat,
 *  - escribes en la caja de texto de su chat, o
 *  - tocas «Enviar».
 */
class ChatWatcherService : AccessibilityService() {

    private val handler = Handler(Looper.getMainLooper())
    private var lastPkg = ""
    private val recheck = Runnable {
        try {
            if (rootInActiveWindow?.packageName?.toString() == lastPkg) onScreenChanged(lastPkg)
        } catch (_: Exception) {
        }
    }
    private var lastCheck = 0L
    private var lastName: String? = null
    private var lastPause = 0L
    private var lastHeartbeat = 0L
    private var lastSeenChat: String? = null

    override fun onAccessibilityEvent(event: AccessibilityEvent) {
        val pkg = event.packageName?.toString() ?: return
        if (pkg !in WhatsAppChat.PACKAGES) return
        try {
            when (event.eventType) {
                AccessibilityEvent.TYPE_VIEW_CLICKED,
                AccessibilityEvent.TYPE_VIEW_TEXT_CHANGED -> onTyping(event, pkg)
                AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED,
                AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED -> onScreenChanged(pkg)
            }
        } catch (_: Exception) {
        }
    }

    override fun onInterrupt() = Unit

    override fun onDestroy() {
        handler.removeCallbacks(recheck)
        super.onDestroy()
    }

    /** Abriste un chat (o sigues en él). */
    private fun onScreenChanged(pkg: String) {
        lastPkg = pkg
        val now = System.currentTimeMillis()
        if (now - lastCheck < CHECK_EVERY_MS) {
            // Muy seguido: se mira de nuevo al terminar la espera, para no perder el chat que acabas de abrir.
            handler.removeCallbacks(recheck)
            handler.postDelayed(recheck, CHECK_EVERY_MS - (now - lastCheck))
            return
        }
        lastCheck = now
        val name = openChatName(rootInActiveWindow ?: return, pkg)
        if (name == null) {
            heartbeat(null)
            return
        }
        heartbeat(name)
        silence(name, "Abriste el chat")
    }

    /** Anota que el detector está vivo (y qué chat reconoció), como máximo cada 20 s. */
    private fun heartbeat(chat: String?) {
        val now = System.currentTimeMillis()
        if (chat == lastSeenChat && now - lastHeartbeat < 20_000) return
        lastHeartbeat = now
        if (chat != null) lastSeenChat = chat
        Boxi.state.watcherSaw(chat)
    }

    /** Escribiste en la caja de texto o tocaste «Enviar» dentro de un chat. */
    private fun onTyping(event: AccessibilityEvent, pkg: String) {
        val source = event.source
        val id = source?.viewIdResourceName.orEmpty()
        val desc = source?.contentDescription?.toString().orEmpty().lowercase()
        val isSend = id.endsWith(":id/send") || desc == "enviar" || desc == "send"
        val isEntry = event.eventType == AccessibilityEvent.TYPE_VIEW_TEXT_CHANGED &&
            (id.endsWith(":id/entry") || source?.isEditable == true)
        if (!isSend && !isEntry) return
        val name = openChatName(rootInActiveWindow ?: return, pkg) ?: return
        silence(name, "Le escribiste tú")
    }

    /**
     * Calla a Boxi con este cliente. Si ya estaba callado, alarga el silencio a
     * [BotConfig.openChatHours] desde ahora (sin acortar uno más largo, como «Ya lo atendí» pendiente).
     */
    private fun silence(name: String, why: String) {
        val cfg = Boxi.config.get()
        if (!cfg.enabled || !cfg.pauseWhenIOpen || cfg.skips(name)) return
        val now = System.currentTimeMillis()
        // Mientras sigues en el mismo chat, se renueva como máximo una vez por minuto.
        if (name == lastName && now - lastPause < 60_000 && Boxi.state.isAttending(name)) return
        val wasPaused = Boxi.state.isAttending(name)
        lastName = name
        lastPause = now
        Boxi.state.pause(name, cfg.openChatHours)
        if (!wasPaused) {
            Boxi.log.add(name, "", "$why · Boxi se calla ${cfg.openChatHours} h")
            OwnerAlerts.cancel(this, name)
        }
    }

    /** Nombre del chat abierto, o null si no estás dentro de un chat. */
    private fun openChatName(root: AccessibilityNodeInfo, pkg: String): String? {
        // El nombre arriba del chat. WhatsApp ha usado estos ids en distintas versiones.
        for (id in NAME_IDS) {
            firstText(root.findAccessibilityNodeInfosByViewId("$pkg:id/$id"))?.let { return it }
        }
        // Solo dentro de un chat hay caja para escribir.
        val inChat = ENTRY_IDS.any { root.findAccessibilityNodeInfosByViewId("$pkg:id/$it").isNotEmpty() } ||
            hasEditable(root, 0)
        if (!inChat) return null
        // Si WhatsApp cambió sus ids: buscar arriba de la pantalla el nombre de un cliente que ya escribió.
        knownNameAtTop(root)?.let { return it }
        for (bar in root.findAccessibilityNodeInfosByViewId("$pkg:id/toolbar")) {
            firstTextInside(bar, 0)?.let { return it }
        }
        return null
    }

    private fun hasEditable(node: AccessibilityNodeInfo?, depth: Int): Boolean {
        if (node == null || depth > 30) return false
        if (node.isEditable) return true
        for (i in 0 until node.childCount) if (hasEditable(node.getChild(i), depth + 1)) return true
        return false
    }

    /** Textos de la franja superior de la pantalla que coinciden con un cliente conocido. */
    private fun knownNameAtTop(root: AccessibilityNodeInfo): String? {
        val known = Boxi.state.knownContacts()
        if (known.isEmpty()) return null
        val limit = resources.displayMetrics.heightPixels * TOP_FRACTION
        val texts = mutableListOf<String>()
        collectTopTexts(root, 0, limit, texts)
        for (t in texts) known.firstOrNull { BotConfig.sameContact(it, t) }?.let { return it }
        return null
    }

    private fun collectTopTexts(node: AccessibilityNodeInfo?, depth: Int, limit: Float, out: MutableList<String>) {
        if (node == null || depth > 30 || out.size > 40) return
        val r = Rect()
        node.getBoundsInScreen(r)
        if (r.top > limit) return
        clean(node.text)?.let { out += it }
        clean(node.contentDescription)?.let { out += it }
        for (i in 0 until node.childCount) collectTopTexts(node.getChild(i), depth + 1, limit, out)
    }

    private fun firstText(nodes: List<AccessibilityNodeInfo>): String? =
        nodes.firstNotNullOfOrNull { clean(it.text) }

    private fun firstTextInside(node: AccessibilityNodeInfo?, depth: Int): String? {
        if (node == null || depth > 6) return null
        if (node.className?.toString() == "android.widget.TextView") clean(node.text)?.let { return it }
        for (i in 0 until node.childCount) firstTextInside(node.getChild(i), depth + 1)?.let { return it }
        return null
    }

    private fun clean(text: CharSequence?): String? {
        val t = WhatsAppChat.cleanName(text?.toString())
        return if (t.isEmpty() || t == "WhatsApp" || t == "WhatsApp Business" || t in STATUS_WORDS) null else t
    }

    private companion object {
        const val CHECK_EVERY_MS = 700L
        val NAME_IDS = listOf("conversation_contact_name", "conversation_contact_name_text", "conversation_title")
        val ENTRY_IDS = listOf("entry", "conversation_entry", "text_entry")
        /** La barra con el nombre del chat está en el primer 18 % de la pantalla. */
        const val TOP_FRACTION = 0.18f
        /** Textos de la barra que no son el nombre del cliente. */
        val STATUS_WORDS = setOf("en línea", "escribiendo…", "escribiendo...", "online", "typing…", "grabando audio…")
    }
}
