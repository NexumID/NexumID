package cl.smartboxconnect.boxitv

import android.content.Intent
import coil.load
import coil.dispose
import android.graphics.Color
import android.graphics.Typeface
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.*
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.*
import java.text.SimpleDateFormat
import java.util.*

class SportsActivity : Screen() {
    private val zone by lazy { Repo.config.plugins.find {
        it.id == intent.getStringExtra("id") && it.seccion == "eventos" && it.isCatalog
    } }
    override fun screenTitle() = zone?.nombre ?: "Eventos deportivos"
    private data class Entry(val name:String, val detail:String, val time:String, val options:List<Channel>, val event:Nuvio.Event?=null, val fixture:SportsProvider.Event?=null)
    private val extraFeed get()=zone?.provider in listOf("deportv","rblive")
    private var backup=false
    private var opening:Job?=null
    private var agenda = emptyList<Entry>()
    private var signals = emptyList<Entry>()
    private var showAgenda = true
    private var loading = false
    private var agendaFailed = false
    private var sourceFailed = false
    private lateinit var today: TextView
    private lateinit var stations: TextView
    private lateinit var status: TextView
    private lateinit var list: ListView
    private val entries get() = if (showAgenda) agenda else signals
    private val blue = 0xff75d8ff.toInt()
    private fun textView(size:Float, color:Int = Color.WHITE) = TextView(this).apply {
        textSize = size
        setTextColor(color)
        typeface = Typeface.DEFAULT_BOLD
    }
    override fun build() {
        val p = zone ?: return finish()
        if (p.provider=="nuvio-sports") return buildNuvio()
        val bar = LinearLayout(this)
        body.addView(bar)
        fun tab(name:String, icon:Int, agendaTab:Boolean) = textView(15f).apply {
            text = name
            gravity = Gravity.CENTER
            setCompoundDrawablesWithIntrinsicBounds(icon,0,0,0)
            compoundDrawablePadding = dp(4)
            setPadding(dp(12),0,dp(12),0)
            isFocusable = true
            setOnClickListener {
                opening?.cancel()
                showAgenda = agendaTab
                if (!loading && (if (agendaTab) agendaFailed || backup else sourceFailed)) load(p) else render()
            }
            bar.addView(this,LinearLayout.LayoutParams(0,dp(48),1f).apply { setMargins(dp(3),0,dp(3),0) })
        }
        today = tab("Agenda",R.drawable.ph_clock,true)
        stations = tab("Canales",R.drawable.ph_screen,false)
        showAgenda = extraFeed || p.provider == "futbol-libre"
        val hasAgenda = Repo.config.plugins.any { it.seccion == "eventos" && it.provider == "futbol-libre" }
        if (!hasAgenda && !extraFeed) today.visibility = View.GONE
        status = textView(13f,blue).apply { setPadding(dp(6),dp(10),dp(6),dp(10)) }
        body.addView(status)
        list = ListView(this).apply {
            divider = null
            dividerHeight = dp(8)
            selector = Look.pill(this@SportsActivity,Color.TRANSPARENT)
            adapter = Rows()
            setOnItemClickListener { _,_,i,_ -> entries.getOrNull(i)?.let { play(it) } }

        }
        body.addView(list,LinearLayout.LayoutParams(MATCH,0,1f))
        (if (showAgenda) today else stations).requestFocus()
        load(p)
    }

    private var nuvioJob: Job? = null
    private var nuvioSkip = 0
    private var nuvioMore = false
    private var retryPage = false
    private var nuvioCategory = "live"
    private lateinit var nuvioTabs: List<TextView>

