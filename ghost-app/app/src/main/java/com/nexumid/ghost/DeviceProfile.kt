package com.nexumid.ghost

import org.json.JSONArray
import org.json.JSONObject
import java.util.Locale
import kotlin.random.Random

/** Tipo de equipo. Todos usan motor Chromium, para que la huella sea coherente. */
enum class Kind(val label: String) {
    PHONE("Teléfono"), TABLET("Tablet"), WINDOWS("PC Windows"),
    MAC("Mac"), LINUX("PC Linux"), CHROMEOS("Chromebook")
}

/** Modelo real: pantalla en píxeles CSS, GPU y núcleos coherentes entre sí. */
data class DevicePreset(
    val kind: Kind,
    val name: String,
    val model: String,          // modelo para client hints ("" en computadores)
    val osVersions: List<String>,
    val screenW: Int,
    val screenH: Int,
    val dpr: Double,
    val gpuVendor: String,
    val gpuRenderer: String,
    val cores: List<Int>,
    val memory: List<Int>
)

/** Identidad completa de un "dispositivo nuevo". */
data class DeviceProfile(
    val number: Int,
    val kind: Kind,
    val name: String,
    val model: String,
    val osVersion: String,
    val chromeMajor: Int,
    val chromeFull: String,
    val userAgent: String,
    val platform: String,       // navigator.platform
    val uaPlatform: String,     // navigator.userAgentData.platform
    val platformVersion: String,
    val mobile: Boolean,
    val arch: String,
    val bitness: String,
    val touchPoints: Int,
    val screenW: Int,
    val screenH: Int,
    val availH: Int,
    val dpr: Double,
    val cores: Int,
    val memory: Int,
    val languages: List<String>,
    val gpuVendor: String,
    val gpuRenderer: String,
    val canvasSeed: Int,
    val audioSeed: Int,
    val battery: Double,
    val charging: Boolean,
    val city: String,
    val region: String,
    val lat: Double,
    val lon: Double,
    val accuracy: Double
) {
    val osLabel: String
        get() = when (kind) {
            Kind.PHONE, Kind.TABLET -> "Android $osVersion"
            Kind.WINDOWS -> "Windows $osVersion"
            Kind.MAC -> "macOS $osVersion"
            Kind.LINUX -> "Linux"
            Kind.CHROMEOS -> "ChromeOS $osVersion"
        }

    val acceptLanguage: String
        get() = languages.mapIndexed { i, l ->
            if (i == 0) l else l + ";q=" + String.format(Locale.US, "%.1f", 1.0 - i * 0.1)
        }.joinToString(",")

    fun summary(): String = buildString {
        appendLine("Tipo: ${kind.label}")
        appendLine("Modelo: $name" + if (model.isNotEmpty()) " ($model)" else "")
        appendLine("$osLabel · Chrome $chromeFull")
        appendLine("Pantalla: ${screenW}x$screenH @${dpr}x")
        appendLine("CPU: $cores núcleos · RAM: $memory GB")
        appendLine("GPU: $gpuRenderer")
        appendLine("Idiomas: ${languages.joinToString(", ")}")
        appendLine("Batería: ${(battery * 100).toInt()}%" + if (charging) " (cargando)" else "")
        appendLine("Huella canvas: ${Integer.toHexString(canvasSeed)}")
        appendLine("Huella audio: ${Integer.toHexString(audioSeed)}")
        append("Ubicación: $city, $region (" + String.format(Locale.US, "%.5f, %.5f", lat, lon) + ")")
    }

    fun toJson(): String = JSONObject().apply {
        put("number", number); put("kind", kind.name); put("name", name); put("model", model)
        put("osVersion", osVersion); put("chromeMajor", chromeMajor); put("chromeFull", chromeFull)
        put("userAgent", userAgent); put("platform", platform); put("uaPlatform", uaPlatform)
        put("platformVersion", platformVersion); put("mobile", mobile); put("arch", arch)
        put("bitness", bitness); put("touchPoints", touchPoints)
        put("screenW", screenW); put("screenH", screenH); put("availH", availH); put("dpr", dpr)
        put("cores", cores); put("memory", memory); put("languages", JSONArray(languages))
        put("gpuVendor", gpuVendor); put("gpuRenderer", gpuRenderer)
        put("canvasSeed", canvasSeed); put("audioSeed", audioSeed)
        put("battery", battery); put("charging", charging)
        put("city", city); put("region", region); put("lat", lat); put("lon", lon); put("accuracy", accuracy)
    }.toString()

    companion object {
        var counter = 0

        fun fromJson(text: String?): DeviceProfile? {
            if (text.isNullOrEmpty()) return null
            return try {
            val o = JSONObject(text)
            val langs = o.getJSONArray("languages")
            DeviceProfile(
                number = o.getInt("number"), kind = Kind.valueOf(o.getString("kind")),
                name = o.getString("name"), model = o.getString("model"),
                osVersion = o.getString("osVersion"), chromeMajor = o.getInt("chromeMajor"),
                chromeFull = o.getString("chromeFull"), userAgent = o.getString("userAgent"),
                platform = o.getString("platform"), uaPlatform = o.getString("uaPlatform"),
                platformVersion = o.getString("platformVersion"), mobile = o.getBoolean("mobile"),
                arch = o.getString("arch"), bitness = o.getString("bitness"),
                touchPoints = o.getInt("touchPoints"),
                screenW = o.getInt("screenW"), screenH = o.getInt("screenH"),
                availH = o.getInt("availH"), dpr = o.getDouble("dpr"),
                cores = o.getInt("cores"), memory = o.getInt("memory"),
                languages = List(langs.length()) { langs.getString(it) },
                gpuVendor = o.getString("gpuVendor"), gpuRenderer = o.getString("gpuRenderer"),
                canvasSeed = o.getInt("canvasSeed"), audioSeed = o.getInt("audioSeed"),
                battery = o.getDouble("battery"), charging = o.getBoolean("charging"),
                city = o.getString("city"), region = o.getString("region"),
                lat = o.getDouble("lat"), lon = o.getDouble("lon"), accuracy = o.getDouble("accuracy")
            )
        } catch (e: Exception) { null }
        }

        // Atajos para escribir el catálogo corto
        private val A13_14 = listOf("13", "14")
        private val A14_15 = listOf("14", "15")
        private val A12_13 = listOf("12", "13")
        private const val Q = "Qualcomm"
        private const val ARM = "ARM"
        private const val SAM = "Samsung Electronics Co., Ltd."
        private const val IMG = "Imagination Technologies"
        private val C8 = listOf(8)
        private val M4 = listOf(4)
        private val M8 = listOf(8)
        private val M48 = listOf(4, 8)

        private fun p(name: String, model: String, os: List<String>, w: Int, h: Int, dpr: Double,
                      gv: String, gpu: String, mem: List<Int> = M48, cores: List<Int> = C8) =
            DevicePreset(Kind.PHONE, name, model, os, w, h, dpr, gv, gpu, cores, mem)

        private fun t(name: String, model: String, os: List<String>, w: Int, h: Int, dpr: Double,
                      gv: String, gpu: String, mem: List<Int> = M48) =
            DevicePreset(Kind.TABLET, name, model, os, w, h, dpr, gv, gpu, C8, mem)

        private fun pc(kind: Kind, name: String, os: List<String>, w: Int, h: Int, dpr: Double,
                       gv: String, gpu: String, cores: List<Int>) =
            DevicePreset(kind, name, "", os, w, h, dpr, gv, gpu, cores, M8)

        private val presets = listOf(
            // ---------- Samsung ----------
            p("Galaxy S24 Ultra", "SM-S928B", A14_15, 384, 832, 3.75, Q, "Adreno (TM) 750", M8),
            p("Galaxy S24+", "SM-S926B", A14_15, 384, 832, 3.75, SAM, "Samsung Xclipse 940", M8, listOf(10)),
            p("Galaxy S24", "SM-S921B", A14_15, 360, 780, 3.0, SAM, "Samsung Xclipse 940", M8, listOf(10)),
            p("Galaxy S23 Ultra", "SM-S918B", A13_14, 384, 824, 3.75, Q, "Adreno (TM) 740", M8),
            p("Galaxy S23", "SM-S911B", A13_14, 360, 780, 3.0, Q, "Adreno (TM) 740", M8),
            p("Galaxy S23 FE", "SM-S711B", A13_14, 384, 854, 2.8125, SAM, "Samsung Xclipse 920", M8),
            p("Galaxy S22", "SM-S901B", A13_14, 360, 780, 3.0, SAM, "Samsung Xclipse 920", M8),
            p("Galaxy S21 FE", "SM-G990B", A13_14, 384, 854, 2.8125, Q, "Adreno (TM) 660"),
            p("Galaxy Z Flip5", "SM-F731B", A13_14, 360, 880, 3.0, Q, "Adreno (TM) 740", M8),
            p("Galaxy Z Fold5", "SM-F946B", A13_14, 344, 882, 2.625, Q, "Adreno (TM) 740", M8),
            p("Galaxy A55 5G", "SM-A556B", A14_15, 384, 854, 2.8125, SAM, "Samsung Xclipse 530"),
            p("Galaxy A54 5G", "SM-A546B", A13_14, 384, 854, 2.8125, ARM, "Mali-G68"),
            p("Galaxy A35 5G", "SM-A356B", A14_15, 384, 854, 2.8125, SAM, "Samsung Xclipse 530"),
            p("Galaxy A34 5G", "SM-A346B", A13_14, 384, 854, 2.8125, ARM, "Mali-G68 MC4"),
            p("Galaxy A25 5G", "SM-A256B", A14_15, 384, 854, 2.8125, ARM, "Mali-G68"),
            p("Galaxy A24", "SM-A245M", A13_14, 384, 854, 2.8125, ARM, "Mali-G57 MC2", M4),
            p("Galaxy A15", "SM-A155M", A14_15, 384, 854, 2.8125, ARM, "Mali-G57 MC2", M4),
            p("Galaxy A14", "SM-A145M", A13_14, 384, 854, 2.8125, ARM, "Mali-G52 MC2", M4),
            p("Galaxy A05s", "SM-A057M", A13_14, 360, 800, 3.0, Q, "Adreno (TM) 610", M4),
            p("Galaxy M14", "SM-M146B", A13_14, 360, 800, 3.0, ARM, "Mali-G68", M4),
            // ---------- Xiaomi / Redmi / POCO ----------
            p("Xiaomi 14", "23127PN0CG", A14_15, 393, 873, 2.75, Q, "Adreno (TM) 750", M8),
            p("Xiaomi 13T", "2306EPN60G", A13_14, 393, 873, 2.75, ARM, "Mali-G610 MC6", M8),
            p("Redmi Note 13 Pro", "23117RA68G", A13_14, 393, 873, 2.75, ARM, "Mali-G57 MC2", M8),
            p("Redmi Note 13", "23129RAA4G", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 610"),
            p("Redmi Note 12", "23021RAA2Y", A12_13, 393, 873, 2.75, Q, "Adreno (TM) 610", M4),
            p("Redmi 13C", "23100RN82L", A13_14, 360, 800, 2.0, ARM, "Mali-G52 MC2", M4),
            p("Redmi 12", "23053RN02A", A13_14, 393, 873, 2.75, ARM, "Mali-G52 MC2", M4),
            p("POCO X6 Pro", "23122PCD1G", A14_15, 393, 873, 2.75, ARM, "Mali-G615 MC6", M8),
            p("POCO X5 Pro", "22101320G", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 642L", M8),
            p("POCO F5", "23049PCD8G", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 725", M8),
            // ---------- Motorola ----------
            p("Motorola Edge 50 Pro", "motorola edge 50 pro", A14_15, 412, 915, 2.625, Q, "Adreno (TM) 720", M8),
            p("Motorola Edge 40", "motorola edge 40", A13_14, 412, 915, 2.625, ARM, "Mali-G77 MC9", M8),
            p("Moto G84 5G", "moto g84 5G", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 619", M8),
            p("Moto G73 5G", "moto g73 5G", A13_14, 393, 873, 2.75, ARM, "Mali-G68 MC4", M8),
            p("Moto G54 5G", "moto g54 5G", A13_14, 393, 873, 2.75, ARM, "Mali-G57 MC2"),
            p("Moto G34 5G", "moto g34 5G", A14_15, 360, 800, 2.0, Q, "Adreno (TM) 619", M4),
            p("Moto G24", "moto g24", A14_15, 360, 800, 2.0, ARM, "Mali-G52 MC2", M4),
            p("Moto E13", "moto e13", A13_14, 360, 800, 2.0, ARM, "Mali-G57 MP1", listOf(2)),
            // ---------- Google ----------
            p("Pixel 9 Pro", "Pixel 9 Pro", listOf("15"), 412, 892, 3.0, ARM, "Mali-G715 MP7", M8),
            p("Pixel 9", "Pixel 9", listOf("15"), 412, 915, 2.625, ARM, "Mali-G715 MP7", M8, listOf(8)),
            p("Pixel 8 Pro", "Pixel 8 Pro", A14_15, 412, 892, 3.5, ARM, "Mali-G715", M8, listOf(9)),
            p("Pixel 8", "Pixel 8", A14_15, 412, 915, 2.625, ARM, "Mali-G715", M8, listOf(9)),
            p("Pixel 8a", "Pixel 8a", A14_15, 412, 915, 2.625, ARM, "Mali-G715", M8, listOf(9)),
            p("Pixel 7a", "Pixel 7a", A14_15, 412, 915, 2.625, ARM, "Mali-G710", M8),
            p("Pixel 6a", "Pixel 6a", A13_14, 412, 915, 2.625, ARM, "Mali-G78", M4),
            // ---------- OPPO / OnePlus / Realme ----------
            p("OPPO Reno11 F", "CPH2603", A14_15, 412, 915, 2.625, ARM, "Mali-G68 MC4", M8),
            p("OPPO A78", "CPH2565", A13_14, 360, 800, 3.0, ARM, "Mali-G57 MC2", M8),
            p("OPPO A58", "CPH2577", A13_14, 360, 800, 3.0, ARM, "Mali-G57 MC2"),
            p("OnePlus 12", "CPH2581", A14_15, 412, 915, 3.5, Q, "Adreno (TM) 750", M8),
            p("OnePlus Nord 3", "CPH2493", A13_14, 412, 915, 2.625, ARM, "Mali-G710 MC10", M8),
            p("OnePlus Nord CE 3 Lite", "CPH2465", A13_14, 412, 915, 2.625, Q, "Adreno (TM) 619", M8),
            p("realme 12 Pro 5G", "RMX3842", A14_15, 412, 915, 2.625, Q, "Adreno (TM) 710", M8),
            p("realme 11 Pro 5G", "RMX3771", A13_14, 412, 915, 2.625, ARM, "Mali-G68 MC4", M8),
            p("realme C55", "RMX3710", A13_14, 393, 873, 2.75, ARM, "Mali-G57 MC2"),
            // ---------- vivo / Honor / Huawei ----------
            p("vivo V29", "V2250", A13_14, 388, 840, 3.0, Q, "Adreno (TM) 642L", M8),
            p("vivo Y36", "V2247", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 610", M8),
            p("vivo Y17s", "V2310", A13_14, 360, 800, 2.0, ARM, "Mali-G52 MC2", M4),
            p("HONOR Magic6 Lite", "ALI-NX1", A13_14, 412, 915, 2.625, Q, "Adreno (TM) 710", M8),
            p("HONOR X8b", "LLY-LX1", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 610", M8),
            p("HONOR X7b", "CLK-LX3", A13_14, 393, 873, 2.75, Q, "Adreno (TM) 610", M8),
            p("HUAWEI nova 11i", "MAO-LX9", listOf("12"), 393, 873, 2.75, Q, "Adreno (TM) 610", M8),
            p("HUAWEI P30 Pro", "VOG-L29", listOf("10"), 360, 780, 3.0, ARM, "Mali-G76", M8),
            // ---------- Otros ----------
            p("Nothing Phone (2)", "A065", A13_14, 412, 915, 2.625, Q, "Adreno (TM) 730", M8),
            p("Nokia G42 5G", "Nokia G42 5G", A13_14, 360, 800, 2.0, Q, "Adreno (TM) 619", M4),
            p("Sony Xperia 10 V", "XQ-DC72", A13_14, 360, 840, 3.0, Q, "Adreno (TM) 619", M8),
            p("TECNO Spark 20 Pro", "TECNO KJ7", A13_14, 393, 873, 2.75, ARM, "Mali-G57 MC2", M8),
            p("Infinix Hot 40 Pro", "Infinix X6837", A13_14, 393, 873, 2.75, ARM, "Mali-G57 MC2", M8),
            p("ZTE Blade A73", "ZTE 7060", A12_13, 360, 800, 2.0, IMG, "PowerVR Rogue GE8322", M4),

            // ---------- Tablets ----------
            t("Galaxy Tab S9", "SM-X710", A13_14, 800, 1280, 2.0, Q, "Adreno (TM) 740", M8),
            t("Galaxy Tab S9 FE", "SM-X510", A13_14, 800, 1280, 2.0, SAM, "Samsung Xclipse 920"),
            t("Galaxy Tab A9+", "SM-X210", A13_14, 600, 960, 2.0, Q, "Adreno (TM) 619", M4),
            t("Xiaomi Pad 6", "23043RP34G", A13_14, 800, 1280, 2.25, Q, "Adreno (TM) 650", M8),
            t("Redmi Pad SE", "23073RPBFG", A13_14, 800, 1280, 1.5, Q, "Adreno (TM) 610", M4),
            t("Lenovo Tab M10 (3rd Gen)", "TB328FU", A12_13, 800, 1280, 1.5, ARM, "Mali-G52 MC2", M4),
            t("Lenovo Tab P11 (2nd Gen)", "TB350FU", A12_13, 800, 1280, 2.0, ARM, "Mali-G57 MC2", M4),

            // ---------- Windows ----------
            pc(Kind.WINDOWS, "PC gamer (RTX 4060)", listOf("11"), 1920, 1080, 1.0, "Google Inc. (NVIDIA)",
                "ANGLE (NVIDIA, NVIDIA GeForce RTX 4060 (0x00002882) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(12, 16, 20)),
            pc(Kind.WINDOWS, "PC gamer (RTX 3060)", listOf("10", "11"), 2560, 1440, 1.0, "Google Inc. (NVIDIA)",
                "ANGLE (NVIDIA, NVIDIA GeForce RTX 3060 (0x00002504) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(12, 16)),
            pc(Kind.WINDOWS, "PC (GTX 1650)", listOf("10", "11"), 1920, 1080, 1.0, "Google Inc. (NVIDIA)",
                "ANGLE (NVIDIA, NVIDIA GeForce GTX 1650 (0x00001F82) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(6, 8, 12)),
            pc(Kind.WINDOWS, "PC (Radeon RX 6600)", listOf("10", "11"), 1920, 1080, 1.0, "Google Inc. (AMD)",
                "ANGLE (AMD, AMD Radeon RX 6600 (0x000073FF) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(12, 16)),
            pc(Kind.WINDOWS, "Notebook Intel (UHD 620)", listOf("10", "11"), 1366, 768, 1.0, "Google Inc. (Intel)",
                "ANGLE (Intel, Intel(R) UHD Graphics 620 (0x00005917) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(4, 8)),
            pc(Kind.WINDOWS, "Notebook Intel (Iris Xe)", listOf("11"), 1536, 864, 1.25, "Google Inc. (Intel)",
                "ANGLE (Intel, Intel(R) Iris(R) Xe Graphics (0x00009A49) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(8, 12)),
            pc(Kind.WINDOWS, "Notebook AMD (Ryzen Vega)", listOf("10", "11"), 1920, 1080, 1.25, "Google Inc. (AMD)",
                "ANGLE (AMD, AMD Radeon(TM) Graphics (0x00001638) Direct3D11 vs_5_0 ps_5_0, D3D11)", listOf(8, 12, 16)),
            // ---------- Mac ----------
            pc(Kind.MAC, "MacBook Air M1", listOf("13", "14"), 1440, 900, 2.0, "Google Inc. (Apple)",
                "ANGLE (Apple, ANGLE Metal Renderer: Apple M1, Unspecified Version)", listOf(8)),
            pc(Kind.MAC, "MacBook Air M2", listOf("14", "15"), 1470, 956, 2.0, "Google Inc. (Apple)",
                "ANGLE (Apple, ANGLE Metal Renderer: Apple M2, Unspecified Version)", listOf(8)),
            pc(Kind.MAC, "MacBook Pro 14 M3", listOf("14", "15"), 1512, 982, 2.0, "Google Inc. (Apple)",
                "ANGLE (Apple, ANGLE Metal Renderer: Apple M3 Pro, Unspecified Version)", listOf(11, 12)),
            pc(Kind.MAC, "iMac 24 M3", listOf("14", "15"), 2240, 1260, 2.0, "Google Inc. (Apple)",
                "ANGLE (Apple, ANGLE Metal Renderer: Apple M3, Unspecified Version)", listOf(8)),
            // ---------- Linux / ChromeOS ----------
            pc(Kind.LINUX, "PC Ubuntu (Intel)", listOf(""), 1920, 1080, 1.0, "Google Inc. (Intel)",
                "ANGLE (Intel, Mesa Intel(R) UHD Graphics 630 (CFL GT2), OpenGL 4.6)", listOf(4, 8, 12)),
            pc(Kind.LINUX, "PC Linux (NVIDIA)", listOf(""), 2560, 1440, 1.0, "Google Inc. (NVIDIA Corporation)",
                "ANGLE (NVIDIA Corporation, NVIDIA GeForce RTX 3070/PCIe/SSE2, OpenGL 4.5.0)", listOf(12, 16)),
            pc(Kind.CHROMEOS, "Chromebook Intel", listOf("16063.68.0", "15917.71.0"), 1366, 768, 1.0, "Google Inc. (Intel)",
                "ANGLE (Intel, Mesa Intel(R) UHD Graphics 600 (GLK 2), OpenGL ES 3.2)", listOf(2, 4)),
            pc(Kind.CHROMEOS, "Chromebook MediaTek", listOf("16063.68.0"), 1366, 768, 1.0, "Google Inc. (ARM)",
                "ANGLE (ARM, Mali-G72 MP3, OpenGL ES 3.2)", listOf(8))
        )

        // Idiomas tal como los configura la gente en Chile
        private val languageSets = listOf(
            listOf("es-CL", "es"),
            listOf("es-CL", "es", "en"),
            listOf("es-CL", "es-419", "es", "en"),
            listOf("es-419", "es", "en"),
            listOf("es-CL", "es", "en-US", "en"),
            listOf("es-US", "es", "en")
        )

        fun random(webViewVersion: String?): DeviceProfile {
            val r = Random(System.nanoTime())
            val preset = presets.random(r)
            val full = webViewVersion?.takeIf { Regex("^\\d+\\.").containsMatchIn(it) } ?: "131.0.6778.135"
            val major = full.substringBefore('.').toIntOrNull() ?: 131
            val os = preset.osVersions.random(r)
            val tail = "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/$major.0.0.0"

            // UA "reducido": lo que manda Chrome real hoy. El modelo va en client hints.
            val ua: String
            val platform: String
            val uaPlatform: String
            val platformVersion: String
            val arch: String
            val bitness: String
            val touch: Int
            val availH: Int
            when (preset.kind) {
                Kind.PHONE -> {
                    ua = "Mozilla/5.0 (Linux; Android 10; K) $tail Mobile Safari/537.36"
                    platform = "Linux armv81"; uaPlatform = "Android"; platformVersion = "$os.0.0"
                    arch = ""; bitness = ""; touch = 5; availH = preset.screenH
                }
                Kind.TABLET -> {
                    ua = "Mozilla/5.0 (Linux; Android 10; K) $tail Safari/537.36"
                    platform = "Linux armv81"; uaPlatform = "Android"; platformVersion = "$os.0.0"
                    arch = ""; bitness = ""; touch = 10; availH = preset.screenH
                }
                Kind.WINDOWS -> {
                    ua = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) $tail Safari/537.36"
                    platform = "Win32"; uaPlatform = "Windows"
                    platformVersion = if (os == "11") listOf("15.0.0", "19.0.0").random(r) else "10.0.0"
                    arch = "x86"; bitness = "64"; touch = 0; availH = preset.screenH - 48
                }
                Kind.MAC -> {
                    ua = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) $tail Safari/537.36"
                    platform = "MacIntel"; uaPlatform = "macOS"; platformVersion = "$os.${r.nextInt(0, 6)}.0"
                    arch = "arm"; bitness = "64"; touch = 0; availH = preset.screenH - 38
                }
                Kind.LINUX -> {
                    ua = "Mozilla/5.0 (X11; Linux x86_64) $tail Safari/537.36"
                    platform = "Linux x86_64"; uaPlatform = "Linux"; platformVersion = "6.5.0"
                    arch = "x86"; bitness = "64"; touch = 0; availH = preset.screenH - 37
                }
                Kind.CHROMEOS -> {
                    val cpu = if (preset.gpuVendor.contains("ARM")) "aarch64" else "x86_64"
                    ua = "Mozilla/5.0 (X11; CrOS $cpu 14541.0.0) $tail Safari/537.36"
                    platform = if (cpu == "aarch64") "Linux aarch64" else "Linux x86_64"
                    uaPlatform = "Chrome OS"; platformVersion = os
                    arch = if (cpu == "aarch64") "arm" else "x86"; bitness = "64"
                    touch = listOf(0, 10).random(r); availH = preset.screenH - 48
                }
            }
            val battery = r.nextInt(15, 100) / 100.0
            val isDesktopPc = preset.kind == Kind.WINDOWS || preset.kind == Kind.LINUX
            val geo = ChileLocations.random(r)
            counter++
            return DeviceProfile(
                number = counter, kind = preset.kind, name = preset.name, model = preset.model,
                osVersion = os, chromeMajor = major, chromeFull = full, userAgent = ua,
                platform = platform, uaPlatform = uaPlatform, platformVersion = platformVersion,
                mobile = preset.kind == Kind.PHONE, arch = arch, bitness = bitness, touchPoints = touch,
                screenW = preset.screenW, screenH = preset.screenH, availH = availH, dpr = preset.dpr,
                cores = preset.cores.random(r), memory = preset.memory.random(r),
                languages = languageSets.random(r),
                gpuVendor = preset.gpuVendor, gpuRenderer = preset.gpuRenderer,
                canvasSeed = r.nextInt(1, Int.MAX_VALUE), audioSeed = r.nextInt(1, Int.MAX_VALUE),
                // PC de escritorio: siempre "enchufado" al 100 %
                battery = if (isDesktopPc && r.nextInt(3) > 0) 1.0 else battery,
                charging = if (isDesktopPc) true else r.nextBoolean(),
                city = geo.city, region = geo.region, lat = geo.lat, lon = geo.lon,
                // PC sin GPS: precisión de Wi-Fi, más gruesa
                accuracy = if (preset.kind == Kind.PHONE || preset.kind == Kind.TABLET) geo.accuracy else geo.accuracy * 4
            )
        }
    }
}
