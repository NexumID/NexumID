package cl.smartboxconnect.boxiblanco

import android.app.Activity
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import android.os.Bundle
import android.webkit.WebView
import android.webkit.WebViewClient

/** Muestra una PWA dentro de la app, identificándose como iPhone. */
class WebActivity : Activity() {
    private lateinit var web: WebView

    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        web = WebView(this)
        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        web.settings.userAgentString = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) " +
            "AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148"
        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(web, """(function(){
            var app = true;
            function fijar(n, v){ try { Object.defineProperty(navigator, n, {get:function(){return v}, configurable:true}) } catch(e){} }
            fijar('standalone', app);
            fijar('platform', 'iPhone');
            if(app && !window.__sbc){
                window.__sbc = true;
                var original = window.matchMedia.bind(window);
                window.matchMedia = function(q){
                    return original(String(q).indexOf('display-mode: standalone') >= 0 ? 'all' : q);
                };
            }
        })()""", setOf("*"))
        }
        web.webViewClient = WebViewClient()
        setContentView(web)
        web.loadUrl(intent.getStringExtra("url") ?: return finish())
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        @Suppress("DEPRECATION")
        if (web.canGoBack()) web.goBack() else super.onBackPressed()
    }

    override fun onDestroy() { web.destroy(); super.onDestroy() }
}
