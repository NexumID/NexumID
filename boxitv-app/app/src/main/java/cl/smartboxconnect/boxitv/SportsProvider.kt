package cl.smartboxconnect.boxitv

import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.TimeZone

internal object SportsProvider {
    data class Event(val title: String, val league: String, val start: Long, val stations: List<String>, val pages: List<String> = emptyList(), val logo: String = "")
    private val prefix = Regex("""^(?:[^•]{1,10}•|FIBERLINK\s*-|USA\*\*:|[A-Z]{2,3}[:|]|ARGENTINA -)\s*""")
    private val quality = Regex("""(?:\s*(?:»\d+«|\((?:FHD|HD|SD|UHD)\)|\s+(?:4K|FHD|HD|SD|UHD|1080P|720P)))+$""")
    private val sports = Regex("""SPORT|DEPORTE|\bESPN|\bNBA\b|\bNHL\b|F[ÚU]TBOL|TUDN|GOLF|DAZN|LIGA 1|TENNIS|ESTADIO""")
    private val spaces = Regex("""\s+""")
    fun key(name: String): String {
        val s = name.trim().uppercase().replace(prefix,"").replace(quality,"")
            .replace("DIRECTV SPORTS","DSPORTS").replace("+","PLUS").replace(Regex("""[^A-Z0-9]"""),"")
        return if (s == "ESPN1") "ESPN" else s
    }

    fun parse(json: String): List<Event> {
        val rows = JSONObject(json).getJSONArray("data")
        val fmt = SimpleDateFormat("yyyy-MM-dd HH:mm",Locale.US).apply {
            timeZone = TimeZone.getTimeZone("America/Lima")
            isLenient = false
        }
        return (0 until rows.length()).mapNotNull { i ->
            val a = rows.optJSONObject(i)?.optJSONObject("attributes") ?: return@mapNotNull null
            val name = a.optString("diary_description").replace(spaces," ").trim()
            if (name.isBlank()) return@mapNotNull null
            val start = runCatching { fmt.parse(a.optString("date_diary")+" "+a.optString("diary_hour"))?.time }
                .getOrNull() ?: return@mapNotNull null
            val entries = a.optJSONObject("embeds")?.optJSONArray("data")
            val stations = (0 until (entries?.length() ?: 0)).mapNotNull { j ->
                entries?.optJSONObject(j)?.optJSONObject("attributes")?.optString("embed_name")
                    ?.substringBefore('|')?.substringBefore('┃')?.trim()?.takeIf { it.isNotBlank() }
            }.distinctBy { key(it) }
            Event(name.substringAfter(':').trim(),name.substringBefore(':',"Deportes").trim(),start,stations)
        }.sortedBy { it.start }
    }

    fun channels(p: Plugin, events: List<Event>): List<Channel> {
        val source = p.signals.ifBlank { if (p.tipo=="m3u" || p.tipo=="json") p.url else "" }
        val list = mutableListOf<Channel>()
        if (source.isNotEmpty()) {
            val text = Net.text(source).removePrefix("\uFEFF").trimStart()
            if (text.startsWith("[") || text.startsWith("{")) M3u.parseJson(text,list)
            else text.reader().buffered().use { M3u.parse(it,list,linkedSetOf()) }
        } else if (p.tipo == "canal") {
            list.add(Channel(p.sourceName,p.url,p.icono,"Deportes","","",null,null))
        } else {
            val names = events.flatMap { it.stations }.map { key(it) }.toSet()
            return Repo.channels.filter { ch ->
                ch.section == "eventos" || (ch.section == "live" &&
                    (sports.containsMatchIn((ch.name+" "+ch.group).uppercase()) || key(ch.name) in names))
            }
        }
        val classifier = SectionClassifier(Repo.config.secciones)
        return list.distinctBy { it.url }.filter { classifier.section(it,"eventos") == "eventos" }
            .onEachIndexed { i,ch -> ch.section = "eventos"; ch.number = i + 1 }
    }
}
