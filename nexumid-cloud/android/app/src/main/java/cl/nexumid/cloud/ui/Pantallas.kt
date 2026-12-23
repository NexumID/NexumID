package cl.nexumid.cloud.ui

import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.text.format.DateUtils
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.animateContentSize
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.scaleIn
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.IntrinsicSize
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.ime
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Checkbox
import androidx.compose.material3.Icon
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.layout.layout
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.LifecycleResumeEffect
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import cl.nexumid.cloud.BuildConfig
import cl.nexumid.cloud.R
import cl.nexumid.cloud.datos.EnCola
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.Fase
import cl.nexumid.cloud.red.Filtro
import cl.nexumid.cloud.red.Perfil
import coil.compose.AsyncImage
import dev.chrisbanes.haze.HazeState
import dev.chrisbanes.haze.HazeStyle
import dev.chrisbanes.haze.HazeTint
import dev.chrisbanes.haze.hazeEffect
import dev.chrisbanes.haze.hazeSource
import java.time.LocalDate

private class Destino(val nombre: String, val icono: Int)

private val destinos = listOf(
    Destino("Inicio", R.drawable.ic_inicio), Destino("Galería", R.drawable.ic_galeria), Destino("Archivos", R.drawable.ic_carpeta),
    Destino("Respaldos", R.drawable.ic_mono), Destino("Ajustes", R.drawable.ic_ajustes),
)

@Composable
fun Raiz(m: Modelo) {
    val sesion by m.sesion.collectAsStateWithLifecycle()
    var pestana by rememberSaveable { mutableIntStateOf(0) }
    val visor by m.visor.collectAsStateWithLifecycle()
    val avisos = remember { SnackbarHostState() }
    val vidrio = remember { HazeState() }
    LaunchedEffect(Unit) { m.mensajes.collect { avisos.showSnackbar(it) } }

    Box(Modifier.fillMaxSize()) {
        if (sesion == null) {
            LaunchedEffect(Unit) { pestana = 0 }
            FondoVivo()
            Entrada(m)
        } else {
            Box(Modifier.fillMaxSize().hazeSource(vidrio)) {
                FondoVivo()
                AnimatedContent(
                    pestana, label = "pestana",
                    transitionSpec = {
                        val d = if (targetState > initialState) 1 else -1
                        (fadeIn(tween(260)) + slideInHorizontally(tween(320)) { it / 8 * d }) togetherWith fadeOut(tween(140))
                    },
                ) { p ->
                    when (p) {
                        0 -> Inicio(m, { f -> m.abrirGaleria(f, ""); pestana = 1 }, { pestana = it })
                        1 -> Galeria(m)
                        2 -> ArchivosPantalla(m)
                        3 -> Respaldos(m)
                        else -> AjustesPantalla(m)
                    }
                }
            }
            Menu(pestana, vidrio, Modifier.align(Alignment.BottomCenter)) { pestana = it }
        }
        AnimatedVisibility(visor != null, enter = fadeIn() + scaleIn(initialScale = 0.94f), exit = fadeOut()) {
            // Conserva la última foto mientras termina la animación de cierre
            val ultimo = remember { mutableStateOf(visor) }
            if (visor != null) ultimo.value = visor
            ultimo.value?.let { (lista, id) -> Visor(m, lista, id) { m.visor.value = null } }
        }
        SnackbarHost(avisos, Modifier.align(Alignment.BottomCenter).navigationBarsPadding().padding(bottom = 96.dp))
    }
}

