import cl.smartboxconnect.tienda.SoporteWs
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit
import kotlin.system.exitProcess

// Prueba de SoporteWs.kt contra el servidor local (servidor.mjs) y contra el servidor real (rechazo esperado).
fun main(args: Array<String>) {
    val local = args[0]
    val real = args.getOrNull(1)
    val llegadas = LinkedBlockingQueue<Any>()
    var ws: SoporteWs? = null
    ws = SoporteWs(local,
        alAbrir = { llegadas.put("abierto") },
        alTexto = { llegadas.put(it) },
        alBinario = { llegadas.put(it) })
    val hilo = Thread { try { ws!!.conectar() } catch (e: Exception) { llegadas.put(e) }; llegadas.put("cerrado") }
    hilo.start()
    fun esperar(): Any = llegadas.poll(10, TimeUnit.SECONDS) ?: error("Tiempo de espera agotado")
    fun ok(c: Boolean, m: String) { if (!c) { println("✗ $m"); exitProcess(1) }; println("✓ $m") }

    ok(esperar() == "abierto", "Saludo WebSocket (101 + Sec-WebSocket-Accept)")
    ok(esperar() == "{\"t\":\"bienvenido\"}", "Texto del servidor")
    ws.texto("{\"t\":\"hola\",\"ñ\":\"áéí\"}")
    ok(esperar() == "eco:{\"t\":\"hola\",\"ñ\":\"áéí\"}", "Texto enmascarado con tildes (UTF-8)")
    for (n in intArrayOf(10, 125, 126, 65535, 65536, 300_000)) {
        val b = ByteArray(n) { (it % 251).toByte() }
        ws.binario(b)
        val r = esperar()
        ok(r is ByteArray && r.size == n && r.contentEquals(b), "Binario de $n bytes ida y vuelta")
    }
    ws.texto("ping-servidor")
    ok(esperar() == "pong-recibido", "Responde los ping del servidor")
    ws.texto("fragmentado")
    ok(esperar() == "parte1parte2parte3", "Mensaje fragmentado del servidor")
    ws.texto("cerrar")
    ok(esperar() == "cerrado", "Cierre ordenado por el servidor")

    if (real != null) {
        try {
            SoporteWs(real, {}, {}, {}).conectar()
            ok(false, "El servidor real debía rechazar una sala inexistente")
        } catch (e: SoporteWs.Rechazo) {
            ok(e.codigo == 404, "Servidor real (TLS de Cloudflare): sala inexistente rechazada con ${e.codigo}")
        }
    }
    println("\nTodas las pruebas del WebSocket pasaron.")
    exitProcess(0)
}
