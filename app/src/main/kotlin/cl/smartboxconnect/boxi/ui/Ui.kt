package cl.smartboxconnect.boxi.ui

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.text.Editable
import android.text.TextWatcher
import android.widget.EditText
import android.widget.Toast
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Pequeñas ayudas que usan varias pantallas. */

fun Context.toast(text: String) = Toast.makeText(this, text, Toast.LENGTH_SHORT).show()

fun Context.copyToClipboard(text: String) {
    getSystemService(ClipboardManager::class.java).setPrimaryClip(ClipData.newPlainText("Boxi", text))
}

fun Context.readClipboard(): String? {
    val clip = getSystemService(ClipboardManager::class.java).primaryClip ?: return null
    if (clip.itemCount == 0) return null
    return clip.getItemAt(0).coerceToText(this)?.toString()
}

/** Llama a [onChange] cada vez que el usuario cambia el texto. */
fun EditText.onTextChanged(onChange: (String) -> Unit) {
    addTextChangedListener(object : TextWatcher {
        override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) = Unit
        override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) = Unit
        override fun afterTextChanged(s: Editable?) = onChange(s?.toString().orEmpty())
    })
}

/** Pone un texto sin disparar el aviso de cambio si ya era igual (no mueve el cursor). */
fun EditText.setTextIfChanged(text: String) {
    if (this.text?.toString() != text) setText(text)
}

fun hourMinute(time: Long): String = SimpleDateFormat("HH:mm", Locale.getDefault()).format(Date(time))

fun dayHourMinute(time: Long): String = SimpleDateFormat("dd/MM HH:mm", Locale.getDefault()).format(Date(time))
