package cl.nexumid.cloud.ui

import android.view.ViewGroup
import androidx.activity.compose.BackHandler
import androidx.annotation.OptIn
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.calculatePan
import androidx.compose.foundation.gestures.calculateZoom
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.TextField
import androidx.compose.material3.TextFieldDefaults
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.res.vectorResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.GridItemSpan
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChanged
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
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
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.Filtro
import coil.compose.AsyncImage
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale

/** Azul con contraste suficiente para texto blanco */
val DegradadoMarcaOscuro = Brush.linearGradient(listOf(Color(0xFF0A74D6), Color(0xFF0A55E0)))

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
    val rejilla = rememberLazyGridState()
    var columnas by rememberSaveable { mutableIntStateOf(3) }
    val porDia = remember(g.elementos) { g.elementos.groupBy { it.dia } }
    LaunchedEffect(Unit) { m.abrirGaleria() }
    val cercaDelFinal by remember {
        derivedStateOf {
            val i = rejilla.layoutInfo
            (i.visibleItemsInfo.lastOrNull()?.index ?: 0) >= i.totalItemsCount - 30
        }
    }
    LaunchedEffect(cercaDelFinal, g.siguiente, g.cargando) { if (cercaDelFinal) m.masGaleria() }

    Column(Modifier.fillMaxSize().statusBarsPadding()) {
        Text("Galería", Modifier.padding(start = 20.dp, top = 12.dp), style = MaterialTheme.typography.headlineMedium)
        val oscuro = LocalOscuro.current
        TextField(
            g.texto, { m.abrirGaleria(texto = it, espera = 400) },
            Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 10.dp).vidrio(oscuro, CircleShape),
            placeholder = { Text("Buscar por nombre") }, leadingIcon = { Icon(Icons.Filled.Search, null) },
            singleLine = true,
            colors = TextFieldDefaults.colors(
                focusedContainerColor = Color.Transparent, unfocusedContainerColor = Color.Transparent,
                focusedIndicatorColor = Color.Transparent, unfocusedIndicatorColor = Color.Transparent,
            ),
        )
        Row(Modifier.padding(horizontal = 16.dp).padding(bottom = 8.dp), Arrangement.spacedBy(8.dp)) {
            listOf(Filtro.TODO to "Todo", Filtro.VIDEOS to "Videos", Filtro.FAVORITOS to "Favoritos").forEach { (f, t) ->
                val activo = g.filtro == f
                Text(
                    t, style = MaterialTheme.typography.labelLarge, color = if (activo) Color.White else MaterialTheme.colorScheme.onBackground,
                    modifier = Modifier.then(if (activo) Modifier.clip(CircleShape).background(DegradadoMarcaOscuro) else Modifier.vidrio(oscuro, CircleShape))
                        .selectable(activo, role = Role.Tab) { m.abrirGaleria(filtro = f) }.padding(horizontal = 18.dp, vertical = 12.dp),
                )
            }
        }
        if (g.elementos.isEmpty()) {
            Column(Modifier.fillMaxSize().padding(32.dp).padding(bottom = 90.dp), Arrangement.Center, Alignment.CenterHorizontally) {
                when {
                    g.error != null -> {
                        Boxi(150.dp)
                        Text(g.error.orEmpty(), textAlign = TextAlign.Center)
                        Button({ m.reintentarGaleria() }, Modifier.padding(top = 14.dp)) { Text("Reintentar") }
                    }
                    g.cargado && !g.cargando -> {
                        Boxi(190.dp)
                        Text("Aquí no hay nada todavía", style = MaterialTheme.typography.titleMedium)
                        Text("Sube fotos desde Respaldos.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                    else -> CircularProgressIndicator()
                }
            }
            return@Column
        }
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
            horizontalArrangement = Arrangement.spacedBy(2.dp), verticalArrangement = Arrangement.spacedBy(2.dp),
        ) {
            porDia.forEach { (dia, lista) ->
                item(key = "dia-$dia", span = { GridItemSpan(maxLineSpan) }, contentType = "dia") {
                    Text(titulo(dia), Modifier.padding(start = 20.dp, top = 18.dp, bottom = 8.dp), style = MaterialTheme.typography.titleMedium)
                }
                items(lista, key = { it.id }, contentType = { "foto" }) {
                    Cuadro(m, it, Modifier.animateItem()) { m.visor.value = g.elementos to it.id }
                }
            }
            item(span = { GridItemSpan(maxLineSpan) }, key = "final") {
                Box(Modifier.fillMaxWidth().padding(16.dp), Alignment.Center) {
                    if (g.error != null) TextButton({ m.reintentarGaleria() }) { Text("No se pudo cargar más. Reintentar") }
                    else if (g.cargando) CircularProgressIndicator()
                }
            }
        }
    }
}

