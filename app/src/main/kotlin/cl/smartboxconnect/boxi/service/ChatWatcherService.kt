package cl.smartboxconnect.boxi.service

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
import cl.smartboxconnect.boxi.Boxi

/**
 * Mira solo el NOMBRE del chat que tienes abierto en WhatsApp (no lee mensajes ni otras apps).
 * Cuando abres el chat de un cliente, o le escribes, Boxi se calla con él unas horas.
 */
class ChatWatcherService : AccessibilityService() {

    private var lastCheck = 0L
    private var lastName: String? = null
    private var lastPause = 0L
    private var lastSendLog = 0L

    override fun onAccessibilityEvent(event: AccessibilityEvent) {
        val pkg = event.packageName?.toString() ?: return
        if (pkg !in WhatsAppChat.PACKAGES) return
        try {
            when (event.eventType) {
                AccessibilityEvent.TYPE_VIEW_CLICKED -> onClick(event, pkg)
                AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED,
                AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED -> onScreenChanged(pkg)
            }
        } catch (_: Exception) {
        }
    }

    override fun onInterrupt() = Unit

    /** Abriste un chat. */
    private fun onScreenChanged(pkg: String) {
        val now = System.currentTimeMillis()
        if (now - lastCheck < 1_500) return
        lastCheck = now
        val cfg = Boxi.config.get()
        if (!cfg.enabled || !cfg.pauseWhenIOpen) return
        val name = openChatName(rootInActiveWindow ?: return, pkg) ?: return
        if (cfg.skips(name)) return
        if (name == lastName && now - lastPause < 60_000) return
        lastName = name
        lastPause = now
        if (Boxi.state.isPaused(name)) return
        Boxi.state.pause(name, cfg.pauseHours)
        Boxi.log.add(name, "", "Abriste el chat · Boxi se calla ${cfg.pauseHours} h")
        OwnerAlerts.cancel(this, name)
    }

    /** Tocaste «Enviar» en un chat: le escribiste tú. */
    private fun onClick(event: AccessibilityEvent, pkg: String) {
        val id = event.source?.viewIdResourceName ?: return
        if (id != "$pkg:id/send") return
        val cfg = Boxi.config.get()
        if (!cfg.enabled || !cfg.pauseWhenIOpen) return
        val name = openChatName(rootInActiveWindow ?: return, pkg) ?: return
        if (cfg.skips(name)) return
        Boxi.state.pause(name, cfg.pauseHours)
        val now = System.currentTimeMillis()
        if (now - lastSendLog > 600_000 || name != lastName) {
            lastSendLog = now
            lastName = name
            Boxi.log.add(name, "", "Le escribiste tú · Boxi se calla ${cfg.pauseHours} h")
        }
    }

    /** Nombre del chat abierto, o null si no estás dentro de un chat. */
    private fun openChatName(root: AccessibilityNodeInfo, pkg: String): String? {
        // Solo dentro de un chat existe la caja para escribir.
        if (!has(root, "$pkg:id/entry")) return null
        for (id in listOf("conversation_contact_name_text", "conversation_title", "conversation_contact_name")) {
            firstText(root.findAccessibilityNodeInfosByViewId("$pkg:id/$id"))?.let { return it }
        }
        for (bar in root.findAccessibilityNodeInfosByViewId("$pkg:id/toolbar")) {
            firstTextInside(bar, 0)?.let { return it }
        }
        return null
    }

    private fun has(root: AccessibilityNodeInfo, id: String) =
        root.findAccessibilityNodeInfosByViewId(id).isNotEmpty()

    private fun firstText(nodes: List<AccessibilityNodeInfo>): String? =
        nodes.firstNotNullOfOrNull { clean(it.text) }

    private fun firstTextInside(node: AccessibilityNodeInfo?, depth: Int): String? {
        if (node == null || depth > 6) return null
        if (node.className?.toString() == "android.widget.TextView") clean(node.text)?.let { return it }
        for (i in 0 until node.childCount) firstTextInside(node.getChild(i), depth + 1)?.let { return it }
        return null
    }

    private fun clean(text: CharSequence?): String? {
        val t = text?.toString()?.trim().orEmpty()
        return if (t.isEmpty() || t == "WhatsApp" || t == "WhatsApp Business") null else t
    }
}