    private fun buildNuvio() {
        val bar = LinearLayout(this)
        body.addView(bar)
        nuvioTabs = listOf("live" to "En vivo","upcoming" to "Próximos","networks" to "Canales").map { (key,title) ->
            textView(if(isPhone()) 13f else 15f).apply {
                text=title
                tag=key
                gravity=Gravity.CENTER
                isFocusable=true
                setOnClickListener { nuvioCategory=key; loadNuvio(true) }
                bar.addView(this,LinearLayout.LayoutParams(0,dp(48),1f))
            }
        }
        status = textView(13f,blue).apply {
            gravity=Gravity.CENTER
            setOnClickListener { loadNuvio(!retryPage) }
        }
        body.addView(status,LinearLayout.LayoutParams(MATCH,dp(48)))
        list=ListView(this).apply {
            divider=null
            dividerHeight=dp(8)
            adapter=Rows()
            setOnItemClickListener { _,_,i,_ -> entries.getOrNull(i)?.event?.let { playNuvio(it) } }
            setOnScrollListener(object:AbsListView.OnScrollListener {
                override fun onScrollStateChanged(v:AbsListView,state:Int) = Unit
                override fun onScroll(v:AbsListView,first:Int,count:Int,total:Int) {
                    if (total>0 && first+count+3>=total && nuvioMore && nuvioJob?.isActive!=true) loadNuvio(false)
                }
            })
        }
        body.addView(list,LinearLayout.LayoutParams(MATCH,0,1f))
        nuvioTabs.first().requestFocus()
        loadNuvio(true)
    }

    private fun loadNuvio(reset:Boolean) {
        nuvioJob?.cancel()
        nuvioMore=false
        retryPage=false
        val key=nuvioCategory
        if (reset) {
            nuvioSkip=0
            agenda=emptyList()
            (list.adapter as Rows).notifyDataSetChanged()
            nuvioTabs.forEach { it.background=Look.focusable(this,13f,it.tag==key) }
        }
        status.text="Cargando deportes…"
        status.isFocusable=false
        status.isClickable=false
        val offset=nuvioSkip
        nuvioJob=lifecycleScope.launch {
            try {
                val (page,more)=withContext(Dispatchers.IO) { Nuvio.catalog(key,offset) }
                val old=agenda.size
                val title=nuvioTabs.first { it.tag==key }.text.toString()
                agenda=(agenda+page.map { Entry(it.title,title,"",emptyList(),it) }).distinctBy { it.event?.id }
                nuvioMore=more && agenda.size>old
                nuvioSkip=offset+100
                (list.adapter as Rows).notifyDataSetChanged()
                if(reset) list.setSelection(0)
                status.text=if(agenda.isEmpty()) "Sin resultados · Actualizar" else "$title · ${agenda.size}"
            } catch(e:CancellationException) {
                throw e
            } catch(e:Exception) {
                retryPage= !reset
                status.text=if(e.message=="HTTP 403") "Acceso rechazado (403) · Reintentar" else "No se pudo cargar · Reintentar"
            }
            status.isClickable=true
            status.isFocusable=true
        }
    }

