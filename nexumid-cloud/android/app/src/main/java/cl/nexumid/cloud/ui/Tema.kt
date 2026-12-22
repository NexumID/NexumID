package cl.nexumid.cloud.ui

import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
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

val Azul = Color(0xFF0A6CFF)
val Cian = Color(0xFF18C8FF)
val Plata = Color(0xFFC9D3DF)
val Verde = Color(0xFF2BD98A)
val DegradadoMarca = Brush.linearGradient(listOf(Cian, Azul))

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
fun Tema(oscuro: Boolean, contenido: @Composable () -> Unit) {
    MaterialTheme(if (oscuro) Oscuro else Claro, typography = Letra) {
        CompositionLocalProvider(LocalOscuro provides oscuro, LocalContentColor provides MaterialTheme.colorScheme.onBackground, content = contenido)
    }
}

/** Fondo con luces azules que se desplazan muy despacio. */
@Composable
fun FondoVivo(modifier: Modifier = Modifier) {
    val oscuro = LocalOscuro.current
    val base = MaterialTheme.colorScheme.background
    val t = rememberInfiniteTransition(label = "fondo").animateFloat(0f, 1f, infiniteRepeatable(tween(16000, easing = LinearEasing), RepeatMode.Reverse), label = "luz")
    Canvas(modifier.fillMaxSize()) {
        drawRect(base)
        val v = t.value
        fun luz(color: Color, x: Float, y: Float, r: Float) {
            val c = Offset(size.width * x, size.height * y)
            drawCircle(Brush.radialGradient(listOf(color, Color.Transparent), c, size.width * r), size.width * r, c)
        }
        val f = if (oscuro) 1f else 0.55f
        luz(Azul.copy(alpha = 0.42f * f), 0.95f - 0.15f * v, 0.08f + 0.05f * v, 0.95f)
        luz(Cian.copy(alpha = 0.17f * f), 0.05f + 0.2f * v, 0.45f - 0.08f * v, 0.8f)
        luz(Color(0xFF0A3CFF).copy(alpha = 0.30f * f), 0.75f - 0.3f * v, 0.95f, 0.9f)
    }
}

fun Modifier.vidrio(oscuro: Boolean, forma: Shape): Modifier = clip(forma)
    .background(
        Brush.linearGradient(
            if (oscuro) listOf(Color(0x2EFFFFFF), Color(0x12A8D4FF), Color(0x0DFFFFFF)) else listOf(Color(0xD9FFFFFF), Color(0x99FFFFFF)),
        ),
    )
    .border(
        1.dp,
        Brush.linearGradient(
            if (oscuro) listOf(Color(0x80D6F1FF), Color(0x1AFFFFFF), Color(0x4018C8FF)) else listOf(Color.White, Color(0x4D0A6CFF)),
        ),
        forma,
    )

@Composable
fun Marca(tamano: TextUnit = 28.sp, modifier: Modifier = Modifier) {
    Text(
        buildAnnotatedString {
            withStyle(SpanStyle(color = MaterialTheme.colorScheme.onBackground)) { append("Nexum") }
            withStyle(SpanStyle(brush = DegradadoMarca)) { append("ID") }
            withStyle(SpanStyle(color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.Normal)) { append(" Cloud") }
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
