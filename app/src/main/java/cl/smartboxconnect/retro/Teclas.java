package cl.smartboxconnect.retro;

import android.view.KeyEvent;
import cl.smartboxconnect.retro.ui.Pantalla.Tecla;

final class Teclas {
    static Tecla de(int k) {
        switch (k) {
            case KeyEvent.KEYCODE_DPAD_UP: return Tecla.ARRIBA; case KeyEvent.KEYCODE_DPAD_DOWN: return Tecla.ABAJO; case KeyEvent.KEYCODE_DPAD_LEFT: return Tecla.IZQ; case KeyEvent.KEYCODE_DPAD_RIGHT: return Tecla.DER;
            case KeyEvent.KEYCODE_DPAD_CENTER: case KeyEvent.KEYCODE_ENTER: case KeyEvent.KEYCODE_BUTTON_A: case KeyEvent.KEYCODE_BUTTON_START: return Tecla.OK;
            case KeyEvent.KEYCODE_BACK: case KeyEvent.KEYCODE_ESCAPE: case KeyEvent.KEYCODE_BUTTON_B: return Tecla.ATRAS; case KeyEvent.KEYCODE_BUTTON_Y: case KeyEvent.KEYCODE_MENU: return Tecla.EXTRA; default: return null;
        }
    }
}
