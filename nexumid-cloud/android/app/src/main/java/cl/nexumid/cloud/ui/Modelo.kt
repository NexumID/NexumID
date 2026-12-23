package cl.nexumid.cloud.ui

import android.app.Application
import android.net.Uri
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import cl.nexumid.cloud.NexumApp
import cl.nexumid.cloud.datos.Ajustes
import cl.nexumid.cloud.datos.Carpeta
import cl.nexumid.cloud.datos.EnCola
import cl.nexumid.cloud.datos.Medios
import cl.nexumid.cloud.datos.PorEstado
import cl.nexumid.cloud.red.Album
import cl.nexumid.cloud.red.Almacenamiento
import cl.nexumid.cloud.red.Conteo
import cl.nexumid.cloud.red.Direccion
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.ErrorServidor
import cl.nexumid.cloud.red.Fase
import cl.nexumid.cloud.red.Ficha
import cl.nexumid.cloud.red.Filtro
import cl.nexumid.cloud.red.Perfil
import cl.nexumid.cloud.red.Recuerdo
import cl.nexumid.cloud.red.Archivo
import cl.nexumid.cloud.red.Solicitud
import cl.nexumid.cloud.respaldo.Archivos
import cl.nexumid.cloud.respaldo.Respaldo
import cl.nexumid.cloud.respaldo.Transferencia
import coil.annotation.ExperimentalCoilApi
import coil.imageLoader
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.Job
import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.flatMapLatest
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.flowOf
import kotlinx.coroutines.flow.receiveAsFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.File
import java.io.IOException
import java.time.LocalDate

enum class Conexion { COMPROBANDO, CONECTADO, SIN_CONEXION, SESION_VENCIDA }

data class EstadoInicio(
    val conexion: Conexion = Conexion.COMPROBANDO, val version: String? = null,
    val almacen: Almacenamiento? = null, val conteo: Conteo? = null, val detalle: String? = null,
    val perfil: Perfil? = null, val recientes: List<Elemento> = emptyList(), val recuerdos: List<Recuerdo> = emptyList(),
)

data class EstadoGaleria(
    val filtro: Filtro = Filtro.TODO, val texto: String = "", val elementos: List<Elemento> = emptyList(),
    val album: Album? = null, val siguiente: String? = null, val cargando: Boolean = false, val cargado: Boolean = false, val error: String? = null,
)

@OptIn(ExperimentalCoroutinesApi::class)
class Modelo(aplicacion: Application) : AndroidViewModel(aplicacion) {
    private val app = aplicacion as NexumApp
    val api get() = app.immich
    val sesion = app.almacen.sesion
    val ajustes = app.almacen.ajustes
    val avance = Respaldo.avance
    val conexion get() = app.conexion

    val inicio = MutableStateFlow(EstadoInicio())
    val galeria = MutableStateFlow(EstadoGaleria())
    val personas = MutableStateFlow<List<Perfil>>(emptyList())
    val visor = MutableStateFlow<Pair<List<Elemento>, String>?>(null)
    val carpetas = MutableStateFlow<List<Carpeta>>(emptyList())
    val permiso = MutableStateFlow(app.medios.puedeLeer())
    val ubicacion = MutableStateFlow(app.medios.conservaUbicacion())
    val entrando = MutableStateFlow(false)
    val errorEntrada = MutableStateFlow<String?>(null)

    private val avisos = Channel<String>(Channel.BUFFERED)
    val mensajes = avisos.receiveAsFlow()

