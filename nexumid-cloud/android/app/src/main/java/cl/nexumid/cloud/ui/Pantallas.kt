package cl.nexumid.cloud.ui

import android.content.ClipData
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.text.format.DateUtils
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.*
import androidx.compose.animation.core.*
import androidx.compose.foundation.*
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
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
import androidx.compose.ui.text.input.*
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.content.FileProvider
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
import kotlinx.coroutines.delay
import java.time.LocalDate
import java.util.Locale

private class Destino(val nombre: String, val icono: Int)

private val destinos = listOf(
    Destino("Inicio", R.drawable.ic_inicio), Destino("Galería", R.drawable.ic_galeria), Destino("Archivos", R.drawable.ic_carpeta),
    Destino("Respaldos", R.drawable.ic_respaldo), Destino("Ajustes", R.drawable.ic_ajustes),
)

@Composable
fun Raiz(m: Modelo) {
    val sesion by m.sesion.collectAsStateWithLifecycle()
    var pestana by rememberSaveable { mutableIntStateOf(0) }
    val visor by m.visor.collectAsStateWithLifecycle()
    val avisos = remember { SnackbarHostState() }
    val vidrio = remember { HazeState() }
    LaunchedEffect(Unit) { m.mensajes.collect { avisos.showSnackbar(it) } }
    val contexto = LocalContext.current
    val porCompartir by m.compartirFoto.collectAsStateWithLifecycle()
    LaunchedEffect(porCompartir) {
        val (f, mime) = porCompartir ?: return@LaunchedEffect
        m.compartirFoto.value = null
        val uri = FileProvider.getUriForFile(contexto, contexto.packageName + ".archivos", f)
        val envio = Intent(Intent.ACTION_SEND).setType(mime).putExtra(Intent.EXTRA_STREAM, uri).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        envio.clipData = ClipData.newRawUri(f.name, uri)
        contexto.startActivity(Intent.createChooser(envio, null))
    }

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
                        0 -> Inicio(m, { f -> m.abrirGaleria(f, "", album = null); pestana = 1 }, { pestana = it })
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
        SnackbarHost(avisos, Modifier.align(Alignment.BottomCenter).navigationBarsPadding().padding(bottom = if (visor != null) 200.dp else 104.dp))
    }
}

