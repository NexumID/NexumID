# El puente JS se llama por nombre desde index.html
-keepclassmembers class com.djchany.panel.MainActivity$Bridge {
    @android.webkit.JavascriptInterface <methods>;
}
