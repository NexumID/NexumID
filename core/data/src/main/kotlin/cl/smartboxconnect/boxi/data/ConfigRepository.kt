package cl.smartboxconnect.boxi.data

import android.content.Context
import cl.smartboxconnect.boxi.engine.Defaults
import cl.smartboxconnect.boxi.engine.SbcContent
import cl.smartboxconnect.boxi.engine.model.BotConfig
import java.util.concurrent.CopyOnWriteArrayList

/**
 * Guarda y entrega la configuración. Todas las pantallas y el servicio leen de aquí,
 * así un cambio en «Respuestas» se aplica al instante en WhatsApp.
 */
class ConfigRepository(context: Context) {

    private val prefs = context.applicationContext.getSharedPreferences("boxi_config", Context.MODE_PRIVATE)
    /** La app de prueba parte respondiendo solo a los contactos de prueba; la normal, a todos. */
    val isTestApp = context.packageName.endsWith(".prueba")
    private val listeners = CopyOnWriteArrayList<() -> Unit>()

    @Volatile
    private var cached: BotConfig? = null

    /** Copia de trabajo: modifícala y luego llama a [save]. */
    fun get(): BotConfig = (cached ?: load().also { cached = it }).deepCopy()

    fun save(config: BotConfig) {
        cached = config.deepCopy()
        prefs.edit().putString(KEY, ConfigJson.toJson(config)).apply()
        listeners.forEach { it() }
    }

    /** Atajo para cambiar algo y guardar en una línea: `repo.update { it.sundays = true }`. */
    inline fun update(change: (BotConfig) -> Unit) {
        val c = get()
        change(c)
        save(c)
    }

    fun exportJson(): String = ConfigJson.toJson(get())

    /** @return true si el texto era una configuración válida. */
    fun importJson(text: String): Boolean = try {
        save(ConfigJson.fromJson(text).also { it.testOnly = isTestApp })
        true
    } catch (e: Exception) {
        false
    }

    /** Vuelve a los textos de fábrica, pero conserva a quién no responde. */
    fun restoreDefaults() {
        val current = get()
        save(Defaults.config().also {
            it.blocked.addAll(current.blocked)
            it.enabled = current.enabled
            it.aiOn = current.aiOn
            it.aiNotes = current.aiNotes
            it.services.addAll(current.services)
            it.testOnly = current.testOnly
            it.testContacts = current.testContacts
        })
    }

    fun addListener(l: () -> Unit) { listeners.add(l) }
    fun removeListener(l: () -> Unit) { listeners.remove(l) }

    private fun load(): BotConfig {
        val json = prefs.getString(KEY, null) ?: return Defaults.config().also { prefs.edit().putInt(CONTENT, SbcContent.VERSION).apply(); SbcContent.apply(it); it.testOnly = isTestApp }
        return runCatching { ConfigJson.fromJson(json) }.getOrElse { Defaults.config() }.also { if (!isTestApp) it.testOnly = false }
    }

    // ───────────── Contenido de Smart Box Connect ─────────────

    /** Carga precios, horario y pasos, y guarda lo que había por si quieres volver atrás. */
    fun loadSbcContent() {
        // Se conserva la copia más antigua: es la que tiene tus respuestas originales.
        if (!canUndoContent) prefs.edit().putString(BEFORE, exportJson()).apply()
        prefs.edit().putInt(CONTENT, SbcContent.VERSION).apply()
        update { SbcContent.apply(it) }
    }

    /** Hay precios, pasos o soluciones nuevas que todavía no cargas. */
    val hasNewContent: Boolean get() = get().services.isEmpty() || prefs.getInt(CONTENT, 0) < SbcContent.VERSION

    val canUndoContent: Boolean get() = prefs.contains(BEFORE)

    /** Vuelve a las respuestas de antes, sin tocar la lista de «nunca responder» de ahora. */
    fun undoContent() {
        val old = runCatching { ConfigJson.fromJson(prefs.getString(BEFORE, null).orEmpty()) }.getOrNull() ?: return
        val now = get()
        old.blocked.clear(); old.blocked.addAll(now.blocked)
        old.enabled = now.enabled; old.testOnly = now.testOnly; old.testContacts = now.testContacts; old.aiOn = now.aiOn
        prefs.edit().remove(BEFORE).apply()
        save(old)
    }

    private companion object {
        const val KEY = "config"
        const val CONTENT = "content_version"
        const val BEFORE = "config_before_sbc"
    }
}
