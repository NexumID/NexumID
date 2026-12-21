package cl.smartboxconnect.boxitv

import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.text.TextUtils
import android.view.*
import android.widget.*
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AlertDialog
import androidx.lifecycle.lifecycleScope
import androidx.media3.ui.PlayerView
import coil.load
import kotlinx.coroutines.*

/** Navegación táctil. TV Box conserva su actividad y sus controles de foco. */
internal class PhoneUi(val a: MainActivity) : BoxiPlayer.Listener {
    val navy = Color.rgb(6,17,34)
    val blue get() = if (Prefs.paletteId.isEmpty()) Color.rgb(37,139,255) else Look.accent
    val gray = Color.rgb(164,178,200)
    val match = -1
    val wrap = -2
    fun dp(n: Int) = Look.dpi(a,n)
    fun line(vertical: Boolean = false) = LinearLayout(a).apply {
        orientation = if (vertical) LinearLayout.VERTICAL else LinearLayout.HORIZONTAL
        gravity = if (vertical) Gravity.CENTER_HORIZONTAL else Gravity.CENTER_VERTICAL
    }
    fun lp(w:Int, h:Int, weight:Float=0f) = LinearLayout.LayoutParams(w,h,weight)
    fun label(s:String, size:Int, color:Int=Color.WHITE) = TextView(a).apply {
        text = s
        textSize = size.toFloat()
        setTextColor(color)
        typeface = Typeface.create("sans-serif-medium",Typeface.BOLD)
        maxLines = 1
        ellipsize = TextUtils.TruncateAt.END
        gravity = Gravity.CENTER_VERTICAL
    }
    fun icon(id:Int, name:String, tint:Int=Color.WHITE, click:()->Unit) = ImageView(a).apply {
        setImageResource(id)
        setColorFilter(tint)
        setPadding(dp(11),dp(11),dp(11),dp(11))
        contentDescription = name
        setOnClickListener { click() }
        isFocusable = true
    }
    fun button(row:LinearLayout,id:Int,name:String,click:()->Unit) {
        row.addView(icon(id,name,click=click),lp(dp(45),dp(46)))
    }
    fun brand():LinearLayout = line().apply {
        setPadding(dp(12),0,dp(5),0)
        addView(ImageView(a).apply { setImageResource(R.drawable.boxi_logo) },lp(dp(32),dp(32)))
        addView(label(" Boxi TV",21).apply { setTypeface(Typeface.DEFAULT, Typeface.BOLD_ITALIC) },lp(0,match,1f))
    }
    private val root = line(true)
    private val stage = FrameLayout(a)
    private val nav = line()
    private val tv = line(true)
    private val surface = PlayerView(a).apply { useController = false }
    private val overlay = FrameLayout(a)
    private val heart = icon(R.drawable.ic_heart_border,"Favorito"){ current?.let { favorite(it) } }
    private val volume = icon(R.drawable.ph_volume,"Silenciar"){ mute() }
    private val spinner = ProgressBar(a)
    private val message = label("Elige un canal",15)
    private val category = label("Categoría",18)
    private val favorites = label("Favoritos",18)
    private val chipBar = HorizontalScrollView(a)
    private val chips = line()
    private val list = ListView(a)
    private val empty = label("Cargando canales…",15,gray)
    private val adapter = Channels()
    private val home by lazy { PhoneHome(this) }
    private var page = 1
    private var started = false
    private var busy = true
    private var loadJob: Job? = null
    private var player: BoxiPlayer? = null
    private var current: Channel? = null
    private var muted = false
    private var inFull = false
    private var live = emptyList<Channel>()
    private var display = emptyList<Channel>()
    private var group = ""
    private var query = ""
    private var favOnly = false
    private var adults = false
    private var lastBack = 0L
    private val hideControls = Runnable { if (current != null) overlay.visibility = View.GONE }
    private val pulse = object:Runnable {
        override fun run() {
            if (page == 1) adapter.notifyDataSetChanged()
            root.postDelayed(this,60000)
        }
    }

