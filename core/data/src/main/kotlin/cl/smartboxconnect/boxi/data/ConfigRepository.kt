package cl.smartboxconnect.boxi.data

import android.content.Context
import cl.smartboxconnect.boxi.engine.Defaults
import cl.smartboxconnect.boxi.engine.model.BotConfig
import java.util.concurrent.CopyOnWriteArrayList

/**
 * Guarda y entrega la configuración. Todas las pantallas y el servicio leen de aquí,
 * así un cambio en «Respuestas» se aplica al instante en WhatsApp.
 */
class ConfigRepository(context: Context) {

    private val prefs = context.applicationContext.getSharedPreferences("boxi_config", Context.MODE_PRIVATE)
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
        save(ConfigJson.fromJson(text))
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
            it.testOnly = current.testOnly
            it.testContacts = current.testContacts
        })
    }

    fun addListener(l: () -> Unit) { listeners.add(l) }
    fun removeListener(l: () -> Unit) { listeners.remove(l) }

    private fun load(): BotConfig {
        val json = prefs.getString(KEY, null) ?: return Defaults.config()
        return runCatching { ConfigJson.fromJson(json) }.getOrElse { Defaults.config() }
    }

    private companion object {
        const val KEY = "config"
    }
}
