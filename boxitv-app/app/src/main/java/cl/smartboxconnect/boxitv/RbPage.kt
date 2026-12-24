package cl.smartboxconnect.boxitv

import android.annotation.SuppressLint
import android.app.Activity
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.delay
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withTimeoutOrNull
import kotlin.coroutines.resume

/** Lee únicamente enlaces del calendario visible o el video HTML5 de un partido.
 * No se instala interfaz JavaScript ni se inspeccionan peticiones o sesiones.
 */
internal object RbPage {
    private const val MATCHES = """(function(){
        var rows=[], nodes=document.querySelectorAll('a[href*="/es/"][href*=".html"]');
        for(var i=0;i<nodes.length && rows.length<300;i++){
            var a=nodes[i];
            if(!/^\/es\/[^/]+\/[^/]+\/[^/]+\.html$/.test(a.pathname))continue;
            var name=(a.innerText||a.title||a.getAttribute('aria-label')||'').replace(/\s+/g,' ').trim();
            if(name)rows.push({name:name.slice(0,140),url:a.origin+a.pathname});
        }
        return rows;
    })()"""
    private const val VIDEO = """(function(){
        var out=[],nodes=document.querySelectorAll('video,video source');
        for(var i=0;i<nodes.length;i++){
            var v=nodes[i];if(v.muted!==undefined)v.muted=true;
            var url=v.currentSrc||v.src||'';
            if(/^https:\/\//.test(url))out.push(url);
        }
        return out.slice(0,8);
    })()"""

    private val vod=Regex("""https://(?:pelispedia\.mov/vidurl/tt\d+(?:-\d+x\d+)?/?|vidmoly\.biz/embed-[A-Za-z0-9]+\.html|(?:mixdrop\.bz|streamtape\.com)/e/[A-Za-z0-9]+|vidoza\.net/embed-[A-Za-z0-9]+\.html|gamovideo\.com/[A-Za-z0-9]+)""")

    @SuppressLint("SetJavaScriptEnabled")
    suspend fun render(activity:Activity,url:String):String {
        val isVod=vod.matches(url)
        require(isVod || url==SportsFeeds.RB || SportsFeeds.rbMatch(url))
        val web=WebView(activity)
        try {
            web.settings.apply {
                allowFileAccess=false
                allowContentAccess=false
                javaScriptEnabled=true
                mediaPlaybackRequiresUserGesture=true
                blockNetworkImage=true
                mixedContentMode=android.webkit.WebSettings.MIXED_CONTENT_NEVER_ALLOW
            }
            web.webViewClient=object:WebViewClient(){
                @Deprecated("Compatibilidad Android 5")
                override fun shouldOverrideUrlLoading(view:WebView,target:String)=true
            }
            web.loadUrl(url)
            val js=if(url==SportsFeeds.RB) MATCHES else VIDEO
            return withTimeoutOrNull(if(isVod) 5500L else 11000L) {
                var data="[]"
                repeat(12) {
                    delay(800)
                    if (web.url?.trimEnd('/') != url.trimEnd('/')) return@repeat
                    val result=suspendCancellableCoroutine<String> { cont ->
                        web.evaluateJavascript(js) { if(cont.isActive) cont.resume(it ?: "[]") }
                    }
                    if(result.startsWith("[") && result.length>2) {
                        data=result
                        return@withTimeoutOrNull data
                    }
                }
                data
            } ?: "[]"
        } finally {
            web.stopLoading()
            web.destroy()
        }
    }
}
