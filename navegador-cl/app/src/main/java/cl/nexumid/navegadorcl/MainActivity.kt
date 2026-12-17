package cl.nexumid.navegadorcl

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Intent
import android.graphics.Bitmap
import android.os.Bundle
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.webkit.CookieManager
import android.webkit.GeolocationPermissions
import android.webkit.WebChromeClient
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebSettings
import android.webkit.WebStorage
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.Button
import android.widget.EditText
import android.widget.ProgressBar
import android.widget.TextView
import androidx.webkit.ProxyConfig
import androidx.webkit.ProxyController
import androidx.webkit.ScriptHandler
import androidx.webkit.WebSettingsCompat
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import java.net.URLEncoder
import java.util.Locale
import java.util.concurrent.Executor
import kotlin.random.Random

class MainActivity : Activity() {

    companion object {
        const val HOME = "https://duckduckgo.com/?kl=cl-es"
        const val ACCEPT_LANG = "es-CL,es;q=0.9,en-US;q=0.8,en;q=0.7"
        const val MAX_AUTO_SWITCHES = 6

        // Errores típicos de un proxy caído: se cambia de proxy automáticamente
        val PROXY_ERRORS = setOf(
            WebViewClient.ERROR_CONNECT,
            WebViewClient.ERROR_TIMEOUT,
            WebViewClient.ERROR_HOST_LOOKUP,
            WebViewClient.ERROR_PROXY_AUTHENTICATION,
            WebViewClient.ERROR_IO,
            WebViewClient.ERROR_FAILED_SSL_HANDSHAKE,
            WebViewClient.ERROR_UNKNOWN,
        )

        // Centro de Santiago; cada sesión recibe un punto cercano distinto
        const val LAT = -33.4489
        const val LON = -70.6693
    }

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)
    private val ui = Executor { runOnUiThread(it) }

    private lateinit var web: WebView
    private lateinit var status: TextView
    private lateinit var progress: ProgressBar
    private lateinit var urlBox: EditText
    private lateinit var scanner: ProxyScanner

    private var proxies: List<ProxyInfo> = emptyList()
    private var current = -1                 // -1 = conexión directa
    private var scanJob: Job? = null
    private var scriptHandler: ScriptHandler? = null
    private var script = ""
    private var lastUrl = HOME
    private var autoSwitches = 0

    // ================================================================== //
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        web = findViewById(R.id.web)
        status = findViewById(R.id.status)
        progress = findViewById(R.id.progress)
        urlBox = findViewById(R.id.url)
        scanner = ProxyScanner(this)

        wipeAll()            // siempre se parte limpio
        setupWebView()
        installScript()

        findViewById<Button>(R.id.btnGo).setOnClickListener { go() }
        urlBox.setOnEditorActionListener { _, id, _ ->
            if (id == EditorInfo.IME_ACTION_GO) { go(); true } else false
        }
        findViewById<Button>(R.id.btnNew).setOnClickListener { newSession() }
        findViewById<Button>(R.id.btnNext).setOnClickListener {
            autoSwitches = 0
            nextProxy(lastUrl)
        }
        findViewById<Button>(R.id.btnScan).setOnClickListener {
            autoSwitches = 0
            startScan(lastUrl)
        }

        // Escaneo en CADA apertura de la app
        startScan(intent?.dataString ?: HOME)
    }

    override fun onNewIntent(intent: Intent?) {
        super.onNewIntent(intent)
        intent?.dataString?.let { load(it) }
    }

    @Deprecated("Se mantiene por compatibilidad con Android 7-12")
    override fun onBackPressed() {
        if (web.canGoBack()) web.goBack() else super.onBackPressed()
    }

    override fun onDestroy() {
        scope.cancel()
        wipeAll()            // al cerrar no queda nada
        web.destroy()
        super.onDestroy()
    }

    // ================================================================== //
    //  WebView
    // ================================================================== //
    @SuppressLint("SetJavaScriptEnabled")
    private fun setupWebView() {
        val s = web.settings
        s.javaScriptEnabled = true
        s.domStorageEnabled = true                 // los sitios lo necesitan; se borra en cada sesión
        s.cacheMode = WebSettings.LOAD_NO_CACHE    // sin caché
        s.setGeolocationEnabled(false)             // nunca el GPS real
        s.allowFileAccess = false
        s.allowContentAccess = false
        s.mediaPlaybackRequiresUserGesture = true
        s.builtInZoomControls = true
        s.displayZoomControls = false
        s.useWideViewPort = true
        s.loadWithOverviewMode = true
        // Quita las marcas de "WebView" del User-Agent para parecer Chrome
        s.userAgentString = s.userAgentString
            .replace("; wv", "")
            .replace(Regex("""Version/\d+\.\d+ """), "")

        CookieManager.getInstance().setAcceptCookie(true)
        CookieManager.getInstance().setAcceptThirdPartyCookies(web, false)

        // No enviar el nombre de la app en el encabezado X-Requested-With
        if (WebViewFeature.isFeatureSupported(WebViewFeature.REQUESTED_WITH_HEADER_ALLOW_LIST)) {
            WebSettingsCompat.setRequestedWithHeaderOriginAllowList(s, emptySet())
        }

        web.webViewClient = object : WebViewClient() {
            override fun onPageStarted(view: WebView, url: String?, favicon: Bitmap?) {
                if (url != null && url.startsWith("http")) {
                    lastUrl = url
                    urlBox.setText(url)
                }
                // Respaldo para WebViews antiguos sin scripts de inicio
                if (scriptHandler == null) view.evaluateJavascript(script, null)
            }

            override fun onReceivedError(
                view: WebView,
                request: WebResourceRequest,
                error: WebResourceError,
            ) {
                if (!request.isForMainFrame) return
                if (current >= 0 && error.errorCode in PROXY_ERRORS &&
                    autoSwitches < MAX_AUTO_SWITCHES
                ) {
                    autoSwitches++
                    setStatus("↻ El proxy falló; cambiando… ($autoSwitches/$MAX_AUTO_SWITCHES)")
                    val target = request.url.toString()
                    view.post { nextProxy(target) }
                } else if (current >= 0) {
                    setStatus("⚠️ Varios proxies fallaron. Toca «Re-escanear».")
                }
            }
        }

        web.webChromeClient = object : WebChromeClient() {
            override fun onGeolocationPermissionsShowPrompt(
                origin: String?,
                callback: GeolocationPermissions.Callback?,
            ) {
                callback?.invoke(origin, false, false)
            }

            override fun onProgressChanged(view: WebView?, newProgress: Int) {
                if (scanJob?.isActive == true) return
                progress.isIndeterminate = false
                progress.max = 100
                progress.progress = newProgress
                progress.visibility = if (newProgress < 100) View.VISIBLE else View.INVISIBLE
            }
        }
    }

    /** Crea el script de privacidad con una semilla y ubicación nuevas. */
    private fun installScript() {
        val lat = LAT + Random.nextDouble(-0.04, 0.04)
        val lon = LON + Random.nextDouble(-0.04, 0.04)
        script = assets.open("privacy.js").bufferedReader().use { it.readText() }
            .replace("__SEED__", Random.nextInt(1, Int.MAX_VALUE).toString())
            .replace("__LAT__", String.format(Locale.US, "%.5f", lat))
            .replace("__LON__", String.format(Locale.US, "%.5f", lon))
            .replace("__ACC__", Random.nextInt(20, 90).toString())

        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            scriptHandler?.remove()
            scriptHandler = WebViewCompat.addDocumentStartJavaScript(web, script, setOf("*"))
        }
    }

    /** Borra cookies, localStorage, sessionStorage, IndexedDB, caché e historial. */
    private fun wipeAll() {
        CookieManager.getInstance().removeAllCookies(null)
        CookieManager.getInstance().flush()
        WebStorage.getInstance().deleteAllData()
        GeolocationPermissions.getInstance().clearAll()
        if (::web.isInitialized) {
            web.clearCache(true)
            web.clearHistory()
            web.clearFormData()
        }
    }

    // ================================================================== //
    //  Proxies
    // ================================================================== //
    private fun startScan(thenLoad: String) {
        scanJob?.cancel()
        web.stopLoading()
        progress.visibility = View.VISIBLE
        progress.isIndeterminate = true
        setStatus("🔎 Buscando proxies de Chile…")

        scanJob = scope.launch {
            val found = scanner.scan { done, total, ok ->
                runOnUiThread {
                    progress.isIndeterminate = false
                    progress.max = maxOf(total, 1)
                    progress.progress = done
                    setStatus("🔎 Probando $done/$total · funcionan en Chile: $ok")
                }
            }
            proxies = found
            current = -1
            if (found.isEmpty()) useDirect { load(thenLoad) } else applyProxy(0) { load(thenLoad) }
        }
    }

    private fun applyProxy(index: Int, then: () -> Unit) {
        if (!WebViewFeature.isFeatureSupported(WebViewFeature.PROXY_OVERRIDE)) {
            current = -1
            setStatus("⚠️ Este teléfono no permite proxy en WebView: actualiza «Android System WebView».")
            then()
            return
        }
        current = index
        val p = proxies[index]
        val config = ProxyConfig.Builder().addProxyRule("http://${p.key}").build()
        ProxyController.getInstance().setProxyOverride(config, ui) {
            setStatus("🇨🇱 IP ${p.exitIp} · ${p.latencyMs} ms · proxy ${index + 1}/${proxies.size}")
            then()
        }
    }

    /** Sin proxies chilenos: conexión directa (tu IP real, que ya es de Chile). */
    private fun useDirect(then: () -> Unit) {
        current = -1
        val msg = "⚠️ Sin proxy chileno disponible: conexión directa (tu IP real de Chile)"
        if (WebViewFeature.isFeatureSupported(WebViewFeature.PROXY_OVERRIDE)) {
            ProxyController.getInstance().clearProxyOverride(ui) {
                setStatus(msg)
                then()
            }
        } else {
            setStatus(msg)
            then()
        }
    }

    /** Pasa al siguiente proxy; si se acabaron, vuelve a escanear. */
    private fun nextProxy(target: String) {
        val n = current + 1
        if (proxies.isEmpty() || n >= proxies.size) {
            startScan(target)
            return
        }
        applyProxy(n) { load(target) }
    }

    // ================================================================== //
    //  Navegación
    // ================================================================== //
    private fun newSession() {
        web.stopLoading()
        wipeAll()
        installScript()      // nueva huella de Canvas/WebGL/Audio y nueva ubicación
        autoSwitches = 0
        setStatus("🧹 Sesión borrada. Cambiando de identidad…")
        nextProxy(HOME)
    }

    private fun go() {
        load(urlBox.text.toString())
        (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager)
            .hideSoftInputFromWindow(urlBox.windowToken, 0)
        web.requestFocus()
    }

    private fun load(raw: String) {
        val url = normalize(raw)
        lastUrl = url
        urlBox.setText(url)
        web.loadUrl(url, mapOf("Accept-Language" to ACCEPT_LANG))
    }

    private fun normalize(text: String): String {
        val s = text.trim()
        return when {
            s.isEmpty() -> HOME
            s.startsWith("http://") || s.startsWith("https://") -> s
            !s.contains(' ') && s.contains('.') -> "https://$s"
            else -> "https://duckduckgo.com/?kl=cl-es&q=" + URLEncoder.encode(s, "UTF-8")
        }
    }

    private fun setStatus(text: String) {
        status.text = text
    }
}
