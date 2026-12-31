package cl.smartboxconnect.boxi

import android.app.Application
import cl.smartboxconnect.boxi.data.ActivityLog
import cl.smartboxconnect.boxi.data.AgendaRepository
import cl.smartboxconnect.boxi.data.Brain
import cl.smartboxconnect.boxi.data.ChatStateStore
import cl.smartboxconnect.boxi.data.ConfigRepository
import cl.smartboxconnect.boxi.engine.EchoGuard
import cl.smartboxconnect.boxi.red.Conexion

class BoxiApp : Application() {
    override fun onCreate() {
        super.onCreate()
        Boxi.init(this)
    }
}

/**
 * Punto único de acceso a los datos de Boxi. Lo usan las pantallas y los servicios,
 * así todos ven la misma configuración y el mismo estado.
 */
object Boxi {
    lateinit var config: ConfigRepository
        private set
    lateinit var state: ChatStateStore
        private set
    lateinit var log: ActivityLog
        private set
    lateinit var agenda: AgendaRepository
        private set

    /** Tailscale dentro de la app: llega a tu servidor desde cualquier parte. */
    lateinit var red: Conexion
        private set

    lateinit var brain: Brain
        private set

    /** Recuerda lo que Boxi envió para no responderse a sí mismo. */
    val echo = EchoGuard()

    fun init(app: Application) {
        config = ConfigRepository(app)
        state = ChatStateStore(app)
        log = ActivityLog(app)
        agenda = AgendaRepository(app)
        red = Conexion(app)
        brain = Brain(app) { url ->
            try {
                red.abrir(url)
            } catch (e: Conexion.SinRed) {
                throw Brain.BrainException(e.message.orEmpty())
            }
        }
    }
}