@Composable
private fun Menu(actual: Int, vidrio: HazeState, modifier: Modifier, ir: (Int) -> Unit) {
    val oscuro = LocalOscuro.current
    val forma = RoundedCornerShape(34.dp)
    val estilo = HazeStyle(
        backgroundColor = MaterialTheme.colorScheme.background,
        tints = listOf(HazeTint(if (oscuro) Color(0x8C07101F) else Color(0xA6FFFFFF))),
        blurRadius = 26.dp, noiseFactor = 0.04f,
    )
    Row(
        modifier.navigationBarsPadding().padding(horizontal = 16.dp, vertical = 12.dp).widthIn(max = 480.dp).fillMaxWidth()
            .clip(forma).hazeEffect(vidrio, estilo).vidrio(oscuro, forma).padding(7.dp),
        horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically,
    ) {
        destinos.forEachIndexed { i, d ->
            val activo = i == actual
            Row(
                Modifier.height(54.dp).clip(RoundedCornerShape(27.dp))
                    .then(if (activo) Modifier.background(DegradadoMarcaOscuro) else Modifier)
                    .selectable(activo, role = Role.Tab) { ir(i) }
                    .animateContentSize(spring(dampingRatio = 0.8f, stiffness = 380f))
                    .padding(horizontal = if (activo) 18.dp else 15.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Icon(painterResource(d.icono), if (activo) null else d.nombre, Modifier.size(24.dp), tint = if (activo) Color.White else MaterialTheme.colorScheme.onSurfaceVariant)
                if (activo) Text(d.nombre, Modifier.padding(start = 8.dp), color = Color.White, style = MaterialTheme.typography.labelLarge, maxLines = 1)
            }
        }
    }
}

/** Boxi flota unos segundos al aparecer y luego descansa, para no gastar batería. */
@Composable
fun Boxi(alto: Dp, modifier: Modifier = Modifier, completo: Boolean = false) {
    val y = remember { Animatable(0f) }
    LaunchedEffect(Unit) {
        repeat(3) {
            y.animateTo(-1f, tween(1300, easing = FastOutSlowInEasing))
            y.animateTo(0f, tween(1300, easing = FastOutSlowInEasing))
        }
    }
    Image(
        painterResource(if (completo) R.drawable.boxi_completo else R.drawable.boxi_busto), "Boxi",
        modifier.height(alto).graphicsLayer { translationY = y.value * 8.dp.toPx() }, contentScale = ContentScale.Fit,
    )
}

@Composable
private fun Avatar(m: Modelo, p: Perfil?, nombre: String, lado: Dp) {
    Box(Modifier.size(lado).clip(CircleShape).background(DegradadoMarcaOscuro), Alignment.Center) {
        Text(nombre.trim().take(1).uppercase(), color = Color.White, fontWeight = FontWeight.Bold, fontSize = (lado.value * 0.42f).sp)
        if (p?.conFoto == true) AsyncImage(m.api.fotoPerfil(p.id), null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
    }
}

@Composable
private fun Entrada(m: Modelo) {
    var servidor by rememberSaveable { mutableStateOf(m.ultimoServidor()) }
    var correo by rememberSaveable { mutableStateOf("") }
    var clave by remember { mutableStateOf("") }
    val ocupado by m.entrando.collectAsStateWithLifecycle()
    val error by m.errorEntrada.collectAsStateWithLifecycle()
    val listo = !ocupado && servidor.isNotBlank() && correo.isNotBlank() && clave.isNotEmpty()
    fun ir() { if (listo) m.entrar(servidor, correo, clave) }

    Column(
        Modifier.fillMaxSize().safeDrawingPadding().verticalScroll(rememberScrollState()).padding(horizontal = 22.dp),
        horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
    ) {
        // Con el teclado abierto Boxi cede su espacio al formulario
        val escribiendo = WindowInsets.ime.getBottom(LocalDensity.current) > 0
        AnimatedVisibility(!escribiendo) { Boxi(250.dp) }
        Marca(34.sp)
        Text("by Smartboxconnect", color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(top = 2.dp, bottom = 18.dp))
        Tarjeta(modifier = Modifier.widthIn(max = 460.dp)) {
            val forma = RoundedCornerShape(18.dp)
            OutlinedTextField(
                servidor, { servidor = it }, Modifier.fillMaxWidth(), label = { Text("Servidor") }, placeholder = { Text("192.168.1.6:2283") },
                singleLine = true, shape = forma, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Uri, imeAction = ImeAction.Next),
            )
            Spacer(Modifier.height(8.dp))
            OutlinedTextField(
                correo, { correo = it }, Modifier.fillMaxWidth(), label = { Text("Correo") }, singleLine = true, shape = forma,
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email, imeAction = ImeAction.Next),
            )
            Spacer(Modifier.height(8.dp))
            OutlinedTextField(
                clave, { clave = it }, Modifier.fillMaxWidth(), label = { Text("Clave") }, singleLine = true, shape = forma,
                visualTransformation = PasswordVisualTransformation(),
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password, imeAction = ImeAction.Done),
                keyboardActions = KeyboardActions(onDone = { ir() }),
            )
            error?.let { Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(top = 12.dp)) }
            Spacer(Modifier.height(18.dp))
            BotonMarca(if (ocupado) "Entrando…" else "Entrar", Modifier.fillMaxWidth(), listo, ::ir)
        }
        var fuera by rememberSaveable { mutableStateOf(false) }
        if (fuera) {
            Spacer(Modifier.height(14.dp))
            ConexionTarjeta(m)
        } else {
            TextButton({ fuera = true }) { Text("Estoy fuera de casa") }
        }
        Spacer(Modifier.height(20.dp))
    }
}

