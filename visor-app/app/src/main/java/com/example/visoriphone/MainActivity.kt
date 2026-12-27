package com.example.visoriphone

import android.app.Activity
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.FrameLayout
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature

private const val URL_INICIO = "https://epictvparaiphone.top/iphone/"

private const val UA_IPHONE =
    "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) " +
    "AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1"

/**
 * Epic puede comprobar si Safari está funcionando como una PWA agregada
 * a la pantalla de inicio. Este puente expone las señales web habituales
 * de ese modo antes de que se ejecute el JavaScript de la página.
 */
private const val IOS_HOME_SCREEN_BRIDGE = """
(function () {
  try {
    function expose(object, property, value) {
      try {
        Object.defineProperty(object, property, {
          configurable: true,
          enumerable: true,
          get: function () { return value; }
        });
      } catch (_) {}
    }

    expose(navigator, "standalone", true);
    expose(navigator, "platform", "iPhone");
    expose(navigator, "vendor", "Apple Computer, Inc.");
    expose(navigator, "maxTouchPoints", 5);

    var originalMatchMedia = window.matchMedia.bind(window);
    window.matchMedia = function (query) {
      if (/display-mode\s*:\s*standalone/i.test(String(query))) {
        return {
          matches: true,
          media: String(query),
          onchange: null,
          addListener: function () {},
          removeListener: function () {},
          addEventListener: function () {},
          removeEventListener: function () {},
          dispatchEvent: function () { return false; }
        };
      }
      return originalMatchMedia(query);
    };

    window.__SBC_IOS_HOME_SCREEN__ = true;
  } catch (_) {}
})();
"""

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

        // Se ejecuta en el inicio del documento, antes del JavaScript de Epic.
        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(web, IOS_HOME_SCREEN_BRIDGE, setOf("*"))
        }

        web.webViewClient = object : WebViewClient() {
            override fun onPageStarted(view: WebView, url: String?, favicon: android.graphics.Bitmap?) {
                // Respaldo para WebView antiguos que no soporten document-start.
                view.evaluateJavascript(IOS_HOME_SCREEN_BRIDGE, null)
            }
        }

        web.webChromeClient = object : WebChromeClient() {
            override fun onShowCustomView(view: View, callback: CustomViewCallback) {
                vistaVideo = view
                cerrarVideo = callback
                web.visibility = View.GONE
                raiz.addView(view, FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
                ))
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
