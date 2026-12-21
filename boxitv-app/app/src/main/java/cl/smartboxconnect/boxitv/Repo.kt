package cl.smartboxconnect.boxitv

import android.content.Context
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.withContext
import java.io.File

/** Datos de la app: configuración del panel + canales de todas las listas y plugins. */
object Repo {
    @Volatile var config: BoxiConfig = BoxiConfig.empty()
        private set
    @Volatile var channels: List<Channel> = emptyList()
        private set
    @Volatile var lastErrors: Int = 0
        private set

    /** Cola para el reproductor a pantalla completa (canal arriba/abajo). */
    var queue: List<Channel> = emptyList()

    fun configUrl() = Prefs.configUrlOverride.ifEmpty { BuildConfig.CONFIG_URL }
    fun updateUrl() = Prefs.updateUrlOverride.ifEmpty { BuildConfig.UPDATE_URL }

    fun loadCachedConfig() {
        // Retirar solo el servidor temporal usado en la prueba 1007.
        val source = Prefs.configUrlOverride.trim().substringBefore('?').trimEnd('/')
        if (source == "https://nexumid.cl/boxitv/anime.json" ||
            source == "https://raw.githubusercontent.com/NexumID/NexumID/main/boxitv/anime.json") {
            Prefs.configUrlOverride = ""
            Prefs.cachedConfig = ""
            config = BoxiConfig.empty()
        }
        val c = Prefs.cachedConfig
        if (c.isNotEmpty()) try { config = BoxiConfig.parse(c) } catch (_: Exception) { }
    }

    @Volatile var panelUpdated = false
        private set

    private fun readConfig(url: String): Pair<String, BoxiConfig> {
        val raw = Net.text(Net.fresh(url))
        return raw to BoxiConfig.parse(raw)
    }

    /** Baja la configuración del panel. Si falla, sigue con la última guardada. */
    suspend fun refreshConfig(): Boolean = withContext(Dispatchers.IO) {
        try {
            val url = configUrl()
            var (text, cfg) = try {
                readConfig(url)
            } catch (failure: Exception) {
                // Solo para el servidor original. Respetar siempre las instalaciones personalizadas.
                if (url != "https://raw.githubusercontent.com/NexumID/NexumID/main/boxitv/config.json") throw failure
                readConfig("https://nexumid.cl/boxitv/config.json")
            }
            // Si el panel indica que la configuración se mudó, la app se va sola a la nueva dirección
            if (cfg.moverA.startsWith("http") && cfg.moverA != configUrl()) {
                try {
                    val t2 = Net.text(Net.fresh(cfg.moverA))
                    val c2 = BoxiConfig.parse(t2)
                    Prefs.configUrlOverride = cfg.moverA
                    text = t2; cfg = c2
                } catch (_: Exception) { }
            }
            Prefs.cachedConfig = text
            config = cfg
            panelUpdated = true
            true
        } catch (_: Exception) {
            panelUpdated = false
            loadCachedConfig()
            false
        }
    }

    private fun cacheDir(ctx: Context) = File(ctx.filesDir, "listas").apply { mkdirs() }
    private fun cacheFile(ctx: Context, url: String) = File(cacheDir(ctx), "l" + Integer.toHexString(url.hashCode()) + ".dat")

    private data class Src(val url: String, val tipo: String, val seccion: String)

    private fun sources(): List<Src> {
        val c = config
        val out = ArrayList<Src>()
        c.listas.forEach { out.add(Src(it.url, "m3u", it.seccion)) }
        Prefs.localLists().forEach { out.add(Src(it.url, "m3u", it.seccion)) }
        c.plugins.forEach { p ->
            when (p.tipo) {
                "m3u", "json" -> if (p.url.isNotEmpty()) out.add(Src(p.url, p.tipo, p.seccion))
            }
        }
        return out.distinctBy { it.url }
    }

