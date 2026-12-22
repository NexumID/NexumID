package cl.smartboxconnect.boxitv

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.*
import androidx.lifecycle.lifecycleScope
import coil.load
import kotlinx.coroutines.*
import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.Request

class CatalogActivity : Screen() {
    companion object {
        fun open(a: Activity, p: Plugin, unlocked: Boolean = false) {
            val section = Repo.config.secciones.find { it.id == p.seccion } ?: return
            val launch: () -> Unit = {
                if (p.seccion == "eventos") {
                    a.startActivity(Intent(a, SportsActivity::class.java).putExtra("id", p.id))
                } else if (p.isVideoCatalog) {
                    a.startActivity(Intent(a, CatalogActivity::class.java)
                        .putExtra("provider",p.provider).putExtra("section",p.seccion))
                } else if (p.provider == "animeav1") a.startActivity(Intent(a, CatalogActivity::class.java))
                else if (p.catalog.startsWith("https://")) {
                    a.startActivity(Intent(a, WebActivity::class.java).putExtra("url", p.catalog))
                } else Dialogs.toast(a, "Falta el enlace del catálogo.")
            }
            if (section.adulto && !unlocked) Dialogs.pin(a) { launch() } else launch()
        }
    }

    private val provider by lazy { intent.getStringExtra("provider").orEmpty() }
    private val sectionId by lazy { intent.getStringExtra("section") ?: "anime" }
    private var video: VideoCatalog? = null
    private var resolving: Job? = null
    private val slug by lazy { intent.getStringExtra("slug").orEmpty() }
    private val all = AnimeCatalog.Filter("Catálogo")
    private var selected = all
    private var filters = emptyList<AnimeCatalog.Filter>()
    private val latest = AnimeCatalog.Filter("Últimos episodios", "latest")
    private var query = ""

    private fun chooseCategory() {
        val options = listOf(all, latest, AnimeCatalog.Filter("En emisión", "status", "emision"),
            AnimeCatalog.Filter("Populares", "order", "popular")) + filters.filter { it.key == "category" }
        val genres = filters.filter { it.key == "genre" }
        fun select(filter: AnimeCatalog.Filter) {
            selected = filter
            query = ""
            loadPage(1)
        }
        val titles = options.map { it.title } + if (genres.isEmpty()) emptyList() else listOf("Géneros  ›")
        Dialogs.choose(this, "Categorías de Anime", titles, options.indexOf(selected)) { index ->
            if (index < options.size) select(options[index])
            else Dialogs.choose(this, "Géneros", genres.map { it.title }, genres.indexOf(selected)) { select(genres[it]) }
        }
    }
    private var page = 0
    private var pages = 1
    private lateinit var seasonButton: TextView
    private var seasons = emptyMap<Int,List<AnimeCatalog.Item>>()
    private var currentSeason = -1
    private fun seasonName(n:Int) = if (n==0) "Especiales" else "Temporada $n"

    private fun showSeason(n:Int) {
        items = seasons[n] ?: return
        currentSeason = n
        seasonButton.visibility = View.VISIBLE
        seasonButton.text = seasonName(n) + if (seasons.size>1) "  ▾" else ""
        seasonButton.isFocusable = seasons.size>1
        seasonButton.isClickable = seasons.size>1
        val count = if (items.size==1) "1 episodio" else "${items.size} episodios"
        status.text = intent.getStringExtra("title").orEmpty()+" · "+count
        (grid.adapter as Cards).notifyDataSetChanged()
        grid.setSelection(0)
        if (!isPhone()) grid.requestFocus()
    }

    private var items = emptyList<AnimeCatalog.Item>()
    private var job: Job? = null
    private lateinit var grid: GridView
    private lateinit var status: TextView
    private lateinit var retry: TextView

    override fun screenTitle() = when(sectionId) { "peliculas" -> "Películas"; "series" -> "Series"; else -> "Anime" }

