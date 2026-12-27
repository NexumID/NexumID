package com.example.visoriphone

import android.app.Activity
import android.content.pm.ActivityInfo
import android.os.Bundle
import android.view.KeyEvent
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
 * Módulo Epic+ En Vivo para TV:
 * - Mantiene la compatibilidad que Epic exige para la vista iPhone/PWA.
 * - Oculta las secciones que no corresponden a deportes en TV.
 * - Convierte la vista en navegable con flechas y OK.
 */
private const val TV_LIVE_BRIDGE = """
(function () {
  try {
    if (window.__SBC_LIVE_TV_PATCH_STARTED__) return;
    window.__SBC_LIVE_TV_PATCH_STARTED__ = true;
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

    var sbcBrandingBusy = false;
    var sbcBrandTerms = [
      ["EPIC+ TV", "SBC TV"], ["Epic+ TV", "SBC TV"],
      ["EPIC+", "SBC"], ["Epic+", "SBC"],
      ["EPIC", "SBC"], ["Epic", "SBC"], ["epic", "SBC"]
    ];

    function sbcBrand(value) {
      var result = String(value || "");
      sbcBrandTerms.forEach(function (pair) {
        result = result.split(pair[0]).join(pair[1]);
      });
      return result;
    }

    function applySbcBrand() {
      if (sbcBrandingBusy || !document.body) return;
      sbcBrandingBusy = true;
      try {
        var walker = document.createTreeWalker(document.body, 4);
        var nodes = [];
        while (walker.nextNode()) nodes.push(walker.currentNode);
        nodes.forEach(function (node) {
          var next = sbcBrand(node.nodeValue);
          if (next !== node.nodeValue) node.nodeValue = next;
        });
        document.querySelectorAll("[alt],[title],[aria-label]").forEach(function (el) {
          ["alt", "title", "aria-label"].forEach(function (attr) {
            var value = el.getAttribute(attr);
            if (value) {
              var branded = sbcBrand(value);
              if (branded !== value) el.setAttribute(attr, branded);
            }
          });
        });
        document.title = "SBC TV";
      } finally {
        sbcBrandingBusy = false;
      }
    }

    var hiddenSections = /^(Canales|Buscar|Pelis|Perfil)$/i;

    function visible(el) {
      var r = el.getBoundingClientRect();
      var s = getComputedStyle(el);
      return r.width > 0 && r.height > 0 &&
        s.display !== "none" && s.visibility !== "hidden";
    }

    function hideInstallGuide() {
      if (!document.body) return;
      var nodes = Array.from(document.body.querySelectorAll("*"));
      nodes.forEach(function (el) {
        var text = (el.innerText || el.textContent || "").trim();
        if (text.indexOf("Guárdala como app") < 0 &&
            text.indexOf("Mira cómo se hace") < 0) return;
        if (text.length > 500) return;
        var target = el;
        for (var i = 0; i < 12 && target.parentElement; i++) {
          var position = getComputedStyle(target).position;
          if (position === "fixed" || position === "absolute") break;
          target = target.parentElement;
        }
        if (target && target !== document.body) {
          target.style.setProperty("display", "none", "important");
          target.style.setProperty("visibility", "hidden", "important");
        }
      });
    }

    function forceHorizontalTV() {
      if (!document.documentElement) return;
      document.documentElement.style.setProperty("writing-mode", "horizontal-tb", "important");
      if (document.body) document.body.style.setProperty("writing-mode", "horizontal-tb", "important");
      document.documentElement.style.setProperty("transform", "none", "important");
      if (document.body) document.body.style.setProperty("transform", "none", "important");
      var rootStyle = document.getElementById("sbc-tv-root-style");
      if (!rootStyle) {
        rootStyle = document.createElement("style");
        rootStyle.id = "sbc-tv-root-style";
        rootStyle.textContent =
          "html,body { writing-mode:horizontal-tb !important; transform:none !important; rotate:none !important; }" +
          "body > * { writing-mode:horizontal-tb !important; transform:none !important; rotate:none !important; }";
        (document.head || document.documentElement).appendChild(rootStyle);
      }
      document.querySelectorAll("*").forEach(function (el) {
        var style = getComputedStyle(el);
        if (style.writingMode && style.writingMode !== "horizontal-tb") {
          el.style.setProperty("writing-mode", "horizontal-tb", "important");
        }
        if (style.transform && style.transform !== "none" &&
            style.transform.indexOf("matrix(0") === 0) {
          el.style.setProperty("transform", "none", "important");
        }
      });
    }

    function selectOnlyLiveAndChannels() {
      var nav = document.getElementById("barra-tele");
      if (nav) {
        nav.querySelectorAll("[data-ir]").forEach(function (el) {
          var keep = el.getAttribute("data-ir") === "vivo" ||
                     el.getAttribute("data-ir") === "canales";
          el.style.setProperty("display", keep ? "flex" : "none", "important");
          el.hidden = !keep;
        });
      }
      document.querySelectorAll("main > section").forEach(function (section) {
        var keep = section.id === "vista-vivo" || section.id === "vista-canales";
        section.hidden = !keep;
        section.style.setProperty("display", keep ? "block" : "none", "important");
      });
      var vivo = document.querySelector("#barra-tele [data-ir='vivo']");
      if (vivo && document.getElementById("vista-vivo")?.hidden) vivo.click();
    }

    function hideMobileSections() {
      applySbcBrand();
      hideInstallGuide();
      forceHorizontalTV();
      selectOnlyLiveAndChannels();
      document.querySelectorAll("button,a,[role='button'],[tabindex]").forEach(function (el) {
        var text = (el.innerText || el.textContent || "").replace(/\s+/g, " ").trim();
        var hide = /^(Buscar|Pelis|Perfil|Inicio|Agenda|Próximos|Pasados)$/i.test(text);
        if (hide) {
          var target = el;
          for (var i = 0; i < 4 && target.parentElement; i++) {
            var parentText = (target.parentElement.innerText || "").replace(/\s+/g, " ").trim();
            if (parentText.length > 80) break;
            target = target.parentElement;
          }
          target.style.setProperty("display", "none", "important");
        }
      });
    }

    function items() {
      hideMobileSections();
      return Array.from(document.querySelectorAll(
        "button,a,[role='button'],[tabindex],[onclick]"
      )).filter(function (el) {
        return visible(el) && !hiddenSections.test(
          (el.innerText || el.textContent || "").trim()
        );
      });
    }

    function focusItem(el) {
      if (!el) return;
      el.setAttribute("tabindex", "0");
      el.focus({preventScroll: true});
      el.scrollIntoView({block: "nearest", inline: "nearest"});
    }

    function move(dx, dy) {
      var all = items();
      var current = document.activeElement;
      if (!all.length) return;
      if (!all.includes(current)) return focusItem(all[0]);

      var a = current.getBoundingClientRect();
      var ax = a.left + a.width / 2;
      var ay = a.top + a.height / 2;
      var best = null;
      var bestScore = Infinity;

      all.forEach(function (el) {
        if (el === current) return;
        var r = el.getBoundingClientRect();
        var x = r.left + r.width / 2 - ax;
        var y = r.top + r.height / 2 - ay;
        if ((dx && Math.sign(x) !== dx) || (dy && Math.sign(y) !== dy)) return;
        var primary = dx ? Math.abs(x) : Math.abs(y);
        var secondary = dx ? Math.abs(y) : Math.abs(x);
        var score = primary * 1.5 + secondary * 0.7;
        if (score < bestScore) {
          bestScore = score;
          best = el;
        }
      });
      if (best) focusItem(best);
    }

    document.addEventListener("keydown", function (event) {
      var key = event.key;
      if (key === "ArrowLeft") { event.preventDefault(); move(-1, 0); }
      else if (key === "ArrowRight") { event.preventDefault(); move(1, 0); }
      else if (key === "ArrowUp") { event.preventDefault(); move(0, -1); }
      else if (key === "ArrowDown") { event.preventDefault(); move(0, 1); }
      else if (key === "Enter" || key === " ") {
        var active = document.activeElement;
        if (active && active !== document.body) {
          event.preventDefault();
          active.click();
        }
      }
    }, true);

    var style = document.createElement("style");
    style.textContent =
      "button:focus,a:focus,[role='button']:focus,[tabindex]:focus {" +
      "outline:4px solid #b8ff27 !important; outline-offset:5px !important;" +
      "box-shadow:0 0 18px #b8ff27 !important;}";
    document.documentElement.appendChild(style);

    window.__SBC_LIVE_TV__ = true;
    [0, 700, 1500, 3000, 5000].forEach(function (delay) {
      setTimeout(function () {
        hideMobileSections();
        var list = items();
        if (list.length && !document.activeElement) focusItem(list[0]);
      }, delay);
    });
  } catch (_) {}
})();
"""

