package cl.smartboxconnect.boxitv

import android.content.Intent
import android.content.res.ColorStateList
import android.graphics.Color
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.KeyEvent
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.ProgressBar
import android.widget.TextView
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import androidx.media3.ui.PlayerView
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import coil.load
import kotlinx.coroutines.launch
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity : AppCompatActivity(), BoxiPlayer.Listener {

    private lateinit var bgImage: ImageView
    private lateinit var bgShade: View
    private lateinit var tabs: RecyclerView
    private lateinit var list: RecyclerView
    private lateinit var emptyText: TextView
    private lateinit var groupName: TextView
    private lateinit var btnGroup: ImageView
    private lateinit var btnSearch: ImageView
    private lateinit var btnSettings: ImageView
    private lateinit var btnHistory: ImageView
    private lateinit var btnNotice: ImageView
    private lateinit var clock: TextView
    private lateinit var previewFrame: View
    private lateinit var preview: PlayerView
    private lateinit var previewIdle: View
    private lateinit var previewLoading: ProgressBar
    private lateinit var previewMsg: TextView
    private lateinit var infoChannel: TextView
    private lateinit var infoTitle: TextView
    private lateinit var infoNext: TextView
    private lateinit var liveBadge: TextView
    private lateinit var hdBadge: TextView
    private lateinit var progressRow: View
    private lateinit var progress: ProgressBar
    private lateinit var tStart: TextView
    private lateinit var tEnd: TextView
    private lateinit var loading: View
    private lateinit var loadingText: TextView

    private var player: BoxiPlayer? = null
    private val ui = Handler(Looper.getMainLooper())
    private val hhmm = SimpleDateFormat("HH:mm", Locale.getDefault())

    private var sections: List<Section> = emptyList()
    private var section = "live"
    private var group = ALL
    private var query = ""
    private var shown: List<Channel> = emptyList()
    private var playing: Channel? = null
    private var adultUnlocked = false
    private var digits = ""
    private var lastBack = 0L
    private var ready = false
    private var phone = false
    private var mobile: PhoneUi? = null

    private val tvTime = SimpleDateFormat("hh:mm a", Locale.US)
    private lateinit var buffering: View
    private lateinit var details: View
    private lateinit var speed: TextView
    private lateinit var network: ImageView
    private var lastBytes = -1L
    private var lastSample = 0L
    private var menu = emptyList<Section>()
    private val children = Regex("""\b(kids?|infantil(es)?|niños|disney|cartoon|nickelodeon|nick jr|discovery kids|paka paka|baby tv|boomerang)\b""", RegexOption.IGNORE_CASE)
    private var catalogs = emptyMap<String, Plugin>()
    private val chAdapter = ChannelAdapter()
    private val tabAdapter = TabAdapter()

    companion object {
        private const val KIDS = "\u0000kids"
        private const val EXPLORE = "\u0000explore"
        const val ALL = "\u0000all"
        const val FAVS = "\u0000favs"
        const val SEARCH = "\u0000search"
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Look.fullscreen(this)
        if (Prefs.mode.isEmpty()) { askMode(); return }
        phone = Prefs.mode == "celular"
        requestedOrientation = if (phone) android.content.pm.ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT
        else android.content.pm.ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        if (phone) {
            mobile = PhoneUi(this).also { it.build() }
            return
        }
        setContentView(R.layout.activity_main)
        bind()

        Repo.loadCachedConfig()
        section = Prefs.lastSection
        applyStyle()

        tabs.layoutManager = LinearLayoutManager(this)
        tabs.itemAnimator = null
        tabs.adapter = tabAdapter
        list.layoutManager = LinearLayoutManager(this)
        list.adapter = chAdapter
        list.itemAnimator = null

        btnGroup.setOnClickListener { pickGroup() }
        btnSearch.setOnClickListener { search() }
        btnSettings.setOnClickListener { profile() }
        btnHistory.setOnClickListener { history() }
        btnNotice.setOnClickListener { showNotice(true) }
        findViewById<View>(R.id.scrollUp).setOnClickListener { page(-1) }
        findViewById<View>(R.id.scrollDown).setOnClickListener { page(1) }
        previewFrame.setOnFocusChangeListener { _, focused ->
            details.visibility = if (focused || playing == null) View.VISIBLE else View.GONE
        }
        previewFrame.setOnClickListener { playing?.let { openFull(it) } }

        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() = onBack()
        })

        ready = true
        startLoading()
    }

    /** Primer arranque: se pregunta UNA sola vez dónde se usará la app. */
    private fun askMode() {
        val root = android.widget.FrameLayout(this)
        root.background = android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.TL_BR, intArrayOf(Look.current().bgTop, Look.current().bgBottom))
        val narrow = resources.configuration.screenWidthDp < 600
        val col = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            gravity = android.view.Gravity.CENTER
            val p = Look.dpi(this@MainActivity, 24); setPadding(p, p, p, p)
        }
        col.addView(ImageView(this).apply { setImageResource(R.drawable.boxi_logo) },
            android.widget.LinearLayout.LayoutParams(Look.dpi(this, 110), Look.dpi(this, 110)))
        col.addView(TextView(this).apply {
            text = "¿Dónde vas a usar Boxi TV?"; textSize = 26f; setTextColor(Color.WHITE)
            setTypeface(null, android.graphics.Typeface.BOLD); gravity = android.view.Gravity.CENTER
            setPadding(0, Look.dpi(this@MainActivity, 12), 0, Look.dpi(this@MainActivity, 4))
        })
        col.addView(TextView(this).apply {
            text = "Te lo preguntamos solo esta vez. Puedes cambiarlo después en Ajustes."
            textSize = 15f; setTextColor(Color.parseColor("#FFA9BCD0")); gravity = android.view.Gravity.CENTER
        })
        val row = android.widget.LinearLayout(this).apply {
            orientation = if (narrow) android.widget.LinearLayout.VERTICAL else android.widget.LinearLayout.HORIZONTAL
            gravity = android.view.Gravity.CENTER
            setPadding(0, Look.dpi(this@MainActivity, 20), 0, 0)
        }
        fun card(icon: Int, title: String, sub: String, mode: String): View {
            val c = android.widget.LinearLayout(this).apply {
                orientation = android.widget.LinearLayout.VERTICAL
                gravity = android.view.Gravity.CENTER
                val p = Look.dpi(this@MainActivity, 18); setPadding(p, p, p, p)
                background = android.graphics.drawable.LayerDrawable(arrayOf<android.graphics.drawable.Drawable>(
                    Look.card(this@MainActivity, 20f, 120), Look.focusable(this@MainActivity, 20f)))
                isFocusable = true; isClickable = true
                setOnClickListener { Prefs.mode = mode; recreate() }
            }
            c.addView(ImageView(this).apply { setImageResource(icon); Look.tint(this) },
                android.widget.LinearLayout.LayoutParams(Look.dpi(this, 64), Look.dpi(this, 64)))
            c.addView(TextView(this).apply { text = title; textSize = 21f; setTextColor(Color.WHITE); setTypeface(null, android.graphics.Typeface.BOLD); gravity = android.view.Gravity.CENTER })
            c.addView(TextView(this).apply { text = sub; textSize = 14f; setTextColor(Color.parseColor("#FFA9BCD0")); gravity = android.view.Gravity.CENTER })
            val lp = if (narrow) android.widget.LinearLayout.LayoutParams(android.view.ViewGroup.LayoutParams.MATCH_PARENT, android.view.ViewGroup.LayoutParams.WRAP_CONTENT)
            else android.widget.LinearLayout.LayoutParams(Look.dpi(this, 280), android.view.ViewGroup.LayoutParams.WRAP_CONTENT)
            val m = Look.dpi(this, 10); lp.setMargins(m, m, m, m)
            row.addView(c, lp)
            return c
        }
        val tv = card(R.drawable.ic_tv, "TV o TV Box", "Se maneja con el control remoto", "tv")
        val cel = card(R.drawable.ic_phone, "Celular o tablet", "Se maneja con el dedo", "celular")
        col.addView(row)
        val sc = android.widget.ScrollView(this).apply { isFillViewport = true; addView(col) }
        root.addView(sc)
        setContentView(root)
        (if (Look.detectTv(this)) tv else cel).requestFocus()
    }

    private fun bind() {
        bgImage = findViewById(R.id.bgImage); bgShade = findViewById(R.id.bgShade)
        tabs = findViewById(R.id.tabs); list = findViewById(R.id.channelList); emptyText = findViewById(R.id.emptyText)
        groupName = findViewById(R.id.groupName); btnGroup = findViewById(R.id.btnGroup); btnSearch = findViewById(R.id.btnSearch)
        btnSettings = findViewById(R.id.btnSettings); btnHistory = findViewById(R.id.btnHistory); btnNotice = findViewById(R.id.btnNotice)
        clock = findViewById(R.id.clock); previewFrame = findViewById(R.id.previewFrame); preview = findViewById(R.id.preview)
        previewIdle = findViewById(R.id.previewIdle); previewLoading = findViewById(R.id.previewLoading); previewMsg = findViewById(R.id.previewMsg)
        infoChannel = findViewById(R.id.infoChannel); infoTitle = findViewById(R.id.infoTitle); infoNext = findViewById(R.id.infoNext)
        liveBadge = findViewById(R.id.liveBadge); hdBadge = findViewById(R.id.hdBadge); progressRow = findViewById(R.id.progressRow)
        progress = findViewById(R.id.progress); tStart = findViewById(R.id.tStart); tEnd = findViewById(R.id.tEnd)
        loading = findViewById(R.id.loading); loadingText = findViewById(R.id.loadingText)
        buffering = findViewById(R.id.buffering)
        details = findViewById(R.id.details)
        speed = findViewById(R.id.speed)
        network = findViewById(R.id.network)
    }

    /** Aplica la paleta y el fondo actuales a toda la pantalla. */
    private fun applyStyle() {
        val p = Look.current()
        if (Prefs.bgMode == "panel" && Repo.config.fondoTv.isBlank()) {
            bgImage.setImageDrawable(null)
            bgShade.setBackgroundColor(Color.BLACK)
        } else Look.applyBackground(this, bgImage, bgShade)
        findViewById<View>(R.id.infoPanel).background = android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM,
            intArrayOf(Color.TRANSPARENT, 0xcc000000.toInt()))
        previewFrame.background = Look.focusable(this, 4f)
        liveBadge.background = Look.pill(this, Color.parseColor("#E3202F"))
        hdBadge.background = Look.outline(this, Color.WHITE)
        progress.progressTintList = ColorStateList.valueOf(p.accent)
        progress.progressBackgroundTintList = ColorStateList.valueOf(Color.argb(90, 255, 255, 255))
        listOf(previewLoading, findViewById<ProgressBar>(R.id.loadingBar)).forEach { it.indeterminateTintList = ColorStateList.valueOf(p.accent) }
        listOf(btnSearch, btnGroup, btnSettings, btnHistory, btnNotice).forEach {
            it.background = Look.focusable(this, 18f)
            it.imageTintList = ColorStateList(
                arrayOf(intArrayOf(android.R.attr.state_focused), intArrayOf()),
                intArrayOf(Color.WHITE, 0xffa6a9b1.toInt()))
        }
        chAdapter.notifyDataSetChanged()
        tabAdapter.notifyDataSetChanged()
    }

    // ---------------- Carga de datos ----------------

    private fun startLoading() {
        loading.visibility = View.VISIBLE
        loadingText.text = "Cargando Boxi TV…"
        lifecycleScope.launch {
            // 1) Lo guardado en el equipo: abre al instante
            val cached = Repo.loadChannels(this@MainActivity, cacheOnly = true)
            if (cached.isNotEmpty()) { showData(first = true); loading.visibility = View.GONE }

            // 2) Configuración del panel y listas actualizadas
            if (cached.isEmpty()) loadingText.text = "Conectando con el panel…"
            Repo.refreshConfig()
            applyStyle()
            if (cached.isEmpty()) loadingText.text = "Cargando canales…"
            Repo.loadChannels(this@MainActivity, cacheOnly = false)
            showData(first = cached.isEmpty())
            loading.visibility = View.GONE
            if (Repo.lastErrors > 0 && Repo.channels.isNotEmpty()) Dialogs.toast(this@MainActivity, "Algunas listas no respondieron; se usó la copia guardada.")

            showNotice()
            Updater.check(this@MainActivity, manual = false)

            // 3) Guía de programación, sin bloquear
            Repo.loadEpg(this@MainActivity, cacheOnly = true); refreshInfo()
            Repo.loadEpg(this@MainActivity, cacheOnly = false); refreshInfo()
        }
    }

    private fun reloadLists() {
        lifecycleScope.launch {
            loading.visibility = View.VISIBLE
            loadingText.text = "Actualizando listas…"
            Repo.refreshConfig()
            applyStyle()
            Repo.loadChannels(this@MainActivity, cacheOnly = false)
            showData(first = false)
            loading.visibility = View.GONE
            Repo.loadEpg(this@MainActivity, cacheOnly = false); refreshInfo()
        }
    }

    private fun showData(first: Boolean) {
        val all = Repo.channels
        sections = Repo.config.secciones
        menu = tvMenu()
        if (sections.none { it.id == section } || (isAdult(section) && !adultUnlocked)) section = "live"
        tabAdapter.notifyDataSetChanged()

        if (all.isEmpty()) {
            filter()
            if (catalogs.isNotEmpty() || section == "anime" || section == "eventos" || isVodSection(section)) return
            emptyText.visibility = View.VISIBLE
            emptyText.text = "Aún no hay canales.\nAgrega listas desde el panel o en Ajustes → Mis listas."
            return
        }
        emptyText.visibility = View.GONE

        if (first && playing == null) {
            val last = all.firstOrNull { it.url == Prefs.lastChannelUrl }
            if (last != null && !isAdult(last.section)) { section = last.section; group = ALL }
        }
        val keepUrl = playing?.url
        playing = all.firstOrNull { it.url == keepUrl } ?: playing
        filter()
        if (first && playing == null) {
            val saved = all.firstOrNull { it.url == Prefs.lastChannelUrl && !isAdult(it.section) }
            val initial = saved ?: shown.firstOrNull { section == "live" && !isAdult(it.section) }
            if (lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.STARTED)) initial?.let { play(it) }
        }
        if (first) focusList()
    }

    private fun isAdult(id: String) = Repo.config.secciones.any { it.id == id && it.adulto }

    private val coll = java.text.Collator.getInstance(Locale("es", "CL")).apply { strength = java.text.Collator.PRIMARY }

    private fun isVodSection(id: String) = id == "peliculas" || id == "series"
    private val allLabel: String get() = when (section) {
        "peliculas" -> "Todas las películas"
        "series" -> "Todas las series"
        "eventos" -> "Todos los eventos"
        else -> if (catalogs.isEmpty()) "Todos los canales" else "Catálogos y canales"
    }

    private fun filter() {
        val vod = isVodSection(section)
        if (!isAdult(section)) adultUnlocked = false
        if (playing?.let { it.section != section && (vod || section == "eventos" || it.section == "eventos" || isVodSection(it.section) || isAdult(it.section)) ||
                group == KIDS && !children.containsMatchIn(it.group) && !children.containsMatchIn(it.name) } == true) {
            player?.stop()
            player?.exo?.clearMediaItems()
            playing = null
            previewIdle.visibility = View.VISIBLE
            onLoading(false)
            previewMsg.visibility = View.GONE
        }
        val inSection = Repo.channels.filter { it.section == section }
        // Categorías de la sección (en TV en vivo: Noticias, Deportes, Chile, etc.) en orden alfabético
        catalogs = Repo.config.plugins.filter { it.isCatalog && it.seccion == section }
            .associateBy { "\u0000kino:" + it.id }
        shown = when (group) {
            KIDS -> inSection.filter { children.containsMatchIn(it.group) || children.containsMatchIn(it.name) }
            ALL -> inSection
            FAVS -> { val f = Prefs.favorites(); inSection.filter { f.contains(it.url) } }
            SEARCH -> {
                val q = query.lowercase()
                (if (vod || section == "eventos") inSection else Repo.channels).filter { (adultUnlocked || !isAdult(it.section)) && (it.name.lowercase().contains(q) || it.group.lowercase().contains(q)) }
            }
            else -> inSection.filter { it.group == group }
        }
        groupName.visibility = if (group == ALL && !isAdult(section)) View.GONE else View.VISIBLE
        groupName.text = when (group) {
            KIDS -> "Infantil"
            ALL -> allLabel
            FAVS -> "Favoritos"
            SEARCH -> "Buscar: $query"
            else -> group
        }
        emptyText.visibility = if (shown.isEmpty() && Repo.channels.isNotEmpty()) View.VISIBLE else View.GONE
        emptyText.setOnClickListener(null)
        emptyText.isFocusable = false
        emptyText.isClickable = false
        emptyText.background = null
        if (shown.isEmpty() && group == ALL && (catalogs.isNotEmpty() || section == "anime")) {
            emptyText.visibility = View.VISIBLE
            emptyText.isFocusable = true
            emptyText.background = Look.focusable(this, 12f)
            emptyText.text = when {
                catalogs.size == 1 -> "Abrir " + catalogs.values.first().nombre
                catalogs.isNotEmpty() -> "Elegir catálogo"
                !Repo.panelUpdated -> "No se pudo actualizar el panel. Reintentar"
                else -> "Sin catálogo activo en Anime. Recargar panel"
            }
            emptyText.setOnClickListener {
                if (catalogs.isEmpty()) reloadLists() else openCatalog()
            }
        } else if (shown.isEmpty() && section == "eventos") {
            emptyText.visibility = View.VISIBLE
            emptyText.text = if (group == ALL) "Aún no hay eventos deportivos disponibles." else "Sin resultados."
        } else if (shown.isEmpty() && vod) {
            emptyText.visibility = View.VISIBLE
            emptyText.text = when (group) {
                FAVS -> "Aún no tienes títulos favoritos en esta sección."
                ALL -> if (section == "peliculas") "Aún no hay películas disponibles." else "Aún no hay series disponibles."
                else -> "Sin resultados."
            }
        } else if (shown.isEmpty() && Repo.channels.isNotEmpty()) emptyText.text = when (group) {
            KIDS -> "Sin canales infantiles en esta lista."
            FAVS -> if (phone) "No tienes favoritos aquí.\nToca el corazón de un canal para agregarlo." else "No tienes favoritos aquí.\nMantén presionado OK sobre un canal para agregarlo."
            ALL -> "Todavía no hay contenido en ${sections.firstOrNull { it.id == section }?.nombre ?: "esta sección"}.\nSe agrega desde el panel de Boxi TV."
            else -> "Sin resultados."
        }
        refreshInfo()
        chAdapter.notifyDataSetChanged()
        tabAdapter.notifyDataSetChanged()
    }

    private fun focusList() {
        if (shown.isEmpty()) {
            if (emptyText.isFocusable) emptyText.requestFocus()
            return
        }
        focusAt(list, shown.indexOfFirst { it.url == playing?.url }.coerceAtLeast(0))
    }

    private fun openCatalog() {
        val options = catalogs.values.toList()
        if (options.size == 1) CatalogActivity.open(this, options.first(), adultUnlocked)
        else if (section == "eventos" && options.isNotEmpty()) {
            SportsCards.choose(this, options) { CatalogActivity.open(this, it, adultUnlocked) }
        } else if (options.isNotEmpty()) Dialogs.choose(this, "Catálogos", options.map { it.nombre }) {
            CatalogActivity.open(this, options[it], adultUnlocked)
        }
    }

    private fun selectSection(s: Section) {
        val go: () -> Unit = {
            section = s.id; group = ALL
            if (!s.adulto) Prefs.lastSection = s.id
            filter(); list.scrollToPosition(0)
            // Anime puede tener canales M3U y catálogo a la vez. Atrás vuelve a los canales.
            if (catalogs.isNotEmpty() && (section == "anime" || shown.isEmpty())) {
                openCatalog()
            } else focusList()
        }
        if (s.adulto && !adultUnlocked) Dialogs.pin(this) { adultUnlocked = true; go() } else go()
    }

    private fun pickGroup() {
        val groups = Repo.channels.filter { it.section == section }.map { it.group }.distinct().sortedWith(coll)
        val options = catalogs.values.toList()
        val items = options.map { "Abrir " + it.nombre } + listOf(allLabel, "★ Favoritos") + groups
        Dialogs.choose(this, "Categorías", items) { index ->
            if (index < options.size) {
                CatalogActivity.open(this, options[index], adultUnlocked)
                return@choose
            }
            val w = index - options.size
            group = when (w) { 0 -> ALL; 1 -> FAVS; else -> groups[w - 2] }
            filter(); list.scrollToPosition(0); focusList()
        }
    }

    private fun search() {
        val title = when (section) {
            "peliculas" -> "Buscar película"
            "series" -> "Buscar serie"
            "eventos" -> "Buscar evento"
            else -> "Buscar canal"
        }
        Dialogs.input(this, title, "Nombre o categoría", query) {
            if (it.isEmpty()) { group = ALL } else { query = it; group = SEARCH }
            filter(); focusList()
        }
    }

    // ---------------- Reproducción ----------------

    private fun play(ch: Channel) {
        val p = player ?: BoxiPlayer(this, this).also { player = it; preview.player = it.exo }
        playing = ch
        Prefs.lastChannelUrl = ch.url
        previewMsg.visibility = View.GONE
        previewIdle.visibility = View.GONE
        p.play(ch)
        refreshInfo()
        chAdapter.notifyDataSetChanged()
    }

    private fun openFull(ch: Channel) {
        Repo.queue = if (shown.contains(ch)) shown else listOf(ch)
        player?.stop()
        startActivity(Intent(this, PlayerActivity::class.java).putExtra("url", ch.url))
    }

    private val meter = object : Runnable {
        override fun run() {
            val now = android.os.SystemClock.elapsedRealtime()
            val bytes = android.net.TrafficStats.getUidRxBytes(android.os.Process.myUid())
            speed.text = if (lastBytes >= 0 && bytes >= lastBytes && now > lastSample)
                "${(bytes-lastBytes)*1000/(now-lastSample)/1024} KB/s" else "Cargando…"
            lastBytes = bytes
            lastSample = now
            ui.postDelayed(this, 1000)
        }
    }

    override fun onLoading(loading: Boolean) {
        ui.removeCallbacks(meter)
        buffering.visibility = if (loading) View.VISIBLE else View.GONE
        if (loading) { lastBytes = -1L; meter.run() }
    }
    override fun onPlaying() {
        onLoading(false)
        previewMsg.visibility = View.GONE
        playing?.let { Prefs.remember(it) }
    }
    override fun onFailed(message: String) {
        onLoading(false)
        previewMsg.text = message; previewMsg.visibility = View.VISIBLE
    }

    private fun refreshInfo() {
        if (digits.isEmpty()) clock.text = tvTime.format(Date())
        details.visibility = if (previewFrame.hasFocus() || playing == null) View.VISIBLE else View.GONE
        val ch = playing
        if (ch == null) {
            infoChannel.text = ""
            progressRow.visibility = View.GONE
            if (section == "eventos") {
                infoTitle.text = "Eventos deportivos"
                infoNext.text = if (shown.isNotEmpty()) "Elige un evento para verlo." else ""
                liveBadge.visibility = View.GONE
                hdBadge.visibility = View.GONE
                return
            }
            if (isVodSection(section)) {
                infoTitle.text = if (section == "peliculas") "Películas" else "Series"
                infoNext.text = if (shown.isEmpty()) "Contenido a pedido" else "Elige un título para reproducirlo."
                liveBadge.visibility = View.GONE
                hdBadge.visibility = View.GONE
                return
            }
            infoTitle.text = "Elige un canal"
            infoNext.text = if (phone) "Toca un canal para verlo. Tócalo otra vez para pantalla completa."
            else "Usa ▲ ▼ para recorrer la lista y OK para ver. OK otra vez: pantalla completa."
            liveBadge.visibility = View.GONE; hdBadge.visibility = View.GONE
            return
        }
        liveBadge.visibility = if (ch.section == "peliculas" || ch.section == "series") View.GONE else View.VISIBLE
        infoChannel.text = ch.name
        val up = ch.name.uppercase()
        val q = when { up.contains("4K") || up.contains("UHD") -> "4K"; up.contains("FHD") -> "FHD"; up.contains("HD") -> "HD"; else -> "" }
        hdBadge.text = q; hdBadge.visibility = if (q.isEmpty()) View.GONE else View.VISIBLE
        if (isVodSection(ch.section)) {
            infoChannel.text = if (ch.section == "peliculas") "Película" else "Serie"
            infoTitle.text = ch.name
            infoNext.text = ch.group
            progressRow.visibility = View.GONE
            return
        }
        val (now, next) = Epg.nowNext(ch)
        if (now != null) {
            infoTitle.text = now.title
            tStart.text = hhmm.format(Date(now.start)); tEnd.text = hhmm.format(Date(now.stop))
            val span = (now.stop - now.start).coerceAtLeast(1)
            progress.progress = (((System.currentTimeMillis() - now.start) * 1000) / span).toInt().coerceIn(0, 1000)
            progressRow.visibility = View.VISIBLE
        } else {
            infoTitle.text = ch.name
            progressRow.visibility = View.GONE
        }
        infoNext.text = if (next != null) "A continuación  |  ${hhmm.format(Date(next.start))}   ${next.title}" else ch.group
    }

    private val tick = object : Runnable {
        override fun run() { updateNetwork(); refreshInfo(); ui.postDelayed(this, 20_000) }
    }

    override fun onStart() {
        super.onStart()
        mobile?.let { it.start(); return }
        Look.fullscreen(this)
        if (!ready) return
        if (Prefs.needsRecreate) { Prefs.needsRecreate = false; recreate(); return }
        if (Prefs.needsRestyle) { Prefs.needsRestyle = false; applyStyle() }
        if (Prefs.needsReload) { Prefs.needsReload = false; reloadLists() }
        // Volver de pantalla completa: seguir con el último canal visto
        val last = Repo.channels.firstOrNull { it.url == Prefs.lastChannelUrl }
        if (last != null && playing != null) {
            if (last.url != playing?.url) {
                playing = last
                val idx = shown.indexOf(last)
                if (idx >= 0) list.scrollToPosition(idx)
            }
            play(last)
        }
        ui.post(tick)
        Updater.resumePending(this)
    }

    override fun onStop() {
        super.onStop()
        mobile?.stop()
        if (!ready) return
        ui.removeCallbacks(tick)
        ui.removeCallbacks(jump)
        digits = ""
        onLoading(false)
        player?.stop()
    }

    override fun onDestroy() {
        mobile?.release()
        super.onDestroy()
        player?.release(); player = null
    }

    private fun showNotice(manual: Boolean = false) {
        val n = Repo.config.aviso
        if (n == null) { if (manual) Dialogs.toast(this, "Sin avisos"); return }
        if (!manual && Prefs.seenNotice == n.id) return
        AlertDialog.Builder(this).setTitle(n.titulo).setMessage(n.texto)
            .setPositiveButton("Entendido") { _, _ -> Prefs.seenNotice = n.id }
            .show()
    }

    private fun onBack() {
        when {
            group != ALL -> { group = ALL; filter(); focusList() }
            System.currentTimeMillis() - lastBack < 2500 -> finish()
            else -> { lastBack = System.currentTimeMillis(); Dialogs.toast(this, "Presiona ATRÁS otra vez para salir") }
        }
    }

    private fun focusedChannel(): Channel? {
        val v = list.focusedChild ?: return null
        val pos = list.getChildAdapterPosition(v)
        return shown.getOrNull(pos)
    }

    private fun toggleFav(ch: Channel) {
        val now = Prefs.toggleFav(ch.url)
        Dialogs.toast(this, if (now) "♥ ${ch.name} agregado a favoritos" else "${ch.name} quitado de favoritos")
        if (group == FAVS) filter()
        else shown.indexOf(ch).takeIf { it >= 0 }?.let { chAdapter.notifyItemChanged(it) }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        if (!ready) return super.onKeyDown(keyCode, event)
        if (keyCode == KeyEvent.KEYCODE_MENU) {
            focusedChannel()?.let { toggleFav(it); return true }
        }
        if (keyCode in KeyEvent.KEYCODE_0..KeyEvent.KEYCODE_9) {
            digits += (keyCode - KeyEvent.KEYCODE_0).toString()
            clock.text = "Canal $digits"
            ui.removeCallbacks(jump); ui.postDelayed(jump, 1500)
            return true
        }
        if (keyCode == KeyEvent.KEYCODE_CHANNEL_UP || keyCode == KeyEvent.KEYCODE_CHANNEL_DOWN) {
            val i = shown.indexOf(playing)
            val n = if (keyCode == KeyEvent.KEYCODE_CHANNEL_UP) i - 1 else i + 1
            shown.getOrNull(n)?.let { play(it); list.scrollToPosition(n) }
            return true
        }
        return super.onKeyDown(keyCode, event)
    }

    private val jump = Runnable {
        val n = digits.toIntOrNull(); digits = ""
        val ch = Repo.channels.firstOrNull { it.number == n }
        if (ch == null || (isAdult(ch.section) && !adultUnlocked)) { refreshInfo(); return@Runnable }
        if (ch.section != section || !shown.contains(ch)) { section = ch.section; group = ALL; filter() }
        play(ch); focusList()
    }

    private fun tvMenu(): List<Section> {
        val normal = sections.filterNot { it.adulto }
        fun shortcut(id: String, title: String) = Section(id, title, emptyList(), false)
        return buildList {
            normal.find { it.id == "live" }?.let { add(it.copy(nombre = "TV")) }
            normal.find { it.id == "eventos" }?.let { add(it) }
            for (id in listOf("peliculas", "series")) normal.find { it.id == id }?.let { add(it) }
            add(normal.find { it.id == "kids" } ?: shortcut(KIDS, "Kids"))
            normal.find { it.id == "anime" }?.let { add(it) }
            add(shortcut(EXPLORE, "Explorar"))
        }
    }

    private fun activeMenu() = when {
        group == KIDS -> group
        menu.any { it.id == section } -> section
        else -> EXPLORE
    }

    private fun activate(s: Section) {
        when (s.id) {
            EXPLORE -> explore()
            KIDS -> {
                section = "live"
                Prefs.lastSection = section
                group = s.id
                filter()
                focusList()
            }
            else -> selectSection(s)
        }
    }

    private fun explore() {
        val more = sections.filter { candidate -> menu.none { it.id == candidate.id } }
        val actions = listOf("Categorías", "Favoritos", "Plugins", "Ayuda y redes", "Configuración")
        Dialogs.choose(this, "Explorar", more.map { if (it.adulto) "🔒 " + it.nombre else it.nombre } + actions) { i ->
            when (i - more.size) {
                0 -> pickGroup()
                1 -> { group = FAVS; filter(); focusList() }
                2 -> startActivity(Intent(this, PluginsActivity::class.java))
                3 -> startActivity(Intent(this, InfoActivity::class.java))
                4 -> startActivity(Intent(this, SettingsActivity::class.java))
                else -> selectSection(more[i])
            }
        }
    }

    private fun profile() {
        Dialogs.choose(this, Prefs.nickname, listOf("Configuración", "Favoritos", "Historial", "Plugins", "Ayuda y redes")) {
            when (it) {
                0 -> startActivity(Intent(this, SettingsActivity::class.java))
                1 -> { group = FAVS; filter(); focusList() }
                2 -> history()
                3 -> startActivity(Intent(this, PluginsActivity::class.java))
                4 -> startActivity(Intent(this, InfoActivity::class.java))
            }
        }
    }

    private fun recentChannels(): List<Channel> {
        val keys = Prefs.history()
        if (keys.isEmpty()) return emptyList()
        val visible = sections.filterNot { it.adulto }.map { it.id }.toSet()
        val byKey = Repo.channels.filter { it.section in visible }.associateBy { Prefs.historyKey(it) }
        return keys.mapNotNull { byKey[it] }
    }

    private fun history() {
        val items = recentChannels()
        if (items.isEmpty()) { Dialogs.toast(this, "Aún no tienes historial"); return }
        Dialogs.choose(this, "Historial", items.map { it.name } + "Borrar historial") { i ->
            if (i == items.size) {
                Prefs.clearHistory()
            } else {
                val ch = items[i]
                section = ch.section
                group = ALL
                filter()
                play(ch)
                focusList()
            }
        }
    }

    @Suppress("DEPRECATION")
    private fun updateNetwork() {
        val manager = getSystemService(CONNECTIVITY_SERVICE) as android.net.ConnectivityManager
        val connection = try { manager.activeNetworkInfo } catch (_: SecurityException) { null }
        val online = connection?.isConnected == true
        val wifi = connection?.type == android.net.ConnectivityManager.TYPE_WIFI
        network.setImageResource(if (wifi) R.drawable.tv_wifi else R.drawable.tv_network)
        network.contentDescription = when { !online -> "Sin conexión"; wifi -> "Wi-Fi"; else -> "Red conectada" }
        Look.tint(network, if (online) Color.WHITE else 0xffef6b70.toInt())
    }

    private fun focusAt(rv: RecyclerView, index: Int) {
        if (index !in 0 until (rv.adapter?.itemCount ?: 0)) return
        fun move() { rv.findViewHolderForAdapterPosition(index)?.itemView?.requestFocus() }
        if (!rv.isLayoutRequested && rv.findViewHolderForAdapterPosition(index) != null) {
            move()
            return
        }
        rv.addOnLayoutChangeListener(object : View.OnLayoutChangeListener {
            override fun onLayoutChange(v: View, l: Int, t: Int, r: Int, b: Int, ol: Int, ot: Int, oright: Int, ob: Int) {
                v.removeOnLayoutChangeListener(this)
                move()
            }
        })
        rv.scrollToPosition(index)
        rv.requestLayout()
    }

    private fun page(direction: Int) {
        if (shown.isEmpty()) return
        val manager = list.layoutManager as LinearLayoutManager
        val step = (manager.findLastVisibleItemPosition() - manager.findFirstVisibleItemPosition()).coerceAtLeast(1)
        focusAt(list, (manager.findFirstVisibleItemPosition() + step * direction).coerceIn(shown.indices))
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (!ready || event.action != KeyEvent.ACTION_DOWN) return super.dispatchKeyEvent(event)
        val key = event.keyCode
        val left = key == KeyEvent.KEYCODE_DPAD_LEFT
        val right = key == KeyEvent.KEYCODE_DPAD_RIGHT
        val up = key == KeyEvent.KEYCODE_DPAD_UP
        val down = key == KeyEvent.KEYCODE_DPAD_DOWN
        if (!left && !right && !up && !down) return super.dispatchKeyEvent(event)
        val toolbar = listOf(btnSearch, btnGroup, btnHistory, btnSettings, btnNotice)
        when {
            (tabs.hasFocus() && right) || (list.hasFocus() && left) || (emptyText.hasFocus() && left) ->
                previewFrame.requestFocus()
            previewFrame.hasFocus() && left -> focusAt(tabs, menu.indexOfFirst { it.id == activeMenu() }.coerceAtLeast(0))
            previewFrame.hasFocus() && right -> focusList()
            previewFrame.hasFocus() && up -> btnSearch.requestFocus()
            down && toolbar.any { it === currentFocus } -> previewFrame.requestFocus()
            up && list.hasFocus() && list.focusedChild?.let { list.getChildAdapterPosition(it) } == 0 -> btnGroup.requestFocus()
            up && tabs.hasFocus() && tabs.focusedChild?.let { tabs.getChildAdapterPosition(it) } == 0 -> btnSearch.requestFocus()
            else -> return super.dispatchKeyEvent(event)
        }
        return true
    }

    // ---------------- Adaptadores ----------------

    inner class ChannelAdapter : RecyclerView.Adapter<ChannelAdapter.VH>() {
        inner class VH(v: View) : RecyclerView.ViewHolder(v) {
            val logo: ImageView = v.findViewById(R.id.logo)
            val name: TextView = v.findViewById(R.id.name)
            val eq: ImageView = v.findViewById(R.id.playing)
            val fav: ImageView = v.findViewById(R.id.fav)
        }

        override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
            val v = LayoutInflater.from(parent.context).inflate(R.layout.item_channel, parent, false)
            val h = VH(v)
            h.logo.background = Look.pill(this@MainActivity, 0xff343434.toInt(), 10f)
            v.setOnClickListener {
                val ch = shown.getOrNull(h.bindingAdapterPosition) ?: return@setOnClickListener
                if (playing?.url == ch.url && previewMsg.visibility != View.VISIBLE) openFull(ch) else play(ch)
            }
            v.setOnLongClickListener {
                shown.getOrNull(h.bindingAdapterPosition)?.let { toggleFav(it) }; true
            }
            h.fav.setOnClickListener { shown.getOrNull(h.bindingAdapterPosition)?.let { toggleFav(it) } }
            return h
        }

        override fun getItemCount() = shown.size

        override fun onBindViewHolder(h: VH, position: Int) {
            val ch = shown[position]
            val isPlaying = ch.url == playing?.url
            h.itemView.background = Look.focusable(this@MainActivity, 12f, isPlaying)
            h.itemView.isSelected = isPlaying
            val unit = minOf(resources.configuration.screenHeightDp / 8, resources.configuration.screenWidthDp / 14).coerceIn(42, 70)
            h.itemView.layoutParams.height = Look.dpi(this@MainActivity, unit)
            val side = Look.dpi(this@MainActivity, (unit * .78f).toInt())
            h.logo.layoutParams.apply { width = side; height = side }
            h.name.textSize = if (unit < 55) 13f else 15f
            h.name.text = ch.name
            h.itemView.contentDescription = "${ch.number} · ${ch.name}"
            h.logo.showChannelIcon(ch)
            h.eq.visibility = if (isPlaying) View.VISIBLE else View.GONE
            Look.tint(h.eq)
            val fav = Prefs.isFav(ch.url)
            h.fav.visibility = if (fav) View.VISIBLE else View.GONE
            Look.tint(h.fav, Look.accent)
        }
    }

    inner class TabAdapter : RecyclerView.Adapter<TabAdapter.VH>() {
        inner class VH(v: View) : RecyclerView.ViewHolder(v) {
            val text: TextView = v.findViewById(R.id.tabText)
            val line: View = v.findViewById(R.id.tabLine)
            val lock: ImageView = v.findViewById(R.id.tabLock)
        }

        override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
            val v = LayoutInflater.from(parent.context).inflate(R.layout.item_tab, parent, false)
            val h = VH(v)
            v.setOnClickListener { menu.getOrNull(h.bindingAdapterPosition)?.let { activate(it) } }
            return h
        }

        override fun getItemCount() = menu.size

        override fun onBindViewHolder(h: VH, position: Int) {
            val s = menu[position]
            val sel = s.id == activeMenu()
            h.itemView.layoutParams.height = Look.dpi(this@MainActivity, ((resources.configuration.screenHeightDp - 74) / 7).coerceIn(39, 64))
            val sports = s.id == "eventos"
            h.text.maxLines = if (sports) 2 else 1
            h.text.text = if (sports) "EVENTOS\nDEPORTIVOS" else s.nombre.uppercase(Locale("es", "CL"))
            h.text.textSize = (if (resources.configuration.screenWidthDp < 900) 13f else 15f) - (if (sports) 2f else 0f)
            h.line.background = if (sel) Look.glowLine() else null
            h.lock.setImageResource(when (s.id) {
                "live" -> R.drawable.ph_screen
                "eventos" -> R.drawable.tv_ball
                "peliculas" -> R.drawable.tv_movie
                "series" -> R.drawable.tv_series
                KIDS, "kids" -> R.drawable.tv_kids
                "anime" -> R.drawable.tv_anime
                else -> R.drawable.tv_explore
            })
            fun paint(focused: Boolean) {
                val color = when { focused -> Color.WHITE; sel -> Look.accent; else -> 0xff99999f.toInt() }
                h.text.setTextColor(color)
                Look.tint(h.lock, color)
            }
            paint(h.itemView.hasFocus())
            h.itemView.setOnFocusChangeListener { _, focused -> paint(focused) }
            h.itemView.background = Look.focusable(this@MainActivity, 10f)
        }
    }
}