    override fun build() {
        val bar = LinearLayout(this)
        body.addView(bar)
        fun action(name: String, click: () -> Unit) = TextView(this).apply {
            text = name
            textSize = if (isPhone()) 12f else 15f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            background = Look.focusable(this@CatalogActivity, 10f)
            isFocusable = true
            setOnClickListener { click() }
            bar.addView(this, LinearLayout.LayoutParams(0, dp(48), if (name == "Categorías") 1.65f else 1f))
        }
        action("Volver") { finish() }
        if (slug.isBlank()) {
            if (provider.isEmpty()) action("Categorías") { chooseCategory() }
            if (provider.isEmpty() || sectionId!="anime") action(if(provider=="hdfull-local") "Filtrar" else "Buscar") {
                Dialogs.input(this, "Buscar en "+screenTitle(), "Vacío para ver todo", query) {
                    if (selected == latest) selected = all
                    query = it.trim()
                    loadPage(1)
                }
            }
        }
        seasonButton = action("Temporada") {
            val numbers = seasons.keys.toList()
            Dialogs.choose(this,"Temporadas",numbers.map { seasonName(it)+"  ·  "+seasons.getValue(it).size },
                numbers.indexOf(currentSeason)) { showSeason(numbers[it]) }
        }.apply { visibility = View.GONE }
        retry = action("Reintentar") { loadPage(page + 1) }
        status = label(body, "", 15f, Look.accent)
        grid = GridView(this).apply {
            numColumns = GridView.AUTO_FIT
            columnWidth = dp(if (isPhone()) 104 else 136)
            horizontalSpacing = dp(6)
            verticalSpacing = dp(6)
            selector = Look.pill(this@CatalogActivity, Look.alpha(Look.accent, 170), 10f)
            adapter = Cards()
            setOnScrollListener(object : AbsListView.OnScrollListener {
                override fun onScrollStateChanged(view: AbsListView, state: Int) = Unit
                override fun onScroll(view: AbsListView, first: Int, visible: Int, total: Int) {
                    if (visible > 0 && total > 0 && first + visible + numColumns.coerceAtLeast(1) >= total) {
                        loadMore()
                    }
                }
            })
            setOnItemClickListener { _, _, pos, _ ->
                val item = items.getOrNull(pos) ?: return@setOnItemClickListener
                if (item.episode == 0) {
                    startActivity(Intent(context, CatalogActivity::class.java)
                        .putExtra("provider",provider).putExtra("section",sectionId).putExtra("cover",item.image)
                        .putExtra("slug", item.slug).putExtra("title", item.title))
                } else playVideo(item)
            }
        }
        body.addView(grid, LinearLayout.LayoutParams(MATCH, 0, 1f))
        loadPage(1)
    }

