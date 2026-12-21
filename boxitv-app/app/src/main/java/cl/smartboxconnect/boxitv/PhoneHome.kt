package cl.smartboxconnect.boxitv

import android.content.Intent
import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.view.*
import android.widget.*
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.PagerSnapHelper
import androidx.recyclerview.widget.RecyclerView
import coil.load
import kotlinx.coroutines.*

/** Inicio móvil. Se solicita una sola página de Anime cuando el panel lo habilita. */
internal class PhoneHome(private val ui:PhoneUi) {
    private val a=ui.a
    val view=ui.line(true)
    private val tabs=ui.line()
    private val content=FrameLayout(a)
    private var selected=""
    private var anime=emptyList<AnimeCatalog.Item>()
    private var loading:Job?=null
    private val width get()=minOf(a.resources.configuration.screenWidthDp,560)
    private val sections get()=Repo.config.secciones.filter { it.id!="live" && !it.adulto }
    private val plugins get()=Repo.config.plugins.filter { p -> p.isCatalog && sections.any { it.id==p.seccion } }
    private val native get()=plugins.firstOrNull { it.seccion=="anime" && it.provider=="animeav1" }
    private data class Tile(val name:String,val image:String,val open:()->Unit)

    init {
        val bar=ui.brand()
        val vpn=ui.label("VPN  ⚙",13,Color.rgb(154,210,255)).apply {
            gravity=Gravity.CENTER
            background=Look.pill(a,0xff172e49.toInt(),10f)
            contentDescription="Ajustes VPN de Android"
            setOnClickListener {
                try { a.startActivity(Intent("android.settings.VPN_SETTINGS")) }
                catch (_: Exception) { Dialogs.toast(a,"Abre la configuración de red de Android para administrar la VPN.") }
            }
        }
        bar.addView(vpn,ui.lp(ui.dp(65),ui.dp(32)))
        ui.button(bar,R.drawable.ic_search,"Buscar"){ ui.search() }
        ui.button(bar,R.drawable.ph_clock,"Historial"){ ui.history() }
        view.addView(bar,ui.lp(-1,ui.dp(49)))
        val strip=HorizontalScrollView(a).apply { isHorizontalScrollBarEnabled=false; addView(tabs) }
        view.addView(strip,ui.lp(-1,ui.dp(48)))
        view.addView(content,ui.lp(-1,0,1f))
    }
    fun back():Boolean {
        if(selected.isEmpty()) return false
        selected=""; refresh(); return true
    }
    fun refresh() {
        if (sections.none { it.id==selected }) selected=""
        tabs.removeAllViews()
        fun tab(title:String,key:String) {
            val box=ui.line(true)
            val on=selected==key
            box.addView(ui.label(title,17,if(on) ui.blue else ui.gray),ui.lp(-2,ui.dp(39)))
            if(on) box.addView(View(a).apply { background=Look.pill(a,ui.blue,3f) },ui.lp(ui.dp(38),ui.dp(3)))
            box.setOnClickListener {
                val sources=plugins.filter { it.seccion==key }
                if(key=="anime" && sources.size>1) {
                    Dialogs.choose(a,"Anime",sources.map { it.nombre }) { CatalogActivity.open(a,sources[it]) }
                } else if(key=="anime" && native!=null) native?.let { CatalogActivity.open(a,it) }
                else if(sources.size==1 && sources.first().isVideoCatalog && Repo.channels.none { it.section==key })
                    CatalogActivity.open(a,sources.first())
                else { selected=key; refresh() }
            }
            tabs.addView(box,ui.lp(-2,ui.dp(46)).apply { leftMargin=ui.dp(17); rightMargin=ui.dp(12) })
        }
        tab("Recomendado","")
        sections.sortedBy { if(it.id=="anime") 1 else 0 }.forEach { tab(it.nombre,it.id) }
        content.removeAllViews()
        if(selected.isNotEmpty()) { grid(); return }
        if(native==null) anime=emptyList()
        feed()
        if(native!=null && anime.isEmpty() && loading?.isActive!=true) {
            loading=a.lifecycleScope.launch {
                try {
                    val items=withContext(Dispatchers.IO) {
                        AnimeCatalog.parse(Net.text(AnimeCatalog.BASE+"/catalogo/__data.json")).items
                    }
                    if(native!=null) {
                        anime=items
                        if(selected.isEmpty() && view.parent!=null) { content.removeAllViews(); feed() }
                    }
                } catch(e:CancellationException) { throw e }
                catch(_:Exception) { /* El acceso al catálogo permanece disponible para reintentar. */ }
            }
        }
    }
    private fun grid() {
        val items=Repo.channels.filter { it.section==selected }
        val col=ui.line(true)
        if (selected=="eventos" && items.isEmpty()) {
            content.addView(ScrollView(a).apply { isFillViewport=true; addView(col) })
        } else content.addView(col)
        plugins.filter { it.seccion==selected }.forEach { p ->
            if (selected=="eventos") {
                col.addView(SportsCards.card(a,p) { CatalogActivity.open(a,p) },
                    ui.lp(-1,-2).apply { setMargins(ui.dp(14),ui.dp(12),ui.dp(14),0) })
            } else col.addView(ui.label("Abrir "+p.nombre+"  ›",17,ui.blue).apply {
                gravity=Gravity.CENTER; setOnClickListener { CatalogActivity.open(a,p) }
            },ui.lp(-1,ui.dp(52)))
        }
        if(items.isEmpty()) {
            if(col.childCount==0) col.addView(ui.label(if(selected=="eventos") "Aún no hay eventos deportivos" else "Aún no hay títulos disponibles",16,ui.gray).apply { gravity=Gravity.CENTER },ui.lp(-1,-1))
            return
        }
        val grid=GridView(a)
        grid.numColumns=if(width>465) 4 else 3
        grid.horizontalSpacing=ui.dp(8); grid.verticalSpacing=ui.dp(10)
        grid.setPadding(ui.dp(12),ui.dp(10),ui.dp(12),ui.dp(18))
        grid.adapter=object:BaseAdapter() {
            override fun getCount()=items.size
            override fun getItem(i:Int)=items[i]
            override fun getItemId(i:Int)=i.toLong()
            override fun getView(i:Int,old:View?,parent:ViewGroup):View {
                val card=old as? LinearLayout ?: ui.line(true).apply {
                    addView(picture(),ui.lp(-1,ui.dp(width*42/100)))
                    addView(ui.label("",13).apply { gravity=Gravity.CENTER },ui.lp(-1,ui.dp(34)))
                }
                val ch=items[i]
                if (selected=="eventos") (card.getChildAt(0) as ImageView).showChannelIcon(ch) else cover(card.getChildAt(0) as ImageView,ch.logo)
                (card.getChildAt(1) as TextView).text=ch.name
                return card
            }
        }
        grid.setOnItemClickListener { _,_,i,_ -> ui.full(items[i],items) }
        grid.setOnItemLongClickListener { _,_,i,_ -> ui.favorite(items[i]); true }
        col.addView(grid,ui.lp(-1,0,1f))
    }
    private fun picture()=ImageView(a).apply {
        scaleType=ImageView.ScaleType.CENTER_CROP
        background=Look.pill(a,0xff112740.toInt(),8f)
        clipToOutline=true
    }
    private fun cover(image:ImageView,url:String) {
        image.load(url.ifBlank { null }) { size(320,440); placeholder(R.drawable.boxi_logo); fallback(R.drawable.boxi_logo); error(R.drawable.boxi_logo) }
    }
    private fun feed() {
        val sc=ScrollView(a)
        val body=ui.line(true)
        sc.addView(body)
        content.addView(sc)
        val movies=Repo.channels.filter { it.section=="peliculas" }
        val shows=Repo.channels.filter { it.section=="series" }
        val live=Repo.channels.filter { it.section=="live" }
        fun titles(data:List<Channel>)=data.take(12).map { ch -> Tile(ch.name,ch.logo){ ui.full(ch,data) } }
        val films=titles(movies)
        val series=titles(shows)
        val cartoons=anime.map { item ->
            Tile(item.title,item.image) {
                if(native!=null) a.startActivity(Intent(a,CatalogActivity::class.java)
                    .putExtra("slug",item.slug).putExtra("title",item.title))
            }
        }
        val hero=(films.take(2)+series.take(2)+cartoons.take(5)).take(5).ifEmpty { listOf(Tile("TV en vivo",""){ui.change(1)}) }
        banner(body,hero)
        fun shelf(title:String,cards:List<Tile>,wide:Boolean,all:()->Unit) {
            if(cards.isEmpty()) return
            val head=ui.line()
            head.addView(ui.label(title,20),ui.lp(0,-1,1f))
            head.addView(ui.label("•••",15,ui.gray))
            head.setOnClickListener { all() }
            body.addView(head,ui.lp(-1,ui.dp(53)).apply { leftMargin=ui.dp(15);rightMargin=ui.dp(16) })
            val row=ui.line()
            val w=if(wide) width*62/100 else width*29/100
            val h=if(wide) w*9/16 else w*10/7
            cards.forEach { card ->
                val box=ui.line(true)
                val image=picture()
                if(wide) {
                    image.scaleType=ImageView.ScaleType.FIT_CENTER
                    image.setPadding(ui.dp(20),ui.dp(16),ui.dp(20),ui.dp(16))
                }
                if (wide) image.showChannelIcon(card.name,card.image) else cover(image,card.image)
                box.addView(image,ui.lp(-1,ui.dp(h)))
                box.addView(ui.label(card.name,14).apply { gravity=Gravity.CENTER },ui.lp(-1,ui.dp(34)))
                box.setOnClickListener { card.open() }
                row.addView(box,ui.lp(ui.dp(w),-2).apply { rightMargin=ui.dp(8) })
            }
            val rail=HorizontalScrollView(a).apply {
                isHorizontalScrollBarEnabled=false
                setPadding(ui.dp(13),0,ui.dp(6),0); clipToPadding=false
                addView(row)
            }
            body.addView(rail,ui.lp(-1,-2))
        }
        shelf("TV en vivo",titles(live),true) { ui.change(1) }
        shelf("Películas",films,false){ selected="peliculas"; refresh() }
        shelf("Series",series,false){ selected="series"; refresh() }
        shelf("Anime",cartoons,false){ native?.let { CatalogActivity.open(a,it) } }
        if (cartoons.isEmpty() && native!=null) {
            body.addView(ui.label("Explorar Anime  ›",18,ui.blue).apply {
                setOnClickListener { native?.let { CatalogActivity.open(a,it) } }
            },ui.lp(-1,ui.dp(56)).apply { leftMargin=ui.dp(16) })
        }
        body.setPadding(0,ui.dp(12),0,ui.dp(16))
    }
    private fun banner(body:LinearLayout,tiles:List<Tile>) {
        val panel=FrameLayout(a).apply {
            background=Look.pill(a,0xff102946.toInt(),9f)
            clipToOutline=true
        }
        val pager=RecyclerView(a)
        val manager=LinearLayoutManager(a,RecyclerView.HORIZONTAL,false)
        pager.layoutManager=manager
        val snap=PagerSnapHelper()
        snap.attachToRecyclerView(pager)
        class Hero(val frame:FrameLayout):RecyclerView.ViewHolder(frame) {
            val image=picture()
            // La portada queda visible si el proveedor no tiene un fondo panorámico.
            val wide=ImageView(a).apply { scaleType=ImageView.ScaleType.CENTER_CROP }
            val title=ui.label("",21)
            init {
                frame.addView(image,FrameLayout.LayoutParams(-1,-1))
                frame.addView(wide,FrameLayout.LayoutParams(-1,-1))
                frame.addView(View(a).apply { background=GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    intArrayOf(0,0,0xe8040b19.toInt())) })
                frame.addView(title,FrameLayout.LayoutParams(-1,ui.dp(44),Gravity.BOTTOM).apply {
                    leftMargin=ui.dp(15);rightMargin=ui.dp(15);bottomMargin=ui.dp(15)
                })
            }
        }
        pager.adapter=object:RecyclerView.Adapter<Hero>() {
            override fun getItemCount()=tiles.size
            override fun onCreateViewHolder(parent:ViewGroup,type:Int)=Hero(FrameLayout(a).apply {
                layoutParams=RecyclerView.LayoutParams(-1,-1)
            })
            override fun onBindViewHolder(holder:Hero,pos:Int) {
                val tile=tiles[pos]
                holder.title.text=tile.name
                holder.image.scaleType=if(tile.image.isBlank()) ImageView.ScaleType.CENTER_INSIDE else ImageView.ScaleType.CENTER_CROP
                holder.image.load(tile.image.ifBlank { null }) {
                    size(900,500); placeholder(R.drawable.boxi_logo); fallback(R.drawable.boxi_logo); error(R.drawable.boxi_logo)
                }
                val backdrop=tile.image.takeIf { it.startsWith("https://cdn.animeav1.com/covers/") }
                    ?.replace("/covers/","/backdrops/")
                holder.wide.load(backdrop) { size(900,500) }
                holder.frame.setOnClickListener { tile.open() }
            }
        }
        panel.addView(pager)
        val dots=ui.line()
        fun select(at:Int) {
            dots.removeAllViews()
            if(tiles.size>1) tiles.indices.forEach { i ->
                dots.addView(View(a).apply { background=Look.pill(a,if(i==at) Color.WHITE else 0x77ffffff,3f) },
                    ui.lp(ui.dp(if(i==at) 14 else 5),ui.dp(5)).apply { leftMargin=ui.dp(4) })
            }
        }
        panel.addView(dots,FrameLayout.LayoutParams(-2,ui.dp(20),Gravity.BOTTOM or Gravity.CENTER_HORIZONTAL))
        select(0)
        pager.addOnScrollListener(object:RecyclerView.OnScrollListener() {
            override fun onScrollStateChanged(rv:RecyclerView,state:Int) {
                if(state==RecyclerView.SCROLL_STATE_IDLE) snap.findSnapView(manager)?.let { select(manager.getPosition(it)) }
            }
        })
        body.addView(panel,ui.lp(-1,ui.dp(width/2)).apply { leftMargin=ui.dp(13);rightMargin=ui.dp(13) })
    }
}
