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
import androidx.browser.customtabs.CustomTabColorSchemeParams
import androidx.browser.customtabs.CustomTabsIntent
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
        private const val KEY_MODE = "mode"
        private const val RANDOM = "random"
        private const val FIXED = "fijo"
        private const val NORMAL = "normal"
        private const val KEY_PROFILE = "profile"
        private const val KEY_COUNTER = "counter"
        /** Solo se limpia el disco una vez por arranque, antes de que WebView se cargue. */
        private var diskWiped = false

        /** Google no permite iniciar sesión dentro de un WebView: estas van a una pestaña de Chrome. */
        private val GOOGLE_HOSTS = setOf(
            "accounts.google.com", "mail.google.com", "gmail.com", "www.gmail.com",
            "myaccount.google.com", "accounts.youtube.com"
        )
    }

    private lateinit var web: WebView
    private lateinit var urlBar: EditText
    private lateinit var progress: ProgressBar
    private lateinit var badge: TextView
    private lateinit var btnLock: Button
    private val prefs by lazy { getSharedPreferences(PREFS, Context.MODE_PRIVATE) }

    /** random = dispositivo nuevo por sitio; fijo = mismo disfraz; normal = tu teléfono real. */
    private var mode: String
        get() = prefs.getString(KEY_MODE, null)
            ?: if (prefs.getBoolean(KEY_LOCKED, false)) FIXED else RANDOM
        set(v) { prefs.edit().putString(KEY_MODE, v).apply() }
    private val locked get() = mode == FIXED
    private val normal get() = mode == NORMAL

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
        if (!diskWiped && mode == RANDOM) wipeDisk()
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
            // Modo fijo: recupera el dispositivo guardado. Si no se puede leer
            // (por ejemplo, tras actualizar la app), crea uno SIN borrar las sesiones.
            val saved = DeviceProfile.fromJson(prefs.getString(KEY_PROFILE, null))
            if (saved != null) applyProfile(saved) else {
                applyProfile(DeviceProfile.random(webViewVersion))
                saveProfile()
            }
        }
        if (normal) applyNormal()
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
                if (!request.isForMainFrame) return false
                val url = request.url.toString()
                if (isGoogleLogin(url)) {
                    val from = view.url
                    if (from != null && from.startsWith("http") && !isGoogleLogin(from)) offerSiteInChrome(from)
                    else openInChromeTab(url)
                    return true
                }
                // Los enlaces que tocas dentro de una página (vincular, verificar, pagar,
                // pestañas nuevas) siguen en la MISMA sesión: no se borra nada.
                // Solo se crea dispositivo nuevo al escribir un sitio en la barra o tocar "Nuevo".
                currentSite = siteKey(url)
                return false
            }

            override fun onPageStarted(view: WebView, url: String, favicon: Bitmap?) {
                progress.visibility = View.VISIBLE
                if (!urlBar.hasFocus()) urlBar.setText(url)
                // Respaldo para WebView antiguos sin inyección temprana
                if (!docStartSupported && spoofJs.isNotEmpty()) view.evaluateJavascript(spoofJs, null)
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

    private fun isGoogleLogin(url: String): Boolean =
        Uri.parse(url).host?.lowercase() in GOOGLE_HOSTS

    /** Abre Gmail / inicio de sesión de Google en una pestaña segura de Chrome. */
    private fun openInChromeTab(url: String, quiet: Boolean = false) {
        if (!quiet) Toast.makeText(this, "Google exige iniciar sesión en Chrome: se abre en una pestaña segura", Toast.LENGTH_LONG).show()
        try {
            CustomTabsIntent.Builder()
                .setDefaultColorSchemeParams(
                    CustomTabColorSchemeParams.Builder().setToolbarColor(0xFF0D1424.toInt()).build()
                )
                .setShowTitle(true)
                .build()
                .launchUrl(this, Uri.parse(url))
        } catch (e: Exception) {
            try { startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))) } catch (_: Exception) {}
        }
    }

    /** Un sitio pidió "Iniciar sesión con Google": se ofrece abrir el sitio completo en Chrome. */
    private fun offerSiteInChrome(siteUrl: String) {
        val host = Uri.parse(siteUrl).host ?: siteUrl
        AlertDialog.Builder(this, android.R.style.Theme_Material_Dialog_Alert)
            .setTitle("Iniciar sesión con Google")
            .setMessage("Google no permite iniciar sesión dentro de esta app.\n\n" +
                "¿Abrir $host en Chrome? Ahí el botón de Google funciona normal.")
            .setPositiveButton("Abrir en Chrome") { _, _ -> openInChromeTab(siteUrl, quiet = true) }
            .setNegativeButton("Cancelar", null)
            .show()
    }

    /** Abre una URL; si es otro sitio, primero borra todo y crea un dispositivo nuevo. */
    private fun openSite(url: String) {
        if (isGoogleLogin(url)) { openInChromeTab(url); return }
        val site = siteKey(url)
        if (normal) {
            currentSite = site
            load(url)
            return
        }
        if (profile == null || (mode == RANDOM && site != currentSite)) {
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
        val p = profile
        if (normal || p == null) web.loadUrl(url)
        else web.loadUrl(url, mapOf("Accept-Language" to p.acceptLanguage))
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

            if (normal) {
                applyNormal()
                Toast.makeText(this, "🧹 Sesión desde cero · 📱 tu teléfono real", Toast.LENGTH_LONG).show()
                onReady()
                return@removeAllCookies
            }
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

    /** Modo normal: sin disfraz, el navegador se muestra como tu teléfono real. */
    private fun applyNormal() {
        profile = null
        spoofJs = ""
        scriptHandler?.remove()
        scriptHandler = null
        web.settings.userAgentString = null          // vuelve al User-Agent real de WebView
        updateBadge()
    }

    private fun saveProfile() {
        profile?.let { prefs.edit().putString(KEY_PROFILE, it.toJson()).apply() }
    }

    /** Cambia de modo: Random → Fijo → Normal → Random. */
    private fun toggleLock() {
        switchMode(when (mode) { RANDOM -> FIXED; FIXED -> NORMAL; else -> RANDOM })
    }

    private fun switchMode(newMode: String) {
        mode = newMode
        currentSite = web.url?.let { siteKey(it) } ?: currentSite
        when (newMode) {
            FIXED -> {
                if (profile == null) {
                    // Viene de Normal: necesita un dispositivo para fijar
                    newIdentity { load(web.url?.takeIf { it.startsWith("http") } ?: HOME) }
                } else saveProfile()
                Toast.makeText(this, "🔒 Dispositivo fijo: ${profile?.name ?: "nuevo"}", Toast.LENGTH_SHORT).show()
            }
            NORMAL -> {
                prefs.edit().remove(KEY_PROFILE).apply()
                applyNormal()
                web.reload()
                Toast.makeText(this, "📱 Modo normal: navegas como tu teléfono real", Toast.LENGTH_SHORT).show()
            }
            else -> {
                prefs.edit().remove(KEY_PROFILE).apply()
                if (profile == null) newIdentity { load(web.url?.takeIf { it.startsWith("http") } ?: HOME) }
                Toast.makeText(this, "🎲 Random: cambia en cada sitio", Toast.LENGTH_SHORT).show()
            }
        }
        updateLockButton()
        updateBadge()
    }

    private fun updateLockButton() {
        btnLock.text = when (mode) { FIXED -> "🔒 Fijo"; NORMAL -> "📱 Normal"; else -> "🎲 Random" }
        btnLock.setTextColor(if (mode == RANDOM) 0xFF00B3FF.toInt() else 0xFF04101F.toInt())
        btnLock.backgroundTintList = android.content.res.ColorStateList.valueOf(
            when (mode) { FIXED -> 0xFFFFB300.toInt(); NORMAL -> 0xFF2ECC71.toInt(); else -> 0xFF1B2A4A.toInt() }
        )
    }

    private fun updateBadge() {
        if (normal) {
            badge.text = "📱 NORMAL · tu teléfono real, sin disfraz"
            return
        }
        val p = profile ?: return
        val mode = if (locked) "🔒 FIJO" else "🎲 RANDOM"
        badge.text = "$mode · #${p.number} · ${p.name} · ${p.osLabel} · 📍 ${p.city}"
    }

    private fun showInfo() {
        if (normal) {
            AlertDialog.Builder(this, android.R.style.Theme_Material_Dialog_Alert)
                .setTitle("📱 Modo normal")
                .setMessage("Navegas como tu teléfono real: sin modelo, pantalla, GPU ni ubicación falsos. " +
                    "Las sesiones se mantienen entre sitios.\n\n\"Nuevo\" borra caché, historial, cookies y datos, y abre una sesión desde cero.")
                .setPositiveButton("Sesión desde cero") { _, _ -> forceNewDevice() }
                .setNeutralButton("Volver a random") { _, _ -> switchMode(RANDOM) }
                .setNegativeButton("Cerrar", null)
                .show()
            return
        }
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
                    "Modo random: cada sitio que escribes en la barra borra todo y crea un dispositivo nuevo. Los enlaces que tocas dentro de una página siguen en la misma sesión."
            )
            .setPositiveButton("Nuevo dispositivo") { _, _ -> forceNewDevice() }
            .setNeutralButton(if (locked) "Modo normal" else "Fijar este") { _, _ -> switchMode(if (locked) NORMAL else FIXED) }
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