@Composable
private fun ConexionTarjeta(m: Modelo) {
    val x by m.conexion.estado.collectAsStateWithLifecycle()
    val contexto = LocalContext.current
    fun abrir(u: String) = try {
        contexto.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(u)))
    } catch (_: android.content.ActivityNotFoundException) {
        m.avisar("No hay un navegador instalado para autorizar.")
    }
    var esperaAbrir by remember { mutableStateOf(false) }
    LaunchedEffect(x.pagina, esperaAbrir) {
        val u = x.pagina
        if (esperaAbrir && u != null) { esperaAbrir = false; abrir(u) }
    }
    Tarjeta("Conexión desde cualquier parte") {
        Interruptor("Conexión integrada", "Sin otra app de VPN. En casa usa el Wi-Fi directo.", x.activada) { v ->
            if (v) { esperaAbrir = true; m.conexion.activar() } else { esperaAbrir = false; m.conexion.desactivar(false) }
        }
        if (x.activada) {
            Text(
                when (x.fase) {
                    Fase.LISTA -> if (x.directa == true) "Lista. Ahora estás conectado directo." else "Conectada por tu red privada"
                    Fase.AUTORIZAR -> "Falta autorizar este teléfono"
                    Fase.INICIANDO -> "Conectando…"
                    Fase.ERROR -> "No pudo iniciar. ${x.error.orEmpty()}"
                    Fase.APAGADA -> if (x.directa == true) "En reposo: estás conectado directo." else "En reposo. Se enciende sola cuando hace falta."
                },
                Modifier.padding(top = 6.dp), color = if (x.fase == Fase.ERROR) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.onSurfaceVariant,
            )
            x.pagina?.let { u ->
                Text("Entra con tu cuenta de Tailscale y aprueba. Se hace una sola vez.", Modifier.padding(vertical = 8.dp), style = MaterialTheme.typography.bodySmall)
                BotonMarca("Autorizar") { abrir(u) }
            }
        }
    }
}

@Composable
fun BotonMarca(texto: String, modifier: Modifier = Modifier, activo: Boolean = true, accion: () -> Unit) {
    Box(
        modifier.height(54.dp).alpha(if (activo) 1f else 0.45f).clip(CircleShape).background(DegradadoMarcaOscuro)
            .clickable(activo, role = Role.Button, onClick = accion).padding(horizontal = 26.dp),
        Alignment.Center,
    ) { Text(texto, color = Color.White, style = MaterialTheme.typography.labelLarge, fontSize = 16.sp) }
}

