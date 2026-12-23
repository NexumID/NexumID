package cl.nexumid.cloud.ui

import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.ReadOnlyComposable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import cl.nexumid.cloud.R

val Plata = Color(0xFFC9D3DF)
val Verde = Color(0xFF2BD98A)

private fun degradado(vararg c: Long) = Brush.linearGradient(c.map { Color(it) })

/** Lo que cambia entre el tema azul (Boxi) y el rosa (su novia). */
@Immutable
class Paleta(
    val acento: Color, val marca: Brush,
    /** Con contraste suficiente para texto blanco */
    val boton: Brush,
    val portada: Brush, val portadaClara: Brush, val foco: Brush, val conexion: Brush,
    val luces: List<Color>, val borde: Color, val bordeClaro: Color, val carpetas: List<Brush>,
    val busto: Int, val completo: Int, val personaje: String,
)

val PaletaAzul = Paleta(
    acento = Color(0xFF4CC3FF), marca = degradado(0xFF2FD0FF, 0xFF0A6CFF), boton = degradado(0xFF0A74D6, 0xFF0A55E0),
    portada = degradado(0xE624406F, 0xF00C1D3D), portadaClara = degradado(0xF2FFFFFF, 0xF2DCEAFB),
    foco = Brush.radialGradient(listOf(Color(0xFF0E3E96), Color(0xFF04122B))), conexion = degradado(0xFF0E56BC, 0xFF0A2A66),
    luces = listOf(Color(0x8C0A4FC4), Color(0x4D0A7FA6), Color(0x660A35C0)), borde = Color(0x4018C8FF), bordeClaro = Color(0x4D0A6CFF),
    carpetas = listOf(degradado(0xFF1877DC, 0xFF0A45C8), degradado(0xFF14718C, 0xFF0A4C74), degradado(0xFF56657A, 0xFF2C3A4E)),
    busto = R.drawable.boxi_busto, completo = R.drawable.boxi_completo, personaje = "Boxi",
)

val PaletaRosa = Paleta(
    acento = Color(0xFFFF7CC4), marca = degradado(0xFFFF8CCB, 0xFFF0288F), boton = degradado(0xFFCB1D80, 0xFFA81468),
    portada = degradado(0xE6642650, 0xF0350F2B), portadaClara = degradado(0xF2FFFFFF, 0xF2FBE0EF),
    foco = Brush.radialGradient(listOf(Color(0xFF7A1450), Color(0xFF260519))), conexion = degradado(0xFFA3156A, 0xFF520A38),
    luces = listOf(Color(0x99A01468), Color(0x406A0F5A), Color(0x73860F5E)), borde = Color(0x40FF6FBE), bordeClaro = Color(0x4DC4187A),
    carpetas = listOf(degradado(0xFFC9207F, 0xFF97105F), degradado(0xFF8E3AA0, 0xFF5C1F72), degradado(0xFF7C5A70, 0xFF4A3142)),
    busto = R.drawable.novia_busto, completo = R.drawable.novia_completo, personaje = "La novia de Boxi",
)

val LocalPaleta = staticCompositionLocalOf { PaletaAzul }
val DegradadoMarca: Brush @Composable @ReadOnlyComposable get() = LocalPaleta.current.marca
val DegradadoMarcaOscuro: Brush @Composable @ReadOnlyComposable get() = LocalPaleta.current.boton

val LocalOscuro = staticCompositionLocalOf { true }

private val Oscuro = darkColorScheme(
    primary = Color(0xFF3DBBFF), onPrimary = Color(0xFF001B2E),
    primaryContainer = Color(0xFF06305A), onPrimaryContainer = Color(0xFFD6ECFF),
    secondary = Plata, onSecondary = Color(0xFF14191F),
    secondaryContainer = Color(0xFF0D335A), onSecondaryContainer = Color(0xFFD6ECFF),
    background = Color.Black, onBackground = Color(0xFFF2F6FB),
    surface = Color(0xFF060A12), onSurface = Color(0xFFF2F6FB),
    surfaceVariant = Color(0xFF101A28), onSurfaceVariant = Color(0xFFA9B9CC),
    surfaceContainer = Color(0xFF0A1220), surfaceContainerLow = Color(0xFF0A1220),
    surfaceContainerHigh = Color(0xFF0E1829), surfaceContainerHighest = Color(0xFF16243A),
    outline = Color(0xFF55708F), outlineVariant = Color(0xFF20324A),
    error = Color(0xFFFF9494), onError = Color(0xFF3B0000),
)