@Composable
private fun Cuadro(m: Modelo, e: Elemento, modifier: Modifier, abrir: () -> Unit) {
    Box(modifier.aspectRatio(1f).background(MaterialTheme.colorScheme.surfaceVariant).clickable(onClick = abrir)) {
        AsyncImage(m.api.miniatura(e.id), e.nombre, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
        if (e.esVideo) {
            Row(
                Modifier.align(Alignment.BottomEnd).padding(5.dp).background(Color(0xB3000000), RoundedCornerShape(8.dp)).padding(horizontal = 6.dp, vertical = 2.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Icon(Icons.Filled.PlayArrow, "Video", tint = Color.White)
                e.duracionMs?.let { Text(duracion(it), color = Color.White, style = MaterialTheme.typography.labelSmall) }
            }
        }
        if (e.favorito) Icon(Icons.Filled.Favorite, "Favorito", Modifier.align(Alignment.TopEnd).padding(5.dp), tint = Color.White)
    }
}

@Composable
fun Visor(m: Modelo, base: List<Elemento>, id: String, cerrar: () -> Unit) {
    val g by m.galeria.collectAsStateWithLifecycle()
    // Si se abrió desde la galería, la lista crece a medida que se cargan más fotos
    val lista = if (g.elementos.size > base.size && g.elementos.firstOrNull()?.id == base.firstOrNull()?.id) g.elementos else base
    BackHandler(onBack = cerrar)
    val paginas = rememberPagerState(lista.indexOfFirst { it.id == id }.coerceAtLeast(0)) { lista.size }
    var ampliado by remember { mutableStateOf(false) }
    LaunchedEffect(paginas.currentPage) {
        ampliado = false
        if (lista === g.elementos && paginas.currentPage >= lista.size - 10) m.masGaleria()
    }
    val actual = lista.getOrNull(paginas.currentPage) ?: return

    Box(Modifier.fillMaxSize().background(Color.Black).pointerInput(Unit) { detectTapGestures { } }) {
        HorizontalPager(paginas, Modifier.fillMaxSize(), key = { lista[it].id }, userScrollEnabled = !ampliado) { p ->
            val e = lista[p]
            if (!e.esVideo) {
                Foto(m, e, p == paginas.currentPage) { ampliado = it }
            } else if (p == paginas.settledPage) {
                Video(m, e)
            } else {
                AsyncImage(m.api.vista(e.id), e.nombre, Modifier.fillMaxSize(), contentScale = ContentScale.Fit)
            }
        }
        Row(
            Modifier.fillMaxWidth().background(Brush.verticalGradient(listOf(Color(0xCC000000), Color.Transparent))).statusBarsPadding().padding(start = 12.dp, end = 12.dp, top = 6.dp, bottom = 24.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Redondo(Icons.AutoMirrored.Filled.ArrowBack, "Volver", Color.White, cerrar)
            Column(Modifier.weight(1f).padding(start = 12.dp)) {
                Text(titulo(actual.dia), color = Color.White, style = MaterialTheme.typography.titleMedium)
                Text(actual.nombre, color = Plata, style = MaterialTheme.typography.bodySmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
            }
        }
        if (!ampliado) {
            Row(Modifier.align(Alignment.BottomCenter).navigationBarsPadding().padding(bottom = if (actual.esVideo) 96.dp else 24.dp), Arrangement.spacedBy(14.dp)) {
                Redondo(if (actual.favorito) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder, if (actual.favorito) "Quitar de favoritos" else "Agregar a favoritos", if (actual.favorito) Cian else Color.White) { m.favorito(actual) }
                Redondo(ImageVector.vectorResource(R.drawable.ic_descargar), "Descargar original", Color.White) { m.descargar(actual) }
            }
        }
    }
}

@Composable
private fun Redondo(icono: ImageVector, texto: String, color: Color, accion: () -> Unit) {
    Box(Modifier.size(50.dp).background(Color(0x80081020), CircleShape).vidrio(true, CircleShape).clickable(role = Role.Button, onClick = accion), Alignment.Center) {
        Icon(icono, texto, tint = color)
    }
}

@Composable
private fun Foto(m: Modelo, e: Elemento, visible: Boolean, alAmpliar: (Boolean) -> Unit) {
    var escala by remember { mutableFloatStateOf(1f) }
    var mover by remember { mutableStateOf(Offset.Zero) }
    LaunchedEffect(visible) { if (!visible) { escala = 1f; mover = Offset.Zero } }
    AsyncImage(
        m.api.vista(e.id), e.nombre, contentScale = ContentScale.Fit,
        modifier = Modifier.fillMaxSize()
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
            update = { it.player = reproductor }, modifier = Modifier.fillMaxSize().padding(top = 72.dp, bottom = 40.dp),
        )
        error?.let { Text(it, color = Color.White, modifier = Modifier.background(Color(0xCC000000)).padding(20.dp)) }
    }
}
