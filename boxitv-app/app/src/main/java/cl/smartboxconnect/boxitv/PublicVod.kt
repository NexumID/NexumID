package cl.smartboxconnect.boxitv

import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.Request
import org.json.JSONObject
import org.jsoup.Jsoup
import java.io.IOException
import okio.GzipSource
import okio.buffer

/** Solo datos públicos. No ejecuta JavaScript de los proveedores. */
internal object PublicVod {
    const val PEDIA = "https://pelispedia.mov"
    private const val HD = "https://github.com/xuper-plugin/kino-plugin-hdfull/releases/download/catalog/"
    private val card = Regex("""https://pelispedia\.mov/(pelicula|serie)/[\w-]+/?""")
    private val episode = Regex("""https://pelispedia\.mov/api/episodio/serie/[\w-]+/\d+/\d+""")
    private val player = Regex("""https://pelispedia\.mov/vidurl/tt\d+(-\d+x\d+)?/?""")
    private val refPattern = Regex("""[ms]:\d+""")

    private fun read(url:String):String {
        val request=Request.Builder().url(url).build()
        return Net.client.newCall(request).execute().use { r ->
            if (!r.isSuccessful) throw IOException("HTTP "+r.code)
            val raw=r.body?.source() ?: throw IOException()
            val src=if (raw.request(2) && raw.buffer[0].toInt()==31 && raw.buffer[1].toInt()==-117)
                GzipSource(raw).buffer() else raw
            src.use {
                if (it.request(4L*1024*1024)) throw IOException("Catálogo demasiado grande")
                it.readUtf8()
            }
        }
    }

    fun kinora(section:String,q:String,page:Int,slug:String,cover:String):AnimeCatalog.Page {
        require(section=="peliculas" || section=="series")
        if (slug.isNotEmpty()) {
            require(card.matches(slug) && slug.startsWith("$PEDIA/serie/"))
            val base=slug.removePrefix(PEDIA).trimEnd('/')
            val episodes=Jsoup.parse(read(slug),slug).select("a.episode-link[data-season][data-episode]").mapNotNull {
                val s=it.attr("data-season").toIntOrNull()?.takeIf { n -> n>=0 } ?: return@mapNotNull null
                val e=it.attr("data-episode").toIntOrNull()?.takeIf { n -> n>0 } ?: return@mapNotNull null
                val subtitle=it.selectFirst("span")?.text().orEmpty()
                AnimeCatalog.Item("Episodio $e  $subtitle","$PEDIA/api/episodio$base/$s/$e",cover,e,s)
            }.distinctBy { it.slug }.sortedWith(compareBy({it.season},{it.episode}))
            return AnimeCatalog.Page(episodes,1)
        }
        val url=PEDIA.toHttpUrl().newBuilder().apply {
            if(q.isBlank()) addPathSegment(section) else addPathSegment("search").addQueryParameter("s",q)
            if(page>1) addQueryParameter("page",page.toString())
        }.build().toString()
        val doc=Jsoup.parse(read(url),url)
        val prefix=if(section=="series") "$PEDIA/serie/" else "$PEDIA/pelicula/"
        val items=doc.select("a[href]").mapNotNull { a ->
            val ref=a.absUrl("href")
            if (!ref.startsWith(prefix) || !card.matches(ref)) return@mapNotNull null
            val img=a.selectFirst("img") ?: return@mapNotNull null
            val title=a.selectFirst("h2,h3")?.text().orEmpty().ifBlank { img.attr("title").substringBefore(" - Ver ") }
            if(title.isBlank()) return@mapNotNull null
            val poster=img.absUrl("src").takeIf { it.startsWith("https://image.tmdb.org/") }.orEmpty()
            AnimeCatalog.Item(title,ref,poster,if(section=="series") 0 else -1)
        }.distinctBy { it.slug }
        val more=doc.select("a[href*=page]").any { a ->
            a.absUrl("href").substringAfter("page=","").substringBefore('&').toIntOrNull()==page+1
        }
        return AnimeCatalog.Page(items,if(more) page+1 else page)
    }