private val Claro = lightColorScheme(
    primary = Color(0xFF0058C8), onPrimary = Color.White,
    primaryContainer = Color(0xFFD7E6FF), onPrimaryContainer = Color(0xFF001B3E),
    secondary = Color(0xFF4A5A6B), secondaryContainer = Color(0xFFD3E6FF), onSecondaryContainer = Color(0xFF0B2036),
    background = Color(0xFFEAF1FA), onBackground = Color(0xFF0C1726), surface = Color(0xFFF7FAFE), onSurface = Color(0xFF0C1726),
    surfaceVariant = Color(0xFFDCE6F2), onSurfaceVariant = Color(0xFF41526A),
    surfaceContainer = Color.White, surfaceContainerLow = Color.White, surfaceContainerHigh = Color.White,
    surfaceContainerHighest = Color(0xFFDCE6F2), outline = Color(0xFF70849C), outlineVariant = Color(0xFFC4D2E2),
)

private val RosaOscuro = darkColorScheme(
    primary = Color(0xFFFF7CC4), onPrimary = Color(0xFF3A0023),
    primaryContainer = Color(0xFF5E0F40), onPrimaryContainer = Color(0xFFFFD9EC),
    secondary = Color(0xFFE3CBD8), onSecondary = Color(0xFF22131B),
    secondaryContainer = Color(0xFF571339), onSecondaryContainer = Color(0xFFFFD9EC),
    background = Color.Black, onBackground = Color(0xFFFCF3F8),
    surface = Color(0xFF12060D), onSurface = Color(0xFFFCF3F8),
    surfaceVariant = Color(0xFF281321), onSurfaceVariant = Color(0xFFD0B3C3),
    surfaceContainer = Color(0xFF200D19), surfaceContainerLow = Color(0xFF200D19),
    surfaceContainerHigh = Color(0xFF291120), surfaceContainerHighest = Color(0xFF3A1A2E),
    outline = Color(0xFF95647F), outlineVariant = Color(0xFF4A233B),
    error = Color(0xFFFFB08F), onError = Color(0xFF3B1000),
)

private val RosaClaro = lightColorScheme(
    primary = Color(0xFFB0126B), onPrimary = Color.White,
    primaryContainer = Color(0xFFFFD9EC), onPrimaryContainer = Color(0xFF3C0023),
    secondary = Color(0xFF71525F), secondaryContainer = Color(0xFFFFD6EA), onSecondaryContainer = Color(0xFF3A0B26),
    background = Color(0xFFFBEEF5), onBackground = Color(0xFF26101C), surface = Color(0xFFFFF9FC), onSurface = Color(0xFF26101C),
    surfaceVariant = Color(0xFFF3DDE8), onSurfaceVariant = Color(0xFF6A4658),
    surfaceContainer = Color.White, surfaceContainerLow = Color.White, surfaceContainerHigh = Color.White,
    surfaceContainerHighest = Color(0xFFF3DDE8), outline = Color(0xFF9C7488), outlineVariant = Color(0xFFE2C4D3),
)

private val Outfit = FontFamily(
    Font(R.font.outfit_normal, FontWeight.Normal),
    Font(R.font.outfit_negrita, FontWeight.Bold),
)

private val Letra = Typography().run {
    Typography(
        displayLarge.copy(fontFamily = Outfit), displayMedium.copy(fontFamily = Outfit), displaySmall.copy(fontFamily = Outfit),
        headlineLarge.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold), headlineMedium.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold),
        headlineSmall.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold), titleLarge.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold),
        titleMedium.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold, letterSpacing = 0.sp), titleSmall.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold),
        bodyLarge.copy(fontFamily = Outfit, letterSpacing = 0.sp), bodyMedium.copy(fontFamily = Outfit, letterSpacing = 0.sp),
        bodySmall.copy(fontFamily = Outfit, fontSize = 13.sp, letterSpacing = 0.sp),
        labelLarge.copy(fontFamily = Outfit, fontWeight = FontWeight.Bold, letterSpacing = 0.sp), labelMedium.copy(fontFamily = Outfit), labelSmall.copy(fontFamily = Outfit),
    )
}

