package cl.smartboxconnect.boxitv

import android.annotation.SuppressLint
import android.os.Bundle
import android.view.KeyEvent
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.appcompat.app.AppCompatActivity

/** Navegador interno para plugins web y enlaces (muchos TV Box no traen navegador). */
class WebActivity : AppCompatActivity() {
    private var web: WebView? = null

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Look.fullscreen(this)
        val url = intent.getStringExtra("url") ?: run { finish(); return }
        val w = try { WebView(this) } catch (_: Exception) {
            Dialogs.toast(this, "Este equipo no tiene visor web instalado."); finish(); return
        }
        web = w
        w.settings.javaScriptEnabled = true
        w.settings.domStorageEnabled = true
        w.settings.mediaPlaybackRequiresUserGesture = false
        w.settings.loadWithOverviewMode = true
        w.settings.useWideViewPort = true
        w.webViewClient = WebViewClient()
        w.webChromeClient = WebChromeClient()
        setContentView(w)
        w.loadUrl(url)
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        val w = web
        if (keyCode == KeyEvent.KEYCODE_BACK && w != null && w.canGoBack()) { w.goBack(); return true }
        return super.onKeyDown(keyCode, event)
    }

    override fun onDestroy() {
        web?.destroy(); web = null
        super.onDestroy()
    }
}
