package android.util

// Imitación mínima de android.util.Base64 para probar SoporteWs.kt fuera de Android
object Base64 {
    const val NO_WRAP = 2
    fun encodeToString(b: ByteArray, flags: Int): String = java.util.Base64.getEncoder().encodeToString(b)
}
