# Boxi Bot 5

Asistente de WhatsApp de Smartboxconnect. Responde solo a tus clientes con un menú,
palabras clave y submenús, y te avisa cuando alguien quiere hablar con una persona.

## Cómo está ordenado

```
BoxiBot/
├── gradle/libs.versions.toml   ← TODAS las versiones y dependencias, en un solo lugar
├── core/
│   ├── engine/   Motor de respuestas. Kotlin puro, sin Android.
│   │   ├── model/BotConfig.kt      Configuración (horario, textos, a quién no responde)
│   │   ├── model/BotOption.kt      Una respuesta o sub-opción
│   │   ├── Matcher.kt              Decide qué responder a un mensaje
│   │   ├── ReplyPlanner.kt         Suma silencios, submenús y «no repetir el menú»
│   │   ├── CodeDetector.kt         Reconoce códigos de activación y MAC
│   │   ├── EchoGuard.kt            Evita que Boxi se responda a sí mismo
│   │   ├── ConfigCheck.kt          Avisa de números o palabras clave repetidas
│   │   ├── Defaults.kt             Textos de fábrica
│   │   └── agenda/                 Agenda de visitas: horas, visitas y la conversación de agendar
│   └── data/     Guardado en el teléfono
│       ├── ConfigRepository.kt     Configuración (y copiar/pegar respaldo)
│       ├── ConfigJson.kt           Formato JSON, compatible con Boxi 4.x
│       ├── AgendaRepository.kt     Horas, visitas y lista de espera
│       ├── ChatStateStore.kt       Estado de cada cliente (callado, submenú…)
│       └── ActivityLog.kt          «Lo último que hizo Boxi»
└── app/
    ├── service/  Lo que corre en segundo plano
    │   ├── WhatsAppListener.kt     Lee notificaciones de WhatsApp y responde
    │   ├── ChatWatcherService.kt   Sabe qué chat abres para callarse con ese cliente
    │   ├── ReplySender.kt          Envía con el botón «Responder» de la notificación
    │   ├── OwnerAlerts.kt          Avisos para ti
    │   └── WhatsAppChat.kt         Cómo leer una notificación de WhatsApp
    └── ui/       Pantallas
        ├── home/       Inicio: estado, clientes que esperan, historial
        ├── answers/    Respuestas: lista, editor de cada respuesta, textos fijos
        ├── clients/    Clientes: en pausa, visitas y «Nunca»
        ├── agenda/     Agenda: pedidos por confirmar, visitas, horas, lista de espera
        ├── test/       Probar: chat de prueba con las mismas reglas reales
        └── settings/   Ajustes: horario, bloqueados, avisos, respaldo, permisos
```

Las dependencias van en una sola dirección: `app → data → engine`.
El motor no sabe nada de Android, por eso se puede probar en el computador.

## Dónde cambiar cada cosa

| Quiero…                                   | Dónde                                         |
|-------------------------------------------|-----------------------------------------------|
| Agregar o cambiar una respuesta           | En la app: pestaña **Respuestas** (sin código) |
| Cambiar los textos de fábrica             | `core/engine/.../Defaults.kt`                 |
| Cambiar cómo se elige la respuesta        | `core/engine/.../Matcher.kt`                  |
| Cambiar cuándo Boxi se calla              | `core/engine/.../ReplyPlanner.kt`             |
| Actualizar una librería                   | `gradle/libs.versions.toml`                   |
| Cambiar colores                           | `app/src/main/res/values/colors.xml`          |

## Conexión integrada

`puente/` es Tailscale (tsnet, licencia BSD) dentro de la app, el mismo de BoxiHub. `app/.../red/Conexion.java` prueba primero el camino directo
y, si no llega, pasa por la red privada. Solo lleva lo que va a tu servidor y se apaga sola a los 10 minutos sin uso. Antes de compilar en
AndroidIDE hay que generar `app/libs/puente.aar` con `puente/compilar.sh` (GitHub lo hace solo).

## Compilar

**AndroidIDE (en el teléfono):** abre la carpeta `BoxiBot` y toca *Build → Assemble debug*.
La APK queda en `app/build/outputs/apk/debug/`.

**Computador:** `./gradlew assembleDebug`
Pruebas del motor: `./gradlew :core:engine:test`

Requisitos: JDK 17. Android 8.0 o superior en el teléfono.

## Pasar la configuración del Boxi Bot 4.x

1. En el Boxi anterior: *Editar respuestas → Respaldo → Copiar configuración*.
2. En Boxi 5: *Ajustes → Respaldo → Pegar configuración copiada*.
3. Desinstala o apaga el Boxi anterior: si los dos están activos, el cliente recibe dos respuestas.

Las horas y visitas del Boxi anterior no se copian: cárgalas de nuevo en la pestaña Agenda.

## Agenda de visitas (versión simple)

1. En **Agenda → Hora** cargas las horas en que puedes ir a domicilio (con cupos si van 2 técnicos).
2. El cliente escribe el número de la agenda (o «agendar», «visita técnica») y elige una hora libre.
3. Boxi le guarda esa hora 15 minutos mientras deja dirección, ubicación y qué hay que revisar.
4. Te llega un aviso. En **Agenda → Por confirmar** tocas *Confirmar* y Boxi le avisa al cliente.
5. El cliente puede escribir CANCELAR o CAMBIAR HORA (hasta el día anterior). Si la visita es hoy, te avisa a ti.

## Versión 5.3

- **Pausa:** si abres el chat o le escribes, Boxi no contesta nada (tampoco la agenda ni el «0»). Si el cliente quiere cancelar su visita, te avisa.
- **Precios:** `Respuestas → Precios y servicios`. En cualquier respuesta, `{precios}` muestra la lista y `{horario}` el horario.
- **Contenido de Smart Box Connect:** `core/engine/.../SbcContent.kt` (precios, pasos de la tienda, notas del cerebro).
- **Dos APK:** `BoxiBot.apk` se instala encima de la de siempre; `BoxiPruebaIA.apk` es aparte y solo responde a los contactos de prueba.

## Cerebro de Boxi 

El menú, los códigos y la agenda siguen igual. Lo que el cliente escribe libremente va a `servidor/atencion.py`, que suma la
memoria de ese cliente, consulta al modelo del notebook (Ollama) y revisa la respuesta: si trae un precio, número, enlace o promesa
que no está en tus respuestas, no se envía y te avisa. Si el cerebro no contesta, Boxi sigue con el menú.

Servidor: `sudo bash servidor/instalar.sh`, y pega el código que entrega en *Ajustes → Cerebro de Boxi*.
Pruebas: `python3 servidor/prueba_atencion.py`
