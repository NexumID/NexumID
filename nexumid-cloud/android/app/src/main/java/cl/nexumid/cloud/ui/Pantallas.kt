package cl.nexumid.cloud.ui

import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.text.format.DateUtils
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.painter.Painter
import androidx.compose.ui.graphics.vector.rememberVectorPainter
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.LifecycleResumeEffect
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import cl.nexumid.cloud.BuildConfig
import cl.nexumid.cloud.R
import cl.nexumid.cloud.datos.EnCola
import cl.nexumid.cloud.red.Filtro

@Composable
fun Raiz(m: Modelo) {
    val sesion by m.sesion.collectAsStateWithLifecycle()
    if (sesion == null) {
        Scaffold { p -> Box(Modifier.padding(p)) { Entrada(m) } }
        return
    }
    var pestana by rememberSaveable { mutableIntStateOf(0) }
    var visor by rememberSaveable { mutableStateOf<String?>(null) }
    val avisos = remember { SnackbarHostState() }
    LaunchedEffect(Unit) { m.mensajes.collect { avisos.showSnackbar(it) } }

    Box(Modifier.fillMaxSize()) {
        Scaffold(
            bottomBar = {
                NavigationBar {
                    val casa = rememberVectorPainter(Icons.Filled.Home)
                    val ajuste = rememberVectorPainter(Icons.Filled.Settings)
                    listOf<Pair<String, Painter>>(
                        "Inicio" to casa, "Galería" to painterResource(R.drawable.ic_galeria),
                        "Archivos" to painterResource(R.drawable.ic_carpeta),
                        "Respaldos" to painterResource(R.drawable.ic_mono), "Ajustes" to ajuste,
                    ).forEachIndexed { i, (t, ico) ->
                        NavigationBarItem(
                            selected = pestana == i, onClick = { pestana = i },
                            icon = { Icon(ico, null, Modifier.size(24.dp)) },
                            label = { Text(t, maxLines = 1, fontSize = 11.sp) },
                        )
                    }
                }
            },
        ) { p ->
            Box(Modifier.padding(p).fillMaxSize()) {
                when (pestana) {
                    0 -> Inicio(m, { f -> m.abrirGaleria(f, ""); pestana = 1 }, { pestana = it })
                    1 -> Galeria(m) { visor = it }
                    2 -> Archivos()
                    3 -> Respaldos(m)
                    else -> AjustesPantalla(m)
                }
            }
        }
        visor?.let { id -> Visor(m, id) { visor = null } }
        SnackbarHost(avisos, Modifier.align(Alignment.BottomCenter).safeDrawingPadding().padding(bottom = 80.dp))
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
        Modifier.fillMaxSize().imePadding().verticalScroll(rememberScrollState()).padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
    ) {
        Icon(painterResource(R.drawable.ic_marca), null, Modifier.size(150.dp), tint = Color.Unspecified)
        Marca(32.sp)
        Text("by Smartboxconnect", color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(top = 2.dp, bottom = 28.dp))
        val ancho = Modifier.fillMaxWidth().widthIn(max = 460.dp)
        OutlinedTextField(
            servidor, { servidor = it }, ancho, label = { Text("Servidor") }, placeholder = { Text("192.168.1.6:2283") },
            singleLine = true, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Uri, imeAction = ImeAction.Next),
        )
        Spacer(Modifier.height(10.dp))
        OutlinedTextField(
            correo, { correo = it }, ancho, label = { Text("Correo") }, singleLine = true,
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email, imeAction = ImeAction.Next),
        )
        Spacer(Modifier.height(10.dp))
        OutlinedTextField(
            clave, { clave = it }, ancho, label = { Text("Clave") }, singleLine = true,
            visualTransformation = PasswordVisualTransformation(),
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password, imeAction = ImeAction.Done),
            keyboardActions = KeyboardActions(onDone = { ir() }),
        )
        error?.let { Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(top = 12.dp)) }
        Spacer(Modifier.height(20.dp))
        Button(::ir, ancho.height(52.dp), enabled = listo) {
            if (ocupado) CircularProgressIndicator(Modifier.size(22.dp), strokeWidth = 2.dp) else Text("Entrar")
        }
        Text(
            "Usa la cuenta que creaste en tu servidor de fotos.",
            style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(top = 14.dp),
        )
    }
}

