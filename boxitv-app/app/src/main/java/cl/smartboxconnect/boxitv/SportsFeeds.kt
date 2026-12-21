package cl.smartboxconnect.boxitv

import java.io.IOException
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.TimeZone
import okhttp3.Request
import okhttp3.HttpUrl.Companion.toHttpUrlOrNull
import org.json.JSONArray
import org.jsoup.Jsoup

internal object SportsFeeds {
    const val DEP = "https://elcanaldeportivo.org"
    const val RB = "https://www.rbtvplus18.website/es"
    private val path = Regex("""/ver/[a-zA-Z0-9_.-]+\.php""")
    private val rbPath = Regex("""/es/[a-zA-Z0-9_-]+/[^/?#]+/[^/?#]+\.html""")
    private val client by lazy {
        Net.client.newBuilder().followRedirects(false).followSslRedirects(false)
            .callTimeout(7,java.util.concurrent.TimeUnit.SECONDS).build()
    }

    private fun read(url:String):String {
        val request=Request.Builder().url(url).build()
        return client.newCall(request).execute().use { response ->
            if (!response.isSuccessful) throw IOException("HTTP "+response.code)
            val data=response.body?.source() ?: throw IOException()
            if (data.request(2L*1024*1024)) throw IOException()
            data.readUtf8()
        }
    }

    fun depSchedule() = parseDep(read("$DEP/partidos.json?v="+System.currentTimeMillis()/60000))

    fun parseDep(raw:String):List<SportsProvider.Event> {
        val rows=JSONArray(raw)
        val fmt=SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssZ",Locale.US).apply {
            timeZone=TimeZone.getTimeZone("UTC")
            isLenient=false
        }
        return (0 until minOf(rows.length(),600)).mapNotNull { i ->
            val row=rows.optJSONObject(i) ?: return@mapNotNull null
            val title=row.optString("equipos").trim().take(120)
            if (title.isBlank()) return@mapNotNull null
            val iso=row.optString("hora_utc").replace(' ','T').replace(Regex("""\.\d+"""),"")
                .replace("Z","+0000").replace(Regex("""([+-]\d\d):(\d\d)$"""),"$1$2")
            val date=if (iso.length==19) iso+"+0000" else iso
            val start=runCatching { fmt.parse(date)?.time }.getOrNull() ?: 0L
            val list=row.optJSONArray("canales") ?: JSONArray()
            val sources=(0 until minOf(list.length(),30)).mapNotNull { list.optJSONObject(it) }
            val valid=sources.filter { path.matches(it.optString("url")) }.distinctBy { it.optString("url") }
            val pages=valid.map { DEP+it.optString("url") }
            val stations=valid.ifEmpty { sources }.mapIndexed { index,source ->
                source.optString("nombre").trim().take(70).ifBlank { "Señal ${index+1}" }
            }
            val logo=row.optString("logo").takeIf { it.matches(Regex("""img/[\w.-]+""")) }?.let { "$DEP/$it" }.orEmpty()
            SportsProvider.Event(title,row.optString("liga").trim().trimEnd(':').ifBlank { "Deportes" },start,stations,pages,logo)
        }.sortedBy { it.start }
    }

    fun rbMatch(url:String):Boolean {
        val u=url.toHttpUrlOrNull() ?: return false
        return url.startsWith("$RB/") && rbPath.matches(u.encodedPath) && u.query==null && u.fragment==null
    }

    fun parseRb(raw:String):List<SportsProvider.Event> {
        val rows=JSONArray(raw)
        return (0 until minOf(300,rows.length())).mapNotNull { i ->
            val row=rows.optJSONObject(i) ?: return@mapNotNull null
            val url=row.optString("url")
            val title=row.optString("name").trim().take(140)
            if (!rbMatch(url) || title.isEmpty()) return@mapNotNull null
            SportsProvider.Event(title,"Deportes",0L,emptyList(),listOf(url))
        }.distinctBy { it.pages.first() }
    }

    private val published = Regex("""\bstreamUrls\s*=\s*(\[\s*"[^\]]{1,12000}\])""")
    fun depVideos(page:String, fetch:(String)->String = ::read):List<String> {
        if(!page.startsWith(DEP) || !path.matches(page.removePrefix(DEP))) return emptyList()
        var url=page
        repeat(3) {
            val raw=fetch(url)
            val direct=KinoResolver.html(raw,url).map { it.url }
            if (direct.isNotEmpty()) return direct
            if (url.startsWith("https://siempreon.shop/")) {
                val block=published.find(raw)?.groupValues?.get(1) ?: return emptyList()
                val data=JSONArray(block)
                return (0 until minOf(8,data.length())).map { data.optString(it) }
                    .filter { KinoResolver.normalizeHost(it)!=null }.distinct()
            }
            val frame=Jsoup.parse(raw,url).selectFirst("iframe[src]")?.absUrl("src") ?: return emptyList()
            if(!frame.startsWith("$DEP/") && !frame.startsWith("https://siempreon.shop/")) return emptyList()
            url=frame
        }
        return emptyList()
    }
}