class MainActivity : Activity() {
    private lateinit var web: WebView
    private var vistaVideo: View? = null
    private var cerrarVideo: WebChromeClient.CustomViewCallback? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE
        window.decorView.systemUiVisibility =
            View.SYSTEM_UI_FLAG_FULLSCREEN or
            View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or
            View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE

        val raiz = FrameLayout(this)
        web = WebView(this)
        raiz.addView(web)
        setContentView(raiz)

        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        web.settings.userAgentString = UA_IPHONE
        web.settings.useWideViewPort = true
        web.settings.loadWithOverviewMode = true
        web.settings.mediaPlaybackRequiresUserGesture = true
        web.isFocusable = true
        web.isFocusableInTouchMode = true
        web.requestFocus()

        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(web, TV_LIVE_BRIDGE, setOf("*"))
        }

        web.webViewClient = object : WebViewClient() {
            override fun onPageStarted(view: WebView, url: String?, favicon: android.graphics.Bitmap?) {
                view.evaluateJavascript(TV_LIVE_BRIDGE, null)
            }

            override fun onPageFinished(view: WebView, url: String?) {
                // En TV Box antiguos document-start no existe: aquí el DOM ya está listo.
                view.evaluateJavascript(TV_LIVE_BRIDGE, null)
                view.postDelayed({ view.evaluateJavascript(TV_LIVE_BRIDGE, null) }, 1000)
                view.postDelayed({ view.evaluateJavascript(TV_LIVE_BRIDGE, null) }, 2500)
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

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (event.action == KeyEvent.ACTION_UP && event.keyCode == KeyEvent.KEYCODE_BACK) {
            if (vistaVideo != null) {
                web.webChromeClient?.onHideCustomView()
                return true
            }
            if (web.canGoBack()) {
                web.goBack()
                return true
            }
        }
        return super.dispatchKeyEvent(event)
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
