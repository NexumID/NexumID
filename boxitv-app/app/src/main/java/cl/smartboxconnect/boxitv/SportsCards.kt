package cl.smartboxconnect.boxitv

import android.app.Activity
import android.app.Dialog
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.view.Gravity
import android.widget.*

internal object SportsCards {
    fun card(a: Activity, p: Plugin, open: () -> Unit): LinearLayout {
        fun dp(n: Int) = Look.dpi(a,n)
        val color = if (p.provider == "futbol-libre") 0xff33e6d1.toInt() else 0xff65baff.toInt()
        fun surface(active: Boolean) = GradientDrawable(GradientDrawable.Orientation.TL_BR, intArrayOf(
            Look.alpha(color, if (active) 110 else 48), 0xff102540.toInt(), 0xff0d1b30.toInt())).apply {
            cornerRadius = dp(18).toFloat()
            setStroke(dp(if (active) 2 else 1), Look.alpha(color, if (active) 255 else 60))
        }
        return LinearLayout(a).apply {
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(15),dp(20),dp(15),dp(20))
            background = StateListDrawable().apply {
                addState(intArrayOf(android.R.attr.state_focused),surface(true))
                addState(intArrayOf(android.R.attr.state_pressed),surface(true))
                addState(intArrayOf(),surface(false))
            }
            isFocusable = true
            setOnClickListener { open() }
            addView(ImageView(a).apply {
                setImageResource(if (p.provider=="futbol-libre") R.drawable.tv_ball else R.drawable.ph_screen)
                setColorFilter(color)
                background = Look.pill(a, Look.alpha(color,40),15f)
                setPadding(dp(10),dp(10),dp(10),dp(10))
            },dp(50),dp(50))
            addView(LinearLayout(a).apply {
                orientation = LinearLayout.VERTICAL
                setPadding(dp(13),0,dp(6),0)
                addView(TextView(a).apply {
                    text = p.nombre
                    textSize = 18f
                    setTextColor(Color.WHITE)
                    setTypeface(Typeface.DEFAULT, Typeface.BOLD)
                })
                addView(TextView(a).apply {
                    text = p.descripcion
                    textSize = 13f
                    setTextColor(color)
                    setPadding(0,dp(4),0,0)
                })
            }, LinearLayout.LayoutParams(0,-2,1f))
            addView(ImageView(a).apply {
                setImageResource(R.drawable.ph_arrow)
                setColorFilter(color)
            },dp(24),dp(24))
        }
    }

    fun choose(a: Activity, options: List<Plugin>, open: (Plugin) -> Unit) {
        val d = Dialog(a,android.R.style.Theme_Black_NoTitleBar_Fullscreen)
        val col = LinearLayout(a).apply {
            orientation = LinearLayout.VERTICAL
            val pad = Look.dpi(a,20)
            setPadding(pad,pad,pad,pad)
            addView(TextView(a).apply {
                text = "Eventos deportivos"
                textSize = 22f
                setTextColor(Color.WHITE)
                setTypeface(Typeface.DEFAULT,Typeface.BOLD)
            })
        }
        options.forEach { plugin ->
            col.addView(card(a,plugin) { d.dismiss(); open(plugin) },
                LinearLayout.LayoutParams(-1,-2).apply { topMargin = Look.dpi(a,12) })
        }
        d.setContentView(ScrollView(a).apply {
            setBackgroundColor(0xff071427.toInt())
            addView(col)
        })
        d.window?.setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
        d.show()
        d.window?.setLayout(minOf(a.resources.displayMetrics.widthPixels, Look.dpi(a,480)), -2)
        col.getChildAt(1).requestFocus()
    }
}
