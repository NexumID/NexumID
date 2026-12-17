package com.nexumid.ghost

import android.annotation.SuppressLint
import android.app.Activity
import android.app.AlertDialog
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.net.Uri
import android.os.Bundle
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.webkit.CookieManager
import android.webkit.GeolocationPermissions
import android.webkit.PermissionRequest
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebSettings
import android.webkit.WebStorage
import android.webkit.WebView
import android.webkit.WebViewClient
import android.webkit.WebViewDatabase
import android.widget.Button
import android.widget.EditText
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast
import androidx.webkit.ScriptHandler
import androidx.webkit.WebSettingsCompat
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import java.net.URLEncoder

class MainActivity : Activity() {

    companion object {
        private const val HOME = "https://duckduckgo.com/"
        private const val SEARCH = "https://duckduckgo.com/?q="
    }

    private lateinit var web: WebView
    private lateinit var urlBar: EditText
    private lateinit var progress: ProgressBar
    private lateinit var badge: TextView

    private var profile: DeviceProfile? = null
    private var scriptHandler: ScriptHandler? = null
    private var currentSite: String? = null
    private var spoofJs = ""
    private var clearHistoryOnFinish = false

    private val docStartSupported by lazy {
        WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)
    }
    private val webViewVersion: String? by lazy {
        WebViewCompat.getCurrentWebViewPackage(this)?.versionName
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        web = findViewById(R.id.web)
        urlBar = findViewById(R.id.urlBar)
        progress = findViewById(R.id.progress)
        badge = findViewById(R.id.badge)

        findViewById<Button>(R.id.btnNew).setOnClickListener { forceNewDevice() }
        findViewById<Button>(R.id.btnInfo).setOnClickListener { showInfo() }

        urlBar.setOnEditorActionListener { _, actionId, event ->
            val enter = event?.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
            if (actionId == EditorInfo.IME_ACTION_GO || enter) {
                hideKeyboard()
                openSite(toUrl(urlBar.text.toString()))
                true
            } else false
        }

        configureWebView()
        openSite(intent?.dataString ?: HOME)
    }

    override fun onNewIntent(intent: Intent?) {
        super.onNewIntent(intent)
        intent?.dataString?.let { openSite(it) }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private fun configureWebView() {
        with(web.settings) {
            javaScriptEnabled = true
            domStorageEnabled = true
            loadWithOverviewMode = true
            useWideViewPort = true
            builtInZoomControls = true
            displayZoomControls = false
            setSupportMultipleWindows(false)          // pestañas nuevas abren aquí mismo
            javaScriptCanOpenWindowsAutomatically = false
            mediaPlaybackRequiresUserGesture = true
            setGeolocationEnabled(false)
            allowFileAccess = false
            allowContentAccess = false
            cacheMode = WebSettings.LOAD_DEFAULT
        }

        CookieManager.getInstance().setAcceptCookie(true)
        CookieManager.getInstance().setAcceptThirdPartyCookies(web, false)

        // Quita el encabezado X-Requested-With (delata que es una app y su paquete)
        if (WebViewFeature.isFeatureSupported(WebViewFeature.REQUESTED_WITH_HEADER_ALLOW_LIST)) {
            WebSettingsCompat.setRequestedWithHeaderOriginAllowList(web.settings, emptySet())
        }

        web.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean {
                val scheme = request.url.scheme?.lowercase()
                if (scheme != "http" && scheme != "https") return true   // bloquea intent://, market://, etc.
                if (!request.isForMainFrame || request.isRedirect) return false
                val url = request.url.toString()
                if (siteKey(url) != currentSite) {
                    openSite(url)          // sitio distinto → dispositivo nuevo
                    return true
                }
                return false
            }

            override fun onPageStarted(view: WebView, url: String, favicon: Bitmap?) {
                progress.visibility = View.VISIBLE
                if (!urlBar.hasFocus()) urlBar.setText(url)
                // Respaldo para WebView antiguos sin inyección temprana
                if (!docStartSupported) view.evaluateJavascript(spoofJs, null)
            }

            override fun onPageFinished(view: WebView, url: String) {
                progress.visibility = View.GONE
                if (clearHistoryOnFinish) {
                    view.clearHistory()
                    clearHistoryOnFinish = false
                }
            }
        }

        web.webChromeClient = object : WebChromeClient() {
            override fun onProgressChanged(view: WebView, newProgress: Int) {
                progress.progress = newProgress
            }

            override fun onPermissionRequest(request: PermissionRequest) = request.deny()

            override fun onGeolocationPermissionsShowPrompt(
                origin: String, callback: GeolocationPermissions.Callback
            ) = callback.invoke(origin, false, false)
        }
    }

    /** Abre una URL; si es otro sitio, primero borra todo y crea un dispositivo nuevo. */
    private fun openSite(url: String) {
        val site = siteKey(url)
        if (site != currentSite || profile == null) {
            currentSite = site
            newIdentity { load(url) }
        } else {
            load(url)
        }
    }

    private fun forceNewDevice() {
        val target = web.url?.takeIf { it.startsWith("http") } ?: HOME
        currentSite = siteKey(target)
        newIdentity { load(target) }
    }

    private fun load(url: String) {
        val p = profile ?: return
        web.loadUrl(url, mapOf("Accept-Language" to p.acceptLanguage))
    }

    /** Borra todo rastro y genera una identidad nueva. */
    private fun newIdentity(onReady: () -> Unit) {
        web.stopLoading()
        val cookies = CookieManager.getInstance()
        cookies.removeAllCookies { _ ->
            cookies.flush()
            WebStorage.getInstance().deleteAllData()          // localStorage, IndexedDB, etc.
            web.clearCache(true)
            web.clearFormData()
            GeolocationPermissions.getInstance().clearAll()
            WebViewDatabase.getInstance(this).clearHttpAuthUsernamePassword()
            clearHistoryOnFinish = true

            val p = DeviceProfile.random(webViewVersion)
            profile = p
            web.settings.userAgentString = p.userAgent
            spoofJs = SpoofScript.build(p)

            scriptHandler?.remove()
            scriptHandler = null
            if (docStartSupported) {
                scriptHandler = WebViewCompat.addDocumentStartJavaScript(web, spoofJs, setOf("*"))
            }

            badge.text = "📱 Dispositivo #${p.number} · ${p.name} · Android ${p.androidVersion}"
            Toast.makeText(this, "Nuevo dispositivo: ${p.name}", Toast.LENGTH_SHORT).show()
            onReady()
        }
    }

    private fun showInfo() {
        val p = profile ?: return
        val extra = if (docStartSupported) "" else
            "\n\n⚠ Tu WebView es antiguo: la protección se aplica un poco más tarde. Actualiza \"Android System WebView\" en Play Store."
        AlertDialog.Builder(this, android.R.style.Theme_Material_Dialog_Alert)
            .setTitle("Dispositivo #${p.number}")
            .setMessage(p.summary() + extra)
            .setPositiveButton("Nuevo dispositivo") { _, _ -> forceNewDevice() }
            .setNegativeButton("Cerrar", null)
            .show()
    }

    /** "m.facebook.com" y "www.facebook.com" cuentan como el mismo sitio. */
    private fun siteKey(url: String): String {
        val host = Uri.parse(url).host?.lowercase()?.removePrefix("www.") ?: return url
        val parts = host.split('.')
        if (parts.size <= 2 || host.all { it.isDigit() || it == '.' }) return host
        val sld = parts[parts.size - 2]
        val tld = parts.last()
        val secondLevel = setOf("com", "co", "net", "org", "gob", "gov", "edu", "ac", "mil", "nom")
        val take = if (tld.length == 2 && sld in secondLevel) 3 else 2
        return parts.takeLast(take).joinToString(".")
    }

    private fun toUrl(input: String): String {
        val t = input.trim()
        return when {
            t.isEmpty() -> HOME
            t.startsWith("http://") || t.startsWith("https://") -> t
            t.contains(' ') || !t.contains('.') -> SEARCH + URLEncoder.encode(t, "UTF-8")
            else -> "https://$t"
        }
    }

    private fun hideKeyboard() {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        imm.hideSoftInputFromWindow(urlBar.windowToken, 0)
        urlBar.clearFocus()
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        if (web.canGoBack()) web.goBack() else super.onBackPressed()
    }

    override fun onDestroy() {
        scriptHandler?.remove()
        web.destroy()
        super.onDestroy()
    }
}
