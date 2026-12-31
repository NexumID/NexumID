package cl.smartboxconnect.boxi.ui.settings

import cl.smartboxconnect.boxi.R
import cl.smartboxconnect.boxi.engine.model.BotConfig

/** Un tema de Ajustes. Cada uno abre su propia pantalla. */
enum class Section(val card: Int, val title: String, val technical: Boolean, val words: String) {
    PAUSE(R.id.secPause, "Cuando entro yo", false, "callar pausa horas abrir chat escribir codigo menu"),
    WHO(R.id.secWho, "A quién le responde", false, "grupos contactos numeros nuevos bloquear excluir familia"),
    HOURS(R.id.secHours, "Horario", false, "abre cierra domingo sabado hora atencion"),
    ALERTS(R.id.secAlerts, "Cuando piden una persona", false, "avisos notificacion alerta humano"),
    AGENDA(R.id.secAgenda, "Visitas a domicilio", false, "agenda agendar tecnico menu"),
    DONE(R.id.secDone, "Al tocar «Ya lo atendí»", false, "cortesia mensaje gracias descanso"),
    BRAIN(R.id.secBrain, "Cerebro con IA", true, "inteligencia ollama notebook conexion codigo notas saber"),
    TEST(R.id.secTest, "Modo prueba", true, "contactos de prueba"),
    BACKUP(R.id.secBackup, "Respaldo", true, "copiar pegar configuracion restaurar volver"),
    PERMS(R.id.secPerms, "Permisos", true, "notificaciones accesibilidad bateria");

    fun detail(c: BotConfig): String = when (this) {
        PAUSE -> if (c.pauseWhenIOpen) "Boxi se calla ${c.openChatHours} horas" else "Apagado: Boxi responde igual"
        WHO -> "${c.blocked.size} personas en «Nunca»"
        HOURS -> c.hoursText().replaceFirstChar { it.uppercase() }
        ALERTS -> if (c.alertMe) "Te avisa y se calla ${c.pauseHours} horas" else "No te avisa"
        AGENDA -> if (c.agendaOn) "Se ofrecen en el menú" else "No se ofrecen"
        DONE -> if (c.thanksOn) "Manda un mensaje de cortesía" else "Sin mensaje de cortesía"
        BRAIN -> if (c.aiOn) "Encendido" else "Apagado"
        TEST -> if (c.testOnly) "Solo contactos de prueba" else "Responde a todos"
        BACKUP -> "Guardar y recuperar"
        PERMS -> "Notificaciones, chats y batería"
    }
}
