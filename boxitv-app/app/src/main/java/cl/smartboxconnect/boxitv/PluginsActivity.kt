package cl.smartboxconnect.boxitv

import android.content.Intent
import android.widget.LinearLayout

/** Plugins que manda el panel: web, APK, listas, canales sueltos y guías EPG. */
class PluginsActivity : Screen() {

    override fun screenTitle() = "Plugins"

    override fun build() {
        val c = column()
        body.addView(scroll(c), LinearLayout.LayoutParams(MATCH, MATCH))
        val plugins = Repo.config.plugins.filter { !it.isVideoCatalog || it.seccion=="peliculas" }
        if (plugins.isEmpty()) {
            label(c, "Todavía no hay plugins. Se agregan desde el panel de Boxi TV (enlace o archivo) y aparecen aquí solos.", 17f)
            return
        }
        var first = true
        plugins.forEach { p ->
            val sub = if (p.tipo == "kino" && p.provider == "animeav1") ""
                else typeLabel(p.tipo) + if (p.descripcion.isNotBlank()) " · " + p.descripcion else ""
            val r = row(c, p.nombre, sub, icon(p.tipo)) { open(p) }
            if (first) { r.post { r.requestFocus() }; first = false }
        }
    }

    private fun typeLabel(t: String) = when (t) {
        "kino" -> "Catálogo Kino"
        "web" -> "Página web"
        "apk" -> "Aplicación"
        "m3u" -> "Lista M3U (integrada en TV en vivo)"
        "json" -> "Lista JSON (integrada en TV en vivo)"
        "canal" -> "Canal (integrado en TV en vivo)"
        "epg" -> "Guía de programación"
        else -> t
    }

    private fun icon(t: String) = when (t) {
        "web" -> R.drawable.ic_info
        "apk" -> R.drawable.ic_plugin
        "epg" -> R.drawable.ic_eq
        else -> R.drawable.ic_tv
    }

    private fun open(p: Plugin) {
        if (p.seccion == "eventos" && p.isCatalog) return CatalogActivity.open(this,p)
        if (p.isVideoCatalog) {
            val choices=Repo.config.secciones.filter { section -> Repo.config.plugins.any { it.provider==p.provider && it.seccion==section.id } }
            Dialogs.choose(this,p.nombre,choices.map { it.nombre }) { CatalogActivity.open(this,p.copy(seccion=choices[it].id)) }
            return
        }
        when (p.tipo) {
            "kino" -> CatalogActivity.open(this, p)
            "web" -> startActivity(Intent(this, WebActivity::class.java).putExtra("url", p.url))
            "apk" -> {
                val launch = if (p.paquete.isNotBlank()) packageManager.getLaunchIntentForPackage(p.paquete) else null
                if (launch != null) {
                    Dialogs.choose(this, p.nombre, listOf("Abrir", "Reinstalar / actualizar")) {
                        if (it == 0) startActivity(launch) else install(p)
                    }
                } else {
                    Dialogs.confirm(this, p.nombre, "¿Descargar e instalar esta aplicación?", "Instalar") { install(p) }
                }
            }
            "m3u", "json", "canal" -> {
                val n = Repo.channels.size
                Dialogs.toast(this, "Este plugin ya está integrado en TV en vivo ($n canales en total).")
            }
            "epg" -> Dialogs.toast(this, if (Epg.isEmpty()) "La guía se está cargando…" else "Guía de programación activa.")
            else -> if (p.url.isNotBlank()) openLink(p.url)
        }
    }

    private fun install(p: Plugin) {
        Updater.downloadAndInstall(this, p.url, p.nombre + ".apk", checkSelf = false)
    }
}
