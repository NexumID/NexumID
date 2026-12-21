package com.example.visoriphone

import android.app.Activity
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.FrameLayout

// Cambia aquí la dirección por la de tu web
private const val URL_INICIO = "https://example.com"

private const val UA_IPHONE =
    "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) " +
    "AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1"

class MainActivity : Activity() {
    private lateinit var web: WebView
    private var vistaVideo: View? = null
    private var cerrarVideo: WebChromeClient.CustomViewCallback? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val raiz = FrameLayout(this)
        raiz.fitsSystemWindows = true
        web = WebView(this)
        raiz.addView(web)
        setContentView(raiz)

        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        web.settings.userAgentString = UA_IPHONE
        web.webViewClient = WebViewClient()
        web.webChromeClient = object : WebChromeClient() {
            override fun onShowCustomView(view: View, callback: CustomViewCallback) {
                vistaVideo = view
                cerrarVideo = callback
                web.visibility = View.GONE
                raiz.addView(view, FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT))
            }

            override fun onHideCustomView() {
                vistaVideo?.let { raiz.removeView(it) }
                vistaVideo = null
                web.visibility = View.VISIBLE
                cerrarVideo?.onCustomViewHidden()
                cerrarVideo = null
            }
        }
        web.loadUrl(URL_INICIO)
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        when {
            vistaVideo != null -> web.webChromeClient?.onHideCustomView()
            web.canGoBack() -> web.goBack()
            else -> super.onBackPressed()
        }
    }
}