    private fun playNuvio(event:Nuvio.Event) {
        if(nuvioJob?.isActive==true) return
        status.text="Buscando señales…"
        nuvioJob=lifecycleScope.launch {
            try {
                val options=withContext(Dispatchers.IO) { Nuvio.streams(event) }
                if(options.isEmpty()) {
                    status.text="Aún no hay señales compatibles"
                    return@launch
                }
                status.text=event.title
                if (!lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED)) return@launch
                Repo.queue=options
                startActivity(Intent(this@SportsActivity,PlayerActivity::class.java)
                    .putExtra("url",options.first().url).putExtra("transientVideo",true))
            } catch(e:CancellationException) {
                throw e
            } catch(e:Exception) {
                status.text="Señal no disponible · Elige otro evento"
            }
        }
    }

    private fun load(p: Plugin) {
        loading = true
        render()
        val requestAgenda = today.visibility == View.VISIBLE
        lifecycleScope.launch {
            val primary = try {
                when(p.provider) {
                    "deportv" -> withContext(Dispatchers.IO) { SportsFeeds.depSchedule() }
                    "rblive" -> SportsFeeds.parseRb(RbPage.render(this@SportsActivity,SportsFeeds.RB))
                    else -> emptyList()
                }
            } catch(e:CancellationException) {
                throw e
            } catch(e:Exception) { emptyList() }
            backup = extraFeed && primary.isEmpty()
            val result = withContext(Dispatchers.IO) {
                val events = runCatching {
                    if (primary.isNotEmpty()) primary
                    else if (!requestAgenda) emptyList()
                    else SportsProvider.parse(Net.text("https://api.wqxag.com/diaries.json"))
                }
                val channels = runCatching { SportsProvider.channels(p,events.getOrDefault(emptyList())) }
                val groups = channels.getOrDefault(emptyList()).groupBy { SportsProvider.key(it.name) }
                val fmt = SimpleDateFormat("HH:mm", Locale.getDefault())
                val day = SimpleDateFormat("dd/MM", Locale.getDefault())
                val localDay = day.format(Date())
                val agendaRows = events.getOrDefault(emptyList()).map { event ->
                    val options = event.stations.flatMap { groups[SportsProvider.key(it)].orEmpty() }.distinctBy { it.url }
                    val detail = when {
                        event.pages.isNotEmpty() -> "Ver opciones"
                        options.isNotEmpty() -> options.first().name
                        else -> "Elegir canal"
                    }
                    val time=if(event.start<=0) "" else
                        (if(day.format(Date(event.start))==localDay) "" else day.format(Date(event.start))+"\n")+fmt.format(Date(event.start))
                    Entry(event.title,event.league+" · "+detail,time,options,fixture=event)
                }
                val channelRows = groups.values.map { group ->
                    Entry(group.first().name,if (group.size>1) group.size.toString()+" señales" else group.first().group,"",group)
                }
                Triple(agendaRows,channelRows,events.isFailure to channels.isFailure)
            }
            agenda = result.first
            signals = result.second
            agendaFailed = result.third.first
            sourceFailed = result.third.second
            loading = false
            render()
        }
    }

    private fun render() {
        for (tab in listOf(today,stations)) {
            val active = (tab === today) == showAgenda
            tab.background = Look.focusable(this,13f,active)
            tab.setTextColor(if (active) blue else Color.WHITE)
        }
        status.text = when {
            loading -> "Cargando deportes…"
            showAgenda && agendaFailed -> "No se pudo cargar. Elige Agenda para reintentar."
            showAgenda && backup -> "Agenda de respaldo · Pulsa Agenda para reintentar"
            showAgenda && extraFeed -> if (zone?.provider=="rblive") "Partidos del proveedor" else "Agenda · Hora local"
            sourceFailed -> "No se cargaron las señales. Elige Canales para reintentar."
            showAgenda -> "Agenda compartida · Hora local"
            entries.isEmpty() -> "Sin señales. Agrega una lista deportiva en el panel."
            zone?.signals.isNullOrBlank() && zone?.tipo=="kino" -> "Canales deportivos de tus listas de Boxi"
            else -> "Canales de la zona"
        }
        (list.adapter as Rows).notifyDataSetChanged()
        list.setSelection(0)
    }

    private fun play(entry: Entry) {
        val fixture=entry.fixture
        if (fixture==null || fixture.pages.isEmpty()) return playList(entry)
        if (opening?.isActive==true) return
        val choices=fixture.pages.mapIndexed { i,_ -> fixture.stations.getOrNull(i) ?: "Señal ${i+1}" }
        if (choices.size==1 && signals.isEmpty()) openFeed(entry,fixture.pages.first())
        else Dialogs.choose(this,entry.name,choices+if(signals.isEmpty()) emptyList() else listOf("Usar mis canales")) { i ->
            if(i==choices.size) playList(entry) else openFeed(entry,fixture.pages[i])
        }
    }

    private fun openFeed(entry:Entry,page:String) {
        opening=lifecycleScope.launch {
            val previous=status.text
            status.text="Buscando señal…"
            val urls=try {
                if (zone?.provider=="rblive") {
                    val data=org.json.JSONArray(RbPage.render(this@SportsActivity,page))
                    (0 until data.length()).map { data.optString(it) }.filter { KinoResolver.normalizeHost(it)!=null }.distinct()
                } else withContext(Dispatchers.IO) { SportsFeeds.depVideos(page) }
            } catch(e:CancellationException) {
                throw e
            } catch(e:Exception) { emptyList() }
            finally { status.text=previous }
            if(!lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED)) return@launch
            if(urls.isEmpty()) {
                Dialogs.toast(this@SportsActivity,"El evento no entregó una señal directa compatible.")
                if(signals.isNotEmpty()) playList(entry)
                return@launch
            }
            Repo.queue=urls.mapIndexed { i,url ->
                Channel(entry.name,url,entry.fixture?.logo.orEmpty(),"Deportes","","",null,null,
                    section="eventos",number=i+1,mediaType="live")
            }
            startActivity(Intent(this@SportsActivity,PlayerActivity::class.java)
                .putExtra("url",urls.first()).putExtra("transientVideo",true))
        }
    }

    private fun playList(entry:Entry) {
        val options = entry.options
        if (options.isEmpty()) {
            if (signals.isEmpty()) Dialogs.toast(this,"Sin canales deportivos disponibles.")
            else Dialogs.choose(this,"Elegir canal para " + entry.name,signals.map { it.name }) { i ->
                play(signals[i])
            }
            return
        }
        val queue = if (showAgenda) options else signals.flatMap { it.options }
        Repo.queue = queue
        startActivity(Intent(this,PlayerActivity::class.java).putExtra("url",options.first().url))
    }

    private inner class Row : LinearLayout(this@SportsActivity) {
        val logo = ImageView(context)
        private val second = ImageView(context)
        private val badges = FrameLayout(context)

        fun bindIcons(e:Entry) {
            val event=e.event
            val pair=event!=null && event.secondLogo.isNotEmpty()
            val width=dp(if (pair) 29 else 44)
            logo.layoutParams=FrameLayout.LayoutParams(width,width,Gravity.START or Gravity.TOP)
            second.visibility=if (pair) View.VISIBLE else View.GONE
            if (!pair) second.dispose()
            if (event!=null && nuvioCategory!="networks") {
                showBadge(logo,event.logo)
                if (pair) showBadge(second,event.secondLogo)
            } else if (event!=null) logo.showChannelIcon(e.name,event.logo)
            else if (e.fixture!=null && e.fixture.logo.isNotEmpty()) logo.showChannelIcon(e.name,e.fixture.logo)
            else if (e.options.isNotEmpty()) logo.showChannelIcon(e.options.first())
            else logo.showChannelIcon(e.detail.substringBefore(" · "),"")
        }

        private fun showBadge(view:ImageView,url:String) {
            view.load(url.ifBlank { null }) {
                size(144,144)
                crossfade(false)
                placeholder(R.drawable.event_cup)
                error(R.drawable.event_cup)
                fallback(R.drawable.event_cup)
            }
        }
        val name = textView(16f)
        val detail = textView(12f,0xffa4bdd9.toInt())
        val hour = textView(14f,blue)
        init {
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(14),dp(14),dp(14),dp(14))
            background = android.graphics.drawable.StateListDrawable().apply {
                addState(intArrayOf(android.R.attr.state_selected),Look.card(context,15f,255,0xff16476e.toInt()))
                addState(intArrayOf(android.R.attr.state_pressed),Look.card(context,15f,255,0xff16476e.toInt()))
                addState(intArrayOf(),Look.card(context,15f,48,0xff10243e.toInt()))
            }
            badges.addView(logo)
            badges.addView(second,FrameLayout.LayoutParams(dp(29),dp(29),Gravity.END or Gravity.BOTTOM))
            addView(badges,dp(44),dp(44))
            addView(LinearLayout(context).apply {
                orientation = VERTICAL
                setPadding(dp(12),0,dp(8),0)
                addView(name)
                detail.setPadding(0,dp(4),0,0)
                addView(detail)
            },LinearLayout.LayoutParams(0,-2,1f))
            addView(hour)
        }
    }
    private inner class Rows : BaseAdapter() {
        override fun getCount() = entries.size
        override fun getItem(i:Int) = entries[i]
        override fun getItemId(i:Int) = i.toLong()
        override fun getView(i:Int,old:View?,parent:ViewGroup):View {
            val r = old as? Row ?: Row()
            val e = getItem(i)
            r.name.text = e.name
            r.detail.text = e.detail
            r.hour.text = e.time
            r.bindIcons(e)
            return r
        }
    }
}
