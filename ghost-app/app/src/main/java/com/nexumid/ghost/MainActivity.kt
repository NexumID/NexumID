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
        private const val PREFS = "ghost"
        private const val KEY_LOCKED = "locked"
        private const val KEY_PROFILE = "profile"
        private const val KEY_COUNTER = "counter"
        /** Solo se limpia el disco una vez por arranque, antes de que WebView se cargue. */
        private var diskWiped = false
    }

    private lateinit var web: WebView
    private lateinit var urlBar: EditText
    private lateinit var progress: ProgressBar
    private lateinit var badge: TextView
    private lateinit var btnLock: Button
    private val prefs by lazy { getSharedPreferences(PREFS, Context.MODE_PRIVATE) }

    /** true = dispositivo fijo; false = dispositivo nuevo en cada sitio. */
    private var locked: Boolean
        get() = prefs.getBoolean(KEY_LOCKED, false)
        set(v) { prefs.edit().putBoolean(KEY_LOCKED, v).apply() }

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
        // En modo Random, cada vez que abres la app se borra TODO lo que WebView
        // guardó en disco (caché, GPUCache, Service Workers, IndexedDB, cookies...)
        if (!diskWiped && !locked) wipeDisk()
        diskWiped = true
        setContentView(R.layout.activity_main)

        web = findViewById(R.id.web)
        urlBar = findViewById(R.id.urlBar)
        progress = findViewById(R.id.progress)
        badge = findViewById(R.id.badge)
        btnLock = findViewById(R.id.btnLock)
        btnLock.setOnClickListener { toggleLock() }
        DeviceProfile.counter = prefs.getInt(KEY_COUNTER, 0)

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
        updateLockButton()

        // Si quedó fijo, se recupera el mismo dispositivo aunque se cierre la app
        if (locked) {
            DeviceProfile.fromJson(prefs.getString(KEY_PROFILE, null))?.let { applyProfile(it) }
        }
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
                if (!locked && siteKey(url) != currentSite) {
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
        if (profile == null || (!locked && site != currentSite)) {
            currentSite = site
            newIdentity { load(url) }
        } else {
            load(url)
        }
    }

    /** Botón "Nuevo": sesión desde cero en la página de inicio. */
    private fun forceNewDevice() {
        web.loadUrl("about:blank")              // sale del sitio y suelta su memoria
        urlBar.setText("")
        currentSite = siteKey(HOME)
        newIdentity { load(HOME) }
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
            web.clearMatches()
            web.clearSslPreferences()
            WebView.clearClientCertPreferences(null)
            GeolocationPermissions.getInstance().clearAll()
            WebViewDatabase.getInstance(this).clearHttpAuthUsernamePassword()
            clearHistoryOnFinish = true

            val p = DeviceProfile.random(webViewVersion)
            prefs.edit().putInt(KEY_COUNTER, DeviceProfile.counter).apply()
            applyProfile(p)
            if (locked) saveProfile()
            Toast.makeText(this, "🧹 Caché, historial, cookies y datos borrados\nNuevo: ${p.name} en ${p.city}", Toast.LENGTH_LONG).show()
            onReady()
        }
    }

    /** Borra las carpetas internas de WebView. Solo antes de crear el WebView. */
    private fun wipeDisk() {
        try {
            java.io.File(applicationInfo.dataDir, "app_webview").deleteRecursively()
            java.io.File(applicationInfo.dataDir, "app_textures").deleteRecursively()
            cacheDir.listFiles()?.forEach { it.deleteRecursively() }
            codeCacheDir.listFiles()?.forEach { it.deleteRecursively() }
        } catch (_: Exception) {}
    }

    /** Aplica una identidad (sin borrar datos). */
    private fun applyProfile(p: DeviceProfile) {
        profile = p
        web.settings.userAgentString = p.userAgent
        spoofJs = SpoofScript.build(p)
        scriptHandler?.remove()
        scriptHandler = null
        if (docStartSupported) {
            scriptHandler = WebViewCompat.addDocumentStartJavaScript(web, spoofJs, setOf("*"))
        }
        updateBadge()
    }

    private fun saveProfile() {
        profile?.let { prefs.edit().putString(KEY_PROFILE, it.toJson()).apply() }
    }

    /** Activa / desactiva el modo fijo. */
    private fun toggleLock() {
        locked = !locked
        if (locked) {
            saveProfile()
            Toast.makeText(this, "Dispositivo fijo: ${profile?.name ?: ""}", Toast.LENGTH_SHORT).show()
        } else {
            prefs.edit().remove(KEY_PROFILE).apply()
            Toast.makeText(this, "Random activado: cambia en cada sitio", Toast.LENGTH_SHORT).show()
            // Desde ahora, el próximo sitio distinto genera un dispositivo nuevo
            currentSite = web.url?.let { siteKey(it) } ?: currentSite
        }
        updateLockButton()
        updateBadge()
    }

    private fun updateLockButton() {
        btnLock.text = if (locked) "🔒 Fijo" else "🎲 Random"
        btnLock.setTextColor(if (locked) 0xFF04101F.toInt() else 0xFF00B3FF.toInt())
        btnLock.backgroundTintList = android.content.res.ColorStateList.valueOf(
            if (locked) 0xFFFFB300.toInt() else 0xFF1B2A4A.toInt()
        )
    }

    private fun updateBadge() {
        val p = profile ?: return
        val mode = if (locked) "🔒 FIJO" else "🎲 RANDOM"
        badge.text = "$mode · #${p.number} · ${p.name} · ${p.osLabel} · 📍 ${p.city}"
    }

    private fun showInfo() {
        val p = profile ?: return
        val extra = if (docStartSupported) "" else
            "\n\n⚠ Tu WebView es antiguo: la protección se aplica un poco más tarde. Actualiza \"Android System WebView\" en Play Store."
        AlertDialog.Builder(this, android.R.style.Theme_Material_Dialog_Alert)
            .setTitle((if (locked) "🔒 Fijo · " else "🎲 Random · ") + "Dispositivo #${p.number}")
            .setMessage(
                p.summary() + extra +
                "\n\n🧹 Cada sesión nueva borra: caché, historial, cookies, localStorage, IndexedDB, Service Workers, formularios, contraseñas HTTP, permisos y certificados." +
                "\n\n" + if (locked)
                    "Modo fijo: se mantiene este dispositivo y sus sesiones en todos los sitios, aunque cierres la app. \"Nuevo\" cambia el dispositivo fijo."
                else
                    "Modo random: cada sitio distinto borra todo y crea un dispositivo nuevo."
            )
            .setPositiveButton("Nuevo dispositivo") { _, _ -> forceNewDevice() }
            .setNeutralButton(if (locked) "Volver a random" else "Fijar este") { _, _ -> toggleLock() }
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
