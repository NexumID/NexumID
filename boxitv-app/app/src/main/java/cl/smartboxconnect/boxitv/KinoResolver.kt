package cl.smartboxconnect.boxitv

import org.json.JSONArray
import org.json.JSONObject
import org.jsoup.Jsoup
import java.net.URI

/** Adaptador nativo para StreamSet, enlaces directos y reproductores HTML5 públicos.
 * Contrato de referencia https://github.com/xuper-plugin/kino-plugin-kino-resolver
 * No carga scripts, cookies, claves ni cabeceras arbitrarias de plugins.
 */
internal object KinoResolver {
    data class Stream(val url:String, val server:String, val lang:String="", val quality:String="", val referer:String?=null) {
        val label get() = listOf(server,lang,quality).filter { it.isNotBlank() }.joinToString(" · ")
    }
    data class Embed(val url:String, val lang:String="")
    private val video = Regex("""\.(m3u8|mp4|mkv|webm|m4v)$""",RegexOption.IGNORE_CASE)
    private val hosts = listOf("mp4upload.com","yourupload.com","voe.sx","streamtape.com",
        "playlatinsrc.co","gnulahd.ws","animeav1.com","byselapuix.com","player.zilla-networks.com",
        "vidmoly.biz","mixdrop.bz","vidoza.net","gamovideo.com")

    fun normalizeHost(url:String):String? {
        if (!url.startsWith("https://") || '|' in url) return null
        val uri=runCatching { URI(url) }.getOrNull() ?: return null
        val host=uri.host?.lowercase()?.removePrefix("www.") ?: return null
        if (uri.userInfo!=null || (uri.port !in listOf(-1,443) && !host.endsWith(".mp4upload.com")) || '.' !in host ||
            host.last().isDigit() && host.all { it.isDigit() || it=='.' } || host.endsWith(".local") || host.endsWith(".localhost")) return null
        return host
    }

    fun rank(url:String):Int {
        val host=normalizeHost(url) ?: return -1
        if (video.containsMatchIn(URI(url).path.orEmpty())) return 100
        val pos=hosts.indexOfFirst { host==it || host.endsWith("."+it) }
        return if (pos<0) -1 else 80-pos
    }

    fun streamSet(raw:String):List<Stream> {
        val root=JSONObject(raw)
        fun restricted(o:JSONObject)=listOf("drm","external","signing","embed").any { !o.isNull(it) && o.opt(it)!=false }
        if (restricted(root)) return emptyList()
        val rows=root.optJSONArray("streams") ?: JSONArray().put(root)
        return (0 until minOf(rows.length(),32)).mapNotNull { i ->
            val obj=rows.optJSONObject(i) ?: return@mapNotNull null
            if (restricted(obj)) return@mapNotNull null
            val url=obj.optString("url")
            val host=normalizeHost(url) ?: return@mapNotNull null
            val ref=obj.optString("referer").takeIf { normalizeHost(it)!=null && it.all { c -> c.code in 33..126 } }
            Stream(url,obj.optString("server").ifBlank { host }.take(40),obj.optString("lang").take(12),
                obj.optString("quality").take(18),ref)
        }.distinctBy { it.url }
    }

    fun anime(raw:String):List<Embed> {
        val nodes=JSONObject(raw).getJSONArray("nodes")
        val data=(nodes.length()-1 downTo 0).firstNotNullOfOrNull {
            nodes.optJSONObject(it)?.optJSONArray("data")?.takeIf { a -> a.optJSONObject(0)?.has("embeds")==true }
        } ?: return emptyList()
        val langs=data.getJSONObject(data.getJSONObject(0).getInt("embeds"))
        return langs.keys().asSequence().flatMap { lang ->
            val list=data.optJSONArray(langs.optInt(lang,-1)) ?: return@flatMap emptySequence<Embed>()
            (0 until list.length()).asSequence().mapNotNull { i ->
                val item=data.optJSONObject(list.optInt(i,-1)) ?: return@mapNotNull null
                val url=data.opt(item.optInt("url",-1)) as? String ?: return@mapNotNull null
                Embed(url,lang.take(10))
            }
        }.take(64).toList()
    }

    fun html(raw:String, page:String, lang:String="", includeFrames:Boolean=false):List<Embed> {
        val dom=Jsoup.parse(raw,page)
        val urls=dom.select("video[src],video source[src],meta[property=og:video],meta[property=og:video:url],meta[property=og:video:secure_url]").map {
            it.absUrl(if(it.hasAttr("src")) "src" else "content")
        }.toMutableList()
        if (includeFrames) {
            urls.addAll(dom.select("iframe[src]").map { it.absUrl("src") })
            dom.select("script[type=application/ld+json]").take(8).forEach { script ->
                val obj=runCatching { JSONObject(script.data()) }.getOrNull() ?: return@forEach
                urls.add(obj.optString("contentUrl"))
                urls.add(obj.optString("embedUrl"))
            }
        }
        return urls.distinct().filter { rank(it)==100 || includeFrames && rank(it)>0 }.take(16).map { Embed(it,lang) }
    }

    fun resolve(links:List<Embed>, origin:String, read:(String)->String):List<Stream> {
        val out=mutableListOf<Stream>()
        for ((url,lang) in links.distinctBy { it.url }.filter { rank(it.url)>0 }.sortedByDescending { rank(it.url) }.take(8)) {
            val host=normalizeHost(url) ?: continue
            if (rank(url)==100) out.add(Stream(url,host,lang,referer=origin))
            else {
                val page=try { read(url) } catch (e:java.io.IOException) { continue }
                for (source in html(page,url,lang)) {
                    out.add(Stream(source.url,host,lang,referer=url))
                }
            }
        }
        return out.distinctBy { it.url }
    }
}
