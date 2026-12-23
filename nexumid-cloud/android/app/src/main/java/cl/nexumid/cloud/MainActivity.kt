package cl.nexumid.cloud

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import android.graphics.Color
import cl.nexumid.cloud.ui.Modelo
import cl.nexumid.cloud.ui.Raiz
import cl.nexumid.cloud.ui.Tema

class MainActivity : ComponentActivity() {
    private val modelo: Modelo by viewModels()

    override fun onCreate(estado: Bundle?) {
        installSplashScreen()
        super.onCreate(estado)
        enableEdgeToEdge()
        setContent {
            val a by modelo.ajustes.collectAsStateWithLifecycle()
            LaunchedEffect(a.oscuro) {
                val barra = if (a.oscuro) SystemBarStyle.dark(Color.TRANSPARENT) else SystemBarStyle.light(Color.TRANSPARENT, Color.BLACK)
                enableEdgeToEdge(barra, barra)
            }
            Tema(a.oscuro, a.rosa) { Raiz(modelo) }
        }
    }
}