@Composable
fun Pagina(titulo: String?, contenido: @Composable () -> Unit) {
    Column(
        Modifier.fillMaxSize().verticalScroll(rememberScrollState()).statusBarsPadding().navigationBarsPadding().padding(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 110.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        if (titulo != null) Text(titulo, Modifier.padding(start = 4.dp), style = MaterialTheme.typography.headlineMedium)
        contenido()
    }
}

private fun hace(ms: Long): String =
    if (ms == 0L) "todavía ninguno" else DateUtils.getRelativeTimeSpanString(ms, System.currentTimeMillis(), DateUtils.MINUTE_IN_MILLIS).toString()

@Composable
private fun Anillo(parte: Float, lado: Dp, contenido: @Composable () -> Unit) {
    val v by animateFloatAsState(parte.coerceIn(0f, 1f), tween(1100, easing = FastOutSlowInEasing), label = "anillo")
    val pista = MaterialTheme.colorScheme.onBackground.copy(alpha = 0.10f)
    Box(Modifier.size(lado), Alignment.Center) {
        Canvas(Modifier.fillMaxSize().padding(6.dp)) {
            val trazo = Stroke(10.dp.toPx(), cap = StrokeCap.Round)
            drawArc(pista, 0f, 360f, false, style = trazo)
            if (v > 0f) drawArc(DegradadoMarca, -90f, (360f * v).coerceAtLeast(2f), false, style = trazo)
        }
        contenido()
    }
}

@Composable
private fun Inicio(m: Modelo, galeria: (Filtro) -> Unit, ir: (Int) -> Unit) {
    val e by m.inicio.collectAsStateWithLifecycle()
    val s by m.sesion.collectAsStateWithLifecycle()
    val a by m.ajustes.collectAsStateWithLifecycle()
    val av by m.avance.collectAsStateWithLifecycle()
    val conteo by m.conteo.collectAsStateWithLifecycle()
    LifecycleResumeEffect(Unit) {
        m.actualizarInicio()
        onPauseOrDispose { }
    }
    val pendientes = conteo.firstOrNull { it.estado == EnCola.PENDIENTE }?.cantidad ?: 0
    val fallidos = conteo.firstOrNull { it.estado == EnCola.ERROR }?.cantidad ?: 0
    val nombre = s?.nombre.orEmpty()

    Pagina(null) {
        Row(Modifier.fillMaxWidth().padding(horizontal = 4.dp), verticalAlignment = Alignment.CenterVertically) {
            Marca(24.sp, Modifier.weight(1f))
            Box(Modifier.clip(CircleShape).clickable(onClickLabel = "Abrir ajustes") { ir(4) }) { Avatar(m, e.perfil, nombre, 46.dp) }
        }

        // Portada: Boxi cuenta el estado real
        Box(Modifier.fillMaxWidth()) {
            Tarjeta(modifier = Modifier.padding(top = 26.dp), radio = 34.dp) {
                Column(Modifier.fillMaxWidth(0.56f).heightIn(min = 158.dp)) {
                    Text("Hola, ${nombre.trim().substringBefore(' ')}", style = MaterialTheme.typography.headlineSmall)
                    Text(
                        when {
                            e.conexion == Conexion.SIN_CONEXION -> "No encuentro el servidor. Fuera de casa, activa la conexión en Ajustes."
                            e.conexion == Conexion.SESION_VENCIDA -> "Tu sesión venció. Vuelve a entrar desde Ajustes."
                            av.activo -> "Estoy guardando tus fotos ahora mismo."
                            fallidos > 0 -> "$fallidos archivos no se pudieron respaldar. Revísalos."
                            pendientes > 0 -> "Tengo $pendientes archivos en espera."
                            a.carpetas.isEmpty() -> "Elige qué carpetas quieres que cuide."
                            a.automatico && a.ultimoRespaldo > 0 -> "Cuido tus fotos automáticamente."
                            a.ultimoRespaldo > 0 -> "Último respaldo completo: ${hace(a.ultimoRespaldo)}."
                            else -> "Todo listo para tu primer respaldo."
                        },
                        Modifier.padding(top = 6.dp, bottom = 14.dp).weight(1f, false), color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                    val (texto, color) = when (e.conexion) {
                        Conexion.COMPROBANDO -> "Conectando…" to MaterialTheme.colorScheme.outline
                        Conexion.CONECTADO -> "Conectado" to Verde
                        Conexion.SIN_CONEXION -> "Sin conexión" to MaterialTheme.colorScheme.error
                        Conexion.SESION_VENCIDA -> "Sesión vencida" to MaterialTheme.colorScheme.error
                    }
                    Row(
                        Modifier.vidrio(LocalOscuro.current, CircleShape).clickable(onClickLabel = "Comprobar otra vez") { m.actualizarInicio() }.padding(horizontal = 14.dp, vertical = 9.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Box(Modifier.size(9.dp).clip(CircleShape).background(color))
                        Text(texto, Modifier.padding(start = 8.dp), style = MaterialTheme.typography.labelLarge)
                    }
                }
            }
            Boxi(224.dp, Modifier.align(Alignment.BottomEnd).offset(x = 14.dp))
        }

        if (e.recientes.isNotEmpty()) {
            Encabezado("Recientes", "Ver todo") { galeria(Filtro.TODO) }
            LazyRow(Modifier.ignorarMargen(16.dp), contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                items(e.recientes, key = { it.id }) { x -> Portada(m, x, titulo(x.dia)) { m.visor.value = e.recientes to x.id } }
            }
        }
        if (e.recuerdos.isNotEmpty()) {
            Encabezado("Un día como hoy", null) { }
            LazyRow(Modifier.ignorarMargen(16.dp), contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                items(e.recuerdos, key = { it.anio }) { r ->
                    val n = LocalDate.now().year - r.anio
                    Portada(m, r.elementos.first(), if (n == 1) "Hace 1 año" else "Hace $n años") { m.visor.value = r.elementos to r.elementos.first().id }
                }
            }
        }

        Row(Modifier.height(IntrinsicSize.Min), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Tarjeta(modifier = Modifier.weight(1f).fillMaxHeight()) {
                val d = e.almacen
                val parte = if (d != null && d.total > 0) d.usado.toFloat() / d.total else 0f
                Anillo(parte, 104.dp) { Text(if (d == null) "—" else if (parte in 0.0001f..0.01f) "<1%" else "${(parte * 100).toInt()}%", style = MaterialTheme.typography.titleLarge) }
                Text("Espacio", Modifier.padding(top = 10.dp), style = MaterialTheme.typography.titleMedium)
                Text(d?.let { "${tamano(it.libre)} libres" } ?: "Sin datos", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Column(Modifier.weight(1f).fillMaxHeight(), Arrangement.spacedBy(12.dp)) {
                Dato(e.conteo?.fotos, "Fotos", Modifier.weight(1f)) { galeria(Filtro.TODO) }
                Dato(e.conteo?.videos, "Videos", Modifier.weight(1f)) { galeria(Filtro.VIDEOS) }
            }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Atajo("Favoritos", R.drawable.ic_corazon, Modifier.weight(1f)) { galeria(Filtro.FAVORITOS) }
            Atajo("Respaldar", R.drawable.ic_mono, Modifier.weight(1f)) { ir(3) }
        }
    }
}

/** Deja que un carrusel llegue hasta los bordes de la pantalla pese al margen de la página. */
private fun Modifier.ignorarMargen(margen: Dp) = layout { medible, limites ->
    val extra = margen.roundToPx()
    val p = medible.measure(limites.copy(minWidth = 0, maxWidth = limites.maxWidth + extra * 2))
    layout(limites.maxWidth, p.height) { p.place(-extra, 0) }
}

@Composable
private fun Encabezado(titulo: String, accion: String?, ir: () -> Unit) {
    Row(Modifier.fillMaxWidth().padding(start = 4.dp), verticalAlignment = Alignment.CenterVertically) {
        Text(titulo, Modifier.weight(1f), style = MaterialTheme.typography.titleLarge)
        if (accion != null) TextButton(ir) { Text(accion) }
    }
}

@Composable
private fun Portada(m: Modelo, e: Elemento, texto: String, abrir: () -> Unit) {
    Box(Modifier.size(150.dp, 200.dp).clip(RoundedCornerShape(26.dp)).background(MaterialTheme.colorScheme.surfaceVariant).clickable(onClick = abrir)) {
        AsyncImage(m.api.vista(e.id), e.nombre, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
        Text(
            texto, Modifier.align(Alignment.BottomStart).fillMaxWidth().background(Brush.verticalGradient(listOf(Color.Transparent, Color(0xD9000000)))).padding(start = 14.dp, end = 10.dp, top = 34.dp, bottom = 12.dp),
            color = Color.White, style = MaterialTheme.typography.labelLarge, maxLines = 2, overflow = TextOverflow.Ellipsis,
        )
    }
}

@Composable
private fun Dato(numero: Int?, texto: String, modifier: Modifier, abrir: () -> Unit) {
    Tarjeta(modifier = modifier, relleno = 16.dp, abrir = abrir) {
        Text(numero?.toString() ?: "—", style = MaterialTheme.typography.headlineMedium)
        Text(texto, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun Atajo(texto: String, icono: Int, modifier: Modifier, abrir: () -> Unit) {
    Tarjeta(modifier = modifier, relleno = 16.dp, abrir = abrir) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(painterResource(icono), null, Modifier.size(24.dp), tint = MaterialTheme.colorScheme.primary)
            Text(texto, Modifier.padding(start = 12.dp), style = MaterialTheme.typography.titleMedium)
        }
    }
}

@Composable
private fun Respaldos(m: Modelo) {
    val a by m.ajustes.collectAsStateWithLifecycle()
    val av by m.avance.collectAsStateWithLifecycle()
    val conteo by m.conteo.collectAsStateWithLifecycle()
    val errores by m.errores.collectAsStateWithLifecycle()
    val carpetas by m.carpetas.collectAsStateWithLifecycle()
    val permiso by m.permiso.collectAsStateWithLifecycle()
    val ubicacion by m.ubicacion.collectAsStateWithLifecycle()
    val contexto = LocalContext.current
    val pedir = rememberLauncherForActivityResult(ActivityResultContracts.RequestMultiplePermissions()) { m.revisarTelefono() }
    LifecycleResumeEffect(Unit) {
        m.revisarTelefono()
        onPauseOrDispose { }
    }
    fun n(e: String) = conteo.firstOrNull { it.estado == e }?.cantidad ?: 0

    Pagina("Respaldos") {
        if (!permiso) {
            Tarjeta("Permiso necesario") {
                Text("Para respaldar, permite el acceso a todas las fotos y videos. La app solo los lee: nunca borra originales del teléfono.")
                Row(Modifier.padding(top = 14.dp), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    BotonMarca("Permitir") { pedir.launch(m.permisos()) }
                    OutlinedButton({
                        contexto.startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${contexto.packageName}")))
                    }) { Text("Abrir ajustes") }
                }
            }
        }
        Tarjeta("Estado") {
            if (av.activo) {
                Text(av.nombre, maxLines = 1, overflow = TextOverflow.Ellipsis)
                Spacer(Modifier.height(8.dp))
                if (av.total > 0) {
                    LinearProgressIndicator(progress = { (av.enviado.toFloat() / av.total).coerceIn(0f, 1f) }, modifier = Modifier.fillMaxWidth())
                    Text("${tamano(av.enviado)} de ${tamano(av.total)}", style = MaterialTheme.typography.bodySmall)
                } else {
                    LinearProgressIndicator(Modifier.fillMaxWidth())
                }
            } else {
                Text("Último completo: ${hace(a.ultimoRespaldo)}")
                av.aviso?.let { Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(top = 4.dp)) }
            }
            Text(
                "${n(EnCola.LISTO)} respaldados · ${n(EnCola.PENDIENTE)} en espera · ${n(EnCola.ERROR)} con error",
                Modifier.padding(vertical = 10.dp), color = MaterialTheme.colorScheme.onSurfaceVariant,
            )
            if (av.activo) {
                OutlinedButton({ m.detenerRespaldo() }) { Text("Detener y desactivar automático") }
            } else {
                BotonMarca("Respaldar ahora", Modifier.fillMaxWidth(), permiso && a.carpetas.isNotEmpty()) { m.respaldarAhora() }
                if (a.carpetas.isEmpty()) Text("Elige al menos una carpeta más abajo.", Modifier.padding(top = 8.dp), style = MaterialTheme.typography.bodySmall)
            }
        }
        Tarjeta("Reglas") {
            Interruptor("Respaldo automático", "Revisa fotos nuevas cada 15 minutos aprox., cuando Android lo permite", a.automatico, permiso && a.carpetas.isNotEmpty()) { v -> m.cambiarAjustes { it.copy(automatico = v) } }
            Interruptor("Solo con Wi-Fi", null, a.soloWifi) { v -> m.cambiarAjustes { it.copy(soloWifi = v) } }
            Interruptor("Automático solo al cargar", null, a.soloCargando) { v -> m.cambiarAjustes { it.copy(soloCargando = v) } }
        }
        if (permiso) {
            Tarjeta("Carpetas del teléfono") {
                if (!ubicacion) {
                    Text("Sin el permiso de ubicación de fotos, las copias no incluirán el lugar donde se tomaron.", style = MaterialTheme.typography.bodySmall)
                    TextButton({ pedir.launch(m.permisos()) }) { Text("Conceder permiso") }
                }
                if (carpetas.isEmpty()) Text("No encontré fotos ni videos.")
                carpetas.forEach { c ->
                    val marcada = c.id in a.carpetas
                    val cambiar = { m.cambiarAjustes { it.copy(carpetas = if (marcada) it.carpetas - c.id else it.carpetas + c.id) } }
                    Row(Modifier.fillMaxWidth().clickable(onClick = cambiar).padding(vertical = 2.dp), verticalAlignment = Alignment.CenterVertically) {
                        Checkbox(marcada, { cambiar() })
                        Text(c.nombre, Modifier.weight(1f), maxLines = 1, overflow = TextOverflow.Ellipsis)
                        Text("${c.cantidad}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
        if (errores.isNotEmpty()) {
            Tarjeta("Errores") {
                errores.forEach {
                    Text(it.nombre, fontWeight = FontWeight.Medium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    Text(it.error.orEmpty(), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(bottom = 8.dp))
                }
                Text("«Respaldar ahora» los intenta otra vez.", style = MaterialTheme.typography.bodySmall)
            }
        }
    }
}

@Composable
private fun Interruptor(titulo: String, detalle: String?, valor: Boolean, activo: Boolean = true, cambiar: (Boolean) -> Unit) {
    Row(Modifier.fillMaxWidth().padding(vertical = 4.dp), verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) {
            Text(titulo)
            if (detalle != null) Text(detalle, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Spacer(Modifier.width(10.dp))
        Switch(valor, cambiar, enabled = activo || valor)
    }
}

@Composable
private fun AjustesPantalla(m: Modelo) {
    val a by m.ajustes.collectAsStateWithLifecycle()
    val s by m.sesion.collectAsStateWithLifecycle()
    val e by m.inicio.collectAsStateWithLifecycle()
    val personas by m.personas.collectAsStateWithLifecycle()
    var dialogo by remember { mutableStateOf<String?>(null) }
    val admin = e.perfil?.admin == true
    LaunchedEffect(admin) { if (admin) m.cargarPersonas() }

    Pagina("Ajustes") {
        Tarjeta {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Avatar(m, e.perfil, s?.nombre.orEmpty(), 62.dp)
                Column(Modifier.padding(start = 16.dp)) {
                    Text(s?.nombre.orEmpty(), style = MaterialTheme.typography.titleMedium)
                    Text(s?.correo.orEmpty(), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            Text("Este es tu espacio personal. Las demás personas no ven tus fotos en la app.", Modifier.padding(top = 14.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(Modifier.padding(top = 10.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                OutlinedButton({ dialogo = "clave" }) { Text("Cambiar clave") }
                OutlinedButton({ dialogo = "salir" }) { Text("Cerrar sesión") }
            }
        }
        ConexionTarjeta(m)
        if (admin) {
            Tarjeta("Personas") {
                personas.forEach { p ->
                    Row(Modifier.padding(vertical = 6.dp), verticalAlignment = Alignment.CenterVertically) {
                        Avatar(m, p, p.nombre, 40.dp)
                        Column(Modifier.padding(start = 12.dp)) {
                            Text(p.nombre)
                            Text(if (p.admin) "Administra el servidor" else p.correo, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
                Text("Cada persona entra con su cuenta y tiene su propio espacio.", Modifier.padding(vertical = 8.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                BotonMarca("Agregar persona") { dialogo = "persona" }
            }
        }
        Tarjeta("Apariencia") {
            Interruptor("Tema oscuro", "Negro puro para pantallas OLED", a.oscuro) { v -> m.cambiarAjustes { it.copy(oscuro = v) } }
        }
        Tarjeta("Servidor") {
            Text(s?.servidor.toString().trimEnd('/'))
            Text("Immich ${e.version ?: "—"}", color = MaterialTheme.colorScheme.onSurfaceVariant)
            val nube by m.cuentaNube.collectAsStateWithLifecycle()
            nube?.let { n ->
                Text(n.servidor.toString().trimEnd('/'), Modifier.padding(top = 10.dp))
                Text("Nextcloud, cuenta ${n.usuario}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                OutlinedButton({ m.pedirDesconexionNube() }, Modifier.padding(top = 8.dp)) { Text("Desconectar archivos") }
            }
            if (s?.servidor?.isHttps == false) {
                Text("Conexión local sin cifrar. Úsala solo en el Wi-Fi de tu casa.", Modifier.padding(top = 6.dp), style = MaterialTheme.typography.bodySmall)
            }
        }
        Tarjeta {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Marca(22.sp)
                    Text("by Smartboxconnect", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text("Versión ${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})", Modifier.padding(top = 10.dp), style = MaterialTheme.typography.bodySmall)
                }
                Boxi(190.dp, completo = true)
            }
        }
    }
    when (dialogo) {
        "salir" -> AlertDialog(
            onDismissRequest = { dialogo = null },
            title = { Text("¿Cerrar sesión?") },
            text = { Text("Se detiene el respaldo automático. Tus fotos siguen en el servidor y en el teléfono.") },
            confirmButton = { TextButton({ dialogo = null; m.salir() }) { Text("Cerrar sesión") } },
            dismissButton = { TextButton({ dialogo = null }) { Text("Cancelar") } },
        )
        "clave" -> Formulario("Cambiar clave", "Mínimo 8 caracteres.", listOf(Campo("Clave actual", true), Campo("Clave nueva", true), Campo("Repite la clave nueva", true)), "Guardar", { v ->
            when {
                v[1].length < 8 -> "La clave nueva debe tener al menos 8 caracteres."
                v[1] != v[2] -> "Las claves nuevas no coinciden."
                else -> null
            }
        }, { v, listo -> m.cambiarClave(v[0], v[1], listo) }) { dialogo = null }
        "persona" -> Formulario("Agregar persona", "Tendrá una cuenta aparte, sin acceso a tus fotos. Podrá cambiar su clave después.", listOf(Campo("Nombre"), Campo("Correo", correo = true), Campo("Clave inicial", true)), "Crear cuenta", { v ->
            when {
                v[0].isBlank() -> "Escribe un nombre."
                !v[1].contains('@') -> "Escribe un correo válido."
                v[2].length < 8 -> "La clave debe tener al menos 8 caracteres."
                else -> null
            }
        }, { v, listo -> m.crearPersona(v[0], v[1], v[2], listo) }) { dialogo = null }
    }
}

class Campo(val nombre: String, val secreto: Boolean = false, val correo: Boolean = false)

@Composable
fun Formulario(
    titulo: String, ayuda: String, campos: List<Campo>, accion: String,
    revisar: (List<String>) -> String?, enviar: (List<String>, (String?) -> Unit) -> Unit, inicial: String = "", cerrar: () -> Unit,
) {
    val valores = remember { mutableStateListOf(*Array(campos.size) { if (it == 0) inicial else "" }) }
    var error by remember { mutableStateOf<String?>(null) }
    var ocupado by remember { mutableStateOf(false) }
    AlertDialog(
        onDismissRequest = { if (!ocupado) cerrar() },
        title = { Text(titulo) },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState()), Arrangement.spacedBy(8.dp)) {
                if (ayuda.isNotEmpty()) Text(ayuda)
                campos.forEachIndexed { i, c ->
                    OutlinedTextField(
                        valores[i], { valores[i] = it }, Modifier.fillMaxWidth(), label = { Text(c.nombre) }, singleLine = true, shape = RoundedCornerShape(16.dp),
                        visualTransformation = if (c.secreto) PasswordVisualTransformation() else VisualTransformation.None,
                        keyboardOptions = KeyboardOptions(keyboardType = if (c.secreto) KeyboardType.Password else if (c.correo) KeyboardType.Email else KeyboardType.Text),
                    )
                }
                error?.let { Text(it, color = MaterialTheme.colorScheme.error) }
            }
        },
        confirmButton = {
            TextButton({
                val v = valores.toList()
                error = revisar(v)
                if (error == null) {
                    ocupado = true
                    enviar(v) { x -> ocupado = false; if (x == null) cerrar() else error = x }
                }
            }, enabled = !ocupado) { Text(accion) }
        },
        dismissButton = { TextButton(cerrar, enabled = !ocupado) { Text("Cancelar") } },
    )
}
