package cl.smartboxconnect.boxitv

import android.app.Activity
import android.graphics.Color
import android.text.InputType
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.Toast
import androidx.appcompat.app.AlertDialog

object Dialogs {
    fun toast(a: Activity, msg: String) = Toast.makeText(a, msg, Toast.LENGTH_LONG).show()

    fun input(
        a: Activity, title: String, hint: String = "", initial: String = "",
        numeric: Boolean = false, password: Boolean = false, onOk: (String) -> Unit,
    ) {
        val et = EditText(a).apply {
            setText(initial)
            this.hint = hint
            setTextColor(Color.WHITE)
            setHintTextColor(Color.GRAY)
            setSingleLine(true)
            inputType = when {
                numeric && password -> InputType.TYPE_CLASS_NUMBER or InputType.TYPE_NUMBER_VARIATION_PASSWORD
                numeric -> InputType.TYPE_CLASS_NUMBER
                else -> InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_VARIATION_URI
            }
            setSelection(text.length)
        }
        val box = FrameLayout(a).apply {
            val p = Look.dpi(a, 20)
            setPadding(p, p / 2, p, 0)
            addView(et)
        }
        AlertDialog.Builder(a)
            .setTitle(title)
            .setView(box)
            .setPositiveButton("Aceptar") { _, _ -> onOk(et.text.toString().trim()) }
            .setNegativeButton("Cancelar", null)
            .show()
        et.requestFocus()
    }

    fun confirm(a: Activity, title: String, msg: String, yes: String = "Sí", onYes: () -> Unit) {
        AlertDialog.Builder(a).setTitle(title).setMessage(msg)
            .setPositiveButton(yes) { _, _ -> onYes() }
            .setNegativeButton("Cancelar", null)
            .show()
    }

    fun choose(a: Activity, title: String, items: List<String>, checked: Int = -1, onPick: (Int) -> Unit) {
        val b = AlertDialog.Builder(a).setTitle(title)
        if (checked >= 0) {
            b.setSingleChoiceItems(items.toTypedArray(), checked) { d, w -> d.dismiss(); onPick(w) }
        } else {
            b.setItems(items.toTypedArray()) { _, w -> onPick(w) }
        }
        b.setNegativeButton("Cerrar", null).show()
    }

    /** Pide el PIN de +18 (por defecto 0000, se cambia en Ajustes). */
    fun pin(a: Activity, onOk: () -> Unit) {
        input(a, "Contenido +18 · Ingresa tu PIN", "PIN", numeric = true, password = true) {
            if (it == Prefs.pin) onOk() else toast(a, "PIN incorrecto")
        }
    }
}
