package com.miagenda.app

import android.app.Activity
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Pantalla de alarma: aparece sobre el bloqueo mientras suena. */
class AlarmActivity : Activity() {

    private var id = ""
    private var title = ""
    private var text = ""

    private val rx = object : BroadcastReceiver() {
        override fun onReceive(c: Context, i: Intent) = finish()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= 27) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON)
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        window.statusBarColor = 0xFF070B17.toInt()
        window.navigationBarColor = 0xFF070B17.toInt()

        id = intent.getStringExtra("id") ?: ""
        title = intent.getStringExtra("title") ?: "Recordatorio"
        text = intent.getStringExtra("text") ?: ""

        val d = resources.displayMetrics.density
        fun dp(v: Int) = (v * d).toInt()

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(dp(28), dp(40), dp(28), dp(40))
            background = GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                intArrayOf(0xFF0D1D4D.toInt(), 0xFF070B17.toInt())
            )
        }
        val hora = TextView(this).apply {
            setText(SimpleDateFormat("HH:mm", Locale.getDefault()).format(Date()))
            textSize = 76f
            setTextColor(0xFF38E1FF.toInt())
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
        }
        val t = TextView(this).apply {
            setText(title)
            textSize = 30f
            setTextColor(Color.WHITE)
            typeface = Typeface.create("casual", Typeface.BOLD)
            gravity = Gravity.CENTER
            setPadding(0, dp(18), 0, dp(6))
        }
        val s = TextView(this).apply {
            setText(text)
            textSize = 17f
            setTextColor(0xFF9FB6E0.toInt())
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, dp(48))
        }
        val apagar = Button(this).apply {
            setText("Apagar")
            textSize = 21f
            isAllCaps = false
            setTextColor(0xFF04122E.toInt())
            typeface = Typeface.DEFAULT_BOLD
            background = GradientDrawable().apply { setColor(0xFF38E1FF.toInt()); cornerRadius = dp(36).toFloat() }
            setOnClickListener { send(AlarmService.STOP) }
        }
        val posponer = Button(this).apply {
            setText("Posponer ${Ajustes.snooze(this@AlarmActivity)} min")
            textSize = 18f
            isAllCaps = false
            setTextColor(Color.WHITE)
            background = GradientDrawable().apply {
                setColor(0x00000000); setStroke(dp(2), 0xFF5B95FF.toInt()); cornerRadius = dp(36).toFloat()
            }
            setOnClickListener { send(AlarmService.SNOOZE) }
        }
        root.addView(hora)
        root.addView(t)
        if (text.isNotBlank()) root.addView(s) else t.setPadding(0, dp(18), 0, dp(48))
        root.addView(apagar, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(72)))
        root.addView(posponer, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(60)).apply { topMargin = dp(14) })
        setContentView(root)

        if (Build.VERSION.SDK_INT >= 33) registerReceiver(rx, IntentFilter(AlarmService.DONE), Context.RECEIVER_NOT_EXPORTED)
        else registerReceiver(rx, IntentFilter(AlarmService.DONE))
    }

    private fun send(a: String) {
        startService(
            Intent(this, AlarmService::class.java).setAction(a)
                .putExtra("id", id).putExtra("title", title).putExtra("text", text)
        )
        finish()
    }

    override fun onDestroy() {
        try { unregisterReceiver(rx) } catch (_: Exception) {}
        super.onDestroy()
    }
}
