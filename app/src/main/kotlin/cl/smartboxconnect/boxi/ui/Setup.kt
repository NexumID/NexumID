package cl.smartboxconnect.boxi.ui

import android.Manifest
import android.annotation.SuppressLint
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import androidx.core.content.ContextCompat
import cl.smartboxconnect.boxi.service.ChatWatcherService
import cl.smartboxconnect.boxi.service.WhatsAppListener

/** Permisos que Boxi necesita y el orden en que se piden. */
object Setup {

    enum class Step { OLD_APPS, NOTIFICATION_ACCESS, CHAT_WATCHER, NOTIFY, BATTERY }

    private const val PREFS = "boxi_setup"
    private val AUTORESPONDER = listOf("tkstudio.autoresponderforwa", "tkstudio.autoresponderforwb")
    private const val OLD_BOXI = "cl.smartbox.boxi"

    /** El siguiente paso pendiente, o null si está todo listo. */
    fun nextStep(c: Context): Step? {
        val p = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        return when {
            otherBots(c).isNotEmpty() && !p.getBoolean("others_ok", false) -> Step.OLD_APPS
            !hasNotificationAccess(c) -> Step.NOTIFICATION_ACCESS
            !watcherOn(c) && System.currentTimeMillis() - p.getLong("watcher_skip_at", 0) > 24 * 3_600_000L -> Step.CHAT_WATCHER
            needsNotifyPermission(c) && !p.getBoolean("notify_asked", false) -> Step.NOTIFY
            !ignoresBattery(c) && !p.getBoolean("battery_asked", false) -> Step.BATTERY
            else -> null
        }
    }

    /** «Ahora no» del paso de accesibilidad: se vuelve a pedir al día siguiente. */
    fun skipWatcherForToday(c: Context) =
        c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putLong("watcher_skip_at", System.currentTimeMillis()).apply()

    fun mark(c: Context, key: String) =
        c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean(key, true).apply()

    /** Otras apps que también responden WhatsApp (cliente recibiría dos respuestas). */
    fun otherBots(c: Context): List<String> = (AUTORESPONDER + OLD_BOXI).filter { installed(c, it) }

    fun isOldBoxi(pkg: String) = pkg == OLD_BOXI

    fun hasNotificationAccess(c: Context): Boolean {
        val flat = Settings.Secure.getString(c.contentResolver, "enabled_notification_listeners").orEmpty()
        return flat.contains(ComponentName(c, WhatsAppListener::class.java).flattenToString())
    }

    fun watcherOn(c: Context): Boolean {
        val flat = Settings.Secure.getString(c.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES).orEmpty()
        return flat.contains(c.packageName + "/") && flat.contains(ChatWatcherService::class.java.name)
    }

    fun needsNotifyPermission(c: Context): Boolean =
        Build.VERSION.SDK_INT >= 33 &&
            ContextCompat.checkSelfPermission(c, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED

    fun ignoresBattery(c: Context): Boolean =
        c.getSystemService(PowerManager::class.java).isIgnoringBatteryOptimizations(c.packageName)

    // ───────────── Abrir ajustes ─────────────

    fun openNotificationAccess(c: Context) =
        start(c, Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))

    fun openAccessibility(c: Context) = start(c, Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))

    fun openAppInfo(c: Context) =
        start(c, Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:" + c.packageName)))

    @SuppressLint("BatteryLife")
    fun askBattery(c: Context) {
        val direct = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, Uri.parse("package:" + c.packageName))
        if (!start(c, direct)) start(c, Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
    }

    fun uninstall(c: Context, pkg: String) = start(c, Intent(Intent.ACTION_DELETE, Uri.parse("package:$pkg")))

    fun start(c: Context, intent: Intent): Boolean = try {
        c.startActivity(intent)
        true
    } catch (e: Exception) {
        false
    }

    private fun installed(c: Context, pkg: String): Boolean = try {
        c.packageManager.getPackageInfo(pkg, 0)
        true
    } catch (e: PackageManager.NameNotFoundException) {
        false
    }
}