    fun build() {
        Repo.loadCachedConfig()
        a.window.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN)
        a.window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_VISIBLE
        a.window.statusBarColor = navy
        a.window.navigationBarColor = navy
        val frame = FrameLayout(a)
        val bg = ImageView(a).apply { scaleType = ImageView.ScaleType.CENTER_CROP }
        val shade = View(a)
        frame.addView(bg)
        frame.addView(shade)
        frame.addView(root)
        fun background() {
            if (Prefs.bgMode == "panel" && Repo.config.fondoCelular.isBlank()) {
                bg.setImageDrawable(null); shade.setBackgroundColor(navy)
            } else Look.applyBackground(a,bg,shade)
        }
        background()
        root.addView(stage,lp(match,0,1f))
        root.addView(nav,lp(match,dp(58)))
        listOf(R.drawable.ph_home,R.drawable.ph_screen,R.drawable.ph_person).forEachIndexed { i,res ->
            nav.addView(icon(res,listOf("Inicio","TV","Perfil")[i]) { change(i) }.apply {
                setPadding(dp(15),dp(16),dp(15),dp(16))
            },lp(0,match,1f))
        }
        a.setContentView(frame)
        buildTv()
        change(1)
        a.onBackPressedDispatcher.addCallback(a,object:OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                when {
                    page == 0 && home.back() -> Unit
                    page != 1 -> change(1)
                    query.isNotEmpty() || group.isNotEmpty() || favOnly || adults -> resetTv()
                    System.currentTimeMillis()-lastBack < 2500 -> a.finish()
                    else -> { lastBack=System.currentTimeMillis(); Dialogs.toast(a,"Presiona Atrás otra vez para salir") }
                }
            }
        })
        loadJob=a.lifecycleScope.launch {
            if (Repo.loadChannels(a,true).isNotEmpty()) update()
            Repo.refreshConfig()
            background()
            Repo.loadChannels(a,false)
            busy=false
            update()
            if (started) {
                notice(false)
                Updater.check(a,false)
            }
            Repo.loadEpg(a,true)
            adapter.notifyDataSetChanged()
            Repo.loadEpg(a,false)
            adapter.notifyDataSetChanged()
        }
    }

    private fun update() {
        live=Repo.channels.filter { it.section=="live" }
        if (adults && adultSection()==null) adults=false
        if (current!=null && source().none { it.url==current?.url }) clearPreview()
        render(true)
        if (page==0) home.refresh()
        if (page==2) profile()
        if (page==1 && current==null && started && !adults) {
            live.firstOrNull { it.url==Prefs.lastChannelUrl }?.let { play(it) }
        }
    }
    fun start() {
        if (Prefs.needsRecreate || Prefs.needsRestyle || Prefs.needsReload) {
            Prefs.needsRecreate=false; Prefs.needsRestyle=false; Prefs.needsReload=false
            a.recreate()
            return
        }
        started=true
        if (inFull) {
            if (page==1) source().firstOrNull { it.url==Prefs.lastChannelUrl }?.let { current=it }
            inFull=false
        }
        if (page==1) current?.let { play(it) }
        root.post(pulse)
        Updater.resumePending(a)
    }
    fun stop() {
        started=false
        root.removeCallbacks(pulse)
        player?.stop()
        if (adults && !inFull) resetTv()
        overlay.removeCallbacks(hideControls)
    }
    fun release() {
        loadJob?.cancel()
        surface.player=null
        player?.release()
        player=null
    }
    fun change(i:Int) {
        if (page==1 && i!=1) {
            player?.stop()
            overlay.removeCallbacks(hideControls)
            if (adults) resetTv()
        }
        page=i
        stage.removeAllViews()
        for (j in 0..2) (nav.getChildAt(j) as ImageView).apply {
            isSelected=i==j
            setColorFilter(if (i==j) Color.rgb(58,105,255) else Color.rgb(105,117,134))
        }
        when(i) {
            0 -> { stage.addView(home.view); home.refresh() }
            1 -> {
                stage.addView(tv)
                render(true)
                if (started) current?.let { play(it) }
            }
            2 -> profile()
        }
    }
    private fun buildTv() {
        val header=brand()
        button(header,R.drawable.ic_search,"Buscar canal") {
            Dialogs.input(a,"Buscar canal","Nombre o categoría",query) { query=it; group=""; render(true); list.setSelection(0) }
        }
        tv.addView(header,lp(match,dp(48)))
        val frame=FrameLayout(a).apply { setBackgroundColor(Color.BLACK) }
        frame.addView(surface)
        val idle=ImageView(a).apply { setImageResource(R.drawable.boxi_logo); alpha=.36f }
        frame.addView(idle,FrameLayout.LayoutParams(dp(70),dp(70),Gravity.CENTER))
        surface.tag=idle
        frame.addView(spinner,FrameLayout.LayoutParams(dp(36),dp(36),Gravity.CENTER))
        spinner.visibility=View.GONE
        message.gravity=Gravity.CENTER
        message.maxLines=2
        frame.addView(message,FrameLayout.LayoutParams(match,dp(46),Gravity.CENTER).apply { topMargin=dp(52) })
        frame.addView(overlay)
        val top=line()
        button(top,R.drawable.ph_share,"Compartir canal"){ share(current?.takeUnless { adults }?.name) }
        button(top,R.drawable.ic_info,"Ayuda"){ open(InfoActivity::class.java) }
        top.addView(heart,lp(dp(46),match))
        overlay.addView(top,FrameLayout.LayoutParams(wrap,dp(46),Gravity.TOP or Gravity.END))
        overlay.addView(volume,FrameLayout.LayoutParams(dp(46),dp(46),Gravity.BOTTOM or Gravity.START))
        overlay.addView(icon(R.drawable.ph_full,"Pantalla completa") { current?.let { full(it,display) } },
            FrameLayout.LayoutParams(dp(46),dp(46),Gravity.BOTTOM or Gravity.END))
        val tap=View.OnClickListener {
            if (message.visibility==View.VISIBLE && current!=null) current?.let { play(it) }
            else if (overlay.visibility==View.VISIBLE) hideControls.run() else controls()
        }
        surface.setOnClickListener(tap)
        frame.setOnClickListener(tap)
        tv.addView(frame,lp(match,dp(204)))
        tv.addOnLayoutChangeListener { _,l,t,r,b,_,_,_,_ ->
            val height=minOf((r-l)*9/16, (b-t)*43/100)
            if (height>0 && frame.layoutParams.height!=height) frame.layoutParams=lp(match,height)
        }
        val band=line()
        listOf(category,favorites).forEachIndexed { i,v ->
            v.gravity=Gravity.CENTER
            v.setOnClickListener {
                if(i==0) resetTv() else {
                    favOnly=true; query=""; group=""
                    render(true); list.setSelection(0)
                }
            }
            band.addView(v,lp(0,match,1f))
        }
        tv.addView(band,lp(match,dp(44)))
        chipBar.isHorizontalScrollBarEnabled=false
        chipBar.addView(chips,FrameLayout.LayoutParams(wrap,match))
        tv.addView(chipBar,lp(match,dp(47)))
        val panel=FrameLayout(a)
        list.divider=null
        list.adapter=adapter
        list.setOnItemClickListener { _,_,pos,_ ->
            val ch=display.getOrNull(pos) ?: return@setOnItemClickListener
            if (current?.url==ch.url) full(ch,display) else play(ch)
        }
        list.setOnItemLongClickListener { _,_,pos,_ -> display.getOrNull(pos)?.let { favorite(it) }; true }
        panel.addView(list)
        empty.gravity=Gravity.CENTER
        empty.maxLines=3
        panel.addView(empty)
        list.emptyView=empty
        tv.addView(panel,lp(match,0,1f))
    }

    private fun adultSection()=Repo.config.secciones.firstOrNull { it.adulto }
    private fun source()=if (!adults) live else Repo.channels.filter { it.section==adultSection()?.id }
    private fun resetTv() {
        if (adults) { adults=false; clearPreview() }
        favOnly=false; group=""; query=""; render(true); list.setSelection(0)
    }
    private fun render(rebuild:Boolean) {
        val favs=Prefs.favorites()
        val base=source().filter { !favOnly || it.url in favs }
        if (rebuild) {
            val groups=base.map { it.group }.distinct().sortedWith(java.text.Collator.getInstance(java.util.Locale("es","CL")))
            if (group !in groups) group=""
            listOf(category,favorites).forEachIndexed { i,v ->
                val active=favOnly==(i==1)
                v.setTextColor(if(active) blue else Color.WHITE)
                v.background=GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    intArrayOf(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,if(active) blue else 0x33667788))
            }
            category.text=if(adults) "Adultos · Volver" else "Categoría"
            chips.removeAllViews()
            val values=listOf("")+groups
            values.forEach { key ->
                val title=if(key.isNotEmpty()) key else if(query.isNotBlank()) "×  $query" else "Todos"
                val chip=label(title,15).apply {
                    gravity=Gravity.CENTER
                    setPadding(dp(12),0,dp(12),0)
                    background=if(group==key) Look.pill(a,blue,9f) else null
                    setOnClickListener {
                        group=key; query=""
                        render(true); list.setSelection(0)
                    }
                }
                chips.addView(chip,lp(wrap,dp(33)).apply { leftMargin=dp(6) })
            }
            if(group.isEmpty()) chipBar.scrollTo(0,0)
        }
        display=base.filter { (group.isBlank() || it.group==group) &&
            (query.isBlank() || it.name.contains(query,true) || it.group.contains(query,true)) }
        empty.text=when {
            busy -> "Cargando canales…"
            query.isNotEmpty() -> "Sin coincidencias"
            favOnly -> "Mantén pulsado un canal para agregarlo a Favoritos."
            else -> "No hay canales disponibles."
        }
        adapter.notifyDataSetChanged()
        heart.setImageResource(if(current?.url?.let { it in favs } == true) R.drawable.ic_heart else R.drawable.ic_heart_border)
    }
    private inner class Row:LinearLayout(a) {
        val logo=ImageView(a)
        val title=label("",16)
        val program=label("",13,gray)
        val arrow=icon(R.drawable.ph_arrow,"Pantalla completa",gray) {}
        init {
            gravity=Gravity.CENTER_VERTICAL
            setPadding(dp(9),dp(3),dp(4),dp(3))
            addView(logo,lp(dp(48),dp(42)))
            val texts=line(true)
            texts.addView(title,lp(match,dp(25)))
            texts.addView(program,lp(match,dp(21)))
            addView(texts,lp(0,wrap,1f).apply { leftMargin=dp(10) })
            arrow.isFocusable=false
            addView(arrow,lp(dp(45),dp(46)))
            minimumHeight=dp(58)
        }
    }
    private inner class Channels:BaseAdapter() {
        override fun getCount()=display.size
        override fun getItem(position:Int)=display[position]
        override fun getItemId(position:Int)=position.toLong()
        override fun getView(position:Int,recycled:View?,parent:ViewGroup):View {
            val row=recycled as? Row ?: Row()
            val ch=getItem(position)
            row.title.text=ch.number.toString().padStart(3,'0')+"   "+ch.name
            row.title.setTextColor(if(current?.url==ch.url) blue else Color.WHITE)
            row.program.text=Epg.nowNext(ch).first?.title ?: "Programación no disponible"
            row.logo.load(ch.logo.ifBlank { null }) { size(150,120); placeholder(R.drawable.ic_tv); fallback(R.drawable.ic_tv); error(R.drawable.ic_tv) }
            row.arrow.setOnClickListener { full(ch,display) }
            return row
        }
    }

    private fun controls() {
        overlay.visibility=View.VISIBLE
        overlay.removeCallbacks(hideControls)
        overlay.postDelayed(hideControls,4500)
    }
    private fun mute() {
        muted=!muted
        player?.exo?.volume=if(muted) 0f else 1f
        volume.setImageResource(if(muted) R.drawable.ph_mute else R.drawable.ph_volume)
        volume.contentDescription=if(muted) "Activar sonido" else "Silenciar"
        controls()
    }
    private fun clearPreview() {
        player?.stop()
        player?.exo?.clearMediaItems()
        current=null
        (surface.tag as View).visibility=View.VISIBLE
        spinner.visibility=View.GONE
        message.text="Elige un canal"; message.visibility=View.VISIBLE
        controls()
    }
    private fun play(ch:Channel) {
        if (page!=1 || !started) return
        current=ch
        (surface.tag as View).visibility=View.GONE
        message.visibility=View.GONE
        val p=player ?: BoxiPlayer(a,this).also { player=it; surface.player=it.exo }
        p.exo.volume=if(muted) 0f else 1f
        p.play(ch)
        controls()
        heart.setImageResource(if(Prefs.isFav(ch.url)) R.drawable.ic_heart else R.drawable.ic_heart_border)
        adapter.notifyDataSetChanged()
    }
    override fun onLoading(loading:Boolean) { spinner.visibility=if(loading) View.VISIBLE else View.GONE }
    override fun onPlaying() {
        message.visibility=View.GONE
        current?.let {
            if (!adults) { Prefs.lastChannelUrl=it.url; Prefs.remember(it) }
        }
    }
    override fun onFailed(message:String) {
        spinner.visibility=View.GONE
        this.message.text=message
        this.message.visibility=View.VISIBLE
        controls()
    }
    fun favorite(ch:Channel) {
        val added=Prefs.toggleFav(ch.url)
        Dialogs.toast(a,if(added) "Agregado a Favoritos" else "Quitado de Favoritos")
        render(true)
    }
    fun open(c:Class<*>) { a.startActivity(Intent(a,c)) }
    fun full(ch:Channel,items:List<Channel>) {
        if (Repo.config.secciones.any { it.id==ch.section && it.adulto } && !adults) return
        Repo.queue=if(ch in items) items else listOf(ch)
        inFull=true
        player?.stop()
        a.startActivity(Intent(a,PlayerActivity::class.java).putExtra("url",ch.url))
    }
    fun safeChannels():List<Channel> {
        val visible=Repo.config.secciones.filterNot { it.adulto }.map { it.id }.toSet()
        return Repo.channels.filter { it.section in visible }
    }
    fun choose(items:List<Channel>,title:String,history:Boolean=false) {
        val names=items.map { it.name }.toMutableList()
        if(history && names.isNotEmpty()) names.add("Borrar historial")
        if(names.isEmpty()) { Dialogs.toast(a,"Sin títulos en $title"); return }
        Dialogs.choose(a,title,names) { i ->
            if (i==items.size) Prefs.clearHistory() else full(items[i],items)
        }
    }
    fun history() {
        val keys=Prefs.history()
        val byKey=if(keys.isEmpty()) emptyMap() else safeChannels().associateBy { Prefs.historyKey(it) }
        choose(keys.mapNotNull { byKey[it] },"Historial",true)
    }
    fun search() {
        Dialogs.input(a,"Buscar en Boxi TV","Canal, película o serie") { q ->
            if (q.isNotBlank()) choose(safeChannels().filter { it.name.contains(q,true) },"Resultados")
        }
    }
    private fun share(channel:String?=null) {
        val text=channel?.let { "Estoy viendo $it en Boxi TV · Smartboxconnect" } ?: "Boxi TV · Smartboxconnect"
        a.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).apply {
            type="text/plain"; putExtra(Intent.EXTRA_TEXT,"$text\nhttps://sbc.nexumid.cl/")
        },"Compartir"))
    }
    private fun notice(manual:Boolean) {
        val n=Repo.config.aviso
        if(n==null) { if(manual) Dialogs.toast(a,"Sin avisos"); return }
        if(!manual && Prefs.seenNotice==n.id) return
        AlertDialog.Builder(a).setTitle(n.titulo).setMessage(n.texto)
            .setPositiveButton("Entendido"){_,_-> Prefs.seenNotice=n.id }.show()
    }
    private fun tracks() {
        Dialogs.choose(a,"Audio y subtítulos",listOf("Idioma del audio","Subtítulos")) { i ->
            val codes=listOf("","es","en","pt","ja")+if(i==1) listOf("off") else emptyList()
            val names=listOf("Automático","Español","Inglés","Portugués","Japonés")+if(i==1) listOf("Desactivados") else emptyList()
            val pref=if(i==0) Prefs.audioLang else Prefs.textLang
            Dialogs.choose(a,"Preferencia según pistas disponibles",names,codes.indexOf(pref)) { n ->
                if(i==0) Prefs.audioLang=codes[n] else Prefs.textLang=codes[n]
                surface.player=null; player?.release(); player=null
            }
        }
    }
    private fun profile() {
        stage.removeAllViews()
        val sc=ScrollView(a)
        val body=line(true)
        sc.addView(body)
        stage.addView(sc)
        val header=FrameLayout(a).apply {
            background=GradientDrawable(GradientDrawable.Orientation.TR_BL,intArrayOf(0xff102d56.toInt(),navy,0xff103469.toInt()))
        }
        val account=line()
        account.addView(ImageView(a).apply {
            setImageResource(R.drawable.boxi_logo)
            setPadding(dp(9),dp(9),dp(9),dp(9))
            background=Look.pill(a,0xff112849.toInt(),40f)
        },lp(dp(62),dp(62)))
        val name=line(true)
        name.addView(label(Prefs.nickname,21),lp(match,dp(31)))
        name.addView(label("Boxi TV  ·  Smartboxconnect",12,gray),lp(match,dp(22)))
        account.addView(name,lp(0,wrap,1f).apply { leftMargin=dp(13) })
        header.addView(account,FrameLayout.LayoutParams(match,dp(90),Gravity.CENTER).apply { leftMargin=dp(18); topMargin=dp(8) })
        header.addView(icon(R.drawable.ph_bell,"Avisos"){ notice(true) },FrameLayout.LayoutParams(dp(48),dp(48),Gravity.END or Gravity.TOP))
        body.addView(header,lp(match,dp(162)))
        val shortcuts=line()
        fun shortcut(title:String,id:Int,tint:Int,click:()->Unit) {
            val v=line(true)
            v.background=Look.pill(a,0xff0b192d.toInt(),10f)
            v.addView(ImageView(a).apply { setImageResource(id); setColorFilter(tint) },lp(dp(28),dp(28)).apply { topMargin=dp(11) })
            v.addView(label(title,14).apply { gravity=Gravity.CENTER },lp(match,dp(33)))
            v.setOnClickListener { click() }
            shortcuts.addView(v,lp(0,dp(78),1f).apply { leftMargin=dp(3); rightMargin=dp(3) })
        }
        shortcut("Favoritos",R.drawable.ic_heart,0xffff6658.toInt()) {
            val fav=Prefs.favorites(); choose(safeChannels().filter { it.url in fav },"Favoritos")
        }
        shortcut("Historial",R.drawable.ph_clock,0xff60c3ff.toInt()){ history() }
        shortcut("Compartir",R.drawable.ph_share,0xff45e8cc.toInt()){ share() }
        body.addView(shortcuts,lp(match,wrap).apply { leftMargin=dp(12); rightMargin=dp(12) })
        body.addView(label("Más funciones",21),lp(match,dp(62)).apply { leftMargin=dp(18); topMargin=dp(9) })
        fun option(title:String,id:Int,action:()->Unit) {
            val row=line()
            row.addView(ImageView(a).apply { setImageResource(id); setColorFilter(gray) },lp(dp(23),dp(23)))
            row.addView(label(title,16),lp(0,match,1f).apply { leftMargin=dp(13) })
            row.addView(label("›",25,gray))
            row.setOnClickListener { action() }
            body.addView(row,lp(match,dp(56)).apply { leftMargin=dp(18); rightMargin=dp(21) })
        }
        option("Gestión del perfil",R.drawable.ph_person) {
            Dialogs.input(a,"Nombre en este dispositivo","Mi perfil",Prefs.nickname) {
                Prefs.nickname=it.take(30).ifBlank { "Mi perfil" }; profile()
            }
        }
        if(adultSection()!=null) option("Para adultos",R.drawable.ic_lock) {
            Dialogs.pin(a) {
                clearPreview(); adults=true; favOnly=false; group=""; query=""; change(1)
            }
        }
        option("Ayuda y comentarios",R.drawable.ic_info){ open(InfoActivity::class.java) }
        option("Audio y subtítulos",R.drawable.ph_captions){ tracks() }
        option("Configuración",R.drawable.ic_settings){ open(SettingsActivity::class.java) }
        option("Plugins",R.drawable.ic_plugin){ open(PluginsActivity::class.java) }
    }
}
