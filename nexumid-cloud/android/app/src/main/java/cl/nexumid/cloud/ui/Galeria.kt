package cl.nexumid.cloud.ui

import android.view.ViewGroup
import androidx.activity.compose.BackHandler
import androidx.annotation.OptIn
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.*
import androidx.compose.foundation.gestures.*
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.GridItemSpan
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChanged
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.vectorResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.lifecycle.compose.LifecycleResumeEffect
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.okhttp.OkHttpDataSource
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory
import androidx.media3.ui.PlayerView
import cl.nexumid.cloud.R
import cl.nexumid.cloud.red.Album
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.Ficha
import cl.nexumid.cloud.red.Filtro
import coil.compose.AsyncImage
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale

private val formatoMes = DateTimeFormatter.ofPattern("MMMM yyyy", Locale("es", "CL"))
private val formatoDia = DateTimeFormatter.ofPattern("EEEE d 'de' MMMM 'de' yyyy", Locale("es", "CL"))

fun titulo(dia: String): String {
    val d = runCatching { LocalDate.parse(dia) }.getOrNull() ?: return dia
    return when (d) {
        LocalDate.now() -> "Hoy"
        LocalDate.now().minusDays(1) -> "Ayer"
        else -> d.format(formatoDia).replaceFirstChar { it.uppercase() }
    }
}

private fun duracion(ms: Long): String {
    val s = ms / 1000
    return if (s >= 3600) "%d:%02d:%02d".format(s / 3600, s / 60 % 60, s % 60) else "%d:%02d".format(s / 60, s % 60)
}