    fun kinoraLinks(ref:String, onFrame:(String)->Unit = {}):List<KinoResolver.Embed> {
        require(episode.matches(ref) || card.matches(ref))
        val html=if(episode.matches(ref)) JSONObject(read(ref)).getString("html") else read(ref)
        val links=KinoResolver.html(html,ref,includeFrames=true)
        val frame=Jsoup.parse(html,ref).select("iframe[src]").map { it.absUrl("src") }.firstOrNull { player.matches(it) }
        if(frame!=null) onFrame(frame)
        return if(frame==null || links.any { KinoResolver.rank(it.url)==100 }) links
            else links+KinoResolver.html(read(frame),frame,includeFrames=true)
    }

    // Una sola copia del índice compacto con caducidad, sin construir un árbol de todos los episodios.
    private var index:JSONObject?=null
    private var updated=0L
    @Synchronized private fun codes(ref:String):String {
        require(refPattern.matches(ref))
        val now=System.currentTimeMillis()
        if(index==null || now-updated !in 0L..900000L) {
            index=JSONObject(read(HD+"catalog.json"))
            updated=now
        }
        val prefix=ref.substringAfter(':')+":"
        val data=checkNotNull(index).getString(if(ref.startsWith("s:")) "series" else "movies")
        return data.lineSequence().firstOrNull { it.startsWith(prefix) }?.removePrefix(prefix).orEmpty()
    }

    fun hd(section:String,q:String,slug:String,cover:String):AnimeCatalog.Page {
        if(slug.isNotEmpty()) {
            require(slug.startsWith("s:"))
            val episodes=codes(slug).split(';').mapNotNull {
                val key=it.substringBefore('=')
                val season=key.substringBefore('.').toIntOrNull() ?: return@mapNotNull null
                val number=key.substringAfter('.').toIntOrNull() ?: return@mapNotNull null
                if(number<1 || season<0) return@mapNotNull null
                AnimeCatalog.Item("Episodio $number","$slug/$key",cover,number,season)
            }.sortedWith(compareBy({it.season},{it.episode}))
            return AnimeCatalog.Page(episodes,1)
        }
        val series=section=="series"
        val rows=JSONObject(read(HD+"home-screen.json.gz")).getJSONObject("tabs")
            .getJSONObject(if(series) "series" else "movies").getJSONArray("rows")
        val items=mutableListOf<AnimeCatalog.Item>()
        for(i in 0 until rows.length()) {
            val list=rows.getJSONObject(i).getJSONArray("items")
            for(j in 0 until list.length()) {
                val item=list.getJSONObject(j)
                val ref=item.optString("ref")
                val title=item.optString("title")
                if(!refPattern.matches(ref) || ref.startsWith("s:")!=series || title.isBlank() || !title.contains(q.trim(),true)) continue
                val image=item.optString("poster").takeIf { it.startsWith("https://image.tmdb.org/") }.orEmpty()
                items.add(AnimeCatalog.Item(title,ref,image,if(series) 0 else -1))
            }
        }
        return AnimeCatalog.Page(items.distinctBy { it.slug },1)
    }

    fun hdLinks(ref:String):List<KinoResolver.Embed> {
        val data=codes(ref.substringBefore('/'))
        val choices=if(ref.startsWith("s:")) data.split(';').firstOrNull {
            it.substringBefore('=')==ref.substringAfter('/')
        }?.substringAfter('=').orEmpty() else data
        return choices.split(',').mapNotNull {
            if(!it.matches(Regex("[ELSO][vsmog][A-Za-z0-9]{6,40}"))) return@mapNotNull null
            val id=it.drop(2)
            val url=when(it[1]) {
                'v' -> "https://vidmoly.biz/embed-$id.html"
                's' -> "https://streamtape.com/e/$id"
                'm' -> "https://mixdrop.bz/e/$id"
                'o' -> "https://vidoza.net/embed-$id.html"
                else -> "https://gamovideo.com/$id"
            }
            KinoResolver.Embed(url,when(it[0]) { 'L' -> "Latino"; 'E' -> "España"; 'S' -> "Sub"; else -> "Original" })
        }
    }
}
