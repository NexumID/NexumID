package com.nexumid.navegador

import android.app.Activity
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import android.app.AlertDialog
import android.content.pm.ShortcutInfo
import android.content.pm.ShortcutManager
import android.graphics.BitmapFactory
import android.graphics.drawable.Icon
import android.os.Build
import org.json.JSONObject
import org.json.JSONTokener
import java.net.URL
import kotlin.concurrent.thread
import android.app.DownloadManager
import android.content.ContentValues
import android.provider.MediaStore
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.OutputStream
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Color
import android.net.Uri
import android.os.Bundle
import android.os.Environment
import android.text.InputType
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.webkit.*
import android.widget.*

open class MainActivity : Activity() {

    // true cuando se abre desde un ícono instalado (modo PWA)
    protected open val modoApp = false

    // Identidad de Safari en iPhone
    private val uaSafari = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) " +
        "AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1"
    private val inicio = "https://www.google.com"

    private val fondo = Color.parseColor("#0B0F17")
    private val neon = Color.parseColor("#2FA8FF")

    private lateinit var web: WebView
    private lateinit var barra: EditText
    private lateinit var progreso: ProgressBar

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val raiz = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(fondo)
            setOnApplyWindowInsetsListener { v, i ->
                @Suppress("DEPRECATION")
                v.setPadding(i.systemWindowInsetLeft, i.systemWindowInsetTop,
                    i.systemWindowInsetRight, i.systemWindowInsetBottom)
                i
            }
        }

        progreso = ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 100
            visibility = View.INVISIBLE
        }

        web = WebView(this)
        configurarWeb()

        barra = EditText(this).apply {
            hint = "Pega un enlace o busca"
            setSingleLine()
            setSelectAllOnFocus(true)
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_VARIATION_URI
            imeOptions = EditorInfo.IME_ACTION_GO
            setTextColor(Color.WHITE)
            setHintTextColor(Color.GRAY)
            textSize = 15f
            setOnEditorActionListener { _, _, _ -> abrir(text.toString()); true }
        }

        val botones = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        fun boton(texto: String, accion: () -> Unit) {
            botones.addView(Button(this, null, android.R.attr.borderlessButtonStyle).apply {
                text = texto
                textSize = 20f
                setTextColor(neon)
                setOnClickListener { accion() }
            }, LinearLayout.LayoutParams(0, -2, 1f))
        }
        boton("‹") { if (web.canGoBack()) web.goBack() }
        boton("›") { if (web.canGoForward()) web.goForward() }
        boton("⌂") { web.loadUrl(inicio) }
        boton("↻") { web.reload() }
        boton("⇪") { menuCompartir() }

        raiz.addView(progreso, LinearLayout.LayoutParams(-1, 8))
        raiz.addView(web, LinearLayout.LayoutParams(-1, 0, 1f))
        raiz.addView(barra, LinearLayout.LayoutParams(-1, -2))
        raiz.addView(botones, LinearLayout.LayoutParams(-1, -2))
        if (modoApp) {
            barra.visibility = View.GONE
            botones.visibility = View.GONE
        }
        setContentView(raiz)

        if (savedInstanceState != null) web.restoreState(savedInstanceState)
        else web.loadUrl(intent?.dataString ?: inicio)
    }

    private fun configurarWeb() {
        web.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = true
            // En modo instalado, iOS no incluye "Safari" en su identidad
            userAgentString = if (modoApp) "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) " +
            "AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148" else uaSafari
            useWideViewPort = true
            loadWithOverviewMode = true
            builtInZoomControls = true
            displayZoomControls = false
        }
        CookieManager.getInstance().setAcceptThirdPartyCookies(web, true)
        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(web, guionIphone(), setOf("*"))
        }

        web.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(v: WebView, r: WebResourceRequest): Boolean {
                val url = r.url
                if (url.scheme == "http" || url.scheme == "https") return false
                // tel:, mailto:, whatsapp:, etc. se abren con su app
                if (r.hasGesture() && url.scheme in listOf("tel", "mailto", "whatsapp", "sms", "geo", "market")) {
                    try { startActivity(Intent(Intent.ACTION_VIEW, url)) }
                    catch (e: Exception) { aviso("No hay app para abrir ese enlace") }
                }
                return true
            }

            override fun onPageStarted(v: WebView, url: String, f: Bitmap?) {
                emularIphone(v)
                if (!barra.hasFocus()) barra.setText(url)
            }

            override fun onPageFinished(v: WebView, url: String) {
                emularIphone(v)
            }

            override fun doUpdateVisitedHistory(v: WebView, url: String, recarga: Boolean) {
                if (!barra.hasFocus()) barra.setText(url)
            }
        }

        web.webChromeClient = object : WebChromeClient() {
            override fun onProgressChanged(v: WebView, p: Int) {
                progreso.progress = p
                progreso.visibility = if (p < 100) View.VISIBLE else View.INVISIBLE
            }
        }

        web.setDownloadListener { url, ua, disposicion, tipo, _ ->
            try {
                val nombre = URLUtil.guessFileName(url, disposicion, tipo)
                val pedido = DownloadManager.Request(Uri.parse(url))
                    .addRequestHeader("User-Agent", ua)
                    .setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
                    .setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, nombre)
                CookieManager.getInstance().getCookie(url)?.let { pedido.addRequestHeader("Cookie", it) }
                (getSystemService(DOWNLOAD_SERVICE) as DownloadManager).enqueue(pedido)
                aviso("Descargando $nombre")
            } catch (e: Exception) {
                aviso("No se pudo descargar")
            }
        }
    }

    private fun abrir(texto: String) {
        val t = texto.trim()
        if (t.isEmpty()) return
        val url = when {
            t.startsWith("http://") || t.startsWith("https://") -> t
            t.contains(".") && !t.contains(" ") -> "https://$t"
            else -> "https://www.google.com/search?q=" + Uri.encode(t)
        }
        barra.clearFocus()
        (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager)
            .hideSoftInputFromWindow(barra.windowToken, 0)
        web.loadUrl(url)
    }

    // Le dice a la página que es un iPhone (y si está instalada)
    private fun guionIphone() = """(function(){
            var app = $modoApp;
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
        })()"""

    private fun emularIphone(v: WebView) = v.evaluateJavascript(guionIphone(), null)

    private fun menuCompartir() {
        AlertDialog.Builder(this)
            .setItems(arrayOf("Agregar a pantalla de inicio", "Exportar para mi app",
                    "Compartir enlace")) { _, cual ->
                when (cual) {
                    0 -> prepararInstalacion()
                    1 -> leerDatos { url, nombre, icono -> exportar(url, nombre, icono) }
                    else -> compartir()
                }
            }.show()
    }

    // Lee el nombre e ícono que la página define para iPhone
    private fun leerDatos(listo: (String, String, String) -> Unit) {
        val url = web.url ?: return
        val js = """(function(){
            var m = document.querySelector('meta[name="apple-mobile-web-app-title"]');
            var i = document.querySelector('link[rel^="apple-touch-icon"]');
            return JSON.stringify({
                nombre: (m && m.content) || document.title,
                icono: i ? i.href : location.origin + '/apple-touch-icon.png'
            });
        })()"""
        web.evaluateJavascript(js) { r ->
            try {
                val datos = JSONObject(JSONTokener(r).nextValue() as String)
                listo(url, datos.getString("nombre").ifBlank { "Web" }, datos.getString("icono"))
            } catch (e: Exception) {
                aviso("Espera a que cargue la página")
            }
        }
    }

    private fun prepararInstalacion() {
        leerDatos { url, nombre, icono ->
            val campo = EditText(this).apply { setText(nombre) }
            AlertDialog.Builder(this)
                .setTitle("Agregar a inicio")
                .setView(campo)
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Agregar") { _, _ ->
                    instalar(url, campo.text.toString().ifBlank { "Web" }, icono)
                }.show()
        }
    }

    private fun bajarIcono(iconoUrl: String): Bitmap? = try {
        val c = URL(iconoUrl).openConnection()
        c.connectTimeout = 8000
        c.readTimeout = 8000
        c.setRequestProperty("User-Agent", uaSafari)
        c.getInputStream().use { BitmapFactory.decodeStream(it) }
    } catch (e: Exception) { null }

    // Genera un zip con el código para incrustar la web en otra app
    private fun exportar(url: String, nombre: String, iconoUrl: String) {
        aviso("Exportando…")
        thread {
            val mensaje = try {
                val icono = bajarIcono(iconoUrl)
                val limpio = nombre.replace(Regex("[^A-Za-z0-9]+"), "_").trim('_').take(30)
                val archivo = "PWA_" + limpio.ifEmpty { "web" } + ".zip"
                if (Build.VERSION.SDK_INT >= 29) {
                    val datos = ContentValues().apply {
                        put(MediaStore.Downloads.DISPLAY_NAME, archivo)
                        put(MediaStore.Downloads.MIME_TYPE, "application/zip")
                    }
                    val destino = contentResolver.insert(
                        MediaStore.Downloads.EXTERNAL_CONTENT_URI, datos)!!
                    contentResolver.openOutputStream(destino)!!.use {
                        escribirZip(it, url, nombre, icono)
                    }
                    "Guardado en Descargas: $archivo"
                } else {
                    val f = File(getExternalFilesDir(null), archivo)
                    f.outputStream().use { escribirZip(it, url, nombre, icono) }
                    "Guardado en ${f.absolutePath}"
                }
            } catch (e: Exception) {
                "No se pudo exportar"
            }
            runOnUiThread { Toast.makeText(this, mensaje, Toast.LENGTH_LONG).show() }
        }
    }

    private fun escribirZip(salida: OutputStream, url: String, nombre: String, icono: Bitmap?) {
        fun literal(t: String) = t.replace("\\", "\\\\").replace("\"", "\\\"").replace("$", "\\$")

        val codigo = """package com.ejemplo.app  // cambia por el paquete de tu app

import android.app.Activity
import android.os.Bundle
import android.webkit.WebView
import android.webkit.WebViewClient

class WebIncrustadaActivity : Activity() {
    private lateinit var web: WebView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        web = WebView(this)
        web.fitsSystemWindows = true
        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        web.settings.userAgentString = "__UA__"
        web.webViewClient = WebViewClient()
        setContentView(web)
        web.loadUrl("__URL__")
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        @Suppress("DEPRECATION")
        if (web.canGoBack()) web.goBack() else super.onBackPressed()
    }
}
""".replace("__UA__", literal(uaSafari)).replace("__URL__", literal(url))

        val leeme = """Cómo incrustar: __NOMBRE__

1. Copia WebIncrustadaActivity.kt a tu proyecto y ajusta la línea package.
2. En AndroidManifest.xml agrega:
   <uses-permission android:name="android.permission.INTERNET" />
   y dentro de <application>:
   <activity android:name=".WebIncrustadaActivity" android:exported="false" />
3. Ábrela desde tu app:
   startActivity(Intent(this, WebIncrustadaActivity::class.java))
4. Si viene icono.png, puedes usarlo en res/drawable.

La app carga la web en línea: no copia sus archivos.
Incrusta solo sitios tuyos o con permiso de su dueño.
""".replace("__NOMBRE__", nombre)

        ZipOutputStream(salida).use { zip ->
            fun agregar(archivo: String, bytes: ByteArray) {
                zip.putNextEntry(ZipEntry(archivo))
                zip.write(bytes)
                zip.closeEntry()
            }
            agregar("WebIncrustadaActivity.kt", codigo.toByteArray())
            agregar("LEEME.txt", leeme.toByteArray())
            if (icono != null) {
                val png = ByteArrayOutputStream()
                icono.compress(Bitmap.CompressFormat.PNG, 100, png)
                agregar("icono.png", png.toByteArray())
            }
        }
    }

    private fun instalar(url: String, nombre: String, iconoUrl: String) {
        if (Build.VERSION.SDK_INT < 26) { aviso("Requiere Android 8 o superior"); return }
        thread {
            val imagen = bajarIcono(iconoUrl)

            runOnUiThread {
                val gestor = getSystemService(ShortcutManager::class.java)
                if (!gestor.isRequestPinShortcutSupported) {
                    aviso("Tu launcher no permite agregar íconos")
                    return@runOnUiThread
                }
                val abrirApp = Intent(this, PwaActivity::class.java)
                    .setAction(Intent.ACTION_VIEW)
                    .setData(Uri.parse(url))
                val icono = if (imagen != null)
                    Icon.createWithBitmap(Bitmap.createScaledBitmap(imagen, 192, 192, true))
                else Icon.createWithResource(this, android.R.drawable.ic_menu_compass)
                val acceso = ShortcutInfo.Builder(this, url)
                    .setShortLabel(nombre)
                    .setIcon(icono)
                    .setIntent(abrirApp)
                    .build()
                gestor.requestPinShortcut(acceso, null)
            }
        }
    }

    private fun compartir() {
        val envio = Intent(Intent.ACTION_SEND).setType("text/plain")
            .putExtra(Intent.EXTRA_TEXT, web.url ?: return)
        startActivity(Intent.createChooser(envio, "Compartir enlace"))
    }

    private fun aviso(m: String) = Toast.makeText(this, m, Toast.LENGTH_SHORT).show()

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

// Ventana sin barras para las páginas instaladas
class PwaActivity : MainActivity() {
    override val modoApp = true
}
