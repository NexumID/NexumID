package com.nexumid.miapp

import android.app.Activity
import android.app.AlertDialog
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import android.content.Intent
import android.graphics.Color
import android.os.Bundle
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient

class WebIncrustadaActivity : Activity() {
    private lateinit var web: WebView
    private var avisando = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        web = WebView(this)
        web.fitsSystemWindows = true
        web.setBackgroundColor(Color.parseColor("#0B0F17"))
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

        web.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(v: WebView, r: WebResourceRequest): Boolean {
                val esquema = r.url.scheme
                if (esquema == "http" || esquema == "https") return false
                // WhatsApp, teléfono y correo se abren con su app
                if (r.hasGesture() && esquema in listOf("tel", "mailto", "whatsapp", "sms", "geo")) {
                    try { startActivity(Intent(Intent.ACTION_VIEW, r.url)) } catch (e: Exception) { }
                }
                return true
            }

            override fun onReceivedError(v: WebView, r: WebResourceRequest, e: WebResourceError) {
                if (r.isForMainFrame) sinConexion()
            }
        }

        setContentView(web)
        if (savedInstanceState == null) web.loadUrl(getString(R.string.web_url))
        else web.restoreState(savedInstanceState)
    }

    private fun sinConexion() {
        if (avisando || isFinishing) return
        avisando = true
        AlertDialog.Builder(this)
            .setMessage("No se pudo cargar. Revisa tu conexión.")
            .setCancelable(false)
            .setPositiveButton("Reintentar") { _, _ -> avisando = false; web.reload() }
            .setNegativeButton("Cerrar") { _, _ -> finish() }
            .show()
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        web.saveState(outState)
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        @Suppress("DEPRECATION")
        if (web.canGoBack()) web.goBack() else super.onBackPressed()
    }
}
