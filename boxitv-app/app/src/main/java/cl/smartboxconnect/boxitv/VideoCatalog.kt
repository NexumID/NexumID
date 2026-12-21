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
            require(path.startsWith(GnulaCatalog.BASE+"/"))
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

    fun resolve(ref:String):String? = when(provider) {
        "gnulahdx" -> GnulaCatalog.media(fetch(ref),ref)
        "moviep-yxhel" -> MovieCatalog.direct(fetch("resolve",JSONObject().put("ref",ref).put("options",JSONObject.NULL)))
        else -> null
    }
}
