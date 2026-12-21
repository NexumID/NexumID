package cl.smartboxconnect.boxitv

import android.graphics.Color
import android.view.Gravity
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView

/** Instrucciones de uso, nuestras redes, donaciones y soporte. Todo el texto se edita desde el panel. */
class InfoActivity : Screen() {

    private lateinit var content: LinearLayout
    private val tabs = listOf("Cómo se usa", "Nuestras redes", "Donaciones", "Soporte")

    override fun screenTitle() = "Ayuda · Redes · Donaciones"

    override fun build() {
        val phone = isPhone()
        val h = LinearLayout(this).apply { orientation = if (phone) LinearLayout.VERTICAL else LinearLayout.HORIZONTAL }
        val left = if (phone) LinearLayout(this) else column()
        content = column()
        if (phone) {
            h.addView(android.widget.HorizontalScrollView(this).apply { isHorizontalScrollBarEnabled = false; addView(left) }, LinearLayout.LayoutParams(MATCH, WRAP))
            h.addView(scroll(content).apply { background = Look.card(this@InfoActivity); setPadding(dp(12), dp(10), dp(12), dp(10)) },
                LinearLayout.LayoutParams(MATCH, 0, 1f).apply { topMargin = dp(8) })
        } else {
            h.addView(left, LinearLayout.LayoutParams(dp(250), MATCH))
            h.addView(scroll(content).apply { background = Look.card(this@InfoActivity); setPadding(dp(18), dp(14), dp(18), dp(14)) },
                LinearLayout.LayoutParams(0, MATCH, 1f).apply { leftMargin = dp(16) })
        }
        body.addView(h, LinearLayout.LayoutParams(MATCH, MATCH))

        val icons = listOf(R.drawable.ic_info, R.drawable.ic_tv, R.drawable.ic_heart, R.drawable.ic_settings)
        tabs.forEachIndexed { i, t ->
            val r = row(left, t, "", if (phone) 0 else icons[i]) { show(i) }
            if (phone) (r.layoutParams as LinearLayout.LayoutParams).apply { width = WRAP; rightMargin = dp(6) }
            r.setOnFocusChangeListener { _, f -> if (f) show(i) }
            if (i == 0 && !phone) r.post { r.requestFocus() }
        }
        show(0)
    }

    private fun show(i: Int) {
        content.removeAllViews()
        val cfg = Repo.config
        when (i) {
            0 -> {
                label(content, "Cómo se usa Boxi TV", 22f, Color.WHITE, true)
                val items = cfg.instrucciones.ifEmpty { defaultHelp() }
                items.forEach {
                    label(content, it.titulo, 17f, Look.accent, true)
                    label(content, it.texto, 16f, Color.WHITE)
                }
            }
            1 -> links("Síguenos", cfg.redes, "Aún no hay redes cargadas en el panel.")
            2 -> {
                label(content, "Apoya el proyecto", 22f, Color.WHITE, true)
                if (cfg.textoDonaciones.isNotBlank()) label(content, cfg.textoDonaciones, 16f, Color.WHITE)
                links(null, cfg.donaciones, "Aún no hay formas de donar cargadas en el panel.")
            }
            3 -> {
                label(content, "Soporte técnico", 22f, Color.WHITE, true)
                if (cfg.soporte.isNotBlank()) {
                    label(content, "Escríbenos y te ayudamos:", 16f, Color.WHITE)
                    links(null, listOf(LinkItem("WhatsApp de soporte", whatsapp(cfg.soporte), cfg.soporte)), "")
                }
                label(content, "Boxi TV ${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE}) · by Smartboxconnect", 14f)
                label(content, "Boxi TV es un reproductor: no incluye canales. Reproduce las listas que se cargan desde el panel o desde Ajustes.", 14f)
            }
        }
    }

    private fun whatsapp(n: String): String {
        if (n.startsWith("http")) return n
        val digits = n.filter { it.isDigit() }
        return "https://wa.me/$digits"
    }

    private fun links(title: String?, items: List<LinkItem>, empty: String) {
        if (title != null) label(content, title, 22f, Color.WHITE, true)
        if (items.isEmpty()) { if (empty.isNotEmpty()) label(content, empty, 16f); return }
        items.forEach { l ->
            val r = LinearLayout(this).apply {
                gravity = Gravity.CENTER_VERTICAL
                setPadding(dp(14), dp(12), dp(14), dp(12))
                background = Look.focusable(this@InfoActivity, 14f)
                isFocusable = true; isClickable = true
                setOnClickListener { openLink(l.url) }
            }
            if (l.url.isNotBlank()) {
                if (!isPhone()) qr(l.url, dp(120))?.let { bmp ->
                    r.addView(ImageView(this).apply { setImageBitmap(bmp) }, LinearLayout.LayoutParams(dp(120), dp(120)).apply { rightMargin = dp(16) })
                }
            }
            val t = column()
            t.addView(TextView(this).apply { text = l.nombre; textSize = 20f; setTextColor(Color.WHITE); setTypeface(null, android.graphics.Typeface.BOLD) })
            if (l.detalle.isNotBlank()) t.addView(TextView(this).apply { text = l.detalle; textSize = 15f; setTextColor(Color.WHITE); setLineSpacing(0f, 1.2f) })
            if (l.url.isNotBlank()) t.addView(TextView(this).apply { text = if (isPhone()) "Toca para abrir" else "Escanea el código o presiona OK para abrir"; textSize = 13f; setTextColor(Look.accent) })
            r.addView(t, LinearLayout.LayoutParams(0, WRAP, 1f))
            content.addView(r, LinearLayout.LayoutParams(MATCH, WRAP).apply { bottomMargin = dp(10) })
        }
    }

    private fun defaultHelp() = listOf(
        InfoItem("Ver un canal", "Recorre la lista con ▲ ▼ y presiona OK: el canal se ve en la ventana de la derecha. Presiona OK otra vez para verlo en pantalla completa."),
        InfoItem("Cambiar de canal en pantalla completa", "Usa ▲ ▼ o CH+ / CH-. Presiona OK para ver qué se está transmitiendo. También puedes escribir el número del canal con el control."),
        InfoItem("Favoritos", "Mantén presionado OK (o el botón MENÚ) sobre un canal para agregarlo o quitarlo de favoritos. Los encuentras en la lista de categorías."),
        InfoItem("Secciones", "Arriba están TV en vivo, Anime, Películas, Series y Deportes. La sección +18 pide PIN (de fábrica 0000; se cambia en Ajustes)."),
        InfoItem("Colores y fondo", "En Ajustes puedes cambiar la paleta de colores y el fondo de pantalla."),
        InfoItem("Si un canal se corta", "En Ajustes → Formato de TV en vivo prueba HLS o TS. Boxi TV además reconecta sola cuando se cae la señal."),
    )
}