@Composable
fun Galeria(m: Modelo) {
    val g by m.galeria.collectAsStateWithLifecycle()
    var enAlbumes by rememberSaveable { mutableStateOf(false) }
    var buscando by rememberSaveable { mutableStateOf(g.texto.isNotEmpty()) }
    var eliminar by remember { mutableStateOf(false) }
    val album = g.album
    val oscuro = LocalOscuro.current
    LaunchedEffect(Unit) { m.abrirGaleria() }
    fun salirDelAlbum() {
        enAlbumes = true
        m.abrirGaleria(Filtro.TODO, "", album = null)
    }
    BackHandler(album != null) { salirDelAlbum() }

    Column(Modifier.fillMaxSize().statusBarsPadding()) {
        Row(Modifier.fillMaxWidth().padding(start = 20.dp, end = 16.dp, top = 12.dp, bottom = 10.dp).heightIn(min = 50.dp), Arrangement.spacedBy(12.dp), Alignment.CenterVertically) {
            if (album != null) Redondo(Icons.AutoMirrored.Filled.ArrowBack, "Volver a los álbumes") { salirDelAlbum() }
            Text(album?.nombre ?: "Galería", Modifier.weight(1f), style = MaterialTheme.typography.headlineMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
            when {
                album != null -> if (album.propio) Redondo(Icons.Filled.Delete, "Eliminar álbum") { eliminar = true }
                !enAlbumes -> Redondo(if (buscando) Icons.Filled.Close else Icons.Filled.Search, if (buscando) "Cerrar búsqueda" else "Buscar") {
                    buscando = !buscando
                    if (!buscando && g.texto.isNotEmpty()) m.abrirGaleria(texto = "")
                }
            }
        }
        if (buscando && !enAlbumes && album == null) Buscador(g.texto, "Buscar por nombre", Modifier.padding(horizontal = 16.dp).padding(bottom = 10.dp)) { m.abrirGaleria(texto = it, espera = 400) }
        if (album == null) {
            Row(Modifier.horizontalScroll(rememberScrollState()).padding(horizontal = 16.dp).padding(bottom = 6.dp), Arrangement.spacedBy(8.dp)) {
                @Composable
                fun ficha(t: String, activo: Boolean, elegir: () -> Unit) = Text(
                    t, style = MaterialTheme.typography.titleMedium,
                    color = if (activo) MaterialTheme.colorScheme.background else MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.then(if (activo) Modifier.clip(CircleShape).background(MaterialTheme.colorScheme.onBackground) else Modifier.vidrio(oscuro, CircleShape))
                        .selectable(activo, role = Role.Tab, onClick = elegir).padding(horizontal = 16.dp, vertical = 11.dp),
                )
                listOf(Filtro.TODO to "Todo", Filtro.VIDEOS to "Videos", Filtro.FAVORITOS to "Favoritos").forEach { (f, t) ->
                    ficha(t, !enAlbumes && g.filtro == f) { enAlbumes = false; m.abrirGaleria(filtro = f) }
                }
                ficha("Álbumes", enAlbumes) { enAlbumes = true }
            }
        }
        if (enAlbumes && album == null) Albumes(m) { enAlbumes = false; buscando = false; m.abrirGaleria(Filtro.TODO, "", album = it) } else Mosaico(m, g)
    }
    if (eliminar && album != null) {
        AlertDialog(
            onDismissRequest = { eliminar = false }, title = { Text("¿Eliminar «${album.nombre}»?") },
            text = { Text("Se borra solo el álbum. Las fotos siguen en tu galería.") },
            confirmButton = { TextButton({ eliminar = false; enAlbumes = true; m.eliminarAlbum(album) }) { Text("Eliminar álbum", color = MaterialTheme.colorScheme.error) } },
            dismissButton = { TextButton({ eliminar = false }) { Text("Cancelar") } },
        )
    }
}

@Composable
fun Buscador(texto: String, ayuda: String, modifier: Modifier = Modifier, cambiar: (String) -> Unit) {
    TextField(
        texto, cambiar, modifier.fillMaxWidth().vidrio(LocalOscuro.current, CircleShape),
        placeholder = { Text(ayuda) }, leadingIcon = { Icon(Icons.Filled.Search, null) }, singleLine = true,
        colors = TextFieldDefaults.colors(
            focusedContainerColor = Color.Transparent, unfocusedContainerColor = Color.Transparent,
            focusedIndicatorColor = Color.Transparent, unfocusedIndicatorColor = Color.Transparent,
        ),
    )
}

@Composable
private fun Mosaico(m: Modelo, g: EstadoGaleria) {
    val rejilla = rememberLazyGridState()
    var columnas by rememberSaveable { mutableIntStateOf(3) }
    val porDia = remember(g.elementos) { g.elementos.groupBy { it.dia } }
    val diaDe = remember(g.elementos) { g.elementos.associate { it.id to it.dia } }
    val cercaDelFinal by remember {
        derivedStateOf {
            val i = rejilla.layoutInfo
            (i.visibleItemsInfo.lastOrNull()?.index ?: 0) >= i.totalItemsCount - 30
        }
    }
    LaunchedEffect(cercaDelFinal, g.siguiente, g.cargando) { if (cercaDelFinal) m.masGaleria() }

    if (g.elementos.isEmpty()) {
        Column(Modifier.fillMaxSize().padding(32.dp).padding(bottom = 90.dp), Arrangement.Center, Alignment.CenterHorizontally) {
            when {
                g.error != null -> {
                    Boxi(150.dp)
                    Text(g.error, textAlign = TextAlign.Center)
                    BotonMarca("Reintentar", Modifier.padding(top = 14.dp)) { m.reintentarGaleria() }
                }
                g.cargado && !g.cargando -> {
                    Boxi(190.dp)
                    Text("Aquí no hay nada todavía", style = MaterialTheme.typography.titleMedium)
                    Text(
                        if (g.album != null) "Abre una foto de tu galería y toca «Álbum» para agregarla." else "Sube fotos desde Respaldos.",
                        color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = TextAlign.Center,
                    )
                }
                else -> CircularProgressIndicator()
            }
        }
        return
    }
    Box(Modifier.fillMaxSize()) {
        LazyVerticalGrid(
            GridCells.Fixed(columnas), state = rejilla,
            modifier = Modifier.fillMaxSize().pointerInput(Unit) {
                // Pellizco con dos dedos: cambia el tamaño del mosaico sin estorbar al desplazamiento
                awaitEachGesture {
                    awaitFirstDown(requireUnconsumed = false, pass = PointerEventPass.Initial)
                    var zoom = 1f
                    do {
                        val ev = awaitPointerEvent(PointerEventPass.Initial)
                        if (ev.changes.count { it.pressed } > 1) {
                            zoom *= ev.calculateZoom()
                            if (zoom > 1.3f) { columnas = (columnas - 1).coerceAtLeast(2); zoom = 1f }
                            if (zoom < 0.77f) { columnas = (columnas + 1).coerceAtMost(6); zoom = 1f }
                            ev.changes.forEach { it.consume() }
                        }
                    } while (ev.changes.any { it.pressed })
                }
            },
            contentPadding = PaddingValues(bottom = 130.dp),
            horizontalArrangement = Arrangement.spacedBy(3.dp), verticalArrangement = Arrangement.spacedBy(3.dp),
        ) {
            porDia.forEach { (dia, lista) ->
                item(key = "dia-$dia", span = { GridItemSpan(maxLineSpan) }, contentType = "dia") {
                    Text(titulo(dia), Modifier.padding(start = 20.dp, top = 16.dp, bottom = 8.dp), style = MaterialTheme.typography.titleLarge)
                }
                // Los días con varias fotos abren con una grande
                val conPortada = lista.size >= 5 && columnas <= 4
                if (conPortada) {
                    item(key = "portada-$dia", span = { GridItemSpan(maxLineSpan) }, contentType = "portada") {
                        Row(Modifier.fillMaxWidth().aspectRatio(2f), Arrangement.spacedBy(3.dp)) {
                            Cuadro(m, lista[0], Modifier.weight(1f).fillMaxHeight(), grande = true) { m.visor.value = g.elementos to lista[0].id }
                            Column(Modifier.weight(1f), Arrangement.spacedBy(3.dp)) {
                                lista.subList(1, 5).chunked(2).forEach { par ->
                                    Row(Modifier.weight(1f), Arrangement.spacedBy(3.dp)) {
                                        par.forEach { e -> Cuadro(m, e, Modifier.weight(1f).fillMaxHeight()) { m.visor.value = g.elementos to e.id } }
                                    }
                                }
                            }
                        }
                    }
                }
                items(if (conPortada) lista.drop(5) else lista, key = { it.id }, contentType = { "foto" }) {
                    Cuadro(m, it, Modifier.animateItem().aspectRatio(1f)) { m.visor.value = g.elementos to it.id }
                }
            }
            item(span = { GridItemSpan(maxLineSpan) }, key = "final") {
                Box(Modifier.fillMaxWidth().padding(16.dp), Alignment.Center) {
                    if (g.error != null) TextButton({ m.reintentarGaleria() }) { Text("No se pudo cargar más. Reintentar") }
                    else if (g.cargando) CircularProgressIndicator()
                }
            }
        }
        // Al desplazarse, muestra en qué mes va
        val mes by remember(diaDe) {
            derivedStateOf {
                val k = rejilla.layoutInfo.visibleItemsInfo.firstOrNull()?.key as? String
                val d = k?.let { diaDe[it] ?: it.substringAfter('-') }
                runCatching { LocalDate.parse(d).format(formatoMes).replaceFirstChar { it.uppercase() } }.getOrNull()
            }
        }
        AnimatedVisibility(rejilla.isScrollInProgress && mes != null, Modifier.align(Alignment.TopEnd).padding(top = 12.dp, end = 10.dp), enter = fadeIn(), exit = fadeOut()) {
            Text(mes.orEmpty(), Modifier.clip(CircleShape).background(MaterialTheme.colorScheme.surface.copy(alpha = 0.9f)).padding(horizontal = 16.dp, vertical = 9.dp), style = MaterialTheme.typography.labelLarge)
        }
    }
}

@Composable
private fun Cuadro(m: Modelo, e: Elemento, modifier: Modifier, grande: Boolean = false, abrir: () -> Unit) {
    Box(modifier.background(MaterialTheme.colorScheme.surfaceVariant).clickable(onClick = abrir)) {
        AsyncImage(if (grande) m.api.vista(e.id) else m.api.miniatura(e.id), e.nombre, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
        if (e.esVideo) {
            Row(
                Modifier.align(Alignment.BottomEnd).padding(5.dp).background(Color(0xB3000000), RoundedCornerShape(8.dp)).padding(horizontal = 6.dp, vertical = 2.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Icon(Icons.Filled.PlayArrow, "Video", Modifier.size(18.dp), tint = Color.White)
                e.duracionMs?.let { Text(duracion(it), color = Color.White, style = MaterialTheme.typography.labelSmall) }
            }
        }
        if (e.favorito) Icon(Icons.Filled.Favorite, "Favorito", Modifier.align(Alignment.TopEnd).padding(6.dp).size(20.dp), tint = Color.White)
    }
}

@Composable
private fun Albumes(m: Modelo, abrir: (Album) -> Unit) {
    val lista by m.albumes.collectAsStateWithLifecycle()
    val error by m.errorAlbumes.collectAsStateWithLifecycle()
    var nuevo by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { m.cargarAlbumes() }
    LazyVerticalGrid(
        GridCells.Adaptive(150.dp), Modifier.fillMaxSize(), contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 10.dp, bottom = 130.dp),
        horizontalArrangement = Arrangement.spacedBy(12.dp), verticalArrangement = Arrangement.spacedBy(16.dp),
    ) {
        item(key = "nuevo") {
            Column(Modifier.clickable(role = Role.Button) { nuevo = true }) {
                Box(Modifier.fillMaxWidth().aspectRatio(1f).vidrio(LocalOscuro.current, RoundedCornerShape(28.dp)), Alignment.Center) {
                    Icon(Icons.Filled.Add, null, Modifier.size(40.dp), tint = MaterialTheme.colorScheme.primary)
                }
                Text("Nuevo álbum", Modifier.padding(start = 4.dp, top = 8.dp), style = MaterialTheme.typography.titleMedium)
            }
        }
        items(lista.orEmpty(), key = { it.id }) { a ->
            Column(Modifier.clickable { abrir(a) }) {
                Box(Modifier.fillMaxWidth().aspectRatio(1f).clip(RoundedCornerShape(28.dp)).background(LocalPaleta.current.foco), Alignment.Center) {
                    if (a.portada != null) AsyncImage(m.api.vista(a.portada), null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
                    else Icon(painterResource(R.drawable.ic_galeria), null, Modifier.size(40.dp), tint = Color.White)
                }
                Text(a.nombre, Modifier.padding(start = 4.dp, top = 8.dp), style = MaterialTheme.typography.titleMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                Text(
                    (if (a.cantidad == 1) "1 elemento" else "${a.cantidad} elementos") + if (a.propio) "" else ", compartido contigo",
                    Modifier.padding(start = 4.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
        }
        if (error != null) item(key = "error", span = { GridItemSpan(maxLineSpan) }) {
            Column {
                Text(error.orEmpty())
                BotonMarca("Reintentar", Modifier.padding(top = 12.dp)) { m.cargarAlbumes() }
            }
        }
    }
    if (nuevo) NuevoAlbum(m, null) { nuevo = false }
}

@Composable
private fun NuevoAlbum(m: Modelo, foto: Elemento?, cerrar: () -> Unit) = Formulario(
    "Nuevo álbum", if (foto == null) "" else "Se crea con esta foto adentro.", listOf(Campo("Nombre")), "Crear álbum",
    { if (it[0].isBlank()) "Escribe un nombre." else null }, { v, listo -> m.crearAlbum(v[0], foto, listo) }, cerrar = cerrar,
)

@Composable
private fun ElegirAlbum(m: Modelo, e: Elemento, actual: Album?, cerrar: () -> Unit) {
    val lista by m.albumes.collectAsStateWithLifecycle()
    var nuevo by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { m.cargarAlbumes() }
    if (nuevo) return NuevoAlbum(m, e, cerrar)
    AlertDialog(
        onDismissRequest = cerrar, title = { Text("Agregar a un álbum") },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState())) {
                @Composable
                fun fila(t: String, color: Color = Color.Unspecified, accion: () -> Unit) =
                    Text(t, Modifier.fillMaxWidth().clickable(role = Role.Button, onClick = accion).padding(vertical = 13.dp), color = color, style = MaterialTheme.typography.titleMedium)
                fila("Nuevo álbum", MaterialTheme.colorScheme.primary) { nuevo = true }
                lista.orEmpty().filter { it.propio && it.id != actual?.id }.forEach { a -> fila(a.nombre) { m.agregarAlAlbum(a, e); cerrar() } }
                if (actual?.propio == true) fila("Quitar de «${actual.nombre}»", MaterialTheme.colorScheme.error) { m.quitarDelAlbum(actual, e); cerrar() }
            }
        },
        confirmButton = { TextButton(cerrar) { Text("Cancelar") } },
    )
}

@Composable
fun Visor(m: Modelo, base: List<Elemento>, id: String, cerrar: () -> Unit) {
    val g by m.galeria.collectAsStateWithLifecycle()
    // Si se abrió desde la galería, la lista crece a medida que se cargan más fotos
    val desdeGaleria = g.elementos.isNotEmpty() && g.elementos.firstOrNull()?.id == base.firstOrNull()?.id
    val lista = if (desdeGaleria && g.elementos.size > base.size) g.elementos else base
    BackHandler(onBack = cerrar)
    val paginas = rememberPagerState(lista.indexOfFirst { it.id == id }.coerceAtLeast(0)) { lista.size }
    var ampliado by remember { mutableStateOf(false) }
    var controles by remember { mutableStateOf(true) }
    var ficha by remember { mutableStateOf<Ficha?>(null) }
    var dialogo by remember { mutableStateOf<String?>(null) }
    LaunchedEffect(paginas.currentPage) {
        ampliado = false
        if (lista === g.elementos && paginas.currentPage >= lista.size - 10) m.masGaleria()
    }
    val actual = lista.getOrNull(paginas.currentPage) ?: return
    LaunchedEffect(actual.id) {
        ficha = null
        if (actual.esVideo) controles = true
        delay(350) // al pasar rápido no se consulta cada foto
        ficha = m.ficha(actual)
    }

    Box(Modifier.fillMaxSize().background(Color.Black).pointerInput(Unit) { detectTapGestures { } }) {
        HorizontalPager(paginas, Modifier.fillMaxSize(), key = { lista[it].id }, userScrollEnabled = !ampliado) { p ->
            val e = lista[p]
            if (!e.esVideo) {
                Foto(m, e, p == paginas.currentPage, { controles = !controles }) { ampliado = it }
            } else if (p == paginas.settledPage) {
                Video(m, e)
            } else {
                AsyncImage(m.api.vista(e.id), e.nombre, Modifier.fillMaxSize(), contentScale = ContentScale.Fit)
            }
        }
        AnimatedVisibility(controles, enter = fadeIn(), exit = fadeOut()) {
            Row(
                Modifier.fillMaxWidth().background(Brush.verticalGradient(listOf(Color(0xCC000000), Color.Transparent))).statusBarsPadding().padding(start = 14.dp, end = 14.dp, top = 8.dp, bottom = 26.dp),
                Arrangement.spacedBy(14.dp), Alignment.CenterVertically,
            ) {
                Redondo(Icons.AutoMirrored.Filled.ArrowBack, "Volver", true, cerrar)
                Column(Modifier.weight(1f)) {
                    Text(titulo(actual.dia), color = Color.White, style = MaterialTheme.typography.titleMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    Text(listOfNotNull(actual.hora.ifEmpty { null }, ficha?.lugar).joinToString(", "), color = Color(0xFFE4ECF6), style = MaterialTheme.typography.bodyMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                }
                Redondo(ImageVector.vectorResource(R.drawable.ic_info), "Información", true) { dialogo = "info" }
            }
        }
        AnimatedVisibility(controles && !ampliado, Modifier.align(Alignment.BottomCenter), enter = fadeIn(), exit = fadeOut()) {
            Column(Modifier.fillMaxWidth().background(Brush.verticalGradient(listOf(Color.Transparent, Color(0xCC000000)))).navigationBarsPadding().padding(top = 20.dp, bottom = 12.dp)) {
                if (lista.size > 1) Tira(m, lista, paginas.currentPage) { paginas.scrollToPage(it) }
                Row(
                    Modifier.padding(horizontal = 14.dp).padding(top = 14.dp).fillMaxWidth().background(if (LocalOscuro.current) LocalPaleta.current.portada else SolidoOscuro, CircleShape).vidrio(true, CircleShape),
                ) {
                    @Composable
                    fun accion(icono: ImageVector, texto: String, detalle: String, color: Color = Color.White, hacer: () -> Unit) = Column(
                        Modifier.weight(1f).height(76.dp).clickable(role = Role.Button, onClick = hacer), Arrangement.Center, Alignment.CenterHorizontally,
                    ) {
                        Icon(icono, detalle, Modifier.size(25.dp), tint = color)
                        Text(texto, Modifier.padding(top = 4.dp), color = Color.White, style = MaterialTheme.typography.bodySmall, maxLines = 1, softWrap = false)
                    }
                    accion(if (actual.favorito) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder, "Favorita", if (actual.favorito) "Quitar de favoritos" else "Agregar a favoritos", if (actual.favorito) LocalPaleta.current.acento else Color.White) { m.favorito(actual) }
                    accion(ImageVector.vectorResource(R.drawable.ic_album), "Álbum", "Agregar a un álbum") { dialogo = "album" }
                    accion(ImageVector.vectorResource(R.drawable.ic_compartir), "Compartir", "Compartir original") { m.compartir(actual) }
                    accion(ImageVector.vectorResource(R.drawable.ic_descargar), "Descargar", "Descargar original") { m.descargar(actual) }
                }
            }
        }
    }
    when (dialogo) {
        "album" -> ElegirAlbum(m, actual, if (desdeGaleria) g.album else null) { dialogo = null }
        "info" -> AlertDialog(
            onDismissRequest = { dialogo = null }, title = { Text("Información") },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState()), Arrangement.spacedBy(10.dp)) {
                    val f = ficha
                    listOf(
                        "Nombre" to actual.nombre, "Fecha" to "${titulo(actual.dia)}, ${actual.hora}", "Tamaño" to f?.tamano?.let { tamano(it) },
                        "Medidas" to if (f?.ancho != null && f.alto != null) "${f.ancho} × ${f.alto}" else null, "Cámara" to f?.camara, "Lugar" to f?.lugar,
                    ).forEach { (k, v) ->
                        if (v != null) Column {
                            Text(k, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Text(v)
                        }
                    }
                    if (f == null) Text("El resto de los datos no está disponible ahora.", style = MaterialTheme.typography.bodySmall)
                }
            },
            confirmButton = { TextButton({ dialogo = null }) { Text("Cerrar") } },
        )
    }
}

private val SolidoOscuro = Brush.linearGradient(listOf(Color(0xE61A2030), Color(0xE610141F)))

/** Fotos vecinas, con la actual destacada al centro. */
@Composable
private fun Tira(m: Modelo, lista: List<Elemento>, actual: Int, ir: suspend (Int) -> Unit) {
    val alcance = rememberCoroutineScope()
    val marca = DegradadoMarca
    BoxWithConstraints(Modifier.fillMaxWidth()) {
        val fila = rememberLazyListState(actual)
        LaunchedEffect(actual) { fila.animateScrollToItem(actual) }
        LazyRow(state = fila, contentPadding = PaddingValues(horizontal = maxWidth / 2 - 33.dp), horizontalArrangement = Arrangement.spacedBy(4.dp), verticalAlignment = Alignment.CenterVertically, modifier = Modifier.height(82.dp)) {
            itemsIndexed(lista, key = { _, e -> e.id }) { i, e ->
                val esta = i == actual
                val forma = RoundedCornerShape(if (esta) 18.dp else 12.dp)
                AsyncImage(
                    m.api.miniatura(e.id), null, contentScale = ContentScale.Crop, alpha = if (esta) 1f else 0.72f,
                    modifier = Modifier.size(if (esta) 66.dp else 46.dp, if (esta) 80.dp else 60.dp).clip(forma)
                        .then(if (esta) Modifier.border(2.5.dp, marca, forma) else Modifier).clickable { alcance.launch { ir(i) } },
                )
            }
        }
    }
}

@Composable
fun Redondo(icono: ImageVector, texto: String, sobreFoto: Boolean = false, accion: () -> Unit) {
    val oscuro = sobreFoto || LocalOscuro.current
    Box(
        Modifier.size(50.dp).then(if (sobreFoto) Modifier.background(Color(0x99101624), CircleShape) else Modifier).vidrio(oscuro, CircleShape).clickable(role = Role.Button, onClick = accion),
        Alignment.Center,
    ) { Icon(icono, texto, tint = if (sobreFoto) Color.White else MaterialTheme.colorScheme.onBackground) }
}

@Composable
private fun Foto(m: Modelo, e: Elemento, visible: Boolean, alTocar: () -> Unit, alAmpliar: (Boolean) -> Unit) {
    var escala by remember { mutableFloatStateOf(1f) }
    var mover by remember { mutableStateOf(Offset.Zero) }
    LaunchedEffect(visible) { if (!visible) { escala = 1f; mover = Offset.Zero } }
    AsyncImage(
        m.api.vista(e.id), e.nombre, contentScale = ContentScale.Fit,
        modifier = Modifier.fillMaxSize()
            .pointerInput(Unit) {
                detectTapGestures(
                    onDoubleTap = {
                        escala = if (escala > 1f) 1f else 2.5f
                        mover = Offset.Zero
                        alAmpliar(escala > 1f)
                    },
                    onTap = { alTocar() },
                )
            }
            .pointerInput(Unit) {
                awaitEachGesture {
                    awaitFirstDown(requireUnconsumed = false)
                    do {
                        val ev = awaitPointerEvent()
                        val dedos = ev.changes.count { it.pressed }
                        // Con un dedo y sin ampliar, el gesto queda para pasar de foto
                        if (dedos > 1 || escala > 1f) {
                            escala = (escala * ev.calculateZoom()).coerceIn(1f, 6f)
                            val x = size.width * (escala - 1) / 2
                            val y = size.height * (escala - 1) / 2
                            val d = mover + ev.calculatePan()
                            mover = Offset(d.x.coerceIn(-x, x), d.y.coerceIn(-y, y))
                            alAmpliar(escala > 1f)
                            ev.changes.forEach { if (it.positionChanged()) it.consume() }
                        }
                    } while (ev.changes.any { it.pressed })
                }
            }
            .graphicsLayer { scaleX = escala; scaleY = escala; translationX = mover.x; translationY = mover.y },
    )
}

@OptIn(UnstableApi::class)
@Composable
private fun Video(m: Modelo, e: Elemento) {
    val c = LocalContext.current
    var error by remember { mutableStateOf<String?>(null) }
    val reproductor = remember(e.id) {
        ExoPlayer.Builder(c)
            .setMediaSourceFactory(DefaultMediaSourceFactory(OkHttpDataSource.Factory(m.api.http)))
            .build().apply {
                setMediaItem(MediaItem.fromUri(m.api.video(e.id)))
                prepare()
                playWhenReady = true
            }
    }
    DisposableEffect(reproductor) {
        val oyente = object : Player.Listener {
            override fun onPlayerError(x: PlaybackException) {
                error = "No se pudo reproducir (${x.errorCodeName}). Puedes descargar el original."
            }
        }
        reproductor.addListener(oyente)
        onDispose { reproductor.release() }
    }
    LifecycleResumeEffect(reproductor) { onPauseOrDispose { reproductor.pause() } }
    Box(Modifier.fillMaxSize(), Alignment.Center) {
        AndroidView(
            factory = {
                PlayerView(it).apply {
                    layoutParams = ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
                    setShowNextButton(false)
                    setShowPreviousButton(false)
                }
            },
            update = { it.player = reproductor }, modifier = Modifier.fillMaxSize().statusBarsPadding().navigationBarsPadding().padding(top = 70.dp, bottom = 196.dp),
        )
        error?.let { Text(it, color = Color.White, modifier = Modifier.background(Color(0xCC000000)).padding(20.dp)) }
    }
}
