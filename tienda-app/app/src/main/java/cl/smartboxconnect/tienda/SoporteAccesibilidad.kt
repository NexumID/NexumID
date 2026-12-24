package cl.smartboxconnect.tienda

import android.accessibilityservice.AccessibilityService
import android.accessibilityservice.GestureDescription
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PixelFormat
import android.graphics.Rect
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.util.DisplayMetrics
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
import android.widget.TextView

/**
 * Control remoto del soporte (Accesibilidad).
 *
 * Solo obedece órdenes del técnico mientras hay una sesión de soporte abierta (las recibe SoporteServicio).
 * Fuera de una sesión no hace nada: no lee la pantalla ni guarda nada.
 */
class SoporteAccesibilidad : AccessibilityService() {

    companion object {
        @Volatile var instancia: SoporteAccesibilidad? = null
            private set

        // Acciones de D-pad reales (Android 13+)
        private const val DPAD_ARRIBA = 16
        private const val DPAD_ABAJO = 17
        private const val DPAD_IZQ = 18
        private const val DPAD_DER = 19
        private const val DPAD_CENTRO = 20
    }

    private var aviso: View? = null

    override fun onServiceConnected() {
        SoporteRegistro.instalar(this)
        SoporteRegistro.evento(this, "Control remoto conectado por Android")
        instancia = this
        if (Soporte.fase == Soporte.Fase.CONECTADO) mostrarAviso(true)
        SoporteServicio.controlActivado()
        Soporte.cambiar(Soporte.fase, Soporte.codigo) // la pantalla del cliente se actualiza
        // Se sale solo de Ajustes y vuelve a la tienda. Si se queda en esa pantalla con «Habilitar» seleccionado,
        // un OK del técnico (o del cliente) apaga el control sin querer.
        if (Soporte.volverTrasActivar && !Soporte.puedeAutoActivar(this)) {
            Soporte.volverTrasActivar = false
            android.os.Handler(mainLooper).postDelayed({
                try {
                    startActivity(android.content.Intent(this, SoporteActivity::class.java).addFlags(
                        android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                            android.content.Intent.FLAG_ACTIVITY_SINGLE_TOP))
                    SoporteRegistro.evento(this, "Volvió solo a la tienda desde Ajustes")
                } catch (_: Exception) {}
            }, 700)
        }
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {}
    override fun onInterrupt() { SoporteRegistro.evento(this, "Control remoto interrumpido por Android") }

    override fun onDestroy() {
        SoporteRegistro.evento(this, "Control remoto destruido por Android")
        mostrarAviso(false)
        if (instancia === this) instancia = null
        super.onDestroy()
    }

    override fun onUnbind(intent: android.content.Intent?): Boolean {
        SoporteRegistro.evento(this, "Control remoto desconectado por Android")
        mostrarAviso(false)
        if (instancia === this) instancia = null
        return super.onUnbind(intent)
    }

    // ---------- Aviso visible "Soporte conectado" ----------

    fun mostrarAviso(si: Boolean) {
        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        if (!si) {
            aviso?.let { try { wm.removeView(it) } catch (_: Exception) {} }
            aviso = null
            return
        }
        if (aviso != null) return
        val tv = TextView(this).apply {
            text = "●  Soporte SBC conectado"
            setTextColor(Color.WHITE)
            textSize = 14f
            setPadding(Modo.dp(context, 14), Modo.dp(context, 7), Modo.dp(context, 14), Modo.dp(context, 7))
            background = GradientDrawable().apply {
                cornerRadius = Modo.dp(context, 20).toFloat()
                setColor(Color.parseColor("#E00A2A4A"))
                setStroke(Modo.dp(context, 2), Color.parseColor("#00E5FF"))
            }
        }
        val lp = WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.END
            x = Modo.dp(this@SoporteAccesibilidad, 18); y = Modo.dp(this@SoporteAccesibilidad, 14)
        }
        try { wm.addView(tv, lp); aviso = tv } catch (_: Exception) {}
    }

    // ---------- Órdenes ----------

