package cl.smartboxconnect.boxitv

import java.io.IOException
import okhttp3.Request
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject

/** Una instancia por búsqueda. El cursor pertenece solo a esa consulta. */
internal class VideoCatalog(private val provider:String, private val section:String) {
    private var next:String? = null

    private fun fetch(path:String, body:JSONObject? = null):String {
        val req = Request.Builder()
        if (body==null) {
            require(path.startsWith(GnulaCatalog.BASE+"/") || path.startsWith(AnimeCatalog.BASE+"/media/"))
            req.url(path)
        } else {
            req.url("https://rain-uri-calgary-petroleum.trycloudflare.com/kino/"+path)
                .post(body.toString().toRequestBody("application/json".toMediaType()))
        }
        return Net.client.newCall(req.build()).execute().use { response ->
            if (!response.isSuccessful) throw IOException("HTTP "+response.code)
            val source = checkNotNull(response.body).source()
            check(!source.request(4L * 1024 * 1024))
            source.readUtf8()
        }
    }

    fun page(query:String, number:Int, slug:String, cover:String):AnimeCatalog.Page {
        if(provider=="kinoratv") return PublicVod.kinora(section,query,number,slug,cover)
        if(provider=="hdfull-local") return PublicVod.hd(section,query,slug,cover)
        if (provider=="gnulahdx") {
            if (slug.isNotBlank()) return GnulaCatalog.episodes(fetch(slug),slug,cover)
            return GnulaCatalog.cards(fetch(GnulaCatalog.url(section,query,number)),section,query,number)
        }
        require(provider=="moviep-yxhel")
        val data = JSONObject().put("cursor",next ?: JSONObject.NULL)
        val raw = when {
            slug.isNotBlank() -> fetch("episodes",JSONObject().put("ref",slug))
            query.isNotBlank() -> fetch("search",data.put("q",query).put("type",if(section=="series") "series" else "movie"))
            else -> fetch("browse",data.put("ref",if(section=="series") "series-new" else "movies-new"))
        }
        val (result,cursor) = MovieCatalog.parse(raw,section,number,slug.isNotBlank(),cover)
        next = cursor
        return result
    }

    private val embeds by lazy {
        Net.client.newBuilder().followRedirects(false).followSslRedirects(false)
            .callTimeout(4,java.util.concurrent.TimeUnit.SECONDS).build()
    }

    private var players = emptyList<String>()

    suspend fun rendered(activity:android.app.Activity):List<KinoResolver.Stream> {
        for (page in players.take(2)) {
            val sources=org.json.JSONArray(RbPage.render(activity,page))
            val streams=(0 until sources.length()).mapNotNull {
                val url=sources.optString(it)
                if(KinoResolver.rank(url)!=100) return@mapNotNull null
                KinoResolver.Stream(url,"Video HTML5",referer=page)
            }
            if(streams.isNotEmpty()) return streams.distinctBy { it.url }
        }
        return emptyList()
    }

    fun resolve(ref:String,episode:Int):List<KinoResolver.Stream> {
        players=emptyList()
        val origin:String
        val links:List<KinoResolver.Embed>
        when(provider) {
            "kinoratv" -> {
                origin=ref
                links=PublicVod.kinoraLinks(ref) { players=listOf(it) }
            }
            "hdfull-local" -> {
                origin="https://hdfull.org/"
                links=PublicVod.hdLinks(ref)
                players=links.map { it.url }.distinct()
            }
            "moviep-yxhel" -> return KinoResolver.streamSet(fetch("resolve",
                JSONObject().put("ref",ref).put("options",JSONObject.NULL)))
            "gnulahdx" -> {
                origin=ref
                links=KinoResolver.html(fetch(ref),ref,includeFrames=true)
            }
            "animeav1" -> {
                require(ref.matches(Regex("[a-zA-Z0-9_-]+")) && episode>0)
                origin=AnimeCatalog.BASE+"/media/"+ref+"/"+episode
                links=KinoResolver.anime(fetch(origin+"/__data.json"))
            }
            else -> return emptyList()
        }
        val start=System.nanoTime()
        return KinoResolver.resolve(links,origin) { link ->
            if (System.nanoTime()-start>10_000_000_000L || Thread.currentThread().isInterrupted)
                throw IOException("Tiempo agotado")
            val request=Request.Builder().url(link).build()
            embeds.newCall(request).execute().use { response ->
                if (!response.isSuccessful) throw IOException("HTTP "+response.code)
                val input=response.body?.source() ?: throw IOException("Sin datos")
                if (input.request(1024L*1024)) throw IOException("Página demasiado grande")
                input.readUtf8()
            }
        }
    }
}
