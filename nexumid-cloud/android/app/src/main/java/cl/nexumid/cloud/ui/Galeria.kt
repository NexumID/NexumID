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
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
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
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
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
import androidx.compose.ui.res.painterResource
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

private val formatoDia = DateTimeFormatter.ofPattern("EEEE d 'de' MMMM 'de' yyyy", Locale("es", "CL"))

private fun titulo(dia: String): String {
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
fun Galeria(m: Modelo, abrir: (String) -> Unit) {
    val g by m.galeria.collectAsStateWithLifecycle()
    val rejilla = rememberLazyGridState()
    val porDia = remember(g.elementos) { g.elementos.groupBy { it.dia } }
    LaunchedEffect(Unit) { m.abrirGaleria() }
    val cercaDelFinal by remember {
        derivedStateOf {
            val i = rejilla.layoutInfo
            (i.visibleItemsInfo.lastOrNull()?.index ?: 0) >= i.totalItemsCount - 30
        }
    }
    LaunchedEffect(cercaDelFinal, g.siguiente, g.cargando) { if (cercaDelFinal) m.masGaleria() }

    Column(Modifier.fillMaxSize()) {
        OutlinedTextField(
            g.texto, { m.abrirGaleria(texto = it, espera = 400) }, Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 6.dp),
            placeholder = { Text("Buscar por nombre de archivo") }, leadingIcon = { Icon(Icons.Filled.Search, null) },
            singleLine = true, shape = RoundedCornerShape(24.dp),
        )
        Row(Modifier.padding(horizontal = 12.dp), Arrangement.spacedBy(8.dp)) {
            listOf(Filtro.TODO to "Todo", Filtro.VIDEOS to "Videos", Filtro.FAVORITOS to "Favoritos").forEach { (f, t) ->
                FilterChip(g.filtro == f, { m.abrirGaleria(filtro = f) }, { Text(t) })
            }
        }
        if (g.elementos.isEmpty()) {
            Column(Modifier.fillMaxSize().padding(32.dp), Arrangement.Center, Alignment.CenterHorizontally) {
                when {
                    g.error != null -> {
                        Text(g.error.orEmpty())
                        Button({ m.reintentarGaleria() }, Modifier.padding(top = 14.dp)) { Text("Reintentar") }
                    }
                    g.cargado && !g.cargando -> Text("No hay nada que mostrar aquí todavía.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    else -> CircularProgressIndicator()
                }
            }
            return@Column
        }
        LazyVerticalGrid(
            GridCells.Adaptive(104.dp), state = rejilla, modifier = Modifier.fillMaxSize(),
            horizontalArrangement = Arrangement.spacedBy(3.dp), verticalArrangement = Arrangement.spacedBy(3.dp),
        ) {
            porDia.forEach { (dia, lista) ->
                item(key = "dia-$dia", span = { GridItemSpan(maxLineSpan) }, contentType = "dia") {
                    Text(titulo(dia), Modifier.padding(start = 12.dp, top = 16.dp, bottom = 6.dp), fontWeight = FontWeight.SemiBold)
                }
                items(lista, key = { it.id }, contentType = { "foto" }) { Cuadro(m, it) { abrir(it.id) } }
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
private fun Cuadro(m: Modelo, e: Elemento, abrir: () -> Unit) {
    Box(Modifier.aspectRatio(1f).clip(RoundedCornerShape(6.dp)).background(MaterialTheme.colorScheme.surfaceVariant).clickable(onClick = abrir)) {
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
fun Visor(m: Modelo, id: String, cerrar: () -> Unit) {
    val g by m.galeria.collectAsStateWithLifecycle()
    val lista = g.elementos
    val indice = lista.indexOfFirst { it.id == id }
    if (indice < 0) {
        // Tras recuperar la app de segundo plano la lista puede estar vacía
        LaunchedEffect(Unit) { cerrar() }
        return
    }
    BackHandler(onBack = cerrar)
    val paginas = rememberPagerState(indice) { lista.size }
    var ampliado by remember { mutableStateOf(false) }
    LaunchedEffect(paginas.currentPage) {
        ampliado = false
        if (paginas.currentPage >= lista.size - 10) m.masGaleria()
    }
    val actual = lista.getOrNull(paginas.currentPage) ?: return

    Box(Modifier.fillMaxSize().background(Color.Black).clickable(enabled = false) { }) {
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
            Modifier.fillMaxWidth().background(Color(0x99000000)).safeDrawingPadding().padding(4.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            IconButton(cerrar) { Icon(Icons.AutoMirrored.Filled.ArrowBack, "Volver", tint = Color.White) }
            Column(Modifier.weight(1f)) {
                Text(actual.nombre, color = Color.White, maxLines = 1, overflow = TextOverflow.Ellipsis)
                Text(titulo(actual.dia), color = Plata, style = MaterialTheme.typography.bodySmall)
            }
            IconButton({ m.favorito(actual) }) {
                Icon(if (actual.favorito) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder, if (actual.favorito) "Quitar de favoritos" else "Agregar a favoritos", tint = if (actual.favorito) Cian else Color.White)
            }
            IconButton({ m.descargar(actual) }) { Icon(painterResource(R.drawable.ic_descargar), "Descargar original", tint = Color.White) }
        }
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
