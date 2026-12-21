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
    private lateinit var btnGroup: View
    private lateinit var btnSearch: ImageView
    private lateinit var btnSettings: ImageView
    private lateinit var btnInfo: ImageView
    private lateinit var btnPlugins: ImageView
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

    private lateinit var chips: RecyclerView
    private var catalogs = emptyMap<String, Plugin>()
    private var groupItems: List<String> = emptyList()
    private val chipAdapter = ChipAdapter()
    private val chAdapter = ChannelAdapter()
    private val tabAdapter = TabAdapter()

    companion object {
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
        setContentView(if (phone) R.layout.activity_main_phone else R.layout.activity_main)
        bind()
        if (phone) {
            // Vista previa 16:9 a todo el ancho
            val w = resources.displayMetrics.widthPixels - Look.dpi(this, 20)
            previewFrame.layoutParams = previewFrame.layoutParams.apply { height = w * 9 / 16 }
        }

        Repo.loadCachedConfig()
        section = Prefs.lastSection
        applyStyle()

        tabs.layoutManager = LinearLayoutManager(this, LinearLayoutManager.HORIZONTAL, false)
        tabs.adapter = tabAdapter
        chips.layoutManager = LinearLayoutManager(this, LinearLayoutManager.HORIZONTAL, false)
        chips.adapter = chipAdapter
        chips.itemAnimator = null
        list.layoutManager = LinearLayoutManager(this)
        list.adapter = chAdapter
        list.itemAnimator = null

        btnGroup.setOnClickListener { pickGroup() }
        btnSearch.setOnClickListener { search() }
        btnSettings.setOnClickListener { startActivity(Intent(this, SettingsActivity::class.java)) }
        btnInfo.setOnClickListener { startActivity(Intent(this, InfoActivity::class.java)) }
        btnPlugins.setOnClickListener { startActivity(Intent(this, PluginsActivity::class.java)) }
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
        btnSettings = findViewById(R.id.btnSettings); btnInfo = findViewById(R.id.btnInfo); btnPlugins = findViewById(R.id.btnPlugins)
        clock = findViewById(R.id.clock); previewFrame = findViewById(R.id.previewFrame); preview = findViewById(R.id.preview)
        previewIdle = findViewById(R.id.previewIdle); previewLoading = findViewById(R.id.previewLoading); previewMsg = findViewById(R.id.previewMsg)
        infoChannel = findViewById(R.id.infoChannel); infoTitle = findViewById(R.id.infoTitle); infoNext = findViewById(R.id.infoNext)
        liveBadge = findViewById(R.id.liveBadge); hdBadge = findViewById(R.id.hdBadge); progressRow = findViewById(R.id.progressRow)
        progress = findViewById(R.id.progress); tStart = findViewById(R.id.tStart); tEnd = findViewById(R.id.tEnd)
        loading = findViewById(R.id.loading); loadingText = findViewById(R.id.loadingText)
        chips = findViewById(R.id.groupChips)
    }

    /** Aplica la paleta y el fondo actuales a toda la pantalla. */
    private fun applyStyle() {
        val p = Look.current()
        Look.applyBackground(this, bgImage, bgShade)
        findViewById<View>(R.id.topLine).background = Look.glowLine()
        findViewById<View>(R.id.leftLine).setBackgroundColor(Look.alpha(p.accent, 70))
        findViewById<View>(R.id.leftPanel).background = Look.card(this)
        findViewById<View>(R.id.infoPanel).background = Look.card(this, strokeAlpha = 60)
        findViewById<TextView>(R.id.brand).setTextColor(Color.WHITE)
        val f = android.graphics.drawable.StateListDrawable().apply {
            addState(intArrayOf(android.R.attr.state_focused), Look.card(this@MainActivity, 16f, 255, Color.BLACK).apply { setStroke(Look.dpi(this@MainActivity, 3), p.accent) })
            addState(intArrayOf(), Look.card(this@MainActivity, 16f, 200, Color.BLACK))
        }
        previewFrame.background = f
        liveBadge.background = Look.pill(this, Color.parseColor("#E3202F"))
        hdBadge.background = Look.outline(this, Color.WHITE)
        progress.progressTintList = ColorStateList.valueOf(p.accent)
        progress.progressBackgroundTintList = ColorStateList.valueOf(Color.argb(90, 255, 255, 255))
        listOf(previewLoading, findViewById<ProgressBar>(R.id.loadingBar)).forEach { it.indeterminateTintList = ColorStateList.valueOf(p.accent) }
        listOf(btnSearch, btnSettings, btnInfo, btnPlugins).forEach {
            it.background = Look.focusable(this, 21f); Look.tint(it, Color.WHITE)
        }
        btnGroup.background = Look.focusable(this, 10f)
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
        if (sections.none { it.id == section } || (isAdult(section) && !adultUnlocked)) section = "live"
        tabAdapter.notifyDataSetChanged()

        if (all.isEmpty()) {
            filter()
            if (catalogs.isNotEmpty() || section == "anime" || isVodSection(section)) return
            emptyText.visibility = View.VISIBLE
            emptyText.text = "Aún no hay canales.\nAgrega listas desde el panel o en Ajustes → Mis listas."
            return
        }
        emptyText.visibility = View.GONE

        val keepUrl = playing?.url
        if (first && playing == null) {
            val last = all.firstOrNull { it.url == Prefs.lastChannelUrl }
            if (last != null && !isAdult(last.section)) { section = last.section; group = ALL }
        }
        filter()
        // Mantener el canal que se está viendo aunque se recarguen las listas
        playing = all.firstOrNull { it.url == keepUrl } ?: playing
        if (first && playing == null) {
            all.firstOrNull { it.url == Prefs.lastChannelUrl && !isAdult(it.section) }?.let { play(it) }
        }
        focusList()
    }

    private fun isAdult(id: String) = Repo.config.secciones.any { it.id == id && it.adulto }

    private val coll = java.text.Collator.getInstance(Locale("es", "CL")).apply { strength = java.text.Collator.PRIMARY }

    private fun isVodSection(id: String) = id == "peliculas" || id == "series"
    private val allLabel: String get() = when (section) {
        "peliculas" -> "Todas las películas"
        "series" -> "Todas las series"
        else -> if (catalogs.isEmpty()) "Todos los canales" else "Catálogos y canales"
    }

    private fun filter() {
        val vod = isVodSection(section)
        if (playing?.let { it.section != section && (vod || isVodSection(it.section)) } == true) {
            player?.stop()
            playing = null
            previewIdle.visibility = View.VISIBLE
            previewLoading.visibility = View.GONE
            previewMsg.visibility = View.GONE
        }
        val inSection = Repo.channels.filter { it.section == section }
        // Categorías de la sección (en TV en vivo: Noticias, Deportes, Chile, etc.) en orden alfabético
        catalogs = Repo.config.plugins.filter { it.tipo == "kino" && it.seccion == section }
            .associateBy { "\u0000kino:" + it.id }
        groupItems = catalogs.keys.toList() + listOf(ALL, FAVS) + inSection.map { it.group }.distinct().sortedWith(coll)
        shown = when (group) {
            ALL -> inSection
            FAVS -> { val f = Prefs.favorites(); inSection.filter { f.contains(it.url) } }
            SEARCH -> {
                val q = query.lowercase()
                (if (vod) inSection else Repo.channels).filter { (adultUnlocked || !isAdult(it.section)) && (it.name.lowercase().contains(q) || it.group.lowercase().contains(q)) }
            }
            else -> inSection.filter { it.group == group }
        }
        groupName.text = when (group) {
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
        } else if (shown.isEmpty() && vod) {
            emptyText.visibility = View.VISIBLE
            emptyText.text = when (group) {
                FAVS -> "Aún no tienes títulos favoritos en esta sección."
                ALL -> if (section == "peliculas") "Aún no hay películas disponibles." else "Aún no hay series disponibles."
                else -> "Sin resultados."
            }
        } else if (shown.isEmpty() && Repo.channels.isNotEmpty()) emptyText.text = when (group) {
            FAVS -> if (phone) "No tienes favoritos aquí.\nToca el corazón de un canal para agregarlo." else "No tienes favoritos aquí.\nMantén presionado OK sobre un canal para agregarlo."
            ALL -> "Todavía no hay contenido en ${sections.firstOrNull { it.id == section }?.nombre ?: "esta sección"}.\nSe agrega desde el panel de Boxi TV."
            else -> "Sin resultados."
        }
        refreshInfo()
        chAdapter.notifyDataSetChanged()
        tabAdapter.notifyDataSetChanged()
        chipAdapter.notifyDataSetChanged()
        val gi = groupItems.indexOf(group)
        if (gi >= 0) chips.scrollToPosition(if (group == ALL) 0 else gi)
    }

    private fun focusList() {
        if (phone) { list.scrollToPosition(shown.indexOfFirst { it.url == playing?.url }.coerceAtLeast(0)); return }
        val idx = shown.indexOfFirst { it.url == playing?.url }.coerceAtLeast(0)
        if (shown.isEmpty()) return
        list.scrollToPosition(idx)
        list.post { list.findViewHolderForAdapterPosition(idx)?.itemView?.requestFocus() }
    }

    private fun openCatalog() {
        val options = catalogs.values.toList()
        if (options.size == 1) CatalogActivity.open(this, options.first(), adultUnlocked)
        else if (options.isNotEmpty()) Dialogs.choose(this, "Catálogos", options.map { it.nombre }) {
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
            } else if (catalogs.isNotEmpty() && !phone) {
                chips.post { chips.findViewHolderForAdapterPosition(0)?.itemView?.requestFocus() }
            }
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

    override fun onLoading(loading: Boolean) { previewLoading.visibility = if (loading) View.VISIBLE else View.GONE }
    override fun onPlaying() { previewMsg.visibility = View.GONE }
    override fun onFailed(message: String) {
        previewMsg.text = message; previewMsg.visibility = View.VISIBLE
    }

    private fun refreshInfo() {
        clock.text = hhmm.format(Date())
        val ch = playing
        if (ch == null) {
            infoChannel.text = ""
            progressRow.visibility = View.GONE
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
        override fun run() { refreshInfo(); ui.postDelayed(this, 20_000) }
    }

    override fun onStart() {
        super.onStart()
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
        if (!ready) return
        ui.removeCallbacks(tick)
        player?.stop()
    }

    override fun onDestroy() {
        super.onDestroy()
        player?.release(); player = null
    }

    private fun showNotice() {
        val n = Repo.config.aviso ?: return
        if (Prefs.seenNotice == n.id) return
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
        if (group == FAVS) filter() else chAdapter.notifyItemChanged(shown.indexOf(ch))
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

    // ---------------- Adaptadores ----------------

    inner class ChannelAdapter : RecyclerView.Adapter<ChannelAdapter.VH>() {
        inner class VH(v: View) : RecyclerView.ViewHolder(v) {
            val num: TextView = v.findViewById(R.id.num)
            val logo: ImageView = v.findViewById(R.id.logo)
            val name: TextView = v.findViewById(R.id.name)
            val eq: ImageView = v.findViewById(R.id.playing)
            val fav: ImageView = v.findViewById(R.id.fav)
        }

        override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
            val v = LayoutInflater.from(parent.context).inflate(R.layout.item_channel, parent, false)
            val h = VH(v)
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
            h.num.visibility = if (isVodSection(ch.section)) View.GONE else View.VISIBLE
            h.num.text = String.format(Locale.US, "%02d", ch.number)
            h.name.text = ch.name
            if (ch.logo.isNotEmpty()) h.logo.load(ch.logo) { placeholder(R.drawable.ic_tv); error(R.drawable.ic_tv); size(160, 96) }
            else h.logo.setImageResource(R.drawable.ic_tv)
            h.eq.visibility = if (isPlaying) View.VISIBLE else View.GONE
            Look.tint(h.eq)
            val fav = Prefs.isFav(ch.url)
            h.fav.setImageResource(if (fav) R.drawable.ic_heart else R.drawable.ic_heart_border)
            Look.tint(h.fav, if (fav) Look.accent else Color.WHITE)
        }
    }

    /** Fila de categorías dentro de cada sección. */
    inner class ChipAdapter : RecyclerView.Adapter<ChipAdapter.VH>() {
        inner class VH(val tv: TextView) : RecyclerView.ViewHolder(tv)

        override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
            val tv = TextView(parent.context).apply {
                textSize = if (phone) 14f else 15f
                setTextColor(Color.WHITE)
                maxLines = 1
                gravity = android.view.Gravity.CENTER
                val px = Look.dpi(context, 14); setPadding(px, 0, px, 0)
                isFocusable = true; isClickable = true
                layoutParams = RecyclerView.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, Look.dpi(context, 36)).apply {
                    rightMargin = Look.dpi(context, 6); topMargin = Look.dpi(context, 4)
                }
            }
            val h = VH(tv)
            tv.setOnClickListener {
                val g = groupItems.getOrNull(h.bindingAdapterPosition) ?: return@setOnClickListener
                catalogs[g]?.let {
                    CatalogActivity.open(this@MainActivity, it, adultUnlocked)
                    return@setOnClickListener
                }
                group = g; filter(); list.scrollToPosition(0)
            }
            return h
        }

        override fun getItemCount() = groupItems.size

        override fun onBindViewHolder(h: VH, position: Int) {
            val g = groupItems[position]
            val sel = g == group
            h.tv.text = catalogs[g]?.let { "▦ " + it.nombre } ?: when (g) { ALL -> if (isVodSection(section)) "Todas" else "Todos"; FAVS -> "★ Favoritos"; else -> g }
            h.tv.setTypeface(null, if (sel) android.graphics.Typeface.BOLD else android.graphics.Typeface.NORMAL)
            val base = if (sel) Look.pill(this@MainActivity, Look.alpha(Look.accent, 70), 18f).apply { setStroke(Look.dpi(this@MainActivity, 1), Look.accent) }
            else Look.outline(this@MainActivity, Color.argb(70, 255, 255, 255), 18f)
            h.tv.background = android.graphics.drawable.LayerDrawable(arrayOf<android.graphics.drawable.Drawable>(base, Look.focusable(this@MainActivity, 18f)))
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
            v.setOnClickListener { sections.getOrNull(h.bindingAdapterPosition)?.let { selectSection(it) } }
            return h
        }

        override fun getItemCount() = sections.size

        override fun onBindViewHolder(h: VH, position: Int) {
            val s = sections[position]
            val sel = s.id == section && (group != SEARCH || isVodSection(section))
            h.text.text = s.nombre
            if (phone) h.text.textSize = 16f
            h.text.setTypeface(null, if (sel) android.graphics.Typeface.BOLD else android.graphics.Typeface.NORMAL)
            h.line.background = if (sel) Look.glowLine() else null
            h.lock.visibility = if (s.adulto && !adultUnlocked) View.VISIBLE else View.GONE
            Look.tint(h.lock, Color.WHITE)
            h.itemView.background = Look.focusable(this@MainActivity, 10f)
        }
    }
}
