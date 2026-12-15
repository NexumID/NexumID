package com.miagenda.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/** Vuelve a programar los avisos después de reiniciar el teléfono o actualizar la app. */
class BootReceiver : BroadcastReceiver() {
    override fun onReceive(ctx: Context, intent: Intent) {
        Alarms.reschedule(ctx)
    }
}