    /**
     * Carga los canales. cacheOnly = true usa solo lo guardado en el equipo (arranque instantáneo);
     * después se llama con false para traer lo nuevo de internet.
     */
    suspend fun loadChannels(ctx: Context, cacheOnly: Boolean): List<Channel> = withContext(Dispatchers.IO) {
        val srcs = sources()
        val errors = java.util.concurrent.atomic.AtomicInteger(0)
        val epgUrls = LinkedHashSet<String>()
        val parts: List<List<Channel>> = coroutineScope {
            srcs.map { s ->
                async {
                    val f = cacheFile(ctx, s.url)
                    if (!cacheOnly) {
                        try { Net.download(s.url, f) } catch (_: Exception) { errors.incrementAndGet() }
                    }
                    if (!f.exists()) return@async emptyList<Channel>()
                    val list = ArrayList<Channel>()
                    val localEpg = LinkedHashSet<String>()
                    try {
                        if (s.tipo == "json") M3u.parseJson(f.readText(), list)
                        else f.bufferedReader().use { M3u.parse(it, list, localEpg) }
                    } catch (_: Exception) { errors.incrementAndGet() }
                    if (s.seccion.isNotEmpty() && s.seccion != "auto") list.forEach { it.section = s.seccion; fixed.add(it) }
                    synchronized(epgUrls) { epgUrls.addAll(localEpg) }
                    list
                }
            }.awaitAll()
        }

        val all = ArrayList<Channel>()
        // Canales sueltos agregados como plugin
        config.plugins.filter { it.tipo == "canal" && it.url.isNotEmpty() }.forEach { p ->
            all.add(Channel(p.nombre, p.url, p.icono, p.descripcion.ifEmpty { "Plugins" }, "", "", null, null).also {
                if (p.seccion.isNotEmpty() && p.seccion != "auto") { it.section = p.seccion; fixed.add(it) }
            })
        }
        parts.forEach { all.addAll(it) }
        val coll = java.text.Collator.getInstance(java.util.Locale("es", "CL")).apply { strength = java.text.Collator.PRIMARY }
        // Orden alfabético (sin importar mayúsculas ni tildes) y numeración según ese orden
        val unique = all.distinctBy { it.url }.sortedWith { a, b -> coll.compare(a.name.trim(), b.name.trim()) }
        classify(unique)
        unique.forEachIndexed { i, ch -> ch.number = i + 1 }
        fixed.clear()
        lastErrors = errors.get()
        channels = unique

        config.plugins.filter { it.tipo == "epg" && it.url.isNotEmpty() }.forEach { epgUrls.add(it.url) }
        pendingEpg = epgUrls.toList()
        unique
    }

    private val fixed: MutableSet<Channel> = java.util.Collections.newSetFromMap(java.util.concurrent.ConcurrentHashMap())
    @Volatile private var pendingEpg: List<String> = emptyList()

    /** Quita tildes y pasa a minúsculas para comparar palabras clave. */
    private fun norm(t: String): String =
        java.text.Normalizer.normalize(t.lowercase(), java.text.Normalizer.Form.NFD).replace(Regex("\\p{Mn}+"), "")

    /**
     * Asigna cada canal a su sección (Anime, Películas, Series, Deportes, +18…).
     * Orden: 1) +18 por categoría, nombre o enlace; 2) categoría (group-title); 3) tipo de enlace
     * (Xtream /movie/ = Películas, /series/ = Series); 4) nombre del canal. Si nada calza: TV en vivo.
     */
    private fun classify(list: List<Channel>) {
        val secs = config.secciones
        val adult = secs.filter { it.adulto }.map { s -> s to s.claves.map { norm(it) } }
        val others = secs.filter { !it.adulto && it.id != "live" && it.claves.isNotEmpty() }.map { s -> s to s.claves.map { norm(it) } }
        val pelis = secs.firstOrNull { it.id == "peliculas" }?.id
        val series = secs.firstOrNull { it.id == "series" }?.id
        for (ch in list) {
            if (fixed.contains(ch)) continue
            val g = norm(ch.group)
            val n = norm(ch.name)
            val u = ch.url.lowercase()
            ch.section = adult.firstOrNull { (_, k) -> k.any { g.contains(it) || n.contains(it) || u.contains(it) } }?.first?.id
                ?: others.firstOrNull { (_, k) -> k.any { g.contains(it) } }?.first?.id
                ?: (if (u.contains("/movie/") && pelis != null) pelis else null)
                ?: (if (u.contains("/series/") && series != null) series else null)
                ?: others.firstOrNull { (_, k) -> k.any { n.contains(it) } }?.first?.id
                ?: "live"
        }
    }

    /** Guía de programación (en segundo plano, después de mostrar los canales). */
    suspend fun loadEpg(ctx: Context, cacheOnly: Boolean) = withContext(Dispatchers.IO) {
        val urls = pendingEpg
        if (urls.isEmpty()) return@withContext
        val files = urls.mapNotNull { u ->
            val f = File(cacheDir(ctx), "e" + Integer.toHexString(u.hashCode()) + ".xml")
            val stale = !f.exists() || System.currentTimeMillis() - f.lastModified() > 6 * 3600_000L
            if (!cacheOnly && stale) try { Net.download(u, f) } catch (_: Exception) { }
            if (f.exists()) f else null
        }
        val live = channels.filter { it.section == "live" || it.section == "deportes" || it.section == "anime" }
        Epg.load(files, live.ifEmpty { channels })
    }

    /** Ajusta la URL según el formato de TV en vivo elegido (HLS o TS, para listas tipo Xtream). */
    fun playableUrl(url: String): String {
        val isXtreamLive = url.contains("/live/")
        return when (Prefs.liveFormat) {
            "hls" -> if (isXtreamLive && url.endsWith(".ts")) url.removeSuffix(".ts") + ".m3u8" else url
            "ts" -> if (isXtreamLive && url.endsWith(".m3u8")) url.removeSuffix(".m3u8") + ".ts" else url
            else -> url
        }
    }

    fun clearListCache(ctx: Context) {
        cacheDir(ctx).listFiles()?.forEach { it.delete() }
    }
}