    val conteo: StateFlow<List<PorEstado>> = sesion.flatMapLatest { s ->
        if (s == null) flowOf(emptyList()) else app.base.cola().conteo(Medios.cuentaDe(s))
    }.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), emptyList())

    val errores: StateFlow<List<EnCola>> = sesion.flatMapLatest { s ->
        if (s == null) flowOf(emptyList()) else app.base.cola().errores(Medios.cuentaDe(s))
    }.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), emptyList())

    private var cargaInicio: Job? = null
    private var cargaCarpetas: Job? = null
    private var cargaGaleria: Job? = null

    fun permisos() = app.medios.permisos()
    fun ultimoServidor() = app.almacen.ultimoServidor()

    private fun explicar(e: Exception) = when (e) {
        is ErrorServidor, is Direccion.Invalida -> e.message.orEmpty()
        is IOException -> "No se pudo conectar. Revisa que el servidor esté encendido. Fuera de casa, activa «Conexión desde cualquier parte» en Ajustes."
        else -> "Error inesperado: ${e.javaClass.simpleName}"
    }

    fun entrar(servidor: String, correo: String, clave: String) {
        if (entrando.value) return
        entrando.value = true
        errorEntrada.value = null
        viewModelScope.launch {
            try {
                val url = Direccion.normalizar(servidor)
                if (!app.immich.responde(url)) throw IOException()
                app.almacen.guardarSesion(app.immich.entrar(url, correo, clave))
                Respaldo.programar(app, ajustes.value)
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                errorEntrada.value = explicar(e)
            } finally {
                entrando.value = false
            }
        }
    }

    @OptIn(ExperimentalCoilApi::class)
    fun salir() {
        viewModelScope.launch {
            Respaldo.detener(app)
            Archivos.cancelarTodo(app)
            if (app.almacen.nube.value != null) desconectarNube()
            try {
                app.immich.salir()
            } catch (e: CancellationException) {
                throw e
            } catch (_: Exception) {
                avisos.send("Sesión cerrada en el teléfono. El servidor no respondió para invalidarla.")
            }
            app.almacen.cambiar { it.copy(automatico = false, carpetas = emptySet(), ultimoRespaldo = 0) }
            app.almacen.guardarSesion(null)
            if (app.conexion.estado.value.activada) app.conexion.desactivar(olvidar = true)
            app.imageLoader.memoryCache?.clear()
            app.imageLoader.diskCache?.clear()
            inicio.value = EstadoInicio()
            galeria.value = EstadoGaleria()
            personas.value = emptyList()
            albumes.value = null
            visor.value = null
        }
    }

    fun actualizarInicio() {
        cargaInicio?.cancel()
        cargaInicio = viewModelScope.launch {
            inicio.update { it.copy(conexion = if (it.version == null) Conexion.COMPROBANDO else it.conexion, detalle = null) }
            try {
                val v = app.immich.version()
                val a = app.immich.almacenamiento()
                val c = app.immich.conteo()
                val p = app.immich.perfil()
                val r = app.immich.pagina(Filtro.TODO, "", null, 15).elementos
                inicio.update { EstadoInicio(Conexion.CONECTADO, v, a, c, null, p, r, it.recuerdos) }
                try {
                    val m = app.immich.recuerdos(LocalDate.now().toString())
                    inicio.update { it.copy(recuerdos = m) }
                } catch (e: ErrorServidor) {
                    // Los recuerdos son un extra: si fallan, el resto de Inicio sigue bien
                }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                val vencida = e is ErrorServidor && e.codigo == 401
                inicio.update { it.copy(conexion = if (vencida) Conexion.SESION_VENCIDA else Conexion.SIN_CONEXION, detalle = explicar(e)) }
            }
        }
    }

    fun abrirGaleria(filtro: Filtro = galeria.value.filtro, texto: String = galeria.value.texto, espera: Long = 0, album: Album? = galeria.value.album) {
        cargaGaleria?.cancel()
        val previo = galeria.value
        val igual = previo.filtro == filtro && previo.texto == texto && previo.album?.id == album?.id
        galeria.value = EstadoGaleria(filtro, texto, if (igual) previo.elementos else emptyList(), album, if (igual) previo.siguiente else null, cargando = true, cargado = igual && previo.cargado)
        cargaGaleria = viewModelScope.launch {
            delay(espera)
            pedir(null)
        }
    }

    fun masGaleria() {
        val g = galeria.value
        if (g.cargando || g.siguiente == null || g.error != null) return
        galeria.update { it.copy(cargando = true) }
        cargaGaleria = viewModelScope.launch { pedir(g.siguiente) }
    }

    fun reintentarGaleria() {
        if (galeria.value.elementos.isEmpty()) {
            abrirGaleria()
        } else {
            galeria.update { it.copy(error = null) }
            masGaleria()
        }
    }

    private suspend fun pedir(cursor: String?) {
        val g = galeria.value
        try {
            val p = app.immich.pagina(g.filtro, g.texto, cursor, album = g.album?.id)
            galeria.update {
                val lista = if (cursor == null) p.elementos else (it.elementos + p.elementos).distinctBy { e -> e.id }
                it.copy(elementos = lista, siguiente = p.siguiente, cargando = false, cargado = true, error = null)
            }
        } catch (e: CancellationException) {
            throw e
        } catch (e: Exception) {
            galeria.update { it.copy(cargando = false, cargado = true, error = explicar(e)) }
        }
    }

    fun favorito(e: Elemento) {
        viewModelScope.launch {
            try {
                app.immich.favorito(e.id, !e.favorito)
                fun List<Elemento>.con() = map { if (it.id == e.id) it.copy(favorito = !e.favorito) else it }
                galeria.update { g -> g.copy(elementos = g.elementos.con()) }
                inicio.update { i -> i.copy(recientes = i.recientes.con(), recuerdos = i.recuerdos.map { it.copy(elementos = it.elementos.con()) }) }
                visor.update { v -> v?.copy(first = v.first.con()) }
            } catch (x: CancellationException) {
                throw x
            } catch (x: Exception) {
                avisos.send(explicar(x))
            }
        }
    }

    // ---------- Álbumes ----------

    val albumes = MutableStateFlow<List<Album>?>(null)
    val errorAlbumes = MutableStateFlow<String?>(null)
    val compartirFoto = MutableStateFlow<Pair<File, String>?>(null)

    fun cargarAlbumes() {
        viewModelScope.launch {
            try {
                albumes.value = app.immich.albumes()
                errorAlbumes.value = null
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                errorAlbumes.value = explicar(e)
            }
        }
    }

    fun crearAlbum(nombre: String, foto: Elemento?, listo: (String?) -> Unit) =
        cambio("Álbum «${nombre.trim()}» creado", listo) {
            app.immich.crearAlbum(nombre, listOfNotNull(foto?.id))
            cargarAlbumes()
        }

    private fun accionAlbum(accion: suspend () -> String) {
        viewModelScope.launch {
            try {
                val t = accion()
                cargarAlbumes()
                avisos.send(t)
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                avisos.send(explicar(e))
            }
        }
    }

    fun agregarAlAlbum(a: Album, e: Elemento) = accionAlbum {
        if (app.immich.agregarAlAlbum(a.id, e.id)) "Agregada a «${a.nombre}»" else "Ya estaba en «${a.nombre}»"
    }

    fun quitarDelAlbum(a: Album, e: Elemento) = accionAlbum {
        app.immich.quitarDelAlbum(a.id, e.id)
        galeria.update { g -> if (g.album?.id == a.id) g.copy(elementos = g.elementos.filter { it.id != e.id }) else g }
        visor.value = null
        "Quitada del álbum. Sigue en tu galería."
    }

    fun eliminarAlbum(a: Album) = accionAlbum {
        app.immich.eliminarAlbum(a.id)
        abrirGaleria(Filtro.TODO, "", album = null)
        "Álbum eliminado. Las fotos siguen en tu galería."
    }

    suspend fun ficha(e: Elemento): Ficha? = try {
        app.immich.ficha(e.id)
    } catch (x: CancellationException) {
        throw x
    } catch (_: Exception) {
        null
    }

    /** Baja el original a una carpeta temporal y lo ofrece a otras apps. */
    fun compartir(e: Elemento) {
        viewModelScope.launch {
            avisos.send("Preparando ${e.nombre}…")
            try {
                compartirFoto.value = temporal(e.nombre) { app.immich.original(e.id) } to (e.mime ?: if (e.esVideo) "video/*" else "image/*")
            } catch (x: CancellationException) {
                throw x
            } catch (x: Exception) {
                avisos.send("No se pudo compartir. " + explicar(x))
            }
        }
    }

    private suspend fun temporal(nombre: String, abrir: suspend () -> okhttp3.Response): File = withContext(Dispatchers.IO) {
        val dir = File(app.cacheDir, "abrir").apply { deleteRecursively(); mkdirs() }
        val f = File(dir, nombre.replace(Regex("[/\\\\]"), "_"))
        abrir().use { r -> f.outputStream().use { s -> r.body!!.byteStream().copyTo(s) } }
        f
    }

    fun cargarPersonas() {
        viewModelScope.launch {
            try {
                personas.value = app.immich.personas()
            } catch (e: CancellationException) {
                throw e
            } catch (_: Exception) {
                personas.value = emptyList()
            }
        }
    }

    /** Ejecuta un cambio de cuenta y entrega null si salió bien, o el motivo del error. */
    private fun cambio(exito: String, listo: (String?) -> Unit, accion: suspend () -> Unit) {
        viewModelScope.launch {
            try {
                accion()
                listo(null)
                avisos.send(exito)
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                listo(explicar(e))
            }
        }
    }

    fun crearPersona(nombre: String, correo: String, clave: String, listo: (String?) -> Unit) =
        cambio("Cuenta creada para ${nombre.trim()}", listo) {
            app.immich.crearPersona(nombre, correo, clave)
            cargarPersonas()
        }

    fun cambiarClave(actual: String, nueva: String, listo: (String?) -> Unit) =
        cambio("Clave actualizada", listo) { app.immich.cambiarClave(actual, nueva) }

    fun descargar(e: Elemento) {
        viewModelScope.launch {
            avisos.send("Descargando ${e.nombre}…")
            try {
                app.medios.descargar(e, app.immich)
                avisos.send("Original guardado en Descargas/NexumID Cloud")
            } catch (x: CancellationException) {
                throw x
            } catch (x: Exception) {
                avisos.send("No se descargó. " + explicar(x))
            }
        }
    }

    fun revisarTelefono() {
        permiso.value = app.medios.puedeLeer()
        ubicacion.value = app.medios.conservaUbicacion()
        cargaCarpetas?.cancel()
        cargaCarpetas = viewModelScope.launch {
            // Recién concedido el permiso, Android puede tardar en mostrar todas las fotos: se insiste algo más de un minuto
            for (espera in longArrayOf(0, 1500, 4000, 8000, 10_000, 15_000, 30_000)) {
                delay(espera)
                carpetas.value = app.medios.carpetas()
            }
        }
    }

    fun cambiarAjustes(f: (Ajustes) -> Ajustes) {
        val antes = ajustes.value
        app.almacen.cambiar(f)
        val a = ajustes.value
        if (a.automatico != antes.automatico || a.soloWifi != antes.soloWifi || a.soloCargando != antes.soloCargando) {
            Respaldo.programar(app, a)
        }
        if (antes.carpetas - a.carpetas != emptySet<String>()) {
            // Al quitar una carpeta se rehace la cola; lo ya respaldado se conserva
            val s = sesion.value ?: return
            viewModelScope.launch { app.base.cola().vaciarPendientes(Medios.cuentaDe(s)) }
        }
    }

    fun respaldarAhora() {
        val s = sesion.value ?: return
        viewModelScope.launch {
            app.base.cola().reintentar(Medios.cuentaDe(s))
            Respaldo.ahora(app, ajustes.value)
        }
    }

    fun pausarRespaldo() {
        Respaldo.pausar(app, ajustes.value)
        avisos.trySend(if (ajustes.value.automatico) "En pausa. El automático vuelve en una hora." else "En pausa. Toca «Respaldar ahora» para seguir.")
    }

    suspend fun servidorResponde(): Boolean = try {
        app.immich.responde(Direccion.normalizar(ultimoServidor()))
    } catch (_: Direccion.Invalida) {
        false
    }

    // ---------- Archivos (Nextcloud) ----------

    val cuentaNube = app.almacen.nube
    val usados = app.almacen.usados
    val archivos = MutableStateFlow(EstadoArchivos())
    val abrirPagina = MutableStateFlow<String?>(null)
    val abrirArchivo = MutableStateFlow<Pair<File, String>?>(null)
    val transferencias: StateFlow<List<Transferencia>> = Archivos.lista(app).stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), emptyList())
    private var conexionNube: Job? = null
    private var cargaArchivos: Job? = null

    init {
        viewModelScope.launch {
            conexion.estado.map { it.fase == Fase.LISTA }.distinctUntilChanged().collect { if (it && sesion.value != null && inicio.value.conexion != Conexion.CONECTADO) actualizarInicio() }
        }
        viewModelScope.launch { app.cambiosNube.collect { if (it > 0 && cuentaNube.value != null) listar() } }
    }

    fun servidorNubeSugerido() = sesion.value?.servidor?.takeIf { !it.isHttps }?.let { "${it.host}:8080" }.orEmpty()

    fun vistaArchivo(id: String) = app.nube.vista(id)

    /** Abre la página oficial de Nextcloud en el navegador y espera la autorización. */
    fun conectarNube(servidor: String) {
        conexionNube?.cancel()
        archivos.update { it.copy(conectando = true, error = null) }
        conexionNube = viewModelScope.launch {
            try {
                val s: Solicitud = app.nube.solicitar(Direccion.normalizar(servidor))
                abrirPagina.value = s.paginaEntrada
                val fin = System.currentTimeMillis() + 15 * 60_000
                while (System.currentTimeMillis() < fin) {
                    delay(2500)
                    val c = try {
                        app.nube.consultar(s)
                    } catch (_: IOException) {
                        null // corte breve de red: se sigue esperando
                    }
                    if (c != null) {
                        app.almacen.guardarNube(c)
                        archivos.value = EstadoArchivos()
                        listar("")
                        return@launch
                    }
                }
                archivos.update { it.copy(conectando = false, error = "Se acabó el tiempo para autorizar. Inténtalo otra vez.") }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                archivos.update { it.copy(conectando = false, error = explicar(e)) }
            }
        }
    }

    fun cancelarConexion() {
        conexionNube?.cancel()
        archivos.value = EstadoArchivos()
    }

    suspend fun desconectarNube() {
        try {
            app.nube.revocar()
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            avisos.send("Archivos desconectado. Puedes borrar el acceso desde Nextcloud, en Seguridad.")
        }
        app.almacen.guardarNube(null)
        archivos.value = EstadoArchivos()
    }

    fun pedirDesconexionNube() {
        viewModelScope.launch {
            Archivos.cancelarTodo(app)
            desconectarNube()
        }
    }

    fun listar(ruta: String = archivos.value.ruta) {
        cargaArchivos?.cancel()
        val misma = archivos.value.ruta == ruta
        archivos.update { it.copy(ruta = ruta, lista = if (misma) it.lista else null, cargando = true, error = null) }
        cargaArchivos = viewModelScope.launch {
            try {
                val l = app.nube.listar(ruta)
                archivos.update { it.copy(lista = l, cargando = false) }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                archivos.update { it.copy(cargando = false, error = explicar(e)) }
            }
        }
    }

    private fun accionNube(exito: String?, accion: suspend () -> Unit) {
        viewModelScope.launch {
            try {
                accion()
                exito?.let { avisos.send(it) }
                listar()
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                avisos.send(explicar(e))
            }
        }
    }

    private fun unir(carpeta: String, nombre: String) = if (carpeta.isEmpty()) nombre else "$carpeta/$nombre"

    fun crearCarpeta(nombre: String) = archivos.value.ruta.let { r -> accionNube(null) { app.nube.crearCarpeta(unir(r, nombre.trim())) } }
    fun renombrar(a: Archivo, nombre: String) = accionNube(null) { app.nube.mover(a.ruta, unir(a.padre, nombre.trim())) }
    fun eliminar(a: Archivo) = accionNube("«${a.nombre}» quedó en la papelera de Nextcloud") { app.nube.eliminar(a.ruta) }

    fun tomar(a: Archivo?, copiar: Boolean = false) = archivos.update { it.copy(tomado = a, copiar = copiar) }

    fun pegar() {
        val e = archivos.value
        val a = e.tomado ?: return
        if (a.carpeta && (e.ruta == a.ruta || e.ruta.startsWith(a.ruta + "/"))) {
            avisos.trySend("No se puede poner una carpeta dentro de sí misma.")
            return
        }
        tomar(null)
        accionNube(if (e.copiar) "Copiado" else "Movido") {
            if (e.copiar) app.nube.copiar(a.ruta, unir(e.ruta, app.nube.nombreLibre(e.ruta, a.nombre))) else app.nube.mover(a.ruta, unir(e.ruta, a.nombre))
        }
    }

    fun subir(lista: List<Uri>) {
        val ruta = archivos.value.ruta
        viewModelScope.launch(Dispatchers.IO) { lista.forEach { Archivos.subir(app, it, ruta) } }
    }

    fun bajar(a: Archivo) = Archivos.bajar(app, a)
    fun cancelarTransferencia(t: Transferencia) { Archivos.cancelar(app, t.id) }
    fun limpiarTransferencias() { Archivos.limpiar(app) }

    /** Copia temporal para verlo con otra app. Los APK y archivos grandes van a Descargas. */
    fun ver(a: Archivo) {
        if (a.nombre.endsWith(".apk", true) || a.tamano > 100L * 1024 * 1024) {
            bajar(a)
            avisos.trySend("Se guardará en Descargas/NexumID Cloud para que lo abras desde ahí.")
            return
        }
        viewModelScope.launch {
            avisos.send("Abriendo ${a.nombre}…")
            try {
                abrirArchivo.value = temporal(a.nombre) { app.nube.abrir(a.ruta) } to (a.mime ?: "*/*")
                app.almacen.cambiarUsados { l -> listOf(a) + l.filter { it.ruta != a.ruta } }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                // Si lo movieron o borraron, deja de ofrecerse en «Últimos usados»
                if (e is ErrorServidor && e.codigo == 404) app.almacen.cambiarUsados { l -> l.filter { it.ruta != a.ruta } }
                avisos.send(explicar(e))
            }
        }
    }

    fun avisar(t: String) { avisos.trySend(t) }

    fun compartir(a: Archivo, clave: String, dias: Long, listo: (String?, String?) -> Unit) {
        viewModelScope.launch {
            try {
                listo(app.nube.compartir(a.ruta, clave, LocalDate.now().plusDays(dias).toString()), null)
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                listo(null, explicar(e))
            }
        }
    }
}

data class EstadoArchivos(
    val conectando: Boolean = false, val ruta: String = "", val lista: List<Archivo>? = null, val cargando: Boolean = false,
    val error: String? = null, val tomado: Archivo? = null, val copiar: Boolean = false,
)
