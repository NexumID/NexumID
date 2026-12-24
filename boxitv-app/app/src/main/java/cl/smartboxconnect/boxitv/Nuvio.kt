package cl.smartboxconnect.boxitv

import android.util.Base64
import okhttp3.Request
import okhttp3.HttpUrl.Companion.toHttpUrlOrNull
import org.json.JSONObject
import java.io.IOException

internal object Nuvio {
    data class Event(val id:String, val title:String, val logo:String, val secondLogo:String = "")
    private val idPattern = Regex("nuvio_sport_[A-Za-z0-9_.-]{1,240}")
    private const val settings = """{"timezone":"UTC","languages":"Spanish","replayFilter":"disabled","webStreams":"disabled","sports":"all"}"""
    private val base = "https://nuviosports.xyz/" + Base64.encodeToString(settings.toByteArray(),
        Base64.URL_SAFE or Base64.NO_WRAP or Base64.NO_PADDING)

    private fun load(path:String):JSONObject {
        val request=Request.Builder().url(base+path).header("Accept","application/json").build()
        return Net.client.newCall(request).execute().use { response ->
            if (!response.isSuccessful) throw IOException("HTTP "+response.code)
            val input=response.body?.source() ?: throw IOException()
            if (input.request(3L*1024*1024)) throw IOException()
            JSONObject(input.readUtf8())
        }
    }

    fun catalog(category:String,skip:Int):Pair<List<Event>,Boolean> {
        require(category in listOf("live","upcoming","networks") && skip in 0..900)
        val path="/catalog/tv/nuvio_sports_"+category+(if(skip==0) "" else "/skip=$skip")+".json"
        val rows=load(path).getJSONArray("metas")
        val items=(0 until rows.length()).mapNotNull { i ->
            val row=rows.optJSONObject(i) ?: return@mapNotNull null
            val id=row.optString("id")
            if (!idPattern.matches(id)) return@mapNotNull null
            val icons=badges(row.optString("poster"),category=="networks")
            Event(id,row.optString("name").take(120).ifBlank { "Evento "+(skip+i+1) },
                icons.getOrNull(0).orEmpty(),icons.getOrNull(1).orEmpty())
        }
        return items to (rows.length()>=100 && skip<900)
    }

    // El campo logo identifica al proveedor. El póster incluye los escudos reales.
    private fun badges(poster:String, network:Boolean):List<String> {
        val image=poster.toHttpUrlOrNull() ?: return emptyList()
        if (!image.isHttps || image.host!="nuviosports.xyz") return emptyList()
        fun badge(key:String):String? {
            val url=image.queryParameter(key)?.toHttpUrlOrNull() ?: return null
            if (!url.isHttps || url.port!=443 || url.username.isNotEmpty() || url.password.isNotEmpty()) return null
            return when (url.host) {
                "a.espncdn.com","r2.thesportsdb.com","cdn.jsdelivr.net" -> url.toString()
                else -> null
            }
        }
        if (network) return listOfNotNull(badge("url"))
        return listOfNotNull(badge("b1"),badge("b2")).distinct().ifEmpty { listOfNotNull(badge("lb")) }
    }

    fun streams(event:Event):List<Channel> {
        require(idPattern.matches(event.id))
        val rows=load("/stream/tv/"+event.id+".json").getJSONArray("streams")
        return (0 until minOf(64,rows.length())).mapNotNull { rows.optJSONObject(it) }
            .sortedByDescending { it.optDouble("score",0.0) }.mapNotNull { row ->
                val url=row.optString("url")
                if (KinoResolver.normalizeHost(url)==null || !row.isNull("drm") || !row.isNull("externalUrl")) return@mapNotNull null
                val headers=row.optJSONObject("behaviorHints")?.optJSONObject("proxyHeaders")?.optJSONObject("request")
                fun header(name:String)=headers?.optString(name)?.takeIf { h ->
                    h.isNotBlank() && h.length<1024 && h.all { it.code in 32..126 }
                }
                Channel(event.title,url,event.logo,"En vivo","","",header("User-Agent"),
                    header("Referer")?.takeIf { KinoResolver.normalizeHost(it)!=null },
                    section="eventos",mediaType="live",
                    origin=header("Origin")?.takeIf { KinoResolver.normalizeHost(it)!=null })
            }.distinctBy { it.url }.take(8).onEachIndexed { index,c -> c.number=index+1 }
    }
}
