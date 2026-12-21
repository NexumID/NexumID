package cl.smartboxconnect.boxitv

import android.util.Xml
import org.json.JSONArray
import org.json.JSONObject
import org.xmlpull.v1.XmlPullParser
import java.io.BufferedInputStream
import java.io.BufferedReader
import java.io.File
import java.io.InputStream
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.zip.GZIPInputStream

object M3u {
    /** Solo líneas que son un enlace real (evita leer páginas HTML como si fueran listas). */
    private val URL_LINE = Regex("^(https?|rtmp|rtmps|rtsp|udp|rtp|mms|srt)://\\S+$", RegexOption.IGNORE_CASE)
    private val ATTR = Regex("([A-Za-z0-9_-]+)=\"([^\"]*)\"")

    private fun attrs(s: String): Map<String, String> {
        val m = HashMap<String, String>()
        ATTR.findAll(s).forEach { m[it.groupValues[1].lowercase()] = it.groupValues[2] }
        return m
    }

    /** Primera coma que no esté dentro de comillas: ahí empieza el nombre del canal. */
    private fun titleComma(l: String): Int {
        var q = false
        for (i in l.indices) {
            val c = l[i]
            if (c == '"') q = !q else if (c == ',' && !q) return i
        }
        return -1
    }

    /** Lee una lista M3U línea a línea (no la carga entera en memoria). */
    fun parse(reader: BufferedReader, out: MutableList<Channel>, epgUrls: MutableSet<String>) {
        var name = ""
        var a: Map<String, String> = emptyMap()
        var ua: String? = null
        var ref: String? = null
        var grp: String? = null
        var hasInf = false
        while (true) {
            val raw = reader.readLine() ?: break
            val l = raw.trim()
            if (l.isEmpty()) continue
            when {
                l.startsWith("#EXTM3U", true) -> {
                    val h = attrs(l)
                    (h["url-tvg"] ?: h["x-tvg-url"])?.split(',')?.map { it.trim() }?.filter { it.startsWith("http") }?.let { epgUrls.addAll(it) }
                }
                l.startsWith("#EXTINF", true) -> {
                    val c = titleComma(l)
                    if (c > 0) {
                        a = attrs(l.substring(0, c)); name = l.substring(c + 1).trim()
                    } else {
                        a = attrs(l); name = ""
                    }
                    hasInf = true
                }
                l.startsWith("#EXTVLCOPT:http-user-agent=", true) -> ua = l.substringAfter('=').trim()
                l.startsWith("#EXTVLCOPT:http-referrer=", true) -> ref = l.substringAfter('=').trim()
                l.startsWith("#EXTGRP:", true) -> grp = l.substringAfter(':').trim()
                l.startsWith("#") -> { }
                else -> {
                    if (URL_LINE.matches(l)) {
                        val finalName = name.ifEmpty { a["tvg-name"] ?: l.substringAfterLast('/').substringBefore('?') }
                        out.add(
                            Channel(
                                name = finalName,
                                url = l,
                                logo = a["tvg-logo"] ?: a["logo"] ?: "",
                                group = (a["group-title"] ?: grp ?: "").ifEmpty { "Sin categoría" },
                                tvgId = a["tvg-id"] ?: "",
                                tvgName = a["tvg-name"] ?: "",
                                userAgent = ua ?: a["user-agent"],
                                referrer = ref,
                                mediaType = a["stream-type"] ?: a["tvg-type"] ?: a["type"] ?: "",
                            )
                        )
                    }
                    if (hasInf) { name = ""; a = emptyMap(); ua = null; ref = null; grp = null; hasInf = false }
                }
            }
        }
    }

    /** Lista en JSON: [{"nombre","url","logo","grupo"}] o {"canales":[...]} */
    fun parseJson(text: String, out: MutableList<Channel>) {
        val t = text.trim()
        val arr: JSONArray = if (t.startsWith("[")) JSONArray(t) else JSONObject(t).optJSONArray("canales") ?: JSONArray()
        for (i in 0 until arr.length()) {
            val o = arr.optJSONObject(i) ?: continue
            val url = o.optString("url")
            if (url.isEmpty()) continue
            out.add(
                Channel(
                    o.optString("nombre", o.optString("name", "Canal")), url, o.optString("logo").ifBlank { o.optString("tvg-logo", o.optString("stream_icon")) },
                    o.optString("grupo", o.optString("group", "Plugins")), o.optString("tvgId"), "",
                    o.optString("userAgent").ifEmpty { null }, o.optString("referer").ifEmpty { null },
                    mediaType = o.optString("stream_type").ifBlank { o.optString("type") }.ifBlank { o.optString("tipo") }
                )
            )
        }
    }
}

