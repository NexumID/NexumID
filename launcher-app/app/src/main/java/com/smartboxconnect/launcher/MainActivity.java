package com.smartboxconnect.launcher;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONException;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class MainActivity extends Activity {
    private static final String WHATSAPP = "+56 9 2609 7948";

    // Marcas de foco que no son paquetes de apps
    private static final String FOCUS_ADD = "@add";
    private static final String FOCUS_SUPPORT = "@support";
    private static final String FOCUS_NEWS = "@news";
    private static final String FOCUS_SPOT = "@spot";

    /** Pantalla completa; las banderas LAYOUT evitan que todo se corra si Android asoma sus barras. */
    private static final int FULL_SCREEN = View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
            | View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
            | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION;

    private static final int MATCH = ViewGroup.LayoutParams.MATCH_PARENT;
    private static final int WRAP = ViewGroup.LayoutParams.WRAP_CONTENT;

    private static final class App {
        String pkg;
        String label;
        Drawable icon;
        Intent intent;
        ResolveInfo info;
        /** Banner de Android TV; null si la app no trae. */
        Drawable banner;
        boolean bannerRead;
        /** Venía con el equipo: no se puede desinstalar. */
        boolean system;
    }

    /** Ventana que el botón Inicio del control puede cerrar. */
    private final class Window extends AlertDialog.Builder {
        Window(Context context) {
            super(context);
        }

        @Override
        public AlertDialog create() {
            AlertDialog dialog = super.create();
            for (int i = windows.size() - 1; i >= 0; i--) {
                if (!windows.get(i).isShowing()) windows.remove(i);
            }
            windows.add(dialog);
            View decor = dialog.getWindow().getDecorView();
            decor.setSystemUiVisibility(FULL_SCREEN);
            // Con el control remoto, OK debe responder al tiro: el foco parte en el botón principal
            decor.post(() -> {
                View message = dialog.findViewById(android.R.id.message);
                if (message == null || message.getVisibility() != View.VISIBLE) return;
                View main = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
                if (main == null || main.getVisibility() != View.VISIBLE) {
                    main = dialog.getButton(AlertDialog.BUTTON_NEGATIVE);
                }
                if (main != null) main.requestFocus();
            });
            return dialog;
        }
    }

    private final ArrayList<AlertDialog> windows = new ArrayList<>();

    private final int cyan = Color.rgb(37, 205, 255);
    private final int muted = Color.rgb(183, 193, 207);
    private final Handler handler = new Handler(Looper.getMainLooper());
    /** Trabajo pesado (leer apps, liberar memoria) fuera de la pantalla, de a uno. */
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private ArrayList<App> apps = new ArrayList<>();
    private int loadId;
    private boolean loaded;
    private boolean freeing;
    /** Lo que está dibujado en "Mi inicio": si no cambió, no se vuelve a dibujar. */
    private String drawn;
    /** Foco que quedó pendiente porque se dibujó con el launcher en segundo plano. */
    private View pendingFocus;
    private final HashMap<String, View> headerShortcuts = new HashMap<>();
    private String lastFocus = "";
    private int builtWidth;
    private int builtHeight;
    private int cardWidth;
    private int cardHeight;
    private boolean resumed;
    private boolean supportOpen;
    private LinearLayout tabs;
    private LinearLayout tiles;
    private HorizontalScrollView appScroll;
    /** Espacio entre el borde de la tarjeta y el banner, en dp. */
    private static final int BANNER_INSET = 5;
    private static final String HINT = "ⓞ  Mantén OK para mover o quitar";
    private TextView hint;
    /** App que se está moviendo con las flechas, o null. */
    private String moving;
    private TextView clock;
    private TextView date;
    private TextView offline;
    private TextView boxiLabel;
    private BoxiView boxi;
    private View boxiButton;
    private ImageView wallpaper;
    /** Fondo que está puesto; null mientras no se haya elegido ninguno. */
    private String wallpaperKey;
    private SpotView spot;
    private News.Space space;
    /** Lo que está puesto en el espacio; null si no hay nada. */
    private String spotKey;
    /** Imagen o video que este equipo no pudo mostrar: no se insiste. */
    private String spotBroken;
    private LinearLayout newsCard;
    private TextView newsLabel;
    private TextView newsTitle;
    private TextView newsText;
    private ArrayList<News.Item> news = new ArrayList<>();
    private boolean refreshing;
    private boolean updating;
    private View firstTile;

    private final SimpleDateFormat hour = new SimpleDateFormat("HH:mm", new Locale("es", "CL"));
    private final SimpleDateFormat day = new SimpleDateFormat("EEEE d 'de' MMMM", new Locale("es", "CL"));

    /** Android avisa una vez por minuto: no hace falta un reloj propio despertando el equipo. */
    private final BroadcastReceiver timeReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (ConnectivityManager.CONNECTIVITY_ACTION.equals(intent.getAction())) {
                showConnection();
            } else {
                showTime();
            }
        }
    };

    /** Se instaló, actualizó o quitó una app: solo entonces se vuelve a leer la lista. */
    private final BroadcastReceiver packageReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            handler.removeCallbacks(reload);
            handler.postDelayed(reload, 600);
        }
    };
    private final Runnable reload = this::loadApps;

    /** Respuesta de Android al actualizar el propio launcher. */
    private final BroadcastReceiver installReceiver = new BroadcastReceiver() {
        @Override
        @SuppressWarnings("deprecation")
        public void onReceive(Context context, Intent intent) {
            int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
            if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
                Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT);
                if (confirm != null) safeStart(confirm);
            } else if (status == PackageInstaller.STATUS_FAILURE_ABORTED) {
                toast("No se actualizó. Puedes hacerlo cuando quieras desde el aviso.");
            } else if (status != PackageInstaller.STATUS_SUCCESS) {
                android.util.Log.w("SBC", "Actualización: " + status + " "
                        + intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE));
                updateFailed();
            }
        }
    };

    // ---------------------------------------------------------------- ciclo de vida

    @Override
    public void onCreate(Bundle state) {
        super.onCreate(state);
        build();
        IntentFilter changes = new IntentFilter(Intent.ACTION_PACKAGE_ADDED);
        changes.addAction(Intent.ACTION_PACKAGE_REMOVED);
        changes.addAction(Intent.ACTION_PACKAGE_CHANGED);
        changes.addDataScheme("package");
        registerReceiver(packageReceiver, changes);
        IntentFilter install = new IntentFilter(Updater.ACTION);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(installReceiver, install, Context.RECEIVER_NOT_EXPORTED);
        } else {
            registerReceiver(installReceiver, install);
        }
        loadApps();
    }

    @Override
    public void onResume() {
        super.onResume();
        resumed = true;
        IntentFilter time = new IntentFilter(Intent.ACTION_TIME_TICK);
        time.addAction(Intent.ACTION_TIME_CHANGED);
        time.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        time.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
        registerReceiver(timeReceiver, time);
        showTime();
        showConnection();
        continueUpdate();
        showNews();
        render();
        offerAsHome();
        refreshNews(false);
        boxi.setRunning(true);
        spot.setRunning(true);
    }

    @Override
    public void onPause() {
        resumed = false;
        unregisterReceiver(timeReceiver);
        stopMoving();
        boxi.setActive(false);
        boxi.setRunning(false);
        spot.setRunning(false);
        super.onPause();
    }

    @Override
    public void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        closeWindows();
        spot.show(null);
        unregisterReceiver(packageReceiver);
        unregisterReceiver(installReceiver);
        worker.shutdown();
        super.onDestroy();
    }

    /** Botón Inicio estando ya en el launcher: cierra lo abierto y vuelve al principio. */
    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (!intent.hasCategory(Intent.CATEGORY_HOME)) return;
        boolean wasHere = !windows.isEmpty() || getWindow().getDecorView().hasWindowFocus();
        closeWindows();
        if (wasHere && firstTile != null) {
            appScroll.smoothScrollTo(0, 0);
            firstTile.requestFocus();
        }
    }

    private void closeWindows() {
        for (AlertDialog dialog : new ArrayList<>(windows)) dialog.dismiss();
        windows.clear();
    }

    private void showTime() {
        Date now = new Date();
        hour.setTimeZone(TimeZone.getDefault());
        day.setTimeZone(TimeZone.getDefault());
        clock.setText(hour.format(now));
        date.setText(day.format(now));
        applyWallpaper();
        showSpot();
        refreshNews(false);
    }

    @SuppressWarnings("deprecation")
    private void showConnection() {
        NetworkInfo network = ((ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE)).getActiveNetworkInfo();
        boolean online = network != null && network.isConnected();
        boolean back = online && offline.getVisibility() == View.VISIBLE;
        offline.setVisibility(online ? View.GONE : View.VISIBLE);
        if (back) refreshNews(true);
    }

    /** Pregunta una sola vez si se quiere usar como pantalla de inicio. */
    private void offerAsHome() {
        SharedPreferences prefs = getSharedPreferences("launcher", MODE_PRIVATE);
        if (prefs.getBoolean("home_asked", false)) return;
        prefs.edit().putBoolean("home_asked", true).apply();
        ResolveInfo current = getPackageManager().resolveActivity(
                new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), PackageManager.MATCH_DEFAULT_ONLY);
        if (current != null && current.activityInfo != null
                && getPackageName().equals(current.activityInfo.packageName)) return;
        new Window(this).setTitle("¿Usar como pantalla de inicio?")
                .setMessage("Así tu equipo partirá siempre aquí. Elige «Smartboxconnect» y, si te lo pregunta, «Siempre».")
                .setPositiveButton("Elegir", (d, which) -> safeStart(new Intent(Settings.ACTION_HOME_SETTINGS)))
                .setNegativeButton("Ahora no", null).show();
    }

    /** Si una app giró la pantalla no se rehace nada; solo si cambió de verdad la resolución (por ejemplo, otro TV). */
    @Override
    public void onConfigurationChanged(Configuration now) {
        super.onConfigurationChanged(now);
        if (now.screenWidthDp > now.screenHeightDp
                && (now.screenWidthDp != builtWidth || now.screenHeightDp != builtHeight)) recreate();
    }

    /** Las ventanas y otras apps hacen volver las barras de Android: se esconden otra vez. */
    @Override
    public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) getWindow().getDecorView().setSystemUiVisibility(FULL_SCREEN);
    }

    /** Es la pantalla de inicio: Atrás nunca la cierra, solo vuelve a la primera app. */
    @Override
    public void onBackPressed() {
        if (firstTile != null) firstTile.requestFocus();
    }

    // ---------------------------------------------------------------- pantalla

    private void build() {
        getWindow().getDecorView().setSystemUiVisibility(FULL_SCREEN);
        int screenH = getResources().getConfiguration().screenHeightDp;
        int screenW = getResources().getConfiguration().screenWidthDp;
        builtWidth = screenW;
        builtHeight = screenH;
        boolean small = screenH < 430;
        int rail = Math.max(54, Math.min(78, (int) (screenW * 0.075f)));
        int header = (int) (screenH * 0.17f);
        int titleH = (int) (screenH * 0.1f);
        cardWidth = Math.max(76, (screenW - rail - 32 - 8) / 4);
        // Forma 16:9, la de los banners de Android TV
        cardHeight = Math.max(64, Math.min((int) (screenH * 0.25f), cardWidth * 9 / 16));

        FrameLayout root = new FrameLayout(this);
        wallpaper = new ImageView(this);
        wallpaper.setScaleType(ImageView.ScaleType.CENTER_CROP);
        root.addView(wallpaper, new FrameLayout.LayoutParams(MATCH, MATCH));
        setContentView(root);
        // El fondo ya tapa todo: sin capas repetidas debajo
        getWindow().setBackgroundDrawable(null);

        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.HORIZONTAL);
        root.addView(page, new FrameLayout.LayoutParams(MATCH, MATCH));

        // Barra lateral
        LinearLayout side = new LinearLayout(this);
        side.setOrientation(LinearLayout.VERTICAL);
        side.setBackgroundColor(Color.argb(150, 7, 16, 30));
        page.addView(side, new LinearLayout.LayoutParams(dp(rail), MATCH));
        side.addView(new View(this), new LinearLayout.LayoutParams(MATCH, dp(header)));
        tabs = new LinearLayout(this);
        tabs.setOrientation(LinearLayout.VERTICAL);
        side.addView(tabs, new LinearLayout.LayoutParams(MATCH, dp((int) (screenH * 0.66f))));
        addTab("Inicio", NavIcon.HOME, () -> {
            if (firstTile != null) firstTile.requestFocus();
        });
        addTab("Aplicaciones", NavIcon.APPS, () -> allApps());
        addTab("Tienda", NavIcon.STORE, () -> openStore());
        addTab("Ajustes", NavIcon.SETTINGS, () -> settings());
        addTab("Soporte", NavIcon.SUPPORT, () -> support());

        // Contenido
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16f), dp(8f), dp(16f), dp(8f));
        page.addView(content, new LinearLayout.LayoutParams(0, MATCH, 1f));

        // Cabecera: marca, accesos directos y reloj
        LinearLayout top = new LinearLayout(this);
        top.setGravity(Gravity.CENTER_VERTICAL);
        content.addView(top, new LinearLayout.LayoutParams(MATCH, dp(header - 8)));
        ImageView brand = image("metallic_banner", dp(320f));
        brand.setContentDescription("Smartboxconnect · Conectamos tu mundo");
        brand.setScaleType(ImageView.ScaleType.FIT_START);
        LinearLayout.LayoutParams brandParams = new LinearLayout.LayoutParams(0, MATCH, 1f);
        brandParams.rightMargin = dp(22f);
        top.addView(brand, brandParams);
        addHeaderShortcut(top, "Acelerar equipo", NavIcon.BOLT, "@turbo", () -> speedUp());
        addHeaderShortcut(top, "WiFi", NavIcon.WIFI, "@wifi",
                () -> openConnectionSettings(Settings.ACTION_WIFI_SETTINGS));
        addHeaderShortcut(top, "Bluetooth", NavIcon.BLUETOOTH, "@bluetooth",
                () -> openConnectionSettings(Settings.ACTION_BLUETOOTH_SETTINGS));
        addHeaderShortcut(top, "Ajustes", NavIcon.SETTINGS, "@settings", () -> settings());
        clock = text("", small ? 20 : 26, Color.WHITE);
        clock.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        clock.setGravity(Gravity.RIGHT);
        LinearLayout time = new LinearLayout(this);
        time.setOrientation(LinearLayout.VERTICAL);
        time.setPadding(dp(14f), 0, 0, 0);
        time.addView(clock, new LinearLayout.LayoutParams(MATCH, WRAP));
        date = text("", small ? 9 : 11, muted);
        date.setGravity(Gravity.RIGHT);
        LinearLayout.LayoutParams dateParams = new LinearLayout.LayoutParams(WRAP, WRAP);
        dateParams.topMargin = dp(3f);
        time.addView(date, dateParams);
        offline = text("Sin internet", small ? 9 : 11, Color.rgb(255, 190, 80));
        offline.setGravity(Gravity.RIGHT);
        offline.setVisibility(View.GONE);
        LinearLayout.LayoutParams offlineParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        offlineParams.topMargin = dp(3f);
        time.addView(offline, offlineParams);
        top.addView(time);

        // Mi inicio: fila de aplicaciones
        TextView title = text("Mi inicio", small ? 25 : 32, Color.WHITE);
        title.setGravity(Gravity.CENTER_VERTICAL);
        title.setTypeface(null, Typeface.BOLD);
        content.addView(title, new LinearLayout.LayoutParams(MATCH, dp(titleH)));
        appScroll = new HorizontalScrollView(this);
        appScroll.setHorizontalScrollBarEnabled(false);
        appScroll.setClipToPadding(false);
        appScroll.setClipChildren(false);
        appScroll.setPadding(0, dp(3f), 0, dp(5f));
        content.addView(appScroll, new LinearLayout.LayoutParams(MATCH, dp(cardHeight + 8)));
        tiles = new LinearLayout(this);
        tiles.setOrientation(LinearLayout.HORIZONTAL);
        tiles.setClipChildren(false);
        appScroll.addView(tiles);
        hint = text(HINT, small ? 9 : 12, muted);
        hint.setGravity(Gravity.CENTER_VERTICAL);
        hint.setPadding(dp(3f), 0, 0, 0);
        content.addView(hint, new LinearLayout.LayoutParams(MATCH, dp(Math.max(20, (int) (screenH * 0.05f)))));

        // Abajo: avisos a la izquierda y Boxi a la derecha
        FrameLayout bottom = new FrameLayout(this);
        content.addView(bottom, new LinearLayout.LayoutParams(MATCH, 0, 1f));
        buildNews(bottom, small, Math.min(460, (int) ((screenW - rail - 32) * 0.52f)));
        LinearLayout button = new LinearLayout(this);
        button.setOrientation(LinearLayout.HORIZONTAL);
        button.setGravity(Gravity.BOTTOM | Gravity.RIGHT);
        button.setId(View.generateViewId());
        button.setFocusable(true);
        button.setFocusableInTouchMode(true);
        button.setClickable(true);
        ownFocus(button);
        button.setContentDescription("Boxi · Soporte técnico. Pulsa OK para abrir soporte");
        LinearLayout caption = new LinearLayout(this);
        caption.setOrientation(LinearLayout.VERTICAL);
        caption.setPadding(dp(8f), dp(8f), dp(8f), dp(12f));
        caption.setBackgroundColor(Color.argb(170, 5, 15, 30));
        TextView label = text("Soporte técnico", small ? 12 : 16, Color.WHITE);
        label.setTypeface(null, Typeface.BOLD);
        caption.addView(label);
        boxiLabel = label;
        TextView help = text("Pulsa OK para hablar con Boxi", small ? 8 : 10, muted);
        LinearLayout.LayoutParams helpParams = new LinearLayout.LayoutParams(WRAP, WRAP);
        helpParams.topMargin = dp(5f);
        caption.addView(help, helpParams);
        button.addView(caption, new LinearLayout.LayoutParams(WRAP, WRAP));
        int boxiH = (int) (screenH * 0.34f);
        boxi = new BoxiView(this);
        boxi.setDeskPortrait(true);
        button.addView(boxi, new LinearLayout.LayoutParams(dp(boxiH * 1.15f), MATCH));
        button.setOnFocusChangeListener((v, focused) -> {
            setBoxiSelected(focused);
            if (focused) lastFocus = FOCUS_SUPPORT;
        });
        button.setOnTouchListener((v, event) -> {
            if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
                v.requestFocus();
                setBoxiSelected(true);
            }
            return false;
        });
        button.setOnClickListener(v -> {
            v.requestFocus();
            setBoxiSelected(true);
            support();
        });
        bottom.addView(button, new FrameLayout.LayoutParams(WRAP, MATCH, Gravity.BOTTOM | Gravity.RIGHT));
        boxiButton = button;
    }

    private void addTab(String label, int icon, Runnable action) {
        LinearLayout tab = new LinearLayout(this);
        tab.setOrientation(LinearLayout.VERTICAL);
        tab.setGravity(Gravity.CENTER);
        tab.setId(View.generateViewId());
        tab.setFocusable(true);
        tab.setFocusableInTouchMode(true);
        tab.setClickable(true);
        ownFocus(tab);
        boolean home = icon == NavIcon.HOME;
        float density = getResources().getDisplayMetrics().density;
        Drawable normal = new RailSurface(home, false, density);
        Drawable selected = new RailSurface(home, true, density);
        Drawable iconNormal = new NavIcon(icon, home ? cyan : muted);
        Drawable iconSelected = new NavIcon(icon, cyan);
        tab.setBackground(normal);
        ImageView image = new ImageView(this);
        image.setImageDrawable(iconNormal);
        tab.addView(image, new LinearLayout.LayoutParams(dp(24f), dp(24f)));
        TextView text = text(label, 9, Color.WHITE);
        text.setGravity(Gravity.CENTER);
        text.setMaxLines(1);
        LinearLayout.LayoutParams textParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        textParams.topMargin = dp(7f);
        tab.addView(text, textParams);
        tab.setContentDescription(label);
        tab.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(focused ? selected : normal);
            image.setImageDrawable(focused ? iconSelected : iconNormal);
        });
        tab.setOnClickListener(v -> {
            v.requestFocus();
            action.run();
        });
        tabs.addView(tab, new LinearLayout.LayoutParams(MATCH, 0, 1f));
    }

    private void addHeaderShortcut(LinearLayout parent, String label, int icon, String key, Runnable action) {
        ImageView image = new ImageView(this);
        Drawable normal = new NavIcon(icon, muted);
        Drawable selected = new NavIcon(icon, cyan);
        Drawable background = surface(true);
        image.setImageDrawable(normal);
        image.setPadding(dp(8f), dp(8f), dp(8f), dp(8f));
        focusable(image);
        image.setBackgroundColor(Color.TRANSPARENT);
        image.setContentDescription(label);
        image.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(focused ? background : null);
            image.setImageDrawable(focused ? selected : normal);
            v.setElevation(dp(focused ? 5f : 0f));
            if (focused) lastFocus = key;
        });
        image.setOnClickListener(v -> {
            v.requestFocus();
            lastFocus = key;
            action.run();
        });
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(dp(36f), dp(36f));
        params.leftMargin = dp(6f);
        parent.addView(image, params);
        headerShortcuts.put(key, image);
    }

    /** Dibuja "Mi inicio" y devuelve el foco a donde estaba. */
    private void render() {
        if (!loaded) return;
        ArrayList<String> home = savedHome();
        String wanted = home.toString();
        if (wanted.equals(drawn)) {
            // Volver al inicio es instantáneo: todo sigue dibujado, solo se revisa el foco
            if (resumed) restoreFocus(pendingFocus != null || getCurrentFocus() != null ? pendingFocus : firstTile);
            return;
        }
        drawn = wanted;
        stopMoving();
        tiles.removeAllViews();
        firstTile = null;
        View target = null;
        for (String pkg : home) {
            App app = find(pkg);
            if (app == null) continue;
            View tile = tile(app.label, app.icon, banner(app), () -> open(app), () -> manage(app), app.pkg);
            if (firstTile == null) firstTile = tile;
            if (app.pkg.equals(lastFocus)) target = tile;
        }
        View add = tile("Agregar aplicación", null, null, () -> addApps(), null, FOCUS_ADD);
        if (firstTile == null) firstTile = add;
        if (lastFocus.equals(FOCUS_ADD)) target = add;
        if (lastFocus.equals(FOCUS_SUPPORT)) target = boxiButton;
        if (lastFocus.equals(FOCUS_NEWS) && newsCard.getVisibility() == View.VISIBLE) target = newsCard;
        if (lastFocus.equals(FOCUS_SPOT) && spot.showing() && spot.isFocusable()) target = spot;
        if (headerShortcuts.containsKey(lastFocus)) target = headerShortcuts.get(lastFocus);
        View focus = target != null ? target : firstTile;
        connectFocus();
        pendingFocus = focus;
        tiles.post(() -> {
            if (resumed && pendingFocus == focus) restoreFocus(focus);
        });
    }

    /** Flechas del control: arriba van los accesos, abajo Boxi, a la izquierda la barra. */
    private void connectFocus() {
        int first = firstTile.getId();
        int top = headerShortcuts.get("@turbo").getId();
        boolean card = newsCard.getVisibility() == View.VISIBLE;
        boolean media = spot.showing() && spot.isFocusable();
        int below = media ? spot.getId() : card ? newsCard.getId() : View.NO_ID;
        for (int i = 0; i < tiles.getChildCount(); i++) {
            tiles.getChildAt(i).setNextFocusUpId(top);
            tiles.getChildAt(i).setNextFocusDownId(below != View.NO_ID && i < 2 ? below : boxiButton.getId());
        }
        spot.setNextFocusUpId(first);
        spot.setNextFocusDownId(card ? newsCard.getId() : spot.getId());
        spot.setNextFocusRightId(boxiButton.getId());
        newsCard.setNextFocusUpId(media ? spot.getId() : first);
        newsCard.setNextFocusRightId(boxiButton.getId());
        boxiButton.setNextFocusLeftId(card ? newsCard.getId() : below);
        for (int i = 0; i < tabs.getChildCount(); i++) tabs.getChildAt(i).setNextFocusRightId(first);
        for (View shortcut : headerShortcuts.values()) shortcut.setNextFocusDownId(first);
        boxiButton.setNextFocusUpId(first);
    }

    /** El recuadro gris de Android 8+ sobra: cada botón ya dibuja su propio foco. */
    private static void ownFocus(View view) {
        if (Build.VERSION.SDK_INT >= 26) view.setDefaultFocusHighlightEnabled(false);
    }

    private void restoreFocus(View view) {
        pendingFocus = null;
        if (view != null) view.requestFocus();
        setBoxiSelected(boxiButton.hasFocus());
    }

    private LinearLayout tile(String label, Drawable icon, Drawable banner, Runnable open, Runnable hold, String key) {
        LinearLayout tile = new LinearLayout(this);
        tile.setOrientation(LinearLayout.VERTICAL);
        tile.setGravity(Gravity.CENTER);
        tile.setPadding(dp(7f), dp(7f), dp(7f), dp(10f));
        tile.setId(View.generateViewId());
        tile.setFocusable(true);
        tile.setFocusableInTouchMode(true);
        tile.setClickable(true);
        ownFocus(tile);
        float density = getResources().getDisplayMetrics().density;
        Drawable normal = new LaunchCard(cyan, density, false);
        Drawable selected = new LaunchCard(cyan, density, true);
        tile.setBackground(normal);
        tile.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(focused ? selected : normal);
            // Solo transforma: lo mueve la aceleración de video, sin redibujar la pantalla
            float scale = focused ? 1.04f : 1f;
            v.animate().scaleX(scale).scaleY(scale).setDuration(110).start();
            if (focused) lastFocus = key;
            if (!focused && key.equals(moving)) stopMoving();
        });
        int size = iconSize();
        if (banner != null) {
            // El banner ya trae el nombre: ocupa toda la tarjeta y deja libre el borde del foco
            tile.setPadding(dp(BANNER_INSET), dp(BANNER_INSET), dp(BANNER_INSET), dp(BANNER_INSET));
            ImageView image = new ImageView(this);
            image.setImageDrawable(banner);
            image.setScaleType(ImageView.ScaleType.FIT_XY);
            tile.addView(image, new LinearLayout.LayoutParams(MATCH, MATCH));
        } else if (icon != null) {
            ImageView image = new ImageView(this);
            image.setImageDrawable(icon);
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            tile.addView(image, new LinearLayout.LayoutParams(dp(size), dp(size)));
        } else {
            TextView plus = text("+", Math.min(54, size), Color.WHITE);
            plus.setGravity(Gravity.CENTER);
            tile.addView(plus, new LinearLayout.LayoutParams(dp(size), dp(size)));
        }
        TextView name = text(label, cardHeight < 130 ? 12 : 16, Color.WHITE);
        name.setGravity(Gravity.CENTER);
        name.setMaxLines(2);
        name.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams nameParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        nameParams.topMargin = dp(9f);
        if (banner == null) tile.addView(name, nameParams);
        tile.setContentDescription(label);
        tile.setOnClickListener(v -> {
            v.requestFocus();
            if (moving != null) {
                stopMoving(); // con mouse o pantalla táctil, un toque la deja ahí
                return;
            }
            open.run();
        });
        if (hold != null) {
            tile.setOnLongClickListener(v -> {
                hold.run();
                return true;
            });
            // La tecla Menú del control hace lo mismo que mantener OK
            tile.setOnKeyListener((v, code, event) -> {
                if (key.equals(moving)) return moveKey(v, code, event);
                if (code != KeyEvent.KEYCODE_MENU) return false;
                if (event.getAction() == KeyEvent.ACTION_UP) hold.run();
                return true;
            });
        }
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(dp(cardWidth), dp(cardHeight));
        params.rightMargin = dp(2f);
        tiles.addView(tile, params);
        return tile;
    }

    // ---------------------------------------------------------------- aplicaciones

    /** Busca las apps que se pueden abrir, primero las de TV y luego las de celular. */
    private void loadApps() {
        int id = ++loadId;
        int iconPx = dp(Math.max(38, iconSize()));
        worker.execute(() -> {
            ArrayList<App> found = readApps(iconPx);
            handler.post(() -> {
                if (id != loadId) return;
                apps = found;
                loaded = true;
                firstHome();
                if (resumed) handler.post(this::showNews);
                drawn = null;
                render();
            });
        });
    }

    /** La primera vez el inicio se arma solo: la tienda y las apps instaladas por el cliente. */
    private void firstHome() {
        if (apps.isEmpty() || getSharedPreferences("launcher", MODE_PRIVATE).contains("home_order")) return;
        ArrayList<String> home = new ArrayList<>();
        if (find(Store.PACKAGE) != null) home.add(Store.PACKAGE);
        for (App app : apps) {
            if (home.size() < 8 && !app.system && !home.contains(app.pkg)) home.add(app.pkg);
        }
        saveHome(home);
    }

    private ArrayList<App> readApps(int iconPx) {
        ArrayList<App> result = new ArrayList<>();
        ArrayList<String> home = savedHome();
        LinkedHashMap<String, ResolveInfo> found = new LinkedHashMap<>();
        PackageManager pm = getPackageManager();
        for (String category : new String[]{Intent.CATEGORY_LEANBACK_LAUNCHER, Intent.CATEGORY_LAUNCHER}) {
            for (ResolveInfo info : pm.queryIntentActivities(
                    new Intent(Intent.ACTION_MAIN).addCategory(category), 0)) {
                if (info.activityInfo != null
                        && !info.activityInfo.packageName.equals(getPackageName())
                        && !found.containsKey(info.activityInfo.packageName)) {
                    found.put(info.activityInfo.packageName, info);
                }
            }
        }
        for (ResolveInfo info : found.values()) {
            try {
                App app = new App();
                app.pkg = info.activityInfo.packageName;
                app.label = info.loadLabel(pm).toString();
                int flags = info.activityInfo.applicationInfo.flags;
                app.system = (flags & ApplicationInfo.FLAG_SYSTEM) != 0;
                app.info = info;
                if (home.contains(app.pkg)) banner(app);
                app.icon = Pictures.icon(getResources(), info.loadIcon(pm), iconPx);
                app.intent = new Intent(Intent.ACTION_MAIN)
                        .setComponent(new ComponentName(app.pkg, info.activityInfo.name))
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
                result.add(app);
            } catch (RuntimeException ignored) {
                // Una app dañada no debe impedir que cargue el resto
            }
        }
        Collections.sort(result, (a, b) -> a.label.compareToIgnoreCase(b.label));
        return result;
    }

    /** Se prepara una sola vez, y solo para las apps que están en el inicio. */
    private synchronized Drawable banner(App app) {
        if (app.bannerRead) return app.banner;
        app.bannerRead = true;
        try {
            PackageManager pm = getPackageManager();
            Drawable source = app.info.activityInfo.loadBanner(pm);
            if (source == null) source = app.info.activityInfo.applicationInfo.loadBanner(pm);
            if (source != null && source.getIntrinsicWidth() > source.getIntrinsicHeight()) {
                app.banner = Pictures.banner(getResources(), source, dp(cardWidth - 2 * BANNER_INSET),
                        dp(cardHeight - 2 * BANNER_INSET), dp(9f));
            }
        } catch (RuntimeException ignored) {
            // Banner dañado: queda con icono y nombre
        }
        return app.banner;
    }

    private App find(String pkg) {
        for (App app : apps) {
            if (app.pkg.equals(pkg)) return app;
        }
        return null;
    }

    private ArrayList<String> savedHome() {
        ArrayList<String> home = new ArrayList<>();
        try {
            JSONArray saved = new JSONArray(getSharedPreferences("launcher", MODE_PRIVATE)
                    .getString("home_order", "[]"));
            for (int i = 0; i < saved.length(); i++) {
                String pkg = saved.getString(i);
                if (!home.contains(pkg)) home.add(pkg);
            }
        } catch (JSONException ignored) {
        }
        return home;
    }

    private void saveHome(List<String> home) {
        getSharedPreferences("launcher", MODE_PRIVATE).edit()
                .putString("home_order", new JSONArray(home).toString()).apply();
    }

    private void allApps() {
        if (apps.isEmpty()) {
            new Window(this).setTitle("Aplicaciones instaladas")
                    .setMessage("No se encontraron aplicaciones que se puedan abrir.")
                    .setPositiveButton("Cerrar", null).show();
            return;
        }
        final ArrayList<App> catalog = new ArrayList<>(apps);
        GridView grid = appGrid(catalog);
        FrameLayout box = gridBox(grid);
        AlertDialog dialog = new Window(this).setTitle("Aplicaciones instaladas")
                .setView(box).setNegativeButton("Cerrar", null).create();
        grid.setOnItemClickListener((parent, v, position, id) -> {
            App app = catalog.get(position);
            dialog.dismiss();
            open(app);
        });
        grid.setOnItemLongClickListener((parent, v, position, id) -> {
            App app = catalog.get(position);
            if (savedHome().contains(app.pkg)) {
                dialog.dismiss();
                manage(app);
            } else {
                new Window(this).setTitle(app.label)
                        .setMessage("¿Agregar esta aplicación a tu inicio?")
                        .setPositiveButton("Agregar", (d, which) -> {
                            ArrayList<String> home = savedHome();
                            if (!home.contains(app.pkg)) {
                                home.add(app.pkg);
                                saveHome(home);
                            }
                            lastFocus = app.pkg;
                            dialog.dismiss();
                            render();
                        })
                        .setNegativeButton("Cancelar", null).show();
            }
            return true;
        });
        dialog.setOnShowListener(d -> {
            grid.requestFocus();
            grid.setSelection(0);
        });
        dialog.show();
    }

    private void addApps() {
        ArrayList<App> available = new ArrayList<>();
        ArrayList<String> home = savedHome();
        for (App app : apps) {
            if (!home.contains(app.pkg)) available.add(app);
        }
        if (available.isEmpty()) {
            new Window(this).setTitle("Agregar aplicación")
                    .setMessage(apps.isEmpty() ? "No se encontraron aplicaciones instaladas."
                            : "Todas las aplicaciones disponibles ya están en tu inicio.")
                    .setPositiveButton("Cerrar", null).show();
            return;
        }
        GridView grid = appGrid(available);
        AlertDialog dialog = new Window(this).setTitle("Agregar a mi inicio · elige una o varias")
                .setView(gridBox(grid)).setNegativeButton("Listo", null).create();
        grid.setOnItemClickListener((parent, v, position, id) -> {
            App app = available.remove(position);
            ArrayList<String> current = savedHome();
            if (!current.contains(app.pkg)) {
                current.add(app.pkg);
                saveHome(current);
            }
            lastFocus = app.pkg;
            render();
            if (available.isEmpty()) {
                dialog.dismiss();
            } else {
                ((BaseAdapter) grid.getAdapter()).notifyDataSetChanged();
            }
        });
        dialog.setOnShowListener(d -> {
            grid.requestFocus();
            grid.setSelection(0);
        });
        dialog.show();
    }

    /** Cuadrícula de apps con icono y nombre. */
    private GridView appGrid(ArrayList<App> catalog) {
        GridView grid = new GridView(this);
        grid.setNumColumns(getResources().getConfiguration().screenWidthDp >= 700 ? 4 : 3);
        grid.setVerticalSpacing(dp(6f));
        grid.setHorizontalSpacing(dp(6f));
        grid.setPadding(dp(12f), dp(10f), dp(12f), dp(10f));
        grid.setStretchMode(GridView.STRETCH_COLUMN_WIDTH);
        grid.setSelector(surface(true));
        grid.setDrawSelectorOnTop(false);
        grid.setAdapter(new BaseAdapter() {
            @Override
            public int getCount() {
                return catalog.size();
            }

            @Override
            public Object getItem(int position) {
                return catalog.get(position);
            }

            @Override
            public long getItemId(int position) {
                return position;
            }

            @Override
            public View getView(int position, View recycled, ViewGroup parent) {
                App app = catalog.get(position);
                if (recycled instanceof LinearLayout) {
                    LinearLayout old = (LinearLayout) recycled;
                    ((ImageView) old.getChildAt(0)).setImageDrawable(app.icon);
                    ((TextView) old.getChildAt(1)).setText(app.label);
                    old.setContentDescription(app.label);
                    return old;
                }
                LinearLayout cell = new LinearLayout(MainActivity.this);
                cell.setOrientation(LinearLayout.VERTICAL);
                cell.setGravity(Gravity.CENTER);
                cell.setPadding(dp(7f), dp(8f), dp(7f), dp(8f));
                cell.setLayoutParams(new AbsListView.LayoutParams(MATCH, dp(92f)));
                ImageView icon = new ImageView(MainActivity.this);
                icon.setImageDrawable(app.icon);
                icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
                cell.addView(icon, new LinearLayout.LayoutParams(dp(38f), dp(38f)));
                TextView name = text(app.label, 11, Color.WHITE);
                name.setGravity(Gravity.CENTER);
                name.setMaxLines(2);
                name.setEllipsize(TextUtils.TruncateAt.END);
                LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(MATCH, WRAP);
                params.topMargin = dp(6f);
                cell.addView(name, params);
                cell.setContentDescription(app.label);
                return cell;
            }
        });
        return grid;
    }

    private FrameLayout gridBox(GridView grid) {
        FrameLayout box = new FrameLayout(this);
        box.addView(grid, new FrameLayout.LayoutParams(MATCH, dp(Math.max(92,
                Math.min(280, getResources().getConfiguration().screenHeightDp - 130)))));
        return box;
    }

    /** Menú de una app del inicio (mantener OK). */
    private void manage(App app) {
        String[] options = app.system
                ? new String[]{"Mover", "Quitar del inicio", "Detener o limpiar esta app"}
                : new String[]{"Mover", "Quitar del inicio", "Detener o limpiar esta app", "Desinstalar del equipo"};
        new Window(this).setTitle(app.label)
                .setItems(options,
                        (d, which) -> {
                            if (which == 0) {
                                startMoving(app.pkg);
                            } else if (which == 2) {
                                // Ahí Android deja "Forzar detención" y "Borrar caché"
                                safeStart(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                                        Uri.fromParts("package", app.pkg, null)));
                            } else if (which == 3) {
                                // Android siempre pide confirmar
                                safeStart(new Intent(Intent.ACTION_DELETE,
                                        Uri.fromParts("package", app.pkg, null)));
                            } else {
                                new Window(this).setTitle("Quitar acceso")
                                        .setMessage("¿Quitar " + app.label
                                                + " de tu inicio? La aplicación seguirá instalada.")
                                        .setPositiveButton("Quitar", (d2, w) -> {
                                            ArrayList<String> home = savedHome();
                                            home.remove(app.pkg);
                                            saveHome(home);
                                            lastFocus = FOCUS_ADD;
                                            render();
                                        })
                                        .setNegativeButton("Cancelar", null).show();
                            }
                        })
                .setNegativeButton("Cerrar", null).show();
    }

    // ---------------------------------------------------------------- mover apps

    /** Apps que se ven en el inicio, en orden. Las que ya no están instaladas se saltan. */
    private ArrayList<String> visibleHome() {
        ArrayList<String> visible = new ArrayList<>();
        for (String pkg : savedHome()) {
            if (find(pkg) != null) visible.add(pkg);
        }
        return visible;
    }

    private void startMoving(String pkg) {
        int index = visibleHome().indexOf(pkg);
        if (index < 0) return;
        moving = pkg;
        lastFocus = pkg;
        View tile = tiles.getChildAt(index);
        // La ventana del menú todavía se está cerrando: el foco se pide después
        tile.post(tile::requestFocus);
        hint.setText("◀ ▶  Muévela con las flechas y presiona OK para dejarla ahí");
        hint.setTextColor(cyan);
    }

    private void stopMoving() {
        if (moving == null) return;
        moving = null;
        hint.setText(HINT);
        hint.setTextColor(muted);
    }

    /** Teclas mientras se mueve una app: las flechas la llevan y OK o Atrás la dejan. */
    private boolean moveKey(View tile, int code, KeyEvent event) {
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        if (code == KeyEvent.KEYCODE_DPAD_LEFT || code == KeyEvent.KEYCODE_DPAD_RIGHT) {
            if (down) shift(tile, code == KeyEvent.KEYCODE_DPAD_LEFT ? -1 : 1);
            return true;
        }
        if (code == KeyEvent.KEYCODE_DPAD_CENTER || code == KeyEvent.KEYCODE_ENTER || code == KeyEvent.KEYCODE_BACK
                || code == KeyEvent.KEYCODE_MENU) {
            if (!down) stopMoving();
            return true;
        }
        return code == KeyEvent.KEYCODE_DPAD_UP || code == KeyEvent.KEYCODE_DPAD_DOWN;
    }

    private void shift(View tile, int step) {
        ArrayList<String> visible = visibleHome();
        int from = visible.indexOf(moving);
        int to = from + step;
        if (from < 0 || to < 0 || to >= visible.size() || tiles.getChildAt(from) != tile) return;
        ArrayList<String> home = savedHome();
        Collections.swap(home, home.indexOf(moving), home.indexOf(visible.get(to)));
        saveHome(home);
        drawn = home.toString();
        // Se cambia de lado la vecina, así la app que se mueve nunca pierde el foco
        View neighbor = tiles.getChildAt(to);
        tiles.removeViewAt(to);
        tiles.addView(neighbor, from);
        firstTile = tiles.getChildAt(0);
        connectFocus();
        tiles.post(() -> tile.requestRectangleOnScreen(new Rect(0, 0, tile.getWidth(), tile.getHeight())));
    }

    // ---------------------------------------------------------------- ajustes y soporte

    private void settings() {
        new Window(this).setTitle("Ajustes")
                .setItems(new String[]{"Rendimiento", "Ajustes del equipo", "Pantalla", "Elegir pantalla de inicio",
                        "Fondos por temporada: " + (News.seasonal(this) ? "activados" : "apagados"),
                        "Acerca del launcher"}, (d, which) -> {
                    if (which == 0) {
                        performance();
                    } else if (which == 1) {
                        safeStart(new Intent(Settings.ACTION_SETTINGS));
                    } else if (which == 2) {
                        safeStart(new Intent(Settings.ACTION_DISPLAY_SETTINGS));
                    } else if (which == 3) {
                        safeStart(new Intent(Settings.ACTION_HOME_SETTINGS));
                    } else if (which == 4) {
                        News.setSeasonal(this, !News.seasonal(this));
                        applyWallpaper();
                    } else {
                        new Window(this).setTitle("Smartboxconnect " + BuildConfig.VERSION_NAME)
                                .setMessage(Build.MANUFACTURER + " " + Build.MODEL
                                        + "\nAndroid " + Build.VERSION.RELEASE
                                        + (News.update(this) != null ? "\n\nHay una versión nueva en la tienda." : ""))
                                .setPositiveButton("Cerrar", null).show();
                    }
                })
                .setNegativeButton("Cerrar", null).show();
    }

    private void openConnectionSettings(String action) {
        for (String option : new String[]{action, Settings.ACTION_WIRELESS_SETTINGS, Settings.ACTION_SETTINGS}) {
            try {
                startActivity(new Intent(option));
                return;
            } catch (ActivityNotFoundException | SecurityException ignored) {
                // Se prueba con la siguiente pantalla de ajustes
            }
        }
        new Window(this).setTitle("Ajustes no disponibles")
                .setMessage("Este equipo no permite abrir sus ajustes de conexión desde el launcher.")
                .setPositiveButton("Cerrar", null).show();
    }

    private void openStore() {
        App store = find(Store.PACKAGE);
        if (store != null) {
            open(store);
            return;
        }
        new Window(this).setTitle("Tienda SBC")
                .setMessage("La tienda no está instalada en este equipo. Escríbenos por WhatsApp al "
                        + WHATSAPP + " y te ayudamos.")
                .setPositiveButton("Cerrar", null).show();
    }

    /** Abre el soporte remoto de la Tienda SBC. */
    private void support() {
        if (supportOpen) return;
        supportOpen = true;
        setBoxiSelected(true);
        App store = find(Store.PACKAGE);
        Intent direct = store == null ? null : Store.support(this);
        String message;
        if (Build.VERSION.SDK_INT < 24) {
            message = "Soy Boxi, tu asistente técnico. El soporte remoto necesita Android 7 o más nuevo. "
                    + "Escríbenos por WhatsApp al " + WHATSAPP + " y te ayudamos.";
        } else if (store == null) {
            message = "Soy Boxi, tu asistente técnico. Para ayudarte a distancia necesitas la Tienda SBC en este equipo. "
                    + "Escríbenos por WhatsApp al " + WHATSAPP + " y te la instalamos.";
        } else if (direct == null && Store.version(this) < 19) {
            message = "Soy Boxi, tu asistente técnico. Tu tienda es antigua y todavía no trae el soporte remoto. "
                    + "Ábrela, acepta «Actualizar ahora» y después vuelve a pedirme ayuda.";
        } else if (direct == null) {
            message = "Soy Boxi, tu asistente técnico. Abre la tienda, entra a «Soporte técnico» "
                    + "y elige «Soporte remoto: te ayudamos en tu TV».";
        } else {
            message = "Soy Boxi, tu asistente técnico. Presiona «Pedir ayuda» y sigue los pasos: "
                    + "te aparecerá un código para dictárselo al técnico.";
        }
        AlertDialog.Builder builder = new Window(this).setTitle("Soporte Smartboxconnect")
                .setMessage(message)
                .setNegativeButton("Cerrar", null);
        if (Build.VERSION.SDK_INT >= 24 && store != null) {
            builder.setPositiveButton(direct != null ? "Pedir ayuda" : "Abrir la tienda",
                    (d, which) -> safeStart(direct != null ? direct : store.intent));
        }
        AlertDialog dialog = builder.create();
        dialog.setOnDismissListener(d -> {
            supportOpen = false;
            lastFocus = "";
            if (firstTile != null) firstTile.requestFocus();
            setBoxiSelected(false);
        });
        dialog.show();
    }

    // ---------------------------------------------------------------- fluidez

    /** Abre la app al tiro; si queda poca memoria, cierra en paralelo lo que quedó en segundo plano. */
    private void open(App app) {
        if (Turbo.CAN_FREE && Turbo.auto(this)) {
            ArrayList<String> packages = packages();
            Context context = getApplicationContext();
            worker.execute(() -> {
                if (Turbo.tight(context)) Turbo.free(context, packages, app.pkg);
            });
        }
        safeStart(app.intent);
    }

    private ArrayList<String> packages() {
        ArrayList<String> packages = new ArrayList<>();
        for (App app : apps) packages.add(app.pkg);
        return packages;
    }

    /** Botón del rayo: libera memoria y cuenta lo que de verdad se ganó. */
    private void speedUp() {
        if (!Turbo.CAN_FREE) {
            toast("Android 14 o más nuevo administra solo la memoria. Quedan "
                    + Turbo.size(Turbo.memory(this).availMem) + " libres.");
            return;
        }
        if (freeing) return;
        freeing = true;
        ArrayList<String> packages = packages();
        Context context = getApplicationContext();
        worker.execute(() -> {
            long before = Turbo.memory(context).availMem;
            Turbo.free(context, packages, null);
            // Android tarda un momento en devolver la memoria
            handler.postDelayed(() -> {
                freeing = false;
                ActivityManager.MemoryInfo now = Turbo.memory(context);
                long gained = now.availMem - before;
                String free = Turbo.size(now.availMem) + " libres de " + Turbo.size(now.totalMem);
                toast(gained > 20L * 1024 * 1024 ? "Listo: liberé " + Turbo.size(gained) + ". " + free
                        : "Tu equipo ya estaba liviano. " + free);
            }, 1200);
        });
    }

    private void performance() {
        ActivityManager.MemoryInfo memory = Turbo.memory(this);
        StatFs storage = Turbo.storage();
        boolean auto = Turbo.auto(this);
        boolean fast = Turbo.fastAnimations(this);
        new Window(this)
                .setTitle("Rendimiento · " + Turbo.size(memory.availMem) + " libres de "
                        + Turbo.size(memory.totalMem))
                .setItems(new String[]{
                        "Acelerar ahora",
                        "Liberar memoria al abrir apps: " + (!Turbo.CAN_FREE ? "lo hace Android"
                                : auto ? "activado" : "apagado"),
                        "Animaciones del equipo: " + (fast ? "rápidas" : "normales"),
                        "Almacenamiento: " + Turbo.size(storage.getAvailableBytes()) + " libres"
                                + (Turbo.storageFull() ? " (casi lleno, pone lento el equipo)" : "")
                }, (d, which) -> {
                    if (which == 0) {
                        speedUp();
                    } else if (which == 1) {
                        if (Turbo.CAN_FREE) Turbo.setAuto(this, !auto);
                        performance();
                    } else if (which == 2) {
                        animations(!fast);
                    } else {
                        safeStart(new Intent(Settings.ACTION_INTERNAL_STORAGE_SETTINGS));
                    }
                })
                .setNegativeButton("Cerrar", null).show();
    }

    private void animations(boolean fast) {
        if (Turbo.canSetAnimations(this)) {
            Turbo.setFastAnimations(this, fast);
            performance();
            return;
        }
        new Window(this).setTitle("Animaciones del equipo")
                .setMessage("Con las animaciones en 0,5x todo el equipo responde más rápido. "
                        + "Android pide que lo active el técnico, una sola vez por ADB:\n\n"
                        + "adb shell pm grant " + getPackageName()
                        + " android.permission.WRITE_SECURE_SETTINGS\n\n"
                        + "También se puede cambiar a mano en Opciones de desarrollador.")
                .setPositiveButton("Opciones de desarrollador", (d, which) ->
                        safeStart(new Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS)))
                .setNegativeButton("Cerrar", null).show();
    }

    private void toast(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
    }

    private void safeStart(Intent intent) {
        try {
            startActivity(intent);
            overridePendingTransition(0, 0);
        } catch (ActivityNotFoundException | SecurityException e) {
            new Window(this).setTitle("No se pudo abrir")
                    .setMessage("Este equipo no permite abrir esa opción o la aplicación ya no está disponible.")
                    .setPositiveButton("Cerrar", null).show();
        }
    }

    private void setBoxiSelected(boolean selected) {
        boxi.setActive(selected);
        if (boxiLabel != null) boxiLabel.setTextColor(selected ? cyan : Color.WHITE);
    }

    // ---------------------------------------------------------------- avisos y fondo

    private void buildNews(FrameLayout parent, boolean small, int width) {
        newsCard = new LinearLayout(this);
        newsCard.setOrientation(LinearLayout.VERTICAL);
        newsCard.setPadding(dp(16f), dp(12f), dp(16f), dp(14f));
        newsCard.setId(View.generateViewId());
        newsCard.setFocusable(true);
        newsCard.setFocusableInTouchMode(true);
        newsCard.setClickable(true);
        ownFocus(newsCard);
        float density = getResources().getDisplayMetrics().density;
        Drawable normal = new LaunchCard(cyan, density, false);
        Drawable selected = new LaunchCard(cyan, density, true);
        newsCard.setBackground(normal);
        newsCard.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(focused ? selected : normal);
            if (focused) lastFocus = FOCUS_NEWS;
        });
        newsCard.setOnClickListener(v -> {
            v.requestFocus();
            openNews(0);
        });
        newsLabel = text("", small ? 8 : 10, cyan);
        newsCard.addView(newsLabel);
        newsTitle = text("", small ? 13 : 17, Color.WHITE);
        newsTitle.setTypeface(null, Typeface.BOLD);
        newsTitle.setMaxLines(1);
        newsTitle.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams titleParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        titleParams.topMargin = dp(5f);
        newsCard.addView(newsTitle, titleParams);
        newsText = text("", small ? 9 : 12, muted);
        newsText.setMaxLines(2);
        newsText.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams textParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        textParams.topMargin = dp(4f);
        newsCard.addView(newsText, textParams);
        newsCard.setVisibility(View.GONE);
        // Columna a la izquierda de Boxi: el espacio usa lo que quede libre sobre el aviso
        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setGravity(Gravity.BOTTOM | Gravity.LEFT);
        buildSpot();
        LinearLayout.LayoutParams spotParams = new LinearLayout.LayoutParams(MATCH, 0, 1f);
        spotParams.topMargin = dp(2f);
        column.addView(spot, spotParams);
        LinearLayout.LayoutParams newsParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        newsParams.topMargin = dp(2f);
        column.addView(newsCard, newsParams);
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(dp(width), MATCH, Gravity.BOTTOM | Gravity.LEFT);
        params.bottomMargin = dp(8f);
        parent.addView(column, params);
    }

    private void buildSpot() {
        spot = new SpotView(this, () -> {
            spotBroken = spotKey;
            showSpot();
        });
        spot.setId(View.generateViewId());
        spot.setClickable(true);
        ownFocus(spot);
        float density = getResources().getDisplayMetrics().density;
        Drawable normal = new LaunchCard(cyan, density, false);
        Drawable selected = new LaunchCard(cyan, density, true);
        spot.setBackground(normal);
        spot.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(focused ? selected : normal);
            if (focused) lastFocus = FOCUS_SPOT;
            hint.setText(focused ? spotHint(false) : HINT);
        });
        spot.setOnClickListener(v -> {
            if (space == null) return;
            if ("tienda".equals(space.action)) {
                openStore();
            } else if ("soporte".equals(space.action)) {
                support();
            } else if ("video".equals(space.type)) {
                hint.setText(spotHint(spot.toggleSound()));
            }
        });
        spot.setVisibility(View.GONE);
    }

    private String spotHint(boolean sound) {
        if (space == null) return HINT;
        if ("tienda".equals(space.action)) return "ⓞ  Presiona OK para abrir la tienda";
        if ("soporte".equals(space.action)) return "ⓞ  Presiona OK para pedir ayuda a Boxi";
        return sound ? "ⓞ  Presiona OK para quitar el sonido" : "ⓞ  Presiona OK para escuchar el video";
    }

    /** Pone, cambia o quita lo del espacio. Si es lo mismo que ya está, no toca nada. */
    private void showSpot() {
        News.Space now = News.space(this);
        if (now != null && now.key.equals(spotBroken)) now = null;
        String key = now == null ? null : now.key;
        if (key == null ? spotKey == null : key.equals(spotKey)) return;
        boolean hadFocus = spot.hasFocus();
        spotKey = key;
        space = now;
        spot.show(now);
        // Solo recibe el foco si OK sirve de algo
        boolean useful = now != null && ("video".equals(now.type) || "tienda".equals(now.action) || "soporte".equals(now.action));
        spot.setFocusable(useful);
        spot.setFocusableInTouchMode(useful);
        spot.setVisibility(now == null ? View.GONE : View.VISIBLE);
        if (now != null) {
            String what = "video".equals(now.type) ? "Video" : "imagen".equals(now.type) ? "Imagen" : "Mensaje";
            spot.setContentDescription(what + (now.title.isEmpty() ? "" : ": " + now.title) + (now.text.isEmpty() ? "" : ". " + now.text));
        }
        if (hadFocus && !useful && firstTile != null) firstTile.requestFocus();
        fitNews();
        if (firstTile != null) connectFocus();
    }

    /** Si hay algo en el espacio, el aviso queda en una línea para dejarle lugar. */
    private void fitNews() {
        boolean text = !news.isEmpty() && !news.get(0).text.isEmpty();
        newsText.setVisibility(text && !spot.showing() ? View.VISIBLE : View.GONE);
        spot.setTight(!news.isEmpty());
    }

    /** Muestra lo último recibido. Los importantes se abren solos una única vez. */
    private void showNews() {
        news = News.items(this);
        if (news.isEmpty()) {
            boolean hadFocus = newsCard.hasFocus();
            newsCard.setVisibility(View.GONE);
            if (hadFocus && firstTile != null) firstTile.requestFocus();
        } else {
            News.Item item = news.get(0);
            newsLabel.setText(news.size() == 1 ? "AVISO" : "AVISOS · 1 DE " + news.size());
            newsTitle.setText(item.title);
            newsText.setText(item.text.replace('\n', ' '));
            newsCard.setContentDescription("Aviso: " + item.title + ". " + item.text);
            newsCard.setVisibility(View.VISIBLE);
        }
        fitNews();
        if (firstTile != null) connectFocus();
        for (AlertDialog open : windows) {
            if (open.isShowing()) return;
        }
        for (int i = 0; resumed && loaded && i < news.size(); i++) {
            if (news.get(i).important && !News.seen(this, news.get(i).id)) {
                openNews(i);
                return;
            }
        }
    }

    /** Actualiza aquí mismo; la tienda queda de respaldo. */
    private void updateLauncher() {
        if (News.updateUrl(this) == null) {
            openStore();
            return;
        }
        if (updating) return;
        if (!Updater.allowed(this)) {
            new Window(this).setTitle("Falta un permiso, solo esta vez")
                    .setMessage("En la pantalla que se abre, activa «Smartboxconnect» o «Permitir de esta fuente». "
                            + "Después presiona Inicio y la actualización sigue sola.")
                    .setPositiveButton("Dar permiso", (d, which) -> {
                        waitPermission(true);
                        try {
                            startActivity(Updater.permission(this));
                        } catch (ActivityNotFoundException | SecurityException e) {
                            waitPermission(false);
                            openStore(); // hay TV Box sin esa pantalla
                        }
                    })
                    .setNegativeButton("Usar la tienda", (d, which) -> openStore()).show();
            return;
        }
        updating = true;
        AlertDialog window = new Window(this).setTitle("Actualizando el launcher")
                .setMessage("Descargando…").setCancelable(false).show();
        Context context = getApplicationContext();
        new Thread(() -> {
            String error = null;
            try {
                java.io.File file = Updater.download(context, percent -> handler.post(() -> {
                    if (window.isShowing()) window.setMessage("Descargando… " + percent + " %");
                }));
                handler.post(() -> {
                    if (window.isShowing()) window.setMessage("Android te pedirá confirmar.");
                });
                Updater.install(context, file);
            } catch (java.io.IOException | RuntimeException e) {
                error = String.valueOf(e);
                android.util.Log.w("SBC", "Actualización: " + e);
            }
            boolean failed = error != null;
            handler.post(() -> {
                updating = false;
                if (isDestroyed()) return;
                if (window.isShowing()) window.dismiss();
                if (failed) updateFailed();
            });
        }, "actualizar").start();
    }

    /** Queda anotado porque Android puede cerrar el launcher al dar el permiso. */
    private void waitPermission(boolean value) {
        getSharedPreferences("launcher", MODE_PRIVATE).edit()
                .putLong("update_wait", value ? System.currentTimeMillis() : 0).apply();
    }

    /** Al volver con el permiso dado, sigue donde quedó. */
    private void continueUpdate() {
        long since = getSharedPreferences("launcher", MODE_PRIVATE).getLong("update_wait", 0);
        if (since == 0) return;
        long passed = System.currentTimeMillis() - since;
        boolean recent = passed >= 0 && passed < 10 * 60 * 1000L;
        if (recent && !Updater.allowed(this)) return;
        waitPermission(false);
        if (recent && News.update(this) != null) updateLauncher();
    }

    private void updateFailed() {
        new Window(this).setTitle("No se pudo actualizar")
                .setMessage("Revisa tu internet y prueba de nuevo. También puedes hacerlo desde la tienda.")
                .setPositiveButton("Reintentar", (d, which) -> updateLauncher())
                .setNeutralButton("Abrir la tienda", (d, which) -> openStore())
                .setNegativeButton("Cerrar", null).show();
    }

    private void openNews(int index) {
        if (index >= news.size()) return;
        News.Item item = news.get(index);
        News.markSeen(this, item.id);
        AlertDialog.Builder window = new Window(this).setTitle(item.title)
                .setMessage(item.text.isEmpty() ? item.title : item.text)
                .setNegativeButton("Cerrar", null);
        if ("tienda".equals(item.action)) window.setPositiveButton("Abrir la tienda", (d, which) -> openStore());
        if ("actualizar".equals(item.action)) window.setPositiveButton("Actualizar", (d, which) -> updateLauncher());
        if ("soporte".equals(item.action)) window.setPositiveButton("Pedir ayuda", (d, which) -> support());
        if (news.size() > 1) {
            window.setNeutralButton("Siguiente", (d, which) -> openNews((index + 1) % news.size()));
        }
        window.show();
    }

    /** Pregunta por novedades cada media hora, solo con el launcher en pantalla. */
    private void refreshNews(boolean soon) {
        if (refreshing || !resumed || !News.due(this, soon)) return;
        refreshing = true;
        Context context = getApplicationContext();
        new Thread(() -> {
            boolean changed = News.refresh(context);
            handler.post(() -> {
                if (!changed || isDestroyed()) return;
                applyWallpaper();
                showNews();
                showSpot();
            });
            // La imagen o el video al final: si demora en bajar, no atrasa los avisos
            News.fetchSpace(context);
            handler.post(() -> {
                refreshing = false;
                if (!isDestroyed()) showSpot();
            });
        }, "avisos").start();
    }

    /** Cambia el fondo solo si corresponde otro; la imagen se prepara fuera de la pantalla. */
    private void applyWallpaper() {
        String key = News.background(this);
        if (key.equals(wallpaperKey)) return;
        boolean first = wallpaperKey == null;
        wallpaperKey = key;
        int width = getResources().getDisplayMetrics().widthPixels;
        if (first) {
            wallpaper.setImageBitmap(readWallpaper(key, width));
            return;
        }
        worker.execute(() -> {
            Bitmap image = readWallpaper(key, width);
            handler.post(() -> {
                if (key.equals(wallpaperKey) && !isDestroyed()) wallpaper.setImageBitmap(image);
            });
        });
    }

    private Bitmap readWallpaper(String key, int width) {
        Bitmap image = null;
        if (key.startsWith("propio:")) {
            image = Pictures.decodeFile(News.ownFile(this, key.substring(7)).getPath(), width);
        } else if (!key.isEmpty()) {
            image = resourceWallpaper("fondo_" + key.replace('-', '_'), width);
        }
        return image != null ? image : resourceWallpaper("premium_wallpaper", width);
    }

    private Bitmap resourceWallpaper(String name, int width) {
        return Pictures.decode(getResources(), getResources().getIdentifier(name, "drawable", getPackageName()), width);
    }

    // ---------------------------------------------------------------- utilidades de vista

    private void focusable(View view) {
        view.setId(View.generateViewId());
        view.setFocusable(true);
        view.setFocusableInTouchMode(true);
        view.setClickable(true);
        ownFocus(view);
        view.setBackground(surface(false));
        view.setOnFocusChangeListener((v, focused) -> {
            v.setBackground(surface(focused));
            v.setElevation(dp(focused ? 5f : 0f));
        });
    }

    private Drawable surface(boolean focused) {
        GradientDrawable shape = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{focused ? Color.rgb(24, 56, 74) : Color.argb(205, 39, 44, 51),
                        Color.argb(240, 12, 16, 22)});
        shape.setCornerRadius(dp(10f));
        shape.setStroke(dp(focused ? 2f : 1f), focused ? cyan : Color.rgb(73, 81, 91));
        return shape;
    }

    private ImageView image(String name, int width) {
        ImageView view = new ImageView(this);
        view.setImageBitmap(Pictures.decode(getResources(),
                getResources().getIdentifier(name, "drawable", getPackageName()), width));
        view.setScaleType(ImageView.ScaleType.FIT_CENTER);
        return view;
    }

    private TextView text(String value, int size, int color) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setIncludeFontPadding(false);
        return view;
    }

    private int iconSize() {
        return Math.max(24, Math.min(cardWidth - 24, (int) (cardHeight * 0.52f)));
    }

    private int dp(float value) {
        return (int) (value * getResources().getDisplayMetrics().density + 0.5f);
    }
}
