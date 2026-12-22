package cl.nexumid.cloud.ui

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedCard
import androidx.compose.material3.Text
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

val Azul = Color(0xFF0A6CFF)
val Cian = Color(0xFF18C8FF)
val Plata = Color(0xFFC9D3DF)

private val Oscuro = darkColorScheme(
    primary = Color(0xFF35B6FF), onPrimary = Color(0xFF001B2E),
    primaryContainer = Color(0xFF06305A), onPrimaryContainer = Color(0xFFD6ECFF),
    secondary = Plata, onSecondary = Color(0xFF14191F),
    secondaryContainer = Color(0xFF0B2A47), onSecondaryContainer = Color(0xFFCBE7FF),
    background = Color.Black, onBackground = Color(0xFFEDF2F7),
    surface = Color.Black, onSurface = Color(0xFFEDF2F7),
    surfaceVariant = Color(0xFF12181F), onSurfaceVariant = Color(0xFFA9B6C4),
    surfaceContainer = Color(0xFF080C11), surfaceContainerLow = Color(0xFF0A0F15),
    surfaceContainerHigh = Color(0xFF10161D), surfaceContainerHighest = Color(0xFF161E27),
    outline = Color(0xFF4A5A6B), outlineVariant = Color(0xFF1E2A36),
    error = Color(0xFFFF8A8A), onError = Color(0xFF3B0000),
)

private val Claro = lightColorScheme(
    primary = Color(0xFF0058C8), onPrimary = Color.White,
    primaryContainer = Color(0xFFD7E6FF), onPrimaryContainer = Color(0xFF001B3E),
    secondary = Color(0xFF4A5A6B), secondaryContainer = Color(0xFFDCE9F8), onSecondaryContainer = Color(0xFF0B2036),
    background = Color(0xFFF6F8FB), surface = Color(0xFFF6F8FB), surfaceVariant = Color(0xFFE6ECF3),
    onSurfaceVariant = Color(0xFF465463), surfaceContainer = Color.White, surfaceContainerLow = Color.White,
    surfaceContainerHigh = Color.White, surfaceContainerHighest = Color(0xFFE6ECF3),
    outline = Color(0xFF7A8897), outlineVariant = Color(0xFFD3DCE6),
)

@Composable
fun Tema(oscuro: Boolean, contenido: @Composable () -> Unit) =
    MaterialTheme(colorScheme = if (oscuro) Oscuro else Claro, content = contenido)

@Composable
fun Marca(tamano: TextUnit = 28.sp, modifier: Modifier = Modifier) {
    val base = MaterialTheme.colorScheme.onBackground
    Text(
        buildAnnotatedString {
            withStyle(SpanStyle(color = base)) { append("Nexum") }
            withStyle(SpanStyle(brush = Brush.horizontalGradient(listOf(Cian, Azul)))) { append("ID") }
            withStyle(SpanStyle(color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.Light)) { append(" Cloud") }
        },
        modifier = modifier, fontSize = tamano, fontWeight = FontWeight.Bold,
    )
}

@Composable
fun Tarjeta(titulo: String? = null, modifier: Modifier = Modifier, contenido: @Composable ColumnScope.() -> Unit) {
    OutlinedCard(
        modifier.fillMaxWidth(), shape = RoundedCornerShape(20.dp),
        colors = CardDefaults.outlinedCardColors(containerColor = MaterialTheme.colorScheme.surfaceContainerLow),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
    ) {
        Column(Modifier.padding(18.dp)) {
            if (titulo != null) {
                Text(titulo, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold, modifier = Modifier.padding(bottom = 10.dp))
            }
            contenido()
        }
    }
}

fun tamano(b: Long): String = when {
    b >= 1L shl 40 -> "%.2f TB".format(b / 1099511627776.0)
    b >= 1L shl 30 -> "%.1f GB".format(b / 1073741824.0)
    b >= 1L shl 20 -> "%.1f MB".format(b / 1048576.0)
    else -> "%d KB".format(b / 1024)
}