@Composable
fun Tema(oscuro: Boolean, rosa: Boolean, contenido: @Composable () -> Unit) {
    val colores = if (rosa) { if (oscuro) RosaOscuro else RosaClaro } else { if (oscuro) Oscuro else Claro }
    MaterialTheme(colores, typography = Letra) {
        CompositionLocalProvider(LocalOscuro provides oscuro, LocalPaleta provides if (rosa) PaletaRosa else PaletaAzul, LocalContentColor provides MaterialTheme.colorScheme.onBackground, content = contenido)
    }
}

/** Fondo con luces del tema. Es fijo a propósito: animarlo obligaría a redibujar todo sin parar. */
@Composable
fun FondoVivo(modifier: Modifier = Modifier) {
    val oscuro = LocalOscuro.current
    val base = MaterialTheme.colorScheme.background
    val (a, b, d) = LocalPaleta.current.luces
    Canvas(modifier.fillMaxSize()) {
        drawRect(base)
        fun luz(color: Color, x: Float, y: Float, r: Float) {
            val c = Offset(size.width * x, size.height * y)
            drawCircle(Brush.radialGradient(listOf(color, Color.Transparent), c, size.width * r), size.width * r, c)
        }
        fun Color.segun() = if (oscuro) this else copy(alpha = alpha * 0.45f)
        luz(a.segun(), 0.9f, 0.04f, 0.95f)
        luz(b.segun(), 0f, 0.6f, 0.85f)
        luz(d.segun(), 0.7f, 1f, 0.9f)
    }
}

@Composable
fun Modifier.vidrio(oscuro: Boolean, forma: Shape): Modifier = clip(forma)
    .background(
        Brush.linearGradient(
            if (oscuro) listOf(Color(0x2EFFFFFF), Color(0x14FFFFFF), Color(0x0DFFFFFF)) else listOf(Color(0xD9FFFFFF), Color(0x99FFFFFF)),
        ),
    )
    .border(
        1.dp,
        Brush.linearGradient(
            if (oscuro) listOf(Color(0x73FFFFFF), Color(0x1AFFFFFF), LocalPaleta.current.borde) else listOf(Color.White, LocalPaleta.current.bordeClaro),
        ),
        forma,
    )

@Composable
fun Marca(tamano: TextUnit = 28.sp, modifier: Modifier = Modifier) {
    Text(
        buildAnnotatedString {
            withStyle(SpanStyle(color = MaterialTheme.colorScheme.onBackground)) { append("Nexum") }
            withStyle(SpanStyle(brush = DegradadoMarca)) { append("ID") }
            withStyle(SpanStyle(color = MaterialTheme.colorScheme.onBackground)) { append(" Cloud") }
        },
        modifier = modifier, fontSize = tamano, fontWeight = FontWeight.Bold,
    )
}

@Composable
fun Tarjeta(titulo: String? = null, modifier: Modifier = Modifier, radio: Dp = 28.dp, relleno: Dp = 20.dp, abrir: (() -> Unit)? = null, contenido: @Composable ColumnScope.() -> Unit) {
    val toque = remember { MutableInteractionSource() }
    val presionado by toque.collectIsPressedAsState()
    val escala by animateFloatAsState(if (presionado) 0.97f else 1f, label = "toque")
    Column(
        modifier.fillMaxWidth().scale(escala).vidrio(LocalOscuro.current, RoundedCornerShape(radio))
            .then(if (abrir != null) Modifier.clickable(toque, null, role = Role.Button, onClick = abrir) else Modifier)
            .padding(relleno),
    ) {
        if (titulo != null) Text(titulo, style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(bottom = 10.dp))
        contenido()
    }
}

fun tamano(b: Long): String = when {
    b >= 1L shl 40 -> "%.2f TB".format(b / 1099511627776.0)
    b >= 1L shl 30 -> "%.1f GB".format(b / 1073741824.0)
    b >= 1L shl 20 -> "%.1f MB".format(b / 1048576.0)
    else -> "%d KB".format(b / 1024)
}
