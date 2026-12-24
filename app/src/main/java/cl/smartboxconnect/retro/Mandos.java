package cl.smartboxconnect.retro;

import android.content.Context;
import android.hardware.input.InputManager;
import android.view.*;
import cl.smartboxconnect.retro.nucleo.Sistema;
import cl.smartboxconnect.retro.ui.MandoTactil;
import java.util.*;

/** Mandos USB y Bluetooth para dos jugadores. El control remoto también mueve al jugador 1. */
final class Mandos implements InputManager.InputDeviceListener {
    static final int[] NORMAL = {KeyEvent.KEYCODE_BUTTON_A, KeyEvent.KEYCODE_BUTTON_B, KeyEvent.KEYCODE_BUTTON_X, KeyEvent.KEYCODE_BUTTON_Y, KeyEvent.KEYCODE_BUTTON_L1, KeyEvent.KEYCODE_BUTTON_R1, KeyEvent.KEYCODE_BUTTON_SELECT, KeyEvent.KEYCODE_BUTTON_START};
    private final InputManager im; private final Runnable cambio; private final List<Integer> ids = new ArrayList<>(); private int[] mapa = NORMAL, salida = new int[8]; private boolean arcade; private final int[] teclas = new int[2], ejes = new int[2];

    Mandos(Context c, Runnable cambio) { im = (InputManager) c.getSystemService(Context.INPUT_SERVICE); this.cambio = cambio; buscar(); im.registerInputDeviceListener(this, null); }
    void cerrar() { im.unregisterInputDeviceListener(this); }
    int cantidad() { return ids.size(); }
    static boolean esMando(InputDevice d) {
        if (d == null || d.isVirtual()) return false; int s = d.getSources(); boolean g = (s & InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD || (s & InputDevice.SOURCE_JOYSTICK) == InputDevice.SOURCE_JOYSTICK; if (!g) return false;
        boolean[] k = d.hasKeys(KeyEvent.KEYCODE_BUTTON_A, KeyEvent.KEYCODE_BUTTON_1); return k[0] || k[1] || d.getMotionRange(MotionEvent.AXIS_HAT_X) != null;
    }
    private void buscar() { List<Integer> n = new ArrayList<>(); for (Integer i : ids) if (esMando(InputDevice.getDevice(i))) n.add(i); for (int i : InputDevice.getDeviceIds()) if (!n.contains(i) && esMando(InputDevice.getDevice(i))) n.add(i); ids.clear(); ids.addAll(n); }
    @Override public void onInputDeviceAdded(int id) { revisar(); } @Override public void onInputDeviceRemoved(int id) { revisar(); } @Override public void onInputDeviceChanged(int id) { revisar(); }
    private void revisar() { List<Integer> a = new ArrayList<>(ids); buscar(); if (!a.equals(ids)) { soltar(); cambio.run(); } }

    void preparar(Sistema s, boolean seis, int[] propio) {
        arcade = s.esArcade(); if (propio != null && propio.length == 8) mapa = propio; int A = MandoTactil.A, B = MandoTactil.B, X = MandoTactil.X, Y = MandoTactil.Y, L = MandoTactil.L, R = MandoTactil.R; // orden físico: abajo, derecha, izquierda, arriba, L, R
        int[] v = s == Sistema.SNES ? new int[]{B, A, Y, X, L, R} : seis ? new int[]{Y, L, A, B, X, R} : new int[]{A, B, X, Y, L, R}; System.arraycopy(v, 0, salida, 0, 6); salida[6] = MandoTactil.SELECT; salida[7] = MandoTactil.START;
    }
    private int jugador(InputDevice d) { int i = d == null ? -1 : ids.indexOf(d.getId()); return i < 0 ? 0 : Math.min(i, 1); }
    /** true si la tecla es parte del juego. */
    synchronized boolean tecla(KeyEvent e) {
        int bit = 0, k = e.getKeyCode(); for (int i = 0; i < 8; i++) if (mapa[i] == k) bit = salida[i];
        if (bit == 0) switch (k) {
            case KeyEvent.KEYCODE_DPAD_UP: bit = MandoTactil.ARRIBA; break; case KeyEvent.KEYCODE_DPAD_DOWN: bit = MandoTactil.ABAJO; break; case KeyEvent.KEYCODE_DPAD_LEFT: bit = MandoTactil.IZQ; break; case KeyEvent.KEYCODE_DPAD_RIGHT: bit = MandoTactil.DER; break;
            case KeyEvent.KEYCODE_DPAD_CENTER: case KeyEvent.KEYCODE_ENTER: bit = salida[0]; break; case KeyEvent.KEYCODE_BUTTON_L2: case KeyEvent.KEYCODE_BUTTON_R2: if (arcade) bit = MandoTactil.SELECT; break; default:
        }
        if (bit == 0) return false; int j = jugador(e.getDevice()); if (e.getAction() == KeyEvent.ACTION_DOWN) teclas[j] |= bit; else if (e.getAction() == KeyEvent.ACTION_UP) teclas[j] &= ~bit; return true;
    }
    synchronized boolean movimiento(MotionEvent e) {
        if ((e.getSource() & InputDevice.SOURCE_JOYSTICK) != InputDevice.SOURCE_JOYSTICK || e.getActionMasked() != MotionEvent.ACTION_MOVE) return false; float x = mayor(e.getAxisValue(MotionEvent.AXIS_X), e.getAxisValue(MotionEvent.AXIS_HAT_X)), y = mayor(e.getAxisValue(MotionEvent.AXIS_Y), e.getAxisValue(MotionEvent.AXIS_HAT_Y)); int m = 0;
        if (x < -.42f) m |= MandoTactil.IZQ; if (x > .42f) m |= MandoTactil.DER; if (y < -.42f) m |= MandoTactil.ARRIBA; if (y > .42f) m |= MandoTactil.ABAJO;
        if (arcade && Math.max(Math.max(e.getAxisValue(MotionEvent.AXIS_LTRIGGER), e.getAxisValue(MotionEvent.AXIS_RTRIGGER)), Math.max(e.getAxisValue(MotionEvent.AXIS_BRAKE), e.getAxisValue(MotionEvent.AXIS_GAS))) > .6f) m |= MandoTactil.SELECT;
        ejes[jugador(e.getDevice())] = m; return true;
    }
    private static float mayor(float a, float b) { return Math.abs(a) > Math.abs(b) ? a : b; }
    synchronized int bits(int j) { return teclas[j] | ejes[j]; }
    synchronized void soltar() { Arrays.fill(teclas, 0); Arrays.fill(ejes, 0); }
    boolean pausa() { int m = MandoTactil.SELECT | MandoTactil.START; return (bits(0) & m) == m || (bits(1) & m) == m; }
}