    private fun playVideo(item: AnimeCatalog.Item) {
        val source = video ?: VideoCatalog("animeav1","anime")
        if (resolving?.isActive == true) return
        resolving = lifecycleScope.launch {
            try {
                Dialogs.toast(this@CatalogActivity,"Preparando video…")
                val direct = runInterruptible(Dispatchers.IO) { source.resolve(item.slug,item.episode) }
                if (!lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED)) return@launch
                val streams = if(direct.isEmpty() && (provider=="kinoratv" || provider=="hdfull-local"))
                    source.rendered(this@CatalogActivity) else direct
                if (!lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED)) return@launch
                if (streams.isEmpty()) {
                    Dialogs.toast(this@CatalogActivity,"Ningún servidor entregó un video compatible.")
                    return@launch
                }
                val title = listOfNotNull(intent.getStringExtra("title"),item.season?.let { seasonName(it) },item.title).joinToString(" · ")
                fun play(first:Int) {
                    val ordered = listOf(streams[first]) + streams.filterIndexed { i,_ -> i!=first }
                    Repo.queue = ordered.mapIndexed { i,stream ->
                        Channel(title,stream.url,item.image,stream.label,"","",null,stream.referer,
                            section=sectionId,number=i+1,mediaType=if (item.episode>0) "episode" else "movie")
                    }
                    startActivity(Intent(this@CatalogActivity,PlayerActivity::class.java)
                        .putExtra("url",ordered.first().url).putExtra("transientVideo",true))
                }
                if (streams.size==1) play(0)
                else Dialogs.choose(this@CatalogActivity,"Elige servidor",streams.map { it.label }) { play(it) }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                Dialogs.toast(this@CatalogActivity,"No se pudo obtener el video. Intenta nuevamente.")
            }
        }
    }

    private fun loadMore() {
        if (page == 0 || page >= pages || job?.isActive == true || retry.visibility == View.VISIBLE) return
        loadPage(page + 1)
    }

    private fun loadPage(number: Int) {
        val reset = number == 1
        if (reset) {
            job?.cancel()
            resolving?.cancel()
            if (provider.isNotEmpty()) video = VideoCatalog(provider, sectionId)
            page = 0
            grid.visibility = View.GONE
        }
        val retryHadFocus = retry.hasFocus()
        retry.visibility = View.GONE
        status.text = if (reset) "Cargando…" else "${selected.title} · Cargando más…"
        job = lifecycleScope.launch {
            try {
                val sourceCatalog = video
                val result = if (sourceCatalog != null) {
                    val search = query
                    val cover = intent.getStringExtra("cover").orEmpty()
                    withContext(Dispatchers.IO) { sourceCatalog.page(search,number,slug,cover) }
                } else {
                    val url = AnimeCatalog.BASE.toHttpUrl().newBuilder().apply {
                        if (selected == latest) addPathSegment("__data.json")
                        else if (slug.isEmpty()) {
                            if (selected.key.isNotEmpty()) addQueryParameter(selected.key, selected.value)
                            addPathSegments("catalogo/__data.json")
                            if (query.isNotEmpty()) addQueryParameter("search", query)
                            if (number > 1) addQueryParameter("page", number.toString())
                        } else addPathSegment("media").addPathSegment(slug).addPathSegment("__data.json")
                    }.build()
                    withContext(Dispatchers.IO) {
                        val req = Request.Builder().url(url).header("Accept", "application/json").build()
                        Net.client.newCall(req).execute().use { response ->
                            if (!response.isSuccessful) throw java.io.IOException("HTTP "+response.code)
                            val source = checkNotNull(response.body).source()
                            check(!source.request(2L * 1024 * 1024))
                            AnimeCatalog.parse(source.readUtf8(), slug)
                        }
                    }
                }
                if (result.filters.isNotEmpty()) filters = result.filters
                val merged = if (reset) result.items else (items + result.items).distinctBy { it.slug }
                pages = if (!reset && merged.size == items.size) number else result.pages
                page = number
                if (slug.isNotEmpty() && sectionId=="series" && reset) {
                    seasons = AnimeCatalog.seasons(merged)
                    if (seasons.isNotEmpty()) {
                        grid.visibility = View.VISIBLE
                        showSeason(currentSeason.takeIf { it in seasons } ?: seasons.keys.first())
                        return@launch
                    }
                }
                items = merged
                status.text = when {
                    items.isEmpty() -> if (slug.isEmpty()) "${selected.title} · Sin resultados" else "Sin episodios disponibles"
                    slug.isNotEmpty() -> intent.getStringExtra("title").orEmpty()
                    selected == latest -> selected.title
                    else -> listOf(selected.title, query, "${items.size} títulos").filter { it.isNotBlank() }.joinToString(" · ")
                }
                (grid.adapter as Cards).notifyDataSetChanged()
                if (reset) {
                    grid.visibility = View.VISIBLE
                    grid.setSelection(0)
                    if (!isPhone() && items.isNotEmpty()) grid.requestFocus()
                } else if (retryHadFocus) {
                    grid.requestFocus()
                }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                val cause = when (e) {
                    is java.net.UnknownHostException -> "No se encontró el servidor del catálogo"
                    is java.net.SocketTimeoutException -> "Se agotó el tiempo de espera"
                    is javax.net.ssl.SSLException -> "Falló la conexión segura"
                    is java.io.IOException -> e.message?.takeIf { it.matches(Regex("HTTP [0-9]{3}")) } ?: "Error de conexión"
                    else -> "Formato de datos inesperado"
                }
                status.text = screenTitle()+" · "+if (cause=="HTTP 403") "El proveedor rechazó la conexión (403)" else cause
                retry.visibility = View.VISIBLE
                if (reset) retry.requestFocus()
            }
        }
    }

    private inner class Cards : BaseAdapter() {
        override fun hasStableIds() = true
        override fun getCount() = items.size
        override fun getItem(position: Int) = items[position]
        override fun getItemId(position: Int) = position.toLong()
        override fun getView(position: Int, recycled: View?, parent: ViewGroup): View {
            val card = recycled as? LinearLayout ?: column().apply {
                setPadding(dp(5), dp(5), dp(5), dp(5))
                addView(ImageView(context).apply { scaleType = ImageView.ScaleType.CENTER_CROP },
                    LinearLayout.LayoutParams(MATCH, dp(if (slug.isEmpty()) 155 else 78)))
                label(this, "", 14f, Color.WHITE).apply { setLines(2) }
            }
            val item = getItem(position)
            (card.getChildAt(0) as ImageView).load(item.image) { size(300, 440) }
            (card.getChildAt(1) as TextView).text = item.title
            return card
        }
    }
}
