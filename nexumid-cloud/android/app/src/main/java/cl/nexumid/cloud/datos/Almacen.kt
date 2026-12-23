package cl.nexumid.cloud.datos

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import cl.nexumid.cloud.red.CuentaNube
import cl.nexumid.cloud.red.Direccion
import cl.nexumid.cloud.red.Sesion
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import org.json.JSONObject
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

data class Ajustes(
    val automatico: Boolean = false,
    val soloWifi: Boolean = true,
    val soloCargando: Boolean = false,
    val carpetas: Set<String> = emptySet(),
    val oscuro: Boolean = true,
    val ultimoRespaldo: Long = 0,
)

/** Sesión cifrada con una llave de Android Keystore, y preferencias. La clave del usuario nunca se guarda. */
class Almacen(contexto: Context) {
    private val prefs = contexto.getSharedPreferences("nexumid", Context.MODE_PRIVATE)

    private val _sesion = MutableStateFlow(leerSesion())
    val sesion: StateFlow<Sesion?> = _sesion
    private val _ajustes = MutableStateFlow(leerAjustes())
    val ajustes: StateFlow<Ajustes> = _ajustes

    private val _nube = MutableStateFlow(leerNube())
    val nube: StateFlow<CuentaNube?> = _nube

    @Synchronized
    fun guardarNube(c: CuentaNube?) {
        if (c == null) {
            prefs.edit().remove("nube").commit()
        } else {
            val j = JSONObject().put("s", c.servidor.toString()).put("u", c.usuario).put("c", c.clave)
            prefs.edit().putString("nube", cifrar(j.toString())).commit()
        }
        _nube.value = c
    }

    private fun leerNube(): CuentaNube? = try {
        prefs.getString("nube", null)?.let {
            val j = JSONObject(descifrar(it))
            CuentaNube(Direccion.normalizar(j.getString("s")), j.getString("u"), j.getString("c"))
        }
    } catch (_: Exception) {
        null
    }

    var conexionActivada: Boolean
        get() = prefs.getBoolean("conexion", false)
        set(v) { prefs.edit().putBoolean("conexion", v).commit() }

    /** Secretos sueltos cifrados con Keystore. Vacío si no existe o ya no se puede leer. */
    @Synchronized
    fun leerSecreto(k: String): String = try {
        prefs.getString("x_$k", null)?.let { descifrar(it) }.orEmpty()
    } catch (_: Exception) {
        ""
    }

    @Synchronized
    fun guardarSecreto(k: String, v: String) {
        prefs.edit().run { if (v.isEmpty()) remove("x_$k") else putString("x_$k", cifrar(v)) }.commit()
    }

    @Synchronized
    fun borrarSecretos(prefijo: String) {
        prefs.edit().apply { prefs.all.keys.filter { it.startsWith("x_$prefijo") }.forEach { remove(it) } }.commit()
    }

    fun ultimoServidor(): String = prefs.getString("servidor", "").orEmpty()

    @Synchronized
    fun guardarSesion(s: Sesion?) {
        if (s == null) {
            prefs.edit().remove("sesion").commit()
        } else {
            val j = JSONObject().put("s", s.servidor.toString()).put("t", s.token).put("u", s.usuarioId)
                .put("n", s.nombre).put("c", s.correo)
            prefs.edit().putString("sesion", cifrar(j.toString())).putString("servidor", s.servidor.toString().trimEnd('/')).commit()
        }
        _sesion.value = s
    }

    @Synchronized
    fun cambiar(f: (Ajustes) -> Ajustes) {
        val a = f(_ajustes.value)
        prefs.edit()
            .putBoolean("automatico", a.automatico).putBoolean("soloWifi", a.soloWifi)
            .putBoolean("soloCargando", a.soloCargando).putStringSet("carpetas", a.carpetas)
            .putBoolean("oscuro", a.oscuro).putLong("ultimoRespaldo", a.ultimoRespaldo).apply()
        _ajustes.value = a
    }

    private fun leerAjustes() = Ajustes(
        prefs.getBoolean("automatico", false), prefs.getBoolean("soloWifi", true),
        prefs.getBoolean("soloCargando", false), prefs.getStringSet("carpetas", emptySet()).orEmpty().toSet(),
        prefs.getBoolean("oscuro", true), prefs.getLong("ultimoRespaldo", 0),
    )

    private fun leerSesion(): Sesion? = try {
        prefs.getString("sesion", null)?.let {
            val j = JSONObject(descifrar(it))
            Sesion(Direccion.normalizar(j.getString("s")), j.getString("t"), j.getString("u"), j.optString("n"), j.optString("c"))
        }
    } catch (_: Exception) {
        // Llave perdida o datos dañados: se pide iniciar sesión de nuevo
        null
    }

    private fun llave(): SecretKey {
        val ks = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        (ks.getKey(ALIAS, null) as? SecretKey)?.let { return it }
        return KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore").run {
            init(
                KeyGenParameterSpec.Builder(ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .setKeySize(256).build(),
            )
            generateKey()
        }
    }

    private fun cifrar(texto: String): String {
        val c = Cipher.getInstance(MODO).apply { init(Cipher.ENCRYPT_MODE, llave()) }
        return Base64.encodeToString(c.iv + c.doFinal(texto.toByteArray()), Base64.NO_WRAP)
    }

    private fun descifrar(texto: String): String {
        val b = Base64.decode(texto, Base64.NO_WRAP)
        val c = Cipher.getInstance(MODO).apply { init(Cipher.DECRYPT_MODE, llave(), GCMParameterSpec(128, b, 0, 12)) }
        return String(c.doFinal(b, 12, b.size - 12))
    }

    private companion object {
        const val ALIAS = "nexumid_sesion"
        const val MODO = "AES/GCM/NoPadding"
    }
}
