package cl.smartboxconnect.boxitv

import org.json.JSONArray
import org.json.JSONObject

internal object MovieCatalog {
    fun parse(raw:String, section:String, page:Int, episodes:Boolean, cover:String):Pair<AnimeCatalog.Page,String?> {
        val root = if (raw.trimStart().startsWith("[")) null else JSONObject(raw)
        val data = root?.getJSONArray(if (episodes) "episodes" else "items") ?: JSONArray(raw)
        val cursor = root?.optString("next")?.takeUnless { it.isBlank() || it=="null" || episodes }
        val rows = (0 until data.length()).mapNotNull { data.optJSONObject(it) }
        val sorted = if (episodes) rows.sortedWith(compareBy({ it.optInt("season") },{ it.optInt("number") })) else rows
        val kind = if (section=="series") "series" else "movie"
        val items = sorted.mapNotNull { row ->
            val ref = row.optString("ref")
            if (ref.isBlank() || ref=="null") return@mapNotNull null
            val title = row.optString("title").trim()
            if (episodes) {
                val n = row.optInt("number")
                val label = "T"+row.optInt("season",1)+" · E"+n
                AnimeCatalog.Item(listOf(label,title).filter { it.isNotBlank() }.joinToString(" · "),ref,cover,n.coerceAtLeast(1))
            } else {
                if (row.optString("kind")!=kind || title.isBlank()) return@mapNotNull null
                val poster = row.optString("poster").takeIf { it.startsWith("https://") }.orEmpty()
                AnimeCatalog.Item(title,ref,poster,if (kind=="movie") -1 else 0)
            }
        }.distinctBy { it.slug }
        return AnimeCatalog.Page(items,if(cursor==null) page else page+1) to cursor
    }

    fun direct(raw:String):String? {
        val stream = JSONObject(raw)
        if (listOf("drm","external","signing","embed").any { !stream.isNull(it) && stream.opt(it)!=false }) return null
        return stream.optString("url").takeIf { it.startsWith("https://") }
    }
}
