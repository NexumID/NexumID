package cl.nexumid.boxihub;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;

public class App extends Application implements Application.ActivityLifecycleCallbacks {
    private int abiertas;

    @Override public void onCreate() { super.onCreate(); Conexion.yo = new Conexion(this); registerActivityLifecycleCallbacks(this); }

    /* La red integrada queda encendida mientras se ve cualquier pantalla de BoxiHub */
    @Override public void onActivityStarted(Activity a) { abiertas++; Conexion.yo.enPantalla(true); }
    @Override public void onActivityStopped(Activity a) { if (--abiertas <= 0) { abiertas = 0; Conexion.yo.enPantalla(false); } }
    @Override public void onActivityCreated(Activity a, Bundle b) { }
    @Override public void onActivityResumed(Activity a) { }
    @Override public void onActivityPaused(Activity a) { }
    @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
    @Override public void onActivityDestroyed(Activity a) { }
}
