package cl.smartboxconnect.boxitv

import android.content.Intent
import android.net.Uri
import android.widget.LinearLayout
import androidx.activity.result.contract.ActivityResultContracts
import coil.imageLoader

class SettingsActivity : Screen() {

    private val pickImage = registerForActivityResult(ActivityResultContracts.OpenDocument()) { uri: Uri? ->
        if (uri != null) {
            try { contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION) } catch (_: Exception) { }
            Prefs.bgMode = "dispositivo"; Prefs.bgValue = uri.toString()
            changedLook()
        }
    }

    override fun screenTitle() = "Ajustes"

    override fun build() {
        body.removeAllViews()
        val c = column()
        body.addView(scroll(c), LinearLayout.LayoutParams(MATCH, MATCH))
        val p = Look.current()

        label(c, "APARIENCIA", 13f, Look.accent, true)
        row(c, "Modo de uso", if (Look.isTv(this)) "TV o TV Box (control remoto)" else "Celular o tablet (táctil)", if (Look.isTv(this)) R.drawable.ic_tv else R.drawable.ic_phone) {
            Dialogs.choose(this, "¿Dónde usas Boxi TV?", listOf("TV o TV Box", "Celular o tablet"), if (Look.isTv(this)) 0 else 1) { w ->
                Prefs.mode = if (w == 0) "tv" else "celular"
                Prefs.needsRecreate = true
                restyle()
            }
        }
        row(c, "Paleta de colores", if (Prefs.paletteId.isEmpty()) "La del panel (${p.nombre})" else p.nombre, R.drawable.ic_settings) { choosePalette() }
        row(c, "Fondo de pantalla", bgLabel(), R.drawable.ic_tv) { chooseBackground() }

        label(c, "CANALES", 13f, Look.accent, true)
        val n = Prefs.localLists().size
        row(c, "Mis listas M3U", if (n == 0) "Agrega listas solo para este equipo" else "$n lista(s) en este equipo", R.drawable.ic_plugin) { manageLists() }
        row(c, "Formato de TV en vivo", formatLabel(), R.drawable.ic_eq) { chooseFormat() }
        row(c, "PIN de contenido +18", "Cambia el PIN (de fábrica es 0000)", R.drawable.ic_lock) { changePin() }
        row(c, "Recargar canales", "Vuelve a descargar todas las listas", R.drawable.ic_search) {
            Prefs.needsReload = true; finish()
        }

        label(c, "SISTEMA", 13f, Look.accent, true)
        row(c, "Buscar actualización", "Versión instalada: ${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})", R.drawable.ic_info) {
            Updater.check(this, manual = true)
        }
        row(c, "Borrar caché", "Libera espacio y vuelve a cargar todo", R.drawable.ic_settings) {
            Repo.clearListCache(this)
            imageLoader.diskCache?.clear(); imageLoader.memoryCache?.clear()
            Prefs.needsReload = true
            Dialogs.toast(this, "Caché borrada")
        }
        row(c, "Servidor del panel", Repo.configUrl(), R.drawable.ic_plugin) { changeServer() }
    }

    private fun changedLook() {
        Prefs.needsRestyle = true
        restyle()
    }

    private fun bgLabel() = when (Prefs.bgMode) {
        "degradado" -> "Degradado de la paleta"
        "galeria" -> "Elegido de la galería del panel"
        "url" -> "Imagen desde enlace"
        "dispositivo" -> "Imagen del equipo"
        else -> "El del panel (distinto en TV y celular)"
    }

    private fun formatLabel() = when (Prefs.liveFormat) {
        "hls" -> "HLS (.m3u8) · recomendado si se corta"
        "ts" -> "TS (.ts)"
        else -> "Automático"
    }

    private fun choosePalette() {
        val all = Look.allWithCustom()
        val names = listOf("Usar la del panel") + all.map { it.nombre }
        val checked = if (Prefs.paletteId.isEmpty()) 0 else all.indexOfFirst { it.id == Prefs.paletteId } + 1
        Dialogs.choose(this, "Paleta de colores", names, checked.coerceAtLeast(0)) { w ->
            Prefs.paletteId = if (w == 0) "" else all[w - 1].id
            changedLook()
        }
    }

    private fun chooseBackground() {
        val opts = listOf("Fondo del panel", "Degradado de la paleta", "Galería de fondos del panel", "Imagen desde un enlace", "Imagen guardada en el equipo")
        Dialogs.choose(this, "Fondo de pantalla", opts) { w ->
            when (w) {
                0 -> { Prefs.bgMode = "panel"; changedLook() }
                1 -> { Prefs.bgMode = "degradado"; changedLook() }
                2 -> {
                    val f = Repo.config.fondos
                    if (f.isEmpty()) Dialogs.toast(this, "El panel aún no tiene fondos en la galería.")
                    else Dialogs.choose(this, "Galería de fondos", f.map { it.nombre }) { i ->
                        Prefs.bgMode = "galeria"; Prefs.bgValue = f[i].url; changedLook()
                    }
                }
                3 -> Dialogs.input(this, "Enlace de la imagen", "https://…/fondo.jpg", if (Prefs.bgMode == "url") Prefs.bgValue else "") {
                    if (it.startsWith("http")) { Prefs.bgMode = "url"; Prefs.bgValue = it; changedLook() }
                }
                4 -> try { pickImage.launch(arrayOf("image/*")) } catch (_: Exception) {
                    Dialogs.toast(this, "Este equipo no tiene selector de archivos. Usa un enlace.")
                }
            }
        }
    }

    private fun manageLists() {
        val lists = Prefs.localLists()
        val items = listOf("+ Agregar lista M3U") + lists.map { "✕  ${it.nombre}" }
        Dialogs.choose(this, "Mis listas (toca una para eliminarla)", items) { w ->
            if (w == 0) {
                Dialogs.input(this, "Nombre de la lista", "Ej: Lista de casa") { name ->
                    Dialogs.input(this, "Enlace de la lista (.m3u / .m3u8)", "http://…") { url ->
                        if (!url.contains("://")) { Dialogs.toast(this, "Enlace no válido"); return@input }
                        Prefs.saveLocalLists(lists + ListSource(name.ifEmpty { "Mi lista" }, url, "auto", true))
                        Prefs.needsReload = true
                        Dialogs.toast(this, "Lista agregada. Se cargará al volver.")
                        build()
                    }
                }
            } else {
                val l = lists[w - 1]
                Dialogs.confirm(this, "Eliminar lista", "¿Eliminar \"${l.nombre}\" de este equipo?", "Eliminar") {
                    Prefs.saveLocalLists(lists.filterIndexed { i, _ -> i != w - 1 })
                    Prefs.needsReload = true
                    build()
                }
            }
        }
    }

    private fun chooseFormat() {
        val ids = listOf("auto", "hls", "ts")
        Dialogs.choose(this, "Formato de TV en vivo", listOf("Automático", "HLS (.m3u8)", "TS (.ts)"), ids.indexOf(Prefs.liveFormat).coerceAtLeast(0)) {
            Prefs.liveFormat = ids[it]; build()
        }
    }

    private fun changePin() {
        Dialogs.input(this, "PIN actual", "PIN", numeric = true, password = true) { old ->
            if (old != Prefs.pin) { Dialogs.toast(this, "PIN incorrecto"); return@input }
            Dialogs.input(this, "Nuevo PIN (4 dígitos o más)", "PIN", numeric = true, password = true) { nw ->
                if (nw.length < 4) Dialogs.toast(this, "Debe tener al menos 4 dígitos")
                else { Prefs.pin = nw; Dialogs.toast(this, "PIN cambiado") }
            }
        }
    }

    private fun changeServer() {
        Dialogs.input(this, "Servidor del panel (vacío = el de fábrica)", "https://…/config.json", Prefs.configUrlOverride) {
            Prefs.configUrlOverride = it
            Prefs.needsReload = true
            build()
        }
    }
}
