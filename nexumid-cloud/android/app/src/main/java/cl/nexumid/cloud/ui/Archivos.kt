package cl.nexumid.cloud.ui

import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.Intent
import android.net.Uri
import android.text.format.DateUtils
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.MoreVert
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.work.WorkInfo
import cl.nexumid.cloud.R
import cl.nexumid.cloud.red.Archivo
import cl.nexumid.cloud.respaldo.Transferencia
import coil.compose.AsyncImage

@Composable
fun ArchivosPantalla(m: Modelo) {
    val cuenta by m.cuentaNube.collectAsStateWithLifecycle()
    val contexto = LocalContext.current
    val pagina by m.abrirPagina.collectAsStateWithLifecycle()
    LaunchedEffect(pagina) {
        val p = pagina ?: return@LaunchedEffect
        m.abrirPagina.value = null
        try {
            contexto.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(p)))
        } catch (_: ActivityNotFoundException) {
            m.avisar("No hay un navegador instalado para autorizar la conexión.")
        }
    }
    val abrir by m.abrirArchivo.collectAsStateWithLifecycle()
    LaunchedEffect(abrir) {
        val (f, mime) = abrir ?: return@LaunchedEffect
        m.abrirArchivo.value = null
        val uri = FileProvider.getUriForFile(contexto, contexto.packageName + ".archivos", f)
        try {
            contexto.startActivity(Intent(Intent.ACTION_VIEW).setDataAndType(uri, mime).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION))
        } catch (_: ActivityNotFoundException) {
            m.avisar("No tienes una app que abra este tipo de archivo. Puedes descargarlo.")
        }
    }
    if (cuenta == null) Conectar(m) else Explorador(m)
}

