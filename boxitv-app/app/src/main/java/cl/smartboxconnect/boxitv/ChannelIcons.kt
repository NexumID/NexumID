package cl.smartboxconnect.boxitv

/** Coincidencias exactas tras retirar etiquetas de la fuente y de calidad. */
internal object ChannelIcons {
    private val prefix = Regex("""^(?:C/S\s*•|FIBERLINK\s*-|USA\*\*:|(?:LA|US)_(?:F?HD|SD):|24/7:|[A-Z]{2,3}\s*[:|])\s*""")
    private val suffix = Regex("""(?:\s*(?:»\d+«|\((?:FHD|HD|SD|UHD)\)|\s+(?:4K|FHD|HD|SD|UHD|1080P|720P)))+$""")
    private val separator = Regex("""[^\p{L}\p{N}]+""")
    private fun clean(name: String) = name.trim().uppercase().replace(prefix,"").replace(suffix,"").trim()
    private fun key(name: String) = clean(name).replace(separator,"")

    fun badge(name: String): String {
        val words = clean(name).split(separator).filter { it.isNotEmpty() }
        return when (words.size) {
            0 -> "TV"
            1 -> words[0].take(3)
            else -> (words.first().take(1) + words[1].take(1) + words.last().takeIf { it.all(Char::isDigit) && words.size > 2 }.orEmpty()).take(3)
        }
    }

    fun fill(channels: List<Channel>) {
        val byName = HashMap<String,String>()
        val byId = HashMap<String,String>()
        for (ch in channels) {
            val url = ch.logo.trim().replace("&amp;", "&")
            ch.logo = when {
                url.startsWith("//") -> "https:$url"
                url.startsWith("https://", true) || url.startsWith("http://", true) -> url
                else -> ""
            }
            if (ch.section != "live" || ch.logo.isEmpty()) continue
            val k = key(ch.name)
            if (k.length >= 2) byName[k] = ch.logo
            if (ch.tvgId.isNotBlank() && ch.tvgId != "0") byId[ch.tvgId] = ch.logo
        }
        for (ch in channels) if (ch.section == "live" && ch.logo.isEmpty()) {
            val k = key(ch.name)
            ch.logo = byName[k] ?: byId[ch.tvgId] ?: logoDirectory[k].orEmpty()
        }
    }
}