    /** Devuelve un mensaje de error, o null si se hizo. */
    fun tecla(k: String): String? {
        val r: Boolean = when (k) {
            "atras" -> performGlobalAction(GLOBAL_ACTION_BACK)
            "inicio" -> performGlobalAction(GLOBAL_ACTION_HOME)
            "recientes" -> performGlobalAction(GLOBAL_ACTION_RECENTS)
            "arriba" -> mover(DPAD_ARRIBA, View.FOCUS_UP)
            "abajo" -> mover(DPAD_ABAJO, View.FOCUS_DOWN)
            "izquierda" -> mover(DPAD_IZQ, View.FOCUS_LEFT)
            "derecha" -> mover(DPAD_DER, View.FOCUS_RIGHT)
            "ok" -> ok()
            "menu" -> menu()
            else -> return "Tecla desconocida"
        }
        return if (r) null else "El equipo no respondió a esa tecla"
    }

    private fun raiz(): AccessibilityNodeInfo? = try { rootInActiveWindow } catch (_: Exception) { null }

    private fun enfocado(): AccessibilityNodeInfo? {
        val r = raiz() ?: return null
        return r.findFocus(AccessibilityNodeInfo.FOCUS_INPUT)
    }

    private fun mover(accionDpad: Int, dir: Int): Boolean {
        if (Build.VERSION.SDK_INT >= 33 && performGlobalAction(accionDpad)) return true
        val r = raiz() ?: return false
        val foco = r.findFocus(AccessibilityNodeInfo.FOCUS_INPUT)
        if (foco == null) {
            // Nada enfocado: se enfoca el primer elemento (arriba a la izquierda)
            val primero = enfocables(r).minByOrNull { val b = rect(it); b.top * 4 + b.left } ?: return false
            return primero.performAction(AccessibilityNodeInfo.ACTION_FOCUS)
        }
        // 1) La propia app sabe cuál es el siguiente
        try {
            val sig = foco.focusSearch(dir)
            if (sig != null && sig != foco && sig.isVisibleToUser && sig.performAction(AccessibilityNodeInfo.ACTION_FOCUS)) return true
        } catch (_: Exception) {}
        // 2) El más cercano en esa dirección
        val ref = rect(foco)
        val mejor = enfocables(r).filter { it != foco }.mapNotNull { n ->
            val b = rect(n)
            val (principal, lateral) = when (dir) {
                View.FOCUS_UP -> (ref.top - b.bottom) to (b.centerX() - ref.centerX())
                View.FOCUS_DOWN -> (b.top - ref.bottom) to (b.centerX() - ref.centerX())
                View.FOCUS_LEFT -> (ref.left - b.right) to (b.centerY() - ref.centerY())
                else -> (b.left - ref.right) to (b.centerY() - ref.centerY())
            }
            // debe estar en esa dirección (se tolera un poco de superposición)
            val enDireccion = when (dir) {
                View.FOCUS_UP -> b.centerY() < ref.centerY() && principal > -ref.height() / 2
                View.FOCUS_DOWN -> b.centerY() > ref.centerY() && principal > -ref.height() / 2
                View.FOCUS_LEFT -> b.centerX() < ref.centerX() && principal > -ref.width() / 2
                else -> b.centerX() > ref.centerX() && principal > -ref.width() / 2
            }
            if (!enDireccion) null else n to (maxOf(principal, 0).toLong() * 3 + Math.abs(lateral).toLong() * 2)
        }.minByOrNull { it.second }?.first
        if (mejor != null && mejor.performAction(AccessibilityNodeInfo.ACTION_FOCUS)) return true
        // 3) No hay nada más en esa dirección: desplazar la lista
        val avanza = dir == View.FOCUS_DOWN || dir == View.FOCUS_RIGHT
        var n: AccessibilityNodeInfo? = foco
        while (n != null) {
            if (n.isScrollable) return n.performAction(
                if (avanza) AccessibilityNodeInfo.ACTION_SCROLL_FORWARD else AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD)
            n = n.parent
        }
        return false
    }

    private fun ok(): Boolean {
        if (Build.VERSION.SDK_INT >= 33 && performGlobalAction(DPAD_CENTRO)) return true
        val foco = enfocado() ?: return false
        var n: AccessibilityNodeInfo? = foco
        while (n != null) {
            if (n.isClickable && n.performAction(AccessibilityNodeInfo.ACTION_CLICK)) return true
            n = n.parent
        }
        val b = rect(foco)
        return gesto(b.exactCenterX(), b.exactCenterY(), null, null, 60)
    }

