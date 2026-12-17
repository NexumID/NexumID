package com.nexumid.ghost

import org.json.JSONArray
import org.json.JSONObject
import java.util.Locale
import kotlin.random.Random

/** Modelo real de teléfono: pantalla en píxeles CSS, GPU y núcleos coherentes entre sí. */
data class DevicePreset(
    val name: String,
    val model: String,
    val androidVersions: List<Int>,
    val screenW: Int,
    val screenH: Int,
    val dpr: Double,
    val gpuVendor: String,
    val gpuRenderer: String,
    val cores: Int,
    val memory: List<Int>
)

/** Identidad completa de un "dispositivo nuevo". */
data class DeviceProfile(
    val number: Int,
    val name: String,
    val model: String,
    val androidVersion: Int,
    val chromeMajor: Int,
    val chromeFull: String,
    val userAgent: String,
    val screenW: Int,
    val screenH: Int,
    val dpr: Double,
    val cores: Int,
    val memory: Int,
    val languages: List<String>,
    val gpuVendor: String,
    val gpuRenderer: String,
    val canvasSeed: Int,
    val audioSeed: Int,
    val battery: Double,
    val charging: Boolean
) {
    val acceptLanguage: String
        get() = languages.mapIndexed { i, l ->
            if (i == 0) l else l + ";q=" + String.format(Locale.US, "%.1f", 1.0 - i * 0.1)
        }.joinToString(",")

    fun summary(): String = buildString {
        appendLine("Modelo: $name ($model)")
        appendLine("Android $androidVersion · Chrome $chromeFull")
        appendLine("Pantalla: ${screenW}x$screenH @${dpr}x")
        appendLine("CPU: $cores núcleos · RAM: $memory GB")
        appendLine("GPU: $gpuRenderer")
        appendLine("Idiomas: ${languages.joinToString(", ")}")
        appendLine("Batería: ${(battery * 100).toInt()}%" + if (charging) " (cargando)" else "")
        appendLine("Huella canvas: ${Integer.toHexString(canvasSeed)}")
        appendLine("Huella audio: ${Integer.toHexString(audioSeed)}")
        append("Cookies, caché y almacenamiento: borrados")
    }

    fun toJson(): String = JSONObject().apply {
        put("number", number); put("name", name); put("model", model)
        put("androidVersion", androidVersion); put("chromeMajor", chromeMajor); put("chromeFull", chromeFull)
        put("userAgent", userAgent); put("screenW", screenW); put("screenH", screenH); put("dpr", dpr)
        put("cores", cores); put("memory", memory); put("languages", JSONArray(languages))
        put("gpuVendor", gpuVendor); put("gpuRenderer", gpuRenderer)
        put("canvasSeed", canvasSeed); put("audioSeed", audioSeed)
        put("battery", battery); put("charging", charging)
    }.toString()

    companion object {
        var counter = 0

        fun fromJson(text: String?): DeviceProfile? = try {
            val o = JSONObject(text ?: return null)
            val langs = o.getJSONArray("languages")
            DeviceProfile(
                number = o.getInt("number"), name = o.getString("name"), model = o.getString("model"),
                androidVersion = o.getInt("androidVersion"), chromeMajor = o.getInt("chromeMajor"),
                chromeFull = o.getString("chromeFull"), userAgent = o.getString("userAgent"),
                screenW = o.getInt("screenW"), screenH = o.getInt("screenH"), dpr = o.getDouble("dpr"),
                cores = o.getInt("cores"), memory = o.getInt("memory"),
                languages = List(langs.length()) { langs.getString(it) },
                gpuVendor = o.getString("gpuVendor"), gpuRenderer = o.getString("gpuRenderer"),
                canvasSeed = o.getInt("canvasSeed"), audioSeed = o.getInt("audioSeed"),
                battery = o.getDouble("battery"), charging = o.getBoolean("charging")
            )
        } catch (e: Exception) { null }

        private val presets = listOf(
            DevicePreset("Galaxy S23 Ultra", "SM-S918B", listOf(13, 14), 384, 824, 3.75, "Qualcomm", "Adreno (TM) 740", 8, listOf(8)),
            DevicePreset("Galaxy S24", "SM-S921B", listOf(14), 360, 780, 3.0, "Samsung Electronics Co., Ltd.", "Samsung Xclipse 940", 10, listOf(8)),
            DevicePreset("Galaxy A54 5G", "SM-A546B", listOf(13, 14), 384, 854, 2.8125, "ARM", "Mali-G68", 8, listOf(4, 8)),
            DevicePreset("Galaxy A15", "SM-A155M", listOf(14), 384, 854, 2.8125, "ARM", "Mali-G57 MC2", 8, listOf(4)),
            DevicePreset("Redmi Note 13", "23129RAA4G", listOf(13, 14), 393, 873, 2.75, "Qualcomm", "Adreno (TM) 610", 8, listOf(4, 8)),
            DevicePreset("Redmi Note 12", "23021RAA2Y", listOf(13), 393, 873, 2.75, "Qualcomm", "Adreno (TM) 610", 8, listOf(4)),
            DevicePreset("Moto G54 5G", "moto g54 5G", listOf(13, 14), 393, 873, 2.75, "ARM", "Mali-G57 MC2", 8, listOf(4, 8)),
            DevicePreset("Moto G84 5G", "moto g84 5G", listOf(13, 14), 393, 873, 2.75, "Qualcomm", "Adreno (TM) 619", 8, listOf(8)),
            DevicePreset("Pixel 8", "Pixel 8", listOf(14, 15), 412, 915, 2.625, "ARM", "Mali-G715", 9, listOf(8)),
            DevicePreset("Pixel 7a", "Pixel 7a", listOf(14, 15), 412, 915, 2.625, "ARM", "Mali-G710", 8, listOf(8))
        )

        private val languageSets = listOf(
            listOf("es-CL", "es", "en"),
            listOf("es-419", "es", "en"),
            listOf("es-US", "es", "en-US", "en"),
            listOf("es-AR", "es", "en"),
            listOf("es-MX", "es"),
            listOf("es-ES", "es"),
            listOf("en-US", "en", "es")
        )

        fun random(webViewVersion: String?): DeviceProfile {
            val r = Random(System.nanoTime())
            val preset = presets.random(r)
            val full = webViewVersion?.takeIf { Regex("^\\d+\\.").containsMatchIn(it) } ?: "131.0.6778.135"
            val major = full.substringBefore('.').toIntOrNull() ?: 131
            // UA "reducido": es exactamente lo que manda Chrome móvil real hoy.
            // El modelo verdadero se entrega por navigator.userAgentData (client hints).
            val ua = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 " +
                "(KHTML, like Gecko) Chrome/$major.0.0.0 Mobile Safari/537.36"
            counter++
            return DeviceProfile(
                number = counter,
                name = preset.name,
                model = preset.model,
                androidVersion = preset.androidVersions.random(r),
                chromeMajor = major,
                chromeFull = full,
                userAgent = ua,
                screenW = preset.screenW,
                screenH = preset.screenH,
                dpr = preset.dpr,
                cores = preset.cores,
                memory = preset.memory.random(r),
                languages = languageSets.random(r),
                gpuVendor = preset.gpuVendor,
                gpuRenderer = preset.gpuRenderer,
                canvasSeed = r.nextInt(1, Int.MAX_VALUE),
                audioSeed = r.nextInt(1, Int.MAX_VALUE),
                battery = (r.nextInt(15, 100)) / 100.0,
                charging = r.nextBoolean()
            )
        }
    }
}