@Composable
private fun Pagina(titulo: String?, contenido: @Composable () -> Unit) {
    Column(
        Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 16.dp, vertical = 14.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        if (titulo != null) Text(titulo, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        contenido()
    }
}

private fun hace(ms: Long): String =
    if (ms == 0L) "Aún no se ha completado ninguno" else DateUtils.getRelativeTimeSpanString(ms, System.currentTimeMillis(), DateUtils.MINUTE_IN_MILLIS).toString()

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
    Pagina(null) {
        Column {
            Marca(28.sp)
            Text("Hola, ${s?.nombre.orEmpty()}", color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Tarjeta("Servidor") {
            val (texto, color) = when (e.conexion) {
                Conexion.COMPROBANDO -> "Comprobando…" to MaterialTheme.colorScheme.outline
                Conexion.CONECTADO -> "Conectado" to Color(0xFF2BD98A)
                Conexion.SIN_CONEXION -> "Sin conexión" to MaterialTheme.colorScheme.error
                Conexion.SESION_VENCIDA -> "Sesión vencida" to MaterialTheme.colorScheme.error
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(Modifier.size(11.dp).clip(CircleShape).background(color))
                Text(texto, Modifier.padding(start = 10.dp).weight(1f), fontWeight = FontWeight.Medium)
                TextButton({ m.actualizarInicio() }) { Text("Actualizar") }
            }
            Text(s?.servidor.toString().trimEnd('/'), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            e.detalle?.let { Text(it, style = MaterialTheme.typography.bodySmall, modifier = Modifier.padding(top = 6.dp)) }
        }
        e.almacen?.let { d ->
            Tarjeta("Almacenamiento") {
                LinearProgressIndicator(progress = { if (d.total > 0) d.usado.toFloat() / d.total else 0f }, modifier = Modifier.fillMaxWidth().height(8.dp).clip(CircleShape))
                Row(Modifier.fillMaxWidth().padding(top = 10.dp), Arrangement.SpaceBetween) {
                    Text("${tamano(d.usado)} usados")
                    Text("${tamano(d.libre)} libres", color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }
        Tarjeta("Respaldo del teléfono") {
            val pendientes = conteo.firstOrNull { it.estado == EnCola.PENDIENTE }?.cantidad ?: 0
            Text(
                when {
                    av.activo -> "Respaldando: ${av.nombre}"
                    pendientes > 0 -> "$pendientes archivos en espera"
                    a.automatico -> "Automático activado"
                    else -> "Automático desactivado"
                },
                maxLines = 1, overflow = TextOverflow.Ellipsis,
            )
            Text("Último completo: ${hace(a.ultimoRespaldo)}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Acceso("Galería", e.conteo?.let { "${it.fotos} fotos" }, Modifier.weight(1f)) { galeria(Filtro.TODO) }
            Acceso("Videos", e.conteo?.let { "${it.videos} videos" }, Modifier.weight(1f)) { galeria(Filtro.VIDEOS) }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Acceso("Favoritos", null, Modifier.weight(1f)) { galeria(Filtro.FAVORITOS) }
            Acceso("Respaldos", null, Modifier.weight(1f)) { ir(3) }
        }
    }
}

@Composable
private fun Acceso(titulo: String, detalle: String?, modifier: Modifier, abrir: () -> Unit) {
    Tarjeta(null, modifier.clip(androidx.compose.foundation.shape.RoundedCornerShape(20.dp)).clickable(onClick = abrir)) {
        Text(titulo, fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary)
        Text(detalle ?: "Abrir", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun Archivos() = Pagina("Archivos") {
    Tarjeta("Todavía no disponible") {
        Text("Esta sección usará Nextcloud en tu servidor. Se conectará en una próxima versión de la app, cuando Nextcloud esté instalado y probado.")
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
                Row(Modifier.padding(top = 12.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    Button({ pedir.launch(m.permisos()) }) { Text("Permitir") }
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
                Button({ m.respaldarAhora() }, enabled = permiso && a.carpetas.isNotEmpty()) { Text("Respaldar ahora") }
                if (a.carpetas.isEmpty()) Text("Elige al menos una carpeta más abajo.", style = MaterialTheme.typography.bodySmall)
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
    var confirmar by remember { mutableStateOf(false) }
    Pagina("Ajustes") {
        Tarjeta("Cuenta") {
            Text(s?.nombre.orEmpty(), fontWeight = FontWeight.Medium)
            Text(s?.correo.orEmpty(), color = MaterialTheme.colorScheme.onSurfaceVariant)
            Text(s?.servidor.toString().trimEnd('/'), color = MaterialTheme.colorScheme.onSurfaceVariant)
            if (s?.servidor?.isHttps == false) {
                Text("Conexión local sin cifrar. Úsala solo en el Wi-Fi de tu casa.", style = MaterialTheme.typography.bodySmall, modifier = Modifier.padding(top = 6.dp))
            }
            OutlinedButton({ confirmar = true }, Modifier.padding(top = 12.dp)) { Text("Cerrar sesión") }
        }
        Tarjeta("Apariencia") {
            Interruptor("Tema oscuro", "Negro puro para pantallas OLED", a.oscuro) { v -> m.cambiarAjustes { it.copy(oscuro = v) } }
        }
        Tarjeta("Acerca de") {
            Text("NexumID Cloud ${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})")
            Text("by Smartboxconnect", color = MaterialTheme.colorScheme.onSurfaceVariant)
            Text("Servidor de fotos: Immich ${e.version ?: "—"}", color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
    if (confirmar) {
        AlertDialog(
            onDismissRequest = { confirmar = false },
            title = { Text("¿Cerrar sesión?") },
            text = { Text("Se detiene el respaldo automático. Tus fotos siguen en el servidor y en el teléfono.") },
            confirmButton = { TextButton({ confirmar = false; m.salir() }) { Text("Cerrar sesión") } },
            dismissButton = { TextButton({ confirmar = false }) { Text("Cancelar") } },
        )
    }
}