class Prog(val start: Long, val stop: Long, val title: String)

/** Guía de programación XMLTV (.xml o .xml.gz). Solo guarda lo necesario para ahorrar RAM. */
object Epg {
    @Volatile private var byId: Map<String, List<Prog>> = emptyMap()
    @Volatile private var nameToId: Map<String, String> = emptyMap()

    fun isEmpty() = byId.isEmpty()

    private val fmtZ = SimpleDateFormat("yyyyMMddHHmmss Z", Locale.US)
    private val fmt = SimpleDateFormat("yyyyMMddHHmmss", Locale.US)

    private fun time(s: String?): Long {
        if (s.isNullOrBlank()) return 0
        return try {
            val t = s.trim()
            if (t.length > 15) fmtZ.parse(t)?.time ?: 0 else fmt.parse(t.take(14))?.time ?: 0
        } catch (_: Exception) { 0 }
    }

    @Synchronized
    fun load(files: List<File>, channels: List<Channel>) {
        val wantIds = HashSet<String>()
        val wantNames = HashSet<String>()
        channels.forEach {
            if (it.tvgId.isNotEmpty()) wantIds.add(it.tvgId.lowercase())
            wantNames.add(it.name.lowercase()); if (it.tvgName.isNotEmpty()) wantNames.add(it.tvgName.lowercase())
        }
        val now = System.currentTimeMillis()
        val from = now - 3 * 3600_000L
        val to = now + 14 * 3600_000L
        val map = HashMap<String, MutableList<Prog>>()
        val names = HashMap<String, String>()
        val keep = HashSet<String>(wantIds)

        for (f in files) {
            try {
                openMaybeGz(f.inputStream()).use { input ->
                    val p = Xml.newPullParser()
                    p.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false)
                    p.setInput(input, null)
                    var curChannel: String? = null
                    var progCh: String? = null
                    var pStart = 0L
                    var pStop = 0L
                    var ev = p.eventType
                    while (ev != XmlPullParser.END_DOCUMENT) {
                        if (ev == XmlPullParser.START_TAG) {
                            when (p.name) {
                                "channel" -> curChannel = p.getAttributeValue(null, "id")?.lowercase()
                                "display-name" -> if (curChannel != null) {
                                    val dn = p.nextText().trim().lowercase()
                                    if (dn in wantNames) { names[dn] = curChannel!!; keep.add(curChannel!!) }
                                }
                                "programme" -> {
                                    val ch = p.getAttributeValue(null, "channel")?.lowercase()
                                    pStart = time(p.getAttributeValue(null, "start"))
                                    pStop = time(p.getAttributeValue(null, "stop"))
                                    progCh = if (ch != null && ch in keep && pStop > from && pStart < to) ch else null
                                }
                                "title" -> if (progCh != null) {
                                    val title = p.nextText().trim()
                                    map.getOrPut(progCh!!) { ArrayList() }.add(Prog(pStart, pStop, title))
                                    progCh = null
                                }
                            }
                        } else if (ev == XmlPullParser.END_TAG) {
                            if (p.name == "channel") curChannel = null
                            if (p.name == "programme") progCh = null
                        }
                        ev = p.next()
                    }
                }
            } catch (_: Exception) { }
        }
        map.values.forEach { l -> l.sortBy { it.start } }
        byId = map
        nameToId = names
    }

    private fun openMaybeGz(raw: InputStream): InputStream {
        val b = BufferedInputStream(raw, 64 * 1024)
        b.mark(2)
        val b1 = b.read(); val b2 = b.read()
        b.reset()
        return if (b1 == 0x1f && b2 == 0x8b) GZIPInputStream(b, 64 * 1024) else b
    }

    private fun progs(ch: Channel): List<Prog>? {
        val m = byId
        if (m.isEmpty()) return null
        if (ch.tvgId.isNotEmpty()) m[ch.tvgId.lowercase()]?.let { return it }
        val id = nameToId[ch.tvgName.lowercase()] ?: nameToId[ch.name.lowercase()] ?: return null
        return m[id]
    }

    /** (actual, siguiente) */
    fun nowNext(ch: Channel): Pair<Prog?, Prog?> {
        val l = progs(ch) ?: return Pair(null, null)
        val now = System.currentTimeMillis()
        val i = l.indexOfFirst { it.start <= now && it.stop > now }
        if (i < 0) return Pair(null, l.firstOrNull { it.start > now })
        return Pair(l[i], l.getOrNull(i + 1))
    }
}