    /** "Menú" = mantener presionado lo que está enfocado (en TV abre las opciones). */
    private fun menu(): Boolean {
        val foco = enfocado() ?: return false
        var n: AccessibilityNodeInfo? = foco
        while (n != null) {
            if (n.isLongClickable && n.performAction(AccessibilityNodeInfo.ACTION_LONG_CLICK)) return true
            n = n.parent
        }
        val b = rect(foco)
        return gesto(b.exactCenterX(), b.exactCenterY(), null, null, 900)
    }

    private fun enfocables(r: AccessibilityNodeInfo): List<AccessibilityNodeInfo> {
        val lista = ArrayList<AccessibilityNodeInfo>()
        fun recorrer(n: AccessibilityNodeInfo?, prof: Int) {
            if (n == null || prof > 40 || lista.size > 600) return
            if (n.isFocusable && n.isVisibleToUser && n.isEnabled) {
                val b = rect(n)
                if (b.width() > 0 && b.height() > 0) lista += n
            }
            for (i in 0 until n.childCount) recorrer(try { n.getChild(i) } catch (_: Exception) { null }, prof + 1)
        }
        recorrer(r, 0)
        return lista
    }

    private fun rect(n: AccessibilityNodeInfo) = Rect().also { n.getBoundsInScreen(it) }

    // ---------- Pantalla sin el permiso de "compartir pantalla" ----------
    // Algunos TV Box cancelan solos ese permiso. Solo se usa si el cliente lo aceptó en la tienda.

    /** Captura real (Android 11+). Devuelve la imagen, o el código de error de Android (-1 si no hubo respuesta). */
    @android.annotation.TargetApi(30)
    fun capturar(ancho: Int, alto: Int): Pair<Bitmap?, Int> {
        val listo = java.util.concurrent.CountDownLatch(1)
        val gana = java.util.concurrent.atomic.AtomicReference<Bitmap?>()
        val error = java.util.concurrent.atomic.AtomicInteger(-1)
        try {
            takeScreenshot(android.view.Display.DEFAULT_DISPLAY, { it.run() }, object : TakeScreenshotCallback {
                override fun onSuccess(r: ScreenshotResult) {
                    try {
                        val hb = r.hardwareBuffer
                        val duro = Bitmap.wrapHardwareBuffer(hb, r.colorSpace)
                        val blando = duro?.copy(Bitmap.Config.ARGB_8888, false)
                        duro?.recycle()
                        hb.close()
                        if (blando != null) {
                            val chico = Bitmap.createScaledBitmap(blando, ancho, alto, true)
                            if (chico !== blando) blando.recycle()
                            gana.set(chico)
                        }
                    } catch (_: Throwable) {
                    } finally { listo.countDown() }
                }
                override fun onFailure(codigo: Int) { error.set(codigo); listo.countDown() }
            })
        } catch (_: Exception) { return null to -1 }
        listo.await(3, java.util.concurrent.TimeUnit.SECONDS)
        return gana.get() to error.get()
    }

