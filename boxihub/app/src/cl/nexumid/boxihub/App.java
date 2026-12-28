package cl.nexumid.boxihub;

import android.app.Application;

public class App extends Application {
    @Override public void onCreate() { super.onCreate(); Conexion.yo = new Conexion(this); }
}
