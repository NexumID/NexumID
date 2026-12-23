package cl.nexumid.cloud.red

import android.content.Context
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.NetworkCapabilities
import android.os.Build
import cl.nexumid.cloud.BuildConfig
import cl.nexumid.cloud.datos.Almacen
import cl.nexumid.puente.puente.Puente
import cl.nexumid.puente.puente.Telefono
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.io.IOException
import java.net.InetAddress
import java.net.InetSocketAddress
import java.net.NetworkInterface
import java.net.Socket
import java.net.SocketAddress
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger
import javax.net.SocketFactory

enum class Fase { APAGADA, INICIANDO, AUTORIZAR, LISTA, ERROR }
data class EstadoConexion(val activada: Boolean, val fase: Fase = Fase.APAGADA, val pagina: String? = null, val error: String? = null, val directa: Boolean? = null)

/**
 * Conexión desde cualquier parte. En casa habla directo con el servidor; fuera, pasa por la
 * red privada integrada (tsnet), que solo se enciende cuando hace falta.
 */
class Conexion(private val c: Context, private val almacen: Almacen) {
    private val alcance = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val _estado = MutableStateFlow(EstadoConexion(almacen.conexionActivada))
    val estado: StateFlow<EstadoConexion> = _estado
    var alCambiarRed: () -> Unit = {}

    private val candado = Any()
    /** true = directo, false = por el puente, null = hay que averiguarlo. */
    @Volatile private var directo: Boolean? = null
    private val abiertas = AtomicInteger(0)
    @Volatile private var ultimoUso = 0L
    @Volatile private var visible = false
    private var vigia = false
    private val cm = c.getSystemService(ConnectivityManager::class.java)

    @Volatile private var redActual = "" to ""
    @Volatile private var cargado = false

    /** El motor de red se carga en memoria solo si se usa. */
    private fun cargar() = synchronized(candado) {
        if (cargado) return@synchronized
        Puente.preparar(
            object : Telefono {
                override fun interfaces() = leerInterfaces()
                override fun leer(clave: String) = almacen.leerSecreto("red_$clave")
                override fun guardar(clave: String, valor: String) = almacen.guardarSecreto("red_$clave", valor)
            },
            File(c.filesDir, "red").apply { mkdirs() }.path,
            "nexumid-" + Build.MODEL.lowercase().replace(Regex("[^a-z0-9]+"), "-").trim('-').take(40),
            BuildConfig.CONTROL,
        )
        cargado = true
        Puente.cambioRed(redActual.first, redActual.second)
    }

    init {
        cm.registerDefaultNetworkCallback(object : ConnectivityManager.NetworkCallback() {
            private var red: Network? = null
            override fun onLinkPropertiesChanged(n: Network, p: LinkProperties) {
                val nueva = n != red
                red = n
                val puerta = p.routes.firstOrNull { it.isDefaultRoute && it.gateway != null }?.gateway?.hostAddress.orEmpty()
                redActual = p.interfaceName.orEmpty() to puerta
                if (cargado) alcance.launch { Puente.cambioRed(redActual.first, redActual.second) }
                if (nueva) otraRed()
            }

            override fun onLost(n: Network) {
                red = null
                otraRed()
            }
        })
    }

    private fun otraRed() {
        directo = null
        _estado.update { it.copy(directa = null) }
        // Las conexiones guardadas pertenecen a la red anterior
        alcance.launch { alCambiarRed() }
    }

    fun enPantalla(si: Boolean) {
        visible = si
        ultimoUso = System.currentTimeMillis()
    }

    fun activar() {
        almacen.conexionActivada = true
        _estado.update { EstadoConexion(true, Fase.INICIANDO) }
        directo = null
        encender()
    }

    fun desactivar(olvidar: Boolean) {
        almacen.conexionActivada = false
        _estado.value = EstadoConexion(false)
        directo = null
        alcance.launch {
            if (olvidar) {
                cargar()
                runCatching { Puente.olvidar() }
                almacen.borrarSecretos("red_")
            }
            if (cargado) Puente.detener()
            alCambiarRed()
        }
    }

    /** Enciende el puente y sigue su estado hasta que se apague por falta de uso. */
    private fun encender() {
        synchronized(candado) {
            ultimoUso = System.currentTimeMillis()
            if (vigia) return
            vigia = true
        }
        alcance.launch {
            try {
                cargar()
                Puente.iniciar()
                while (_estado.value.activada) {
                    leerEstado()
                    val quieto = System.currentTimeMillis() - ultimoUso
                    val esperando = _estado.value.fase == Fase.AUTORIZAR
                    // Fuera de pantalla y sin transferencias se apaga, para cuidar la batería
                    if (!visible && abiertas.get() == 0 && quieto > (if (esperando) 15 * 60_000 else 90_000)) break
                    delay(if (_estado.value.fase == Fase.LISTA) 5000 else 700)
                }
            } catch (e: Exception) {
                android.util.Log.w("NexumRed", "No inició", e)
                _estado.update { it.copy(fase = Fase.ERROR, error = e.message) }
            } finally {
                synchronized(candado) { vigia = false }
                if (cargado) Puente.detener()
                if (_estado.value.fase != Fase.ERROR) _estado.update { it.copy(fase = Fase.APAGADA, pagina = null) }
            }
        }
    }