@Composable
private fun Menu(actual: Int, vidrio: HazeState, modifier: Modifier, ir: (Int) -> Unit) {
    val oscuro = LocalOscuro.current
    val forma = RoundedCornerShape(36.dp)
    val estilo = HazeStyle(
        backgroundColor = MaterialTheme.colorScheme.background,
        tints = listOf(HazeTint(MaterialTheme.colorScheme.surface.copy(alpha = if (oscuro) 0.62f else 0.70f))),
        blurRadius = 26.dp, noiseFactor = 0.04f,
    )
    Row(
        modifier.navigationBarsPadding().padding(horizontal = 14.dp, vertical = 10.dp).widthIn(max = 480.dp).fillMaxWidth()
            .clip(forma).hazeEffect(vidrio, estilo).vidrio(oscuro, forma).padding(horizontal = 6.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        destinos.forEachIndexed { i, d ->
            val activo = i == actual
            Column(
                Modifier.weight(1f).height(72.dp).clip(RoundedCornerShape(30.dp)).selectable(activo, role = Role.Tab) { ir(i) },
                Arrangement.Center, Alignment.CenterHorizontally,
            ) {
                Icon(painterResource(d.icono), null, Modifier.size(25.dp), tint = if (activo) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant)
                // Tamaño fijo: con letra muy grande en el sistema, los cinco nombres no cabrían
                val letra = with(LocalDensity.current) { 11.5.dp.toSp() }
                Text(
                    d.nombre, Modifier.padding(top = 3.dp), fontSize = letra, maxLines = 1, softWrap = false,
                    fontWeight = if (activo) FontWeight.Bold else FontWeight.Normal, style = MaterialTheme.typography.labelSmall,
                    color = if (activo) MaterialTheme.colorScheme.onBackground else MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
        }
    }
}

/** El personaje del tema (Boxi o su novia) flota unos segundos al aparecer y luego descansa, para no gastar batería. */
@Composable
fun Boxi(alto: Dp, modifier: Modifier = Modifier, completo: Boolean = false) {
    val paleta = LocalPaleta.current
    val y = remember { Animatable(0f) }
    LaunchedEffect(Unit) {
        repeat(3) {
            y.animateTo(-1f, tween(1300, easing = FastOutSlowInEasing))
            y.animateTo(0f, tween(1300, easing = FastOutSlowInEasing))
        }
    }
    Image(
        painterResource(if (completo) paleta.completo else paleta.busto), paleta.personaje,
        modifier.height(alto).graphicsLayer { translationY = y.value * 8.dp.toPx() }, contentScale = ContentScale.Fit,
    )
}

@Composable
private fun Avatar(m: Modelo, p: Perfil?, nombre: String, lado: Dp) {
    val paleta = LocalPaleta.current
    Box(Modifier.size(lado).border(2.5.dp, paleta.marca, CircleShape).padding(2.dp).clip(CircleShape).background(paleta.foco), Alignment.Center) {
        Text(nombre.trim().take(1).uppercase(), color = Color.White, fontWeight = FontWeight.Bold, fontSize = (lado.value * 0.42f).sp)
        if (p?.conFoto == true) AsyncImage(m.api.fotoPerfil(p.id), null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
    }
}

@Composable
private fun Entrada(m: Modelo) {
    var servidor by rememberSaveable { mutableStateOf(m.ultimoServidor()) }
    var cambiarServidor by rememberSaveable { mutableStateOf(servidor.isBlank()) }
    var correo by rememberSaveable { mutableStateOf("") }
    var clave by remember { mutableStateOf("") }
    val ocupado by m.entrando.collectAsStateWithLifecycle()
    val error by m.errorEntrada.collectAsStateWithLifecycle()
    val listo = !ocupado && servidor.isNotBlank() && correo.isNotBlank() && clave.isNotEmpty()
    fun ir() { if (listo) m.entrar(servidor, correo, clave) }

    Column(
        Modifier.fillMaxSize().safeDrawingPadding().verticalScroll(rememberScrollState()).padding(horizontal = 24.dp),
        horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
    ) {
        // Con el teclado abierto Boxi cede su espacio al formulario
        val escribiendo = WindowInsets.ime.getBottom(LocalDensity.current) > 0
        AnimatedVisibility(!escribiendo) { Boxi(300.dp) }
        Marca(36.sp)
        Text("by Smartboxconnect", Modifier.padding(top = 2.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
        Text("Tus fotos y archivos, en tu propia casa.", Modifier.padding(top = 4.dp, bottom = 16.dp), color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = TextAlign.Center)
        Column(Modifier.widthIn(max = 460.dp), Arrangement.spacedBy(8.dp), Alignment.CenterHorizontally) {
            val forma = RoundedCornerShape(20.dp)
            if (cambiarServidor) {
                OutlinedTextField(
                    servidor, { servidor = it }, Modifier.fillMaxWidth(), label = { Text("Servidor") }, placeholder = { Text("192.168.1.6:2283") },
                    singleLine = true, shape = forma, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Uri, imeAction = ImeAction.Next),
                )
            }
            OutlinedTextField(
                correo, { correo = it }, Modifier.fillMaxWidth(), label = { Text("Correo") }, singleLine = true, shape = forma,
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email, imeAction = ImeAction.Next),
            )
            OutlinedTextField(
                clave, { clave = it }, Modifier.fillMaxWidth(), label = { Text("Clave") }, singleLine = true, shape = forma,
                visualTransformation = PasswordVisualTransformation(),
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password, imeAction = ImeAction.Done),
                keyboardActions = KeyboardActions(onDone = { ir() }),
            )
            error?.let { Text(it, Modifier.fillMaxWidth(), color = MaterialTheme.colorScheme.error) }
            BotonMarca(if (ocupado) "Entrando…" else "Entrar", Modifier.fillMaxWidth().padding(top = 8.dp), listo, ::ir)
            if (!cambiarServidor) {
                val responde by produceState<Boolean?>(null) {
                    while (true) { value = m.servidorResponde(); delay(if (value == true) 60_000 else 6_000) }
                }
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Punto(when (responde) { null -> MaterialTheme.colorScheme.outline; true -> Verde; false -> MaterialTheme.colorScheme.error })
                    Text(when (responde) { null -> "Buscando el servidor…"; true -> "Servidor de la casa encontrado"; false -> "No encuentro el servidor" }, Modifier.padding(start = 8.dp))
                    TextButton({ cambiarServidor = true }) { Text("Cambiar servidor") }
                }
            }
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
private fun Punto(color: Color) = Box(Modifier.size(9.dp).clip(CircleShape).background(color))

/** La casa y el mundo unidos: se muestra solo cuando la conexión funciona. */
@Composable
private fun Enlace() {
    val paleta = LocalPaleta.current
    Row(Modifier.fillMaxWidth().padding(vertical = 6.dp), Arrangement.Center, Alignment.CenterVertically) {
        @Composable
        fun nodo(icono: Int) = Box(Modifier.size(54.dp).border(2.5.dp, paleta.marca, CircleShape).padding(2.dp).clip(CircleShape).background(paleta.foco), Alignment.Center) {
            Icon(painterResource(icono), null, Modifier.size(26.dp), tint = Color.White)
        }
        nodo(R.drawable.ic_inicio)
        Box(Modifier.size(110.dp, 3.dp).background(paleta.marca))
        nodo(R.drawable.ic_mundo)
    }
}

@Composable
fun ConexionTarjeta(m: Modelo) {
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
        if (x.activada && (x.fase == Fase.LISTA || x.directa == true)) Enlace()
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
    if (ms == 0L) "todavía ninguno" else DateUtils.getRelativeTimeSpanString(ms, System.currentTimeMillis(), DateUtils.MINUTE_IN_MILLIS).toString().replaceFirstChar { it.lowercase() }

private fun miles(n: Int) = "%,d".format(Locale("es", "CL"), n)

@Composable
fun Anillo(parte: Float, lado: Dp, grosor: Dp, contenido: @Composable () -> Unit) {
    val v by animateFloatAsState(parte.coerceIn(0f, 1f), tween(700, easing = FastOutSlowInEasing), label = "anillo")
    val pista = MaterialTheme.colorScheme.onBackground.copy(alpha = 0.12f)
    val marca = DegradadoMarca
    Box(Modifier.size(lado), Alignment.Center) {
        Canvas(Modifier.fillMaxSize().padding(grosor / 2)) {
            val trazo = Stroke(grosor.toPx(), cap = StrokeCap.Round)
            drawArc(pista, 0f, 360f, false, style = trazo)
            if (v > 0f) drawArc(marca, -90f, (360f * v).coerceAtLeast(2f), false, style = trazo)
        }
        contenido()
    }
}

private class Momento(val titulo: String, val detalle: String, val fotos: List<Elemento>, val foto: Elemento)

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
    val momentos = remember(e.recuerdos, e.recientes) {
        e.recuerdos.map { r ->
            val n = LocalDate.now().year - r.anio
            Momento(if (n == 1) "Hace un año, un día como hoy" else "Hace $n años, un día como hoy", (if (r.elementos.size == 1) "1 foto" else "${r.elementos.size} fotos") + " de ${r.anio}", r.elementos, r.elementos.first())
        }.ifEmpty { e.recientes.take(1).map { Momento("Tu foto más reciente", titulo(it.dia), e.recientes, it) } }
    }

    Pagina(null) {
        Row(Modifier.fillMaxWidth().padding(horizontal = 4.dp), verticalAlignment = Alignment.CenterVertically) {
            Marca(25.sp, Modifier.weight(1f))
            Box(Modifier.clip(CircleShape).clickable(onClickLabel = "Abrir ajustes") { ir(4) }) { Avatar(m, e.perfil, nombre, 48.dp) }
        }

        // Portada: un recuerdo y, encima, el personaje contando el estado real
        Box(Modifier.fillMaxWidth()) {
            if (momentos.isNotEmpty()) Momentos(m, momentos)
            Box(Modifier.fillMaxWidth().padding(top = if (momentos.isNotEmpty()) 252.dp else 70.dp)) {
                val forma = RoundedCornerShape(30.dp)
                Tarjeta(modifier = Modifier.background(if (LocalOscuro.current) LocalPaleta.current.portada else LocalPaleta.current.portadaClara, forma), radio = 30.dp) {
                    Column(Modifier.fillMaxWidth(0.60f).heightIn(min = 84.dp), Arrangement.Center) {
                        Text("Hola, ${nombre.trim().substringBefore(' ')}", style = MaterialTheme.typography.titleLarge)
                        Text(
                            when {
                                e.conexion == Conexion.SIN_CONEXION -> "No encuentro el servidor. Fuera de casa, activa la conexión en Ajustes."
                                e.conexion == Conexion.SESION_VENCIDA -> "Tu sesión venció. Vuelve a entrar desde Ajustes."
                                av.activo && av.de > 0 -> "Guardando ${av.puesto} de ${av.de}."
                                av.activo -> "Buscando fotos nuevas."
                                fallidos > 0 -> "$fallidos archivos no se pudieron respaldar. Revísalos."
                                pendientes > 0 -> "Tengo $pendientes archivos en espera."
                                a.carpetas.isEmpty() -> "Elige qué carpetas quieres que cuide."
                                a.ultimoRespaldo > 0 -> "Todo a salvo. Último respaldo ${hace(a.ultimoRespaldo)}."
                                else -> "Todo listo para tu primer respaldo."
                            },
                            Modifier.padding(top = 3.dp, bottom = 8.dp), color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        val (texto, color) = when (e.conexion) {
                            Conexion.COMPROBANDO -> "Conectando…" to MaterialTheme.colorScheme.outline
                            Conexion.CONECTADO -> "Conectado" to Verde
                            Conexion.SIN_CONEXION -> "Sin conexión" to MaterialTheme.colorScheme.error
                            Conexion.SESION_VENCIDA -> "Sesión vencida" to MaterialTheme.colorScheme.error
                        }
                        Row(Modifier.clip(CircleShape).clickable(onClickLabel = "Comprobar otra vez") { m.actualizarInicio() }.padding(vertical = 5.dp).padding(end = 10.dp), verticalAlignment = Alignment.CenterVertically) {
                            Punto(color)
                            Text(texto, Modifier.padding(start = 8.dp), style = MaterialTheme.typography.labelLarge)
                        }
                    }
                }
                Boxi(196.dp, Modifier.align(Alignment.BottomEnd).offset(x = 10.dp).layout { medible, limites ->
                    // Sobresale por arriba sin agrandar la tarjeta
                    val p = medible.measure(limites.copy(minHeight = 0, maxHeight = Constraints.Infinity))
                    layout(p.width, 100.dp.roundToPx()) { p.place(0, 100.dp.roundToPx() - p.height) }
                })
            }
        }

        if (a.carpetas.isEmpty()) BotonMarca("Elegir carpetas para respaldar", Modifier.fillMaxWidth()) { ir(3) }

        if (e.recientes.isNotEmpty()) {
            Encabezado("Recientes", "Ver todo") { galeria(Filtro.TODO) }
            LazyRow(Modifier.ignorarMargen(16.dp), contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                items(e.recientes, key = { it.id }) { x ->
                    AsyncImage(
                        m.api.vista(x.id), x.nombre, contentScale = ContentScale.Crop,
                        modifier = Modifier.size(108.dp, 122.dp).clip(RoundedCornerShape(24.dp)).background(MaterialTheme.colorScheme.surfaceVariant).clickable { m.visor.value = e.recientes to x.id },
                    )
                }
            }
        }

        Row(Modifier.height(IntrinsicSize.Min), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            val d = e.almacen
            Resumen(if (d != null && d.total > 0) d.usado.toFloat() / d.total else 0f, R.drawable.ic_disco, d?.let { tamano(it.usado) } ?: "—", d?.let { "de ${tamano(it.total)}" } ?: "Sin datos", Modifier.weight(1f).fillMaxHeight(), null)
            val total = e.conteo?.let { it.fotos + it.videos }
            Resumen(if ((total ?: 0) > 0) 1f else 0f, R.drawable.ic_listo, total?.let { miles(it) } ?: "—", if (total == 1) "archivo en tu nube" else "archivos en tu nube", Modifier.weight(1f).fillMaxHeight()) { galeria(Filtro.TODO) }
        }
    }
}

@Composable
private fun Momentos(m: Modelo, lista: List<Momento>) {
    val paginas = rememberPagerState { lista.size }
    LaunchedEffect(paginas.settledPage, lista) {
        if (lista.size > 1) {
            delay(6000)
            paginas.animateScrollToPage((paginas.settledPage + 1) % lista.size)
        }
    }
    Box(Modifier.fillMaxWidth().height(300.dp).clip(RoundedCornerShape(36.dp)).background(MaterialTheme.colorScheme.surfaceVariant)) {
        HorizontalPager(paginas, Modifier.fillMaxSize()) { p ->
            val x = lista.getOrNull(p) ?: return@HorizontalPager
            Box(Modifier.fillMaxSize().clickable(onClickLabel = "Ver las fotos") { m.visor.value = x.fotos to x.foto.id }) {
                AsyncImage(m.api.vista(x.foto.id), null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
                // Dos sombras simples: una sola con cuatro tramos hacía caer el dibujado del emulador
                Box(Modifier.fillMaxWidth().height(70.dp).background(Brush.verticalGradient(listOf(Color(0x66000000), Color.Transparent))))
                Box(Modifier.align(Alignment.BottomCenter).fillMaxWidth().height(190.dp).background(Brush.verticalGradient(listOf(Color.Transparent, Color(0xE6000000)))))
                Column(Modifier.align(Alignment.BottomStart).fillMaxWidth(0.62f).padding(start = 22.dp, bottom = 62.dp)) {
                    Text(x.titulo, color = Color.White, style = MaterialTheme.typography.headlineSmall)
                    Text(x.detalle, Modifier.padding(top = 3.dp), color = Color(0xFFE8EDF4))
                }
            }
        }
        if (lista.size > 1) {
            Row(Modifier.fillMaxWidth().padding(horizontal = 22.dp, vertical = 14.dp), Arrangement.spacedBy(6.dp)) {
                lista.indices.forEach { Box(Modifier.weight(1f).height(3.dp).clip(CircleShape).background(Color.White.copy(alpha = if (it <= paginas.currentPage) 1f else 0.4f))) }
            }
        }
    }
}

@Composable
private fun Encabezado(titulo: String, accion: String?, ir: () -> Unit) {
    Row(Modifier.fillMaxWidth().padding(start = 4.dp), verticalAlignment = Alignment.CenterVertically) {
        Text(titulo, Modifier.weight(1f), style = MaterialTheme.typography.titleLarge)
        if (accion != null) TextButton(ir) { Text(accion, style = MaterialTheme.typography.titleMedium) }
    }
}

@Composable
private fun Resumen(parte: Float, icono: Int, dato: String, detalle: String, modifier: Modifier, abrir: (() -> Unit)?) {
    Tarjeta(modifier = modifier, radio = 26.dp, relleno = 12.dp, abrir = abrir) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Anillo(parte, 52.dp, 6.dp) { Icon(painterResource(icono), null, Modifier.size(20.dp), tint = MaterialTheme.colorScheme.primary) }
            Column(Modifier.padding(start = 10.dp)) {
                Text(dato, style = MaterialTheme.typography.titleMedium)
                Text(detalle, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
    }
}

/** Deja que un carrusel llegue hasta los bordes de la pantalla pese al margen de la página. */
fun Modifier.ignorarMargen(margen: Dp) = layout { medible, limites ->
    val extra = margen.roundToPx()
    val p = medible.measure(limites.copy(minWidth = 0, maxWidth = limites.maxWidth + extra * 2))
    layout(limites.maxWidth, p.height) { p.place(-extra, 0) }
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
    var elegir by remember { mutableStateOf(false) }
    val contexto = LocalContext.current
    val pedir = rememberLauncherForActivityResult(ActivityResultContracts.RequestMultiplePermissions()) { m.revisarTelefono() }
    LifecycleResumeEffect(Unit) {
        m.revisarTelefono()
        onPauseOrDispose { }
    }
    fun n(e: String) = conteo.firstOrNull { it.estado == e }?.cantidad ?: 0
    val listos = n(EnCola.LISTO)
    val espera = n(EnCola.PENDIENTE)
    val malos = n(EnCola.ERROR)
    fun alternar(id: String) = m.cambiarAjustes { it.copy(carpetas = if (id in it.carpetas) it.carpetas - id else it.carpetas + id) }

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
        Column(Modifier.fillMaxWidth(), horizontalAlignment = Alignment.CenterHorizontally) {
            val parte = when {
                av.activo && av.de > 0 -> (av.puesto - 1 + if (av.total > 0) av.enviado.toFloat() / av.total else 0f) / av.de
                listos + espera + malos > 0 -> listos.toFloat() / (listos + espera + malos)
                else -> 0f
            }
            Anillo(parte, 256.dp, 14.dp) {
                Box(Modifier.size(214.dp).clip(CircleShape).background(LocalPaleta.current.foco), Alignment.BottomCenter) { Boxi(196.dp) }
            }
            Text(
                when {
                    av.activo && av.de > 0 -> "Guardando ${av.puesto} de ${av.de}"
                    av.activo -> "Buscando fotos nuevas"
                    a.carpetas.isEmpty() -> "Elige qué cuidar"
                    malos > 0 -> if (malos == 1) "1 archivo con problemas" else "$malos archivos con problemas"
                    espera > 0 -> if (espera == 1) "1 archivo en espera" else "$espera archivos en espera"
                    a.ultimoRespaldo > 0 -> "Todo a salvo"
                    else -> "Listo para empezar"
                },
                Modifier.padding(top = 12.dp), style = MaterialTheme.typography.headlineSmall, textAlign = TextAlign.Center,
            )
            Text(
                when {
                    av.activo && av.total > 0 -> "${av.nombre}, ${tamano(av.enviado)} de ${tamano(av.total)}"
                    av.activo -> "Un momento…"
                    a.carpetas.isEmpty() -> "Toca una carpeta del teléfono más abajo."
                    else -> "Último completo: ${hace(a.ultimoRespaldo)}"
                },
                Modifier.padding(top = 2.dp), color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = TextAlign.Center, maxLines = 2, overflow = TextOverflow.Ellipsis,
            )
            if (!av.activo) av.aviso?.let { Text(it, Modifier.padding(top = 4.dp), color = MaterialTheme.colorScheme.error, textAlign = TextAlign.Center) }
            if (listos + espera + malos > 0) {
                Text("$listos respaldados, $espera en espera, $malos con error", Modifier.padding(top = 4.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Spacer(Modifier.height(14.dp))
            if (av.activo) {
                Box(Modifier.height(50.dp).vidrio(LocalOscuro.current, CircleShape).clickable(role = Role.Button) { m.pausarRespaldo() }.padding(horizontal = 40.dp), Alignment.Center) {
                    Text("Pausar", style = MaterialTheme.typography.titleMedium)
                }
            } else {
                BotonMarca("Respaldar ahora", activo = permiso && a.carpetas.isNotEmpty()) { m.respaldarAhora() }
            }
        }
        if (permiso) {
            Encabezado("Carpetas del teléfono", if (carpetas.isEmpty()) null else "Elegir") { elegir = true }
            if (carpetas.isEmpty()) Text("No encontré fotos ni videos.", Modifier.padding(start = 4.dp))
            // Las elegidas van primero, según como estaban al abrir la pantalla
            val inicial = remember { a.carpetas }
            LazyRow(Modifier.ignorarMargen(16.dp), contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                items(carpetas.sortedByDescending { it.id in inicial }, key = { it.id }) { c ->
                    val marcada = c.id in a.carpetas
                    val forma = RoundedCornerShape(24.dp)
                    Box(
                        Modifier.size(124.dp).clip(forma).background(LocalPaleta.current.foco)
                            .then(if (marcada) Modifier.border(3.dp, DegradadoMarca, forma) else Modifier)
                            .toggleable(marcada, role = Role.Checkbox) { alternar(c.id) },
                    ) {
                        AsyncImage(c.portada, null, Modifier.fillMaxSize().padding(if (marcada) 3.dp else 0.dp).clip(RoundedCornerShape(if (marcada) 21.dp else 24.dp)), contentScale = ContentScale.Crop)
                        Column(Modifier.align(Alignment.BottomStart).fillMaxWidth().background(Brush.verticalGradient(listOf(Color.Transparent, Color(0xE6000000)))).padding(start = 12.dp, end = 8.dp, top = 26.dp, bottom = 9.dp)) {
                            Text(c.nombre, color = Color.White, style = MaterialTheme.typography.labelLarge, maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text(miles(c.cantidad), color = Color(0xFFE8EDF4), style = MaterialTheme.typography.bodySmall)
                        }
                        if (marcada) {
                            Box(Modifier.align(Alignment.TopEnd).padding(9.dp).size(26.dp).clip(CircleShape).background(DegradadoMarcaOscuro), Alignment.Center) {
                                Icon(painterResource(R.drawable.ic_listo), null, Modifier.size(18.dp), tint = Color.White)
                            }
                        }
                    }
                }
            }
            if (!ubicacion) {
                Tarjeta {
                    Text("Sin el permiso de ubicación de fotos, las copias no incluirán el lugar donde se tomaron.", style = MaterialTheme.typography.bodySmall)
                    TextButton({ pedir.launch(m.permisos()) }) { Text("Conceder permiso") }
                }
            }
        }
        Tarjeta {
            Interruptor("Respaldo automático", "Revisa cada 15 minutos aprox., cuando Android lo permite", a.automatico, permiso && a.carpetas.isNotEmpty(), R.drawable.ic_respaldo) { v -> m.cambiarAjustes { it.copy(automatico = v) } }
            Interruptor("Solo con Wi-Fi", null, a.soloWifi, icono = R.drawable.ic_wifi) { v -> m.cambiarAjustes { it.copy(soloWifi = v) } }
            Interruptor("Automático solo al cargar", null, a.soloCargando, icono = R.drawable.ic_rayo) { v -> m.cambiarAjustes { it.copy(soloCargando = v) } }
        }
        if (errores.isNotEmpty()) {
            Tarjeta("Archivos con problemas") {
                errores.forEach {
                    Text(it.nombre, fontWeight = FontWeight.Medium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    Text(it.error.orEmpty(), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(bottom = 8.dp))
                }
                Text("«Respaldar ahora» los intenta otra vez.", style = MaterialTheme.typography.bodySmall)
            }
        }
    }
    if (elegir) {
        AlertDialog(
            onDismissRequest = { elegir = false }, title = { Text("Carpetas a respaldar") },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState())) {
                    carpetas.forEach { c ->
                        val marcada = c.id in a.carpetas
                        Row(Modifier.fillMaxWidth().toggleable(marcada, role = Role.Checkbox) { alternar(c.id) }.padding(vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
                            Checkbox(marcada, null)
                            Text(c.nombre, Modifier.weight(1f).padding(horizontal = 12.dp), maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text(miles(c.cantidad), color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            },
            confirmButton = { TextButton({ elegir = false }) { Text("Listo") } },
        )
    }
}

@Composable
fun Interruptor(titulo: String, detalle: String?, valor: Boolean, activo: Boolean = true, icono: Int? = null, cambiar: (Boolean) -> Unit) {
    Row(Modifier.fillMaxWidth().padding(vertical = 4.dp), verticalAlignment = Alignment.CenterVertically) {
        if (icono != null) Icon(painterResource(icono), null, Modifier.padding(end = 14.dp).size(24.dp), tint = MaterialTheme.colorScheme.primary)
        Column(Modifier.weight(1f)) {
            Text(titulo, style = MaterialTheme.typography.titleMedium)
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
        Tarjeta("Elige tu tema") {
            Row(Modifier.fillMaxWidth(), Arrangement.spacedBy(12.dp)) {
                TemaOpcion("Azul", PaletaAzul, !a.rosa, Modifier.weight(1f)) { m.cambiarAjustes { it.copy(rosa = false) } }
                TemaOpcion("Rosa", PaletaRosa, a.rosa, Modifier.weight(1f)) { m.cambiarAjustes { it.copy(rosa = true) } }
            }
            Text("Se guarda solo en este teléfono.", Modifier.padding(top = 10.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Interruptor("Fondo oscuro", "Negro puro para pantallas OLED", a.oscuro, icono = R.drawable.ic_luna) { v -> m.cambiarAjustes { it.copy(oscuro = v) } }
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

@Composable
private fun TemaOpcion(nombre: String, p: Paleta, elegido: Boolean, modifier: Modifier, elegir: () -> Unit) {
    val forma = RoundedCornerShape(24.dp)
    Box(
        modifier.height(196.dp).clip(forma).background(p.foco).then(if (elegido) Modifier.border(3.dp, p.acento, forma) else Modifier)
            .selectable(elegido, role = Role.RadioButton, onClick = elegir),
    ) {
        Image(painterResource(p.busto), p.personaje, Modifier.align(Alignment.TopCenter).padding(top = 10.dp).height(150.dp), contentScale = ContentScale.Fit)
        Text(nombre, Modifier.align(Alignment.BottomCenter).padding(bottom = 10.dp), color = Color.White, style = MaterialTheme.typography.titleMedium)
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
