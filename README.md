# Boxi: Crónicas del Portal — corte jugable 0.1.0

RPG de acción 3D en tercera persona. Ocurre en el Distrito Cian, una versión jugable de la Plaza de los Héroes de Rancagua trazada sobre OpenStreetMap. Funciona sin internet.

## Jugar
- **PC o celular:** abre `www/index.html` en Chrome, Edge o Firefox actualizado.
- **Android:** instala el APK. Requiere Android 7 o superior, OpenGL ES 3.0 y Android System WebView actualizado.

## Compilar el APK
- **GitHub Actions:** sube la carpeta a la raíz de un repositorio. El flujo `APK de Boxi Cronicas` deja el archivo en *Actions > Artifacts*.
- **PC con Android Studio:** abre la carpeta `android/` y elige *Build APK*, o ejecuta `gradle -p android assembleDebug` (JDK 17, SDK 35).
- El APK queda firmado con clave de depuración. Para publicarlo o actualizarlo sin desinstalar, usa siempre tu propia keystore. No la subas al repositorio.

## Controles
| Acción | Táctil | Teclado y mouse | Mando |
|---|---|---|---|
| Mover / correr | Palanca izquierda, a fondo corre | WASD + Mayús | Stick izquierdo |
| Cámara | Arrastrar a la derecha | Mouse | Stick derecho |
| Atacar | Botón grande | Clic o F | X / RT |
| Pulso Nexum | Botón de señal | Q o clic derecho | Y / RB |
| Saltar / planear | Flecha (mantener) | Espacio (mantener) | A |
| Esquivar | Flecha curva | Ctrl o C | B |
| Curarse | Corazón | H | LB |
| Interactuar | Tocar el aviso | E | A |
| Mochila / pausa | Botones superiores | Tab / Esc | Select / Start |

## Estructura
- `www/js/`: `math`, `geo`, `render` (motor WebGL 2 propio), `world` (mapa y colisiones), `character`, `player`, `enemies`, `combat`, `npc`, `quests`, `input`, `audio`, `ui`, `save`, `main`.
- `www/js/models.js` y `textures.js`: generados por `tools/models.py` y `tools/textures.py`.
- `android/`: contenedor Android, sin permiso de internet.
- `tools/`: generadores y pruebas automáticas (Python, Playwright).

## Terminado
- Plaza y calles cercanas, túneles, zona industrial y zona secreta.
- Boxi: caminar, correr, saltar, planear, esquivar, combo de tres golpes y habilidad a distancia.
- Nora, Tano y Mika; misión principal y dos secundarias.
- Dron Chispa, Centinela de Óxido, Sombra del Muro y Guardián Nexum (tres ataques y fase vulnerable).
- Niveles, inventario, tienda con tres mejoras de tres niveles cada una, guardado local, música y efectos originales, pantalla final.

## Pruebas hechas (Chromium, gráficos por software)
- [x] Recorrido automático desde Nora hasta el portal, con transmisor, túneles, válvulas, secreto y jefe. El robot se colocó directamente en algunos puntos entre etapas.
- [x] Mika: rescate y entrega de la misión, en pruebas separadas.
- [x] Jefe: cinco peleas ganadas por el robot en unos 48 s cada una; quieto frente a él, Boxi cae.
- [x] Derrota y reintento, compra de tres mejoras, guardar, recargar y continuar.
- [x] Toque simulado en 412x892 y 892x412: moverse, girar la cámara y botones.
- [x] APK compilado, instalado y abierto en un Android 14 emulado: muestra la portada, entra a la plaza y guarda la partida. No se jugó completo ahí.
- [ ] Celular real: fluidez, temperatura, sonido y memoria.
- [ ] Mando físico.

## Problemas conocidos
- Los 30 FPS no están medidos en un equipo real. En *Opciones > Calidad gráfica* hay un modo bajo.
- La carga tardó unos 16 s en el entorno de prueba, sin tarjeta gráfica.
- La duración de 10 a 15 minutos es una estimación; ninguna persona lo ha jugado completo.
- Fachadas, comercios e interiores son interpretaciones, no copias exactas del lugar.
- No se usó Godot, porque no estaba disponible en el entorno: el motor es propio.

## Tareas futuras (no implementadas)
- Paseo Independencia y otras regiones.
- Más armas, armaduras y habilidades.
- Reasignar controles desde el menú, voces e inglés.
- Firma definitiva y ficha de Google Play.

## Créditos
Boxi es la mascota de Smart Box Connect. Trazado urbano © colaboradores de OpenStreetMap (ODbL). Modelos, texturas, música y efectos creados para este juego.