    private fun leerEstado() {
        val j = JSONObject(Puente.estado())
        if (BuildConfig.CONTROL.isNotEmpty()) android.util.Log.i("NexumRed", j.toString())
        val pagina = j.optString("url").takeIf { u -> u.startsWith("https://login.tailscale.com/") || (BuildConfig.CONTROL.isNotEmpty() && u.startsWith(BuildConfig.CONTROL)) }
        // La prueba automática lee de aquí el código para aprobar el teléfono
        if (BuildConfig.CONTROL.isNotEmpty() && pagina != null) File(c.filesDir, "pagina.txt").writeText(pagina)
        val fase = when (j.optString("estado")) {
            "Running" -> Fase.LISTA
            "NeedsLogin" -> if (pagina != null) Fase.AUTORIZAR else Fase.INICIANDO
            "NeedsMachineAuth" -> Fase.AUTORIZAR
            else -> Fase.INICIANDO
        }
        _estado.update { if (it.activada) it.copy(fase = fase, pagina = pagina, error = j.optString("error").ifEmpty { null }) else it }
    }

    private fun esperarPuente() {
        encender()
        val fin = System.currentTimeMillis() + 25_000
        while (System.currentTimeMillis() < fin) {
            when (_estado.value.fase) {
                Fase.LISTA -> if (Puente.puerto() > 0) return
                Fase.AUTORIZAR -> throw IOException("Falta autorizar la conexión desde cualquier parte.")
                Fase.ERROR -> { _estado.update { it.copy(fase = Fase.INICIANDO) }; throw IOException("La conexión privada no pudo iniciar.") }
                else -> Unit
            }
            Thread.sleep(150)
        }
        throw IOException("La conexión privada tardó demasiado.")
    }

    /** En Wi-Fi, cable o con otra VPN se prueba primero el camino directo; con datos móviles no. */
    private fun conviene(d: InetSocketAddress): Boolean = synchronized(this) {
        directo?.let { return it }
        val t = cm.getNetworkCapabilities(cm.activeNetwork)
        val local = t != null && listOf(NetworkCapabilities.TRANSPORT_WIFI, NetworkCapabilities.TRANSPORT_ETHERNET, NetworkCapabilities.TRANSPORT_VPN).any { t.hasTransport(it) }
        val s = almacen.sesion.value?.servidor
        val prueba = if (s != null && s.host == d.address.hostAddress) InetSocketAddress(d.address, s.port) else d
        val r = local && esImmich(prueba)
        directo = r
        _estado.update { it.copy(directa = r) }
        r
    }

    /** Otra red puede tener un equipo con la misma IP: se confirma que responda Immich, sin enviar credenciales. */
    private fun esImmich(d: InetSocketAddress): Boolean = try {
        Socket().use { s ->
            s.connect(d, 1500)
            s.soTimeout = 2500
            s.getOutputStream().write("GET /api/server/ping HTTP/1.1\r\nHost: ${d.address.hostAddress}:${d.port}\r\nConnection: close\r\n\r\n".toByteArray())
            String(s.getInputStream().readNBytesCompat(4096)).contains("\"pong\"")
        }
    } catch (_: IOException) {
        false
    }

    private fun java.io.InputStream.readNBytesCompat(max: Int): ByteArray {
        val b = ByteArray(max)
        var n = 0
        while (n < max) { val x = read(b, n, max - n); if (x < 0) break; n += x }
        return b.copyOf(n)
    }

    val fabrica: SocketFactory = object : SocketFactory() {
        override fun createSocket(): Socket = Enchufe()
        override fun createSocket(h: String, p: Int) = createSocket().apply { connect(InetSocketAddress(h, p)) }
        override fun createSocket(h: String, p: Int, l: InetAddress?, lp: Int) = createSocket(h, p)
        override fun createSocket(h: InetAddress, p: Int) = createSocket().apply { connect(InetSocketAddress(h, p)) }
        override fun createSocket(h: InetAddress, p: Int, l: InetAddress?, lp: Int) = createSocket(h, p)
    }

    private inner class Enchufe : Socket() {
        private val contada = AtomicBoolean(false)

        override fun connect(destino: SocketAddress, espera: Int) {
            val d = destino as InetSocketAddress
            if (!_estado.value.activada || !Direccion.esPrivado(d.address?.hostAddress.orEmpty())) return super.connect(destino, espera)
            if (conviene(d)) {
                try {
                    return super.connect(destino, espera)
                } catch (e: IOException) {
                    directo = null
                    throw e
                }
            }
            esperarPuente()
            ultimoUso = System.currentTimeMillis()
            super.connect(InetSocketAddress(InetAddress.getByAddress(byteArrayOf(127, 0, 0, 1)), Puente.puerto().toInt()), 3000)
            abiertas.incrementAndGet()
            contada.set(true)
            soTimeout = 30_000
            getOutputStream().write("${Puente.clave()}\n${d.address.hostAddress}:${d.port}\n".toByteArray())
            if (getInputStream().read() != 0) {
                close()
                directo = null
                throw IOException("No se llegó al servidor por la red privada.")
            }
            soTimeout = 0
        }

        override fun close() {
            if (contada.compareAndSet(true, false)) {
                abiertas.decrementAndGet()
                ultimoUso = System.currentTimeMillis()
            }
            super.close()
        }
    }

    private fun leerInterfaces(): String {
        val a = JSONArray()
        for (i in NetworkInterface.getNetworkInterfaces()?.toList().orEmpty()) {
            try {
                a.put(
                    JSONObject().put("nombre", i.name).put("indice", i.index).put("mtu", i.mtu).put("activa", i.isUp)
                        .put("difusion", i.interfaceAddresses.any { it.broadcast != null }).put("local", i.isLoopback)
                        .put("punto", i.isPointToPoint).put("multicast", i.supportsMulticast())
                        .put("ips", JSONArray(i.interfaceAddresses.map { "${it.address.hostAddress!!.substringBefore('%')}/${it.networkPrefixLength}" })),
                )
            } catch (_: Exception) {
                // La interfaz desapareció mientras se leía
            }
        }
        return a.toString()
    }
}
