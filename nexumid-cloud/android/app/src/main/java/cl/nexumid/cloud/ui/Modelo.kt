package cl.nexumid.cloud.ui

import android.app.Application
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import cl.nexumid.cloud.NexumApp
import cl.nexumid.cloud.datos.Ajustes
import cl.nexumid.cloud.datos.Carpeta
import cl.nexumid.cloud.datos.EnCola
import cl.nexumid.cloud.datos.Medios
import cl.nexumid.cloud.datos.PorEstado
import cl.nexumid.cloud.red.Almacenamiento
import cl.nexumid.cloud.red.Conteo
import cl.nexumid.cloud.red.Direccion
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.ErrorServidor
import cl.nexumid.cloud.red.Filtro
import cl.nexumid.cloud.red.Perfil
import cl.nexumid.cloud.red.Recuerdo
import cl.nexumid.cloud.respaldo.Respaldo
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
import kotlinx.coroutines.flow.flatMapLatest
import kotlinx.coroutines.flow.flowOf
import kotlinx.coroutines.flow.receiveAsFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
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
    val siguiente: String? = null, val cargando: Boolean = false, val cargado: Boolean = false, val error: String? = null,
)

@OptIn(ExperimentalCoroutinesApi::class)
class Modelo(aplicacion: Application) : AndroidViewModel(aplicacion) {
    private val app = aplicacion as NexumApp
    val api get() = app.immich
    val sesion = app.almacen.sesion
    val ajustes = app.almacen.ajustes
    val avance = Respaldo.avance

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
    private var cargaGaleria: Job? = null

    fun permisos() = app.medios.permisos()
    fun ultimoServidor() = app.almacen.ultimoServidor()

    private fun explicar(e: Exception) = when (e) {
        is ErrorServidor, is Direccion.Invalida -> e.message.orEmpty()
        is IOException -> "No se pudo conectar. Revisa que estés en el Wi-Fi de la casa y que el servidor esté encendido."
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
            try {
                app.immich.salir()
            } catch (e: CancellationException) {
                throw e
            } catch (_: Exception) {
                avisos.send("Sesión cerrada en el teléfono. El servidor no respondió para invalidarla.")
            }
            app.almacen.cambiar { it.copy(automatico = false, carpetas = emptySet(), ultimoRespaldo = 0) }
            app.almacen.guardarSesion(null)
            app.imageLoader.memoryCache?.clear()
            app.imageLoader.diskCache?.clear()
            inicio.value = EstadoInicio()
            galeria.value = EstadoGaleria()
            personas.value = emptyList()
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

    fun abrirGaleria(filtro: Filtro = galeria.value.filtro, texto: String = galeria.value.texto, espera: Long = 0) {
        cargaGaleria?.cancel()
        val previo = galeria.value
        val igual = previo.filtro == filtro && previo.texto == texto
        galeria.value = EstadoGaleria(filtro, texto, if (igual) previo.elementos else emptyList(), if (igual) previo.siguiente else null, cargando = true, cargado = igual && previo.cargado)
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
            val p = app.immich.pagina(g.filtro, g.texto, cursor)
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
        viewModelScope.launch { carpetas.value = app.medios.carpetas() }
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

    fun detenerRespaldo() {
        Respaldo.detener(app)
        app.almacen.cambiar { it.copy(automatico = false) }
    }
}
