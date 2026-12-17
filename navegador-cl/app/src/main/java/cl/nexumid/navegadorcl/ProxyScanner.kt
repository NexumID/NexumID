package cl.nexumid.navegadorcl

import android.content.Context
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.joinAll
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Semaphore
import kotlinx.coroutines.sync.withPermit
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.InetSocketAddress
import java.net.Proxy
import java.net.URL
import java.util.Collections
import java.util.concurrent.atomic.AtomicInteger

/** Un proxy HTTP público que se comprobó con salida en Chile. */
data class ProxyInfo(
    val host: String,
    val port: Int,
    val latencyMs: Long = 0,
    val exitIp: String = "",
) {
    val key: String get() = "$host:$port"
}

/**
 * Descarga listas públicas de proxies de Chile y las prueba DESDE EL TELÉFONO.
 *
 * Un proxy sirve si:
 *  1) por HTTP, ip-api.com ve una IP de Chile (countryCode = CL), y
 *  2) permite HTTPS (túnel CONNECT): google.com/generate_204 responde 204.
 *
 * Los que funcionaron se guardan y se prueban primero la próxima vez.
 */
class ProxyScanner(context: Context) {

    private val prefs = context.getSharedPreferences("proxies", Context.MODE_PRIVATE)

    companion object {
        /** Se detiene al encontrar esta cantidad de proxies buenos. */
        const val TARGET = 6
        const val PARALLEL = 40
        const val TIMEOUT_MS = 6000
        const val MAX_CANDIDATES = 500

        private const val GEO_URL = "http://ip-api.com/json/?fields=status,countryCode,query"
        private const val HTTPS_URL = "https://www.google.com/generate_204"

        /** Listas públicas filtradas por Chile (si alguna cae, se usan las demás). */
        private val SOURCES = listOf(
            "https://api.proxyscrape.com/v4/free-proxy-list/get?request=display_proxies&country=cl&protocol=http&proxy_format=ipport&format=text&timeout=10000",
            "https://raw.githubusercontent.com/proxifly/free-proxy-list/main/proxies/countries/CL/data.txt",
            "https://proxylist.geonode.com/api/proxy-list?country=CL&protocols=http%2Chttps&limit=200&page=1&sort_by=lastChecked&sort_type=desc",
            "https://www.proxy-list.download/api/v1/get?type=http&country=CL",
        )

        private val IP_PORT = Regex("""(\d{1,3}(?:\.\d{1,3}){3}):(\d{2,5})""")
    }

    // ------------------------------------------------------------------ //
    /** Escanea y devuelve los proxies chilenos que funcionan, del más rápido al más lento. */
    suspend fun scan(onProgress: (done: Int, total: Int, found: Int) -> Unit): List<ProxyInfo> =
        withContext(Dispatchers.IO) {
            val candidates = (cached() + fetchCandidates())
                .distinctBy { it.key }
                .take(MAX_CANDIDATES)

            val found = Collections.synchronizedList(mutableListOf<ProxyInfo>())
            val done = AtomicInteger()
            val sem = Semaphore(PARALLEL)
            onProgress(0, candidates.size, 0)

            candidates.map { p ->
                launch {
                    sem.withPermit {
                        if (found.size < TARGET) test(p)?.let { found.add(it) }
                    }
                    onProgress(done.incrementAndGet(), candidates.size, found.size)
                }
            }.joinAll()

            val result = found.sortedBy { it.latencyMs }
            if (result.isNotEmpty()) save(result)
            result
        }

    // ------------------------------------------------------------------ //
    private fun cached(): List<ProxyInfo> =
        (prefs.getString("good", "") ?: "").split(",").mapNotNull { parse(it) }

    private fun save(list: List<ProxyInfo>) {
        prefs.edit().putString("good", list.joinToString(",") { it.key }).apply()
    }

    private fun parse(s: String): ProxyInfo? {
        val m = IP_PORT.find(s) ?: return null
        val port = m.groupValues[2].toIntOrNull() ?: return null
        if (port !in 1..65535) return null
        return ProxyInfo(m.groupValues[1], port)
    }

    private suspend fun fetchCandidates(): List<ProxyInfo> = coroutineScope {
        SOURCES.map { src ->
            async(Dispatchers.IO) { download(src)?.let { extract(it) } ?: emptyList() }
        }.awaitAll().flatten()
    }

    private fun download(url: String): String? {
        var c: HttpURLConnection? = null
        return try {
            c = URL(url).openConnection() as HttpURLConnection
            c.connectTimeout = 8000
            c.readTimeout = 12000
            c.setRequestProperty("User-Agent", "Mozilla/5.0")
            if (c.responseCode != 200) null
            else c.inputStream.bufferedReader().use { it.readText() }
        } catch (e: Exception) {
            null
        } finally {
            c?.disconnect()
        }
    }

    /** Acepta texto "ip:puerto" por línea o el JSON de geonode. Descarta SOCKS. */
    private fun extract(body: String): List<ProxyInfo> {
        val out = mutableListOf<ProxyInfo>()
        if (body.trimStart().startsWith("{")) {
            try {
                val arr = JSONObject(body).optJSONArray("data")
                if (arr != null) {
                    for (i in 0 until arr.length()) {
                        val o = arr.getJSONObject(i)
                        val protocols = o.optJSONArray("protocols")?.toString() ?: ""
                        val port = o.optString("port").toIntOrNull()
                        if (protocols.contains("http") && port != null) {
                            out += ProxyInfo(o.optString("ip"), port)
                        }
                    }
                }
            } catch (_: Exception) { }
            return out
        }
        body.lineSequence().forEach { line ->
            val l = line.trim().lowercase()
            if (l.isEmpty() || l.startsWith("socks")) return@forEach
            parse(l)?.let { out += it }
        }
        return out
    }

    /** Prueba un proxy. Devuelve null si no sirve o si no sale por Chile. */
    private fun test(p: ProxyInfo): ProxyInfo? {
        val proxy = Proxy(Proxy.Type.HTTP, InetSocketAddress(p.host, p.port))
        val t0 = System.nanoTime()

        // 1) País de salida
        var exitIp = ""
        var c: HttpURLConnection? = null
        try {
            c = URL(GEO_URL).openConnection(proxy) as HttpURLConnection
            c.connectTimeout = TIMEOUT_MS
            c.readTimeout = TIMEOUT_MS
            c.instanceFollowRedirects = false
            if (c.responseCode != 200) return null
            val j = JSONObject(c.inputStream.bufferedReader().use { it.readText() })
            if (j.optString("status") != "success" || j.optString("countryCode") != "CL") return null
            exitIp = j.optString("query")
        } catch (e: Exception) {
            return null
        } finally {
            c?.disconnect()
        }

        // 2) HTTPS a través del proxy (la mayoría de los sitios lo necesitan)
        var s: HttpURLConnection? = null
        try {
            s = URL(HTTPS_URL).openConnection(proxy) as HttpURLConnection
            s.connectTimeout = TIMEOUT_MS
            s.readTimeout = TIMEOUT_MS
            s.instanceFollowRedirects = false
            if (s.responseCode != 204) return null
        } catch (e: Exception) {
            return null
        } finally {
            s?.disconnect()
        }

        return p.copy(latencyMs = (System.nanoTime() - t0) / 1_000_000, exitIp = exitIp)
    }
}