@Composable
private fun Conectar(m: Modelo) {
    val e by m.archivos.collectAsStateWithLifecycle()
    var servidor by rememberSaveable { mutableStateOf(m.servidorNubeSugerido()) }
    Pagina("Archivos") {
        Tarjeta {
            Boxi(200.dp, Modifier.align(Alignment.CenterHorizontally))
            if (e.conectando) {
                Text("Autoriza en el navegador", style = MaterialTheme.typography.titleLarge)
                Text("Entra con tu cuenta de Nextcloud, toca «Conceder acceso» y vuelve aquí.", Modifier.padding(vertical = 8.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                LinearProgressIndicator(Modifier.fillMaxWidth())
                TextButton({ m.cancelarConexion() }) { Text("Cancelar") }
            } else {
                Text("Conecta tus archivos", style = MaterialTheme.typography.titleLarge)
                Text("Documentos, APK, ZIP y proyectos en tu propio servidor. Cada persona usa su cuenta de Nextcloud.", Modifier.padding(vertical = 8.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                OutlinedTextField(servidor, { servidor = it }, Modifier.fillMaxWidth(), label = { Text("Dirección de Nextcloud") }, singleLine = true, shape = RoundedCornerShape(18.dp))
                e.error?.let { Text(it, Modifier.padding(top = 8.dp), color = MaterialTheme.colorScheme.error) }
                BotonMarca("Conectar", Modifier.fillMaxWidth().padding(top = 14.dp), servidor.isNotBlank()) { m.conectarNube(servidor) }
            }
        }
    }
}

private sealed interface Dialogo {
    data object Carpeta : Dialogo
    class Renombrar(val a: Archivo) : Dialogo
    class Eliminar(val a: Archivo) : Dialogo
    class Compartir(val a: Archivo) : Dialogo
}

private fun revisarNombre(n: String) = when {
    n.isBlank() -> "Escribe un nombre."
    n.contains('/') || n.contains('\\') -> "El nombre no puede llevar barras."
    n.trim() == "." || n.trim() == ".." -> "Ese nombre no es válido."
    else -> null
}

@Composable
private fun Explorador(m: Modelo) {
    val e by m.archivos.collectAsStateWithLifecycle()
    val trabajos by m.transferencias.collectAsStateWithLifecycle()
    var dialogo by remember { mutableStateOf<Dialogo?>(null) }
    var agregar by remember { mutableStateOf(false) }
    val elegir = rememberLauncherForActivityResult(ActivityResultContracts.OpenMultipleDocuments()) { if (it.isNotEmpty()) m.subir(it) }
    LaunchedEffect(Unit) { m.listar() }
    BackHandler(e.ruta.isNotEmpty()) { m.listar(e.ruta.substringBeforeLast('/', "")) }

    Box(Modifier.fillMaxSize().statusBarsPadding()) {
        LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 190.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            item(key = "titulo") {
                Text(if (e.ruta.isEmpty()) "Archivos" else e.ruta.substringAfterLast('/'), Modifier.padding(start = 4.dp), style = MaterialTheme.typography.headlineMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                if (e.ruta.isNotEmpty()) Camino(e.ruta) { m.listar(it) }
            }
            val vivos = trabajos.filter { !it.estado.isFinished || it.error != null }
            if (vivos.isNotEmpty()) item(key = "transferencias") { Transferencias(m, vivos) }
            when {
                e.error != null -> item(key = "error") {
                    Tarjeta {
                        Text(e.error.orEmpty())
                        BotonMarca("Reintentar", Modifier.padding(top = 12.dp)) { m.listar() }
                    }
                }
                e.lista == null -> item(key = "carga") { Box(Modifier.fillMaxWidth().padding(50.dp), Alignment.Center) { CircularProgressIndicator() } }
                e.lista!!.isEmpty() -> item(key = "vacio") {
                    Column(Modifier.fillMaxWidth().padding(top = 30.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                        Boxi(190.dp)
                        Text("Esta carpeta está vacía", style = MaterialTheme.typography.titleMedium)
                        Text("Toca + para subir algo.", color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = TextAlign.Center)
                    }
                }
                else -> items(e.lista!!, key = { it.ruta }) { a ->
                    Fila(m, a, Modifier.animateItem()) { dialogo = it }
                }
            }
        }
        Column(Modifier.align(Alignment.BottomEnd).navigationBarsPadding().padding(end = 16.dp, bottom = 100.dp, start = 16.dp), horizontalAlignment = Alignment.End) {
            val t = e.tomado
            if (t != null) {
                Tarjeta(modifier = Modifier.background(MaterialTheme.colorScheme.background.copy(alpha = 0.85f), RoundedCornerShape(24.dp)), radio = 24.dp, relleno = 14.dp) {
                    Text((if (e.copiar) "Copiar " else "Mover ") + t.nombre, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    Row {
                        TextButton({ m.pegar() }) { Text("Poner aquí") }
                        TextButton({ m.tomar(null) }) { Text("Cancelar") }
                    }
                }
            } else {
                Box {
                    Box(Modifier.size(62.dp).clip(CircleShape).background(DegradadoMarcaOscuro).clickable(role = Role.Button) { agregar = true }, Alignment.Center) {
                        Icon(Icons.Filled.Add, "Agregar", tint = Color.White)
                    }
                    DropdownMenu(agregar, { agregar = false }) {
                        DropdownMenuItem({ Text("Subir archivos") }, { agregar = false; elegir.launch(arrayOf("*/*")) })
                        DropdownMenuItem({ Text("Nueva carpeta") }, { agregar = false; dialogo = Dialogo.Carpeta })
                    }
                }
            }
        }
    }

    when (val d = dialogo) {
        null -> Unit
        Dialogo.Carpeta -> Formulario("Nueva carpeta", "", listOf(Campo("Nombre")), "Crear", { revisarNombre(it[0]) }, { v, listo -> m.crearCarpeta(v[0]); listo(null) }) { dialogo = null }
        is Dialogo.Renombrar -> Formulario("Renombrar", "", listOf(Campo("Nombre")), "Guardar", { revisarNombre(it[0]) }, { v, listo -> if (v[0].trim() != d.a.nombre) m.renombrar(d.a, v[0]); listo(null) }, d.a.nombre) { dialogo = null }
        is Dialogo.Eliminar -> AlertDialog(
            onDismissRequest = { dialogo = null },
            title = { Text("¿Eliminar «${d.a.nombre}»?") },
            text = { Text((if (d.a.carpeta) "Se elimina la carpeta con todo su contenido. " else "") + "Quedará en la papelera de Nextcloud por un tiempo.") },
            confirmButton = { TextButton({ m.eliminar(d.a); dialogo = null }) { Text("Eliminar", color = MaterialTheme.colorScheme.error) } },
            dismissButton = { TextButton({ dialogo = null }) { Text("Cancelar") } },
        )
        is Dialogo.Compartir -> Compartir(m, d.a) { dialogo = null }
    }
}

@Composable
private fun Camino(ruta: String, ir: (String) -> Unit) {
    val partes = ruta.split('/')
    Row(Modifier.horizontalScroll(rememberScrollState()), verticalAlignment = Alignment.CenterVertically) {
        TextButton({ ir("") }) { Text("Archivos") }
        partes.dropLast(1).forEachIndexed { i, p ->
            Text("›", color = MaterialTheme.colorScheme.onSurfaceVariant)
            TextButton({ ir(partes.take(i + 1).joinToString("/")) }) { Text(p) }
        }
    }
}

@Composable
private fun Fila(m: Modelo, a: Archivo, modifier: Modifier, pedir: (Dialogo) -> Unit) {
    var menu by remember { mutableStateOf(false) }
    Row(
        modifier.fillMaxWidth().vidrio(LocalOscuro.current, RoundedCornerShape(20.dp))
            .clickable { if (a.carpeta) m.listar(a.ruta) else m.ver(a) }.padding(start = 12.dp, top = 8.dp, bottom = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Box(Modifier.size(46.dp).clip(RoundedCornerShape(14.dp)).background(if (a.carpeta) DegradadoMarcaOscuro else androidx.compose.ui.graphics.SolidColor(MaterialTheme.colorScheme.surfaceVariant)), Alignment.Center) {
            if (a.carpeta) {
                Icon(painterResource(R.drawable.ic_carpeta), "Carpeta", tint = Color.White)
            } else {
                Text(a.nombre.substringAfterLast('.', "").take(4).uppercase(), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                if (a.conVista && a.id != null) AsyncImage(m.vistaArchivo(a.id), null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
            }
        }
        Column(Modifier.weight(1f).padding(start = 14.dp)) {
            Text(a.nombre, maxLines = 1, overflow = TextOverflow.Ellipsis)
            val fecha = if (a.modificado > 0) DateUtils.getRelativeTimeSpanString(a.modificado).toString() else ""
            Text(listOf(tamano(a.tamano), fecha).filter { it.isNotEmpty() }.joinToString(" · "), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Box {
            IconButton({ menu = true }) { Icon(Icons.Filled.MoreVert, "Opciones de ${a.nombre}") }
            DropdownMenu(menu, { menu = false }) {
                @Composable
                fun opcion(t: String, f: () -> Unit) = DropdownMenuItem({ Text(t) }, { menu = false; f() })
                if (!a.carpeta) {
                    opcion("Abrir") { m.ver(a) }
                    opcion("Descargar") { m.bajar(a) }
                }
                opcion("Compartir enlace") { pedir(Dialogo.Compartir(a)) }
                opcion("Renombrar") { pedir(Dialogo.Renombrar(a)) }
                opcion("Mover") { m.tomar(a) }
                opcion("Copiar") { m.tomar(a, true) }
                opcion("Eliminar") { pedir(Dialogo.Eliminar(a)) }
            }
        }
    }
}

@Composable
private fun Transferencias(m: Modelo, lista: List<Transferencia>) {
    Tarjeta("Transferencias", radio = 24.dp, relleno = 16.dp) {
        lista.take(6).forEach { t ->
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f).padding(vertical = 4.dp)) {
                    Text((if (t.subida) "Subiendo " else "Descargando ") + t.nombre, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    when {
                        t.error != null -> Text(t.error, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error)
                        t.estado == WorkInfo.State.RUNNING && t.total > 0 -> {
                            LinearProgressIndicator(progress = { (t.hecho.toFloat() / t.total).coerceIn(0f, 1f) }, modifier = Modifier.fillMaxWidth().padding(vertical = 5.dp))
                            Text("${tamano(t.hecho)} de ${tamano(t.total)}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        else -> Text("En espera", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
                if (!t.estado.isFinished) IconButton({ m.cancelarTransferencia(t) }) { Icon(Icons.Filled.Close, "Cancelar ${t.nombre}") }
            }
        }
        if (lista.size > 6) Text("y ${lista.size - 6} más", color = MaterialTheme.colorScheme.onSurfaceVariant)
        if (lista.any { it.error != null }) TextButton({ m.limpiarTransferencias() }) { Text("Quitar avisos") }
    }
}

@Composable
private fun Compartir(m: Modelo, a: Archivo, cerrar: () -> Unit) {
    var enlace by remember { mutableStateOf<String?>(null) }
    val contexto = LocalContext.current
    val listo = enlace
    if (listo == null) {
        Formulario(
            "Compartir «${a.nombre}»", "Crea un enlace de solo lectura, con clave, que vence en 7 días. Por ahora solo abre en tu Wi-Fi.",
            listOf(Campo("Clave del enlace", true)), "Crear enlace", { if (it[0].length < 10) "Usa al menos 10 caracteres." else null },
            { v, fin -> m.compartir(a, v[0], 7) { u, error -> if (u != null) enlace = u else fin(error) } }, cerrar = cerrar,
        )
    } else {
        AlertDialog(
            onDismissRequest = cerrar, title = { Text("Enlace creado") }, text = { Text("$listo\n\nEnvía la clave por separado.") },
            confirmButton = {
                TextButton({
                    contexto.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, listo), null))
                    cerrar()
                }) { Text("Compartir") }
            },
            dismissButton = {
                TextButton({
                    contexto.getSystemService(android.content.ClipboardManager::class.java).setPrimaryClip(ClipData.newPlainText("enlace", listo))
                    cerrar()
                }) { Text("Copiar") }
            },
        )
    }
}