    /** Esquema de la pantalla (Android 7 a 10): textos, botones y lo que está seleccionado, en su lugar real. */
    fun esquema(ancho: Int, alto: Int): Bitmap? {
        val raices = try {
            windows.filter { it.type != android.view.accessibility.AccessibilityWindowInfo.TYPE_ACCESSIBILITY_OVERLAY }
                .sortedBy { it.layer }.mapNotNull { it.root }
        } catch (_: Exception) { emptyList<AccessibilityNodeInfo>() }.ifEmpty { listOfNotNull(raiz()) }
        val (pw, _) = pantalla()
        if (pw <= 0) return null
        val bmp = Bitmap.createBitmap(ancho, alto, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        val e = ancho.toFloat() / pw
        c.drawColor(Color.parseColor("#0B1420"))
        val fondo = Paint().apply { color = Color.parseColor("#0B1420") }
        val caja = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.parseColor("#1C3550") }
        val borde = Paint(Paint.ANTI_ALIAS_FLAG).apply { style = Paint.Style.STROKE; strokeWidth = 1.5f; color = Color.parseColor("#4A7BA6") }
        val foco = Paint(Paint.ANTI_ALIAS_FLAG).apply { style = Paint.Style.STROKE; strokeWidth = 5f; color = Color.parseColor("#00E5FF") }
        val letra = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.WHITE }
        var total = 0
        val focos = ArrayList<Rect>()
        fun recorrer(n: AccessibilityNodeInfo?, prof: Int) {
            if (n == null || prof > 40 || total > 800) return
            total++
            if (n.isVisibleToUser) {
                val o = rect(n)
                val r = Rect((o.left * e).toInt(), (o.top * e).toInt(), (o.right * e).toInt(), (o.bottom * e).toInt())
                if (r.width() > 2 && r.height() > 2) {
                    val grande = r.width() > ancho * 0.9 && r.height() > alto * 0.8
                    if ((n.isClickable || n.isEditable) && !grande) {
                        c.drawRect(r, caja); c.drawRect(r, borde)
                    }
                    if (n.isFocused && !grande) focos += r
                    val t = when {
                        n.isPassword -> "••••••"
                        !n.text.isNullOrBlank() -> n.text.toString()
                        n.childCount == 0 && !n.contentDescription.isNullOrBlank() -> n.contentDescription.toString()
                        else -> ""
                    }.let { if (n.isCheckable) (if (n.isChecked) "[ON] " else "[OFF] ") + it else it }
                    if (t.isNotBlank()) {
                        letra.textSize = (r.height() * 0.6f).coerceIn(ancho / 80f, ancho / 42f)
                        c.save(); c.clipRect(r)
                        var y = r.top + letra.textSize
                        for (parrafo in t.take(600).split('\n')) {
                            var i = 0
                            while (i < parrafo.length && y < r.bottom + letra.textSize) {
                                val k = letra.breakText(parrafo, i, parrafo.length, true, r.width().toFloat(), null).coerceAtLeast(1)
                                c.drawText(parrafo, i, i + k, r.left.toFloat(), y, letra)
                                i += k; y += letra.textSize * 1.2f
                            }
                        }
                        c.restore()
                    }
                }
            }
            for (i in 0 until n.childCount) recorrer(try { n.getChild(i) } catch (_: Exception) { null }, prof + 1)
        }
        for (r in raices) {
            val o = rect(r)
            c.drawRect(o.left * e, o.top * e, o.right * e, o.bottom * e, fondo) // tapa lo que queda detrás de esta ventana
            recorrer(r, 0)
        }
        for (r in focos) c.drawRect(r, foco)
        letra.textSize = ancho / 70f
        letra.color = Color.parseColor("#FFC107")
        c.drawText(if (total <= 1) "Esta app no informa su contenido: guíate con el cliente" else "Esquema de la pantalla (este equipo no permite la imagen real)",
            ancho * 0.02f, alto - letra.textSize, letra)
        return bmp
    }

    // ---------- Toques ----------

    private fun pantalla(): Pair<Int, Int> {
        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        val m = DisplayMetrics()
        @Suppress("DEPRECATION") wm.defaultDisplay.getRealMetrics(m)
        return m.widthPixels to m.heightPixels
    }

    fun toque(x: Double, y: Double, ms: Long): Boolean {
        val (w, h) = pantalla()
        return gesto((x * w).toFloat(), (y * h).toFloat(), null, null, ms)
    }

    fun deslizar(x1: Double, y1: Double, x2: Double, y2: Double): Boolean {
        val (w, h) = pantalla()
        return gesto((x1 * w).toFloat(), (y1 * h).toFloat(), (x2 * w).toFloat(), (y2 * h).toFloat(), 320)
    }

    private fun gesto(x: Float, y: Float, x2: Float?, y2: Float?, ms: Long): Boolean {
        if (Build.VERSION.SDK_INT < 24) return false
        val p = Path().apply { moveTo(maxOf(0f, x), maxOf(0f, y)); lineTo(maxOf(0f, x2 ?: x), maxOf(0f, y2 ?: y)) }
        return try {
            dispatchGesture(GestureDescription.Builder().addStroke(GestureDescription.StrokeDescription(p, 0, ms)).build(), null, null)
        } catch (_: Exception) { false }
    }

    // ---------- Texto ----------

    fun escribir(texto: String): String? {
        val foco = enfocado() ?: return "No hay un campo de texto seleccionado en el TV"
        if (!foco.isEditable) return "Lo seleccionado en el TV no es un campo de texto"
        val args = Bundle().apply { putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, texto) }
        return if (foco.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT, args)) null else "No se pudo escribir en ese campo"
    }
}
