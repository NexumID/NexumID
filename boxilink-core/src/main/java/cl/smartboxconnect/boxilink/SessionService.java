package cl.smartboxconnect.boxilink;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import de.blinkt.openvpn.VpnProfile;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Runs one VPN session: finds and measures servers, connects, keeps the tunnel alive and
 * switches servers when needed. Started by the BoxiLink app (tunnel for a chosen app, which it
 * then opens) or by {@link BoxiLink#start} inside a host app (tunnel for the host itself).
 */
public class SessionService extends Service {
    public static final String START = "START", STOP = "STOP", LAUNCHED = "LAUNCHED";
    public static final String ACTION = "cl.smartboxconnect.boxilink.STATUS";
    /** Extra for START: true when the host app itself is the tunneled app (nothing to open). */
    public static final String EMBEDDED = "embedded";
    public static volatile boolean active;
    private static final String CHANNEL = "boxilink_openvpn";
    private static final int ID = 101;
    /** Servers tried from one measured list before the list is downloaded and measured again. */
    private static final int ATTEMPTS_PER_ROUND = 10;
    /** Before the first connection, give up after this many rounds (up to 30 servers). */
    private static final int FIRST_CONNECT_ROUNDS = 3;
    /** A server that has not answered by then is skipped. */
    private static final long REPLY_TIMEOUT_MS = 12_000L;
    /** Once it answers, it gets this long to finish: a slow server is better than none. */
    private static final long HANDSHAKE_TIMEOUT_MS = 20_000L;
    /** The app sent this much and received almost nothing: the tunnel leads nowhere. */
    private static final long DEAD_SENT = 2_000, DEAD_RECEIVED = 1_000, DEAD_AFTER_MS = 15_000L;
    /** After a drop, let the engine recover on the same server this long before switching. */
    private static final long RECOVER_MS = 15_000L;
    /** A list this recent is not downloaded again when a round asks for a fresh one. */
    private static final long RECENT_MS = 2 * 60_000L;
    private static final long[] ROUND_BACKOFF_MS = {0, 3_000L, 8_000L, 15_000L, 30_000L};
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    /** Refreshes the saved list without delaying the connection. */
    private final ExecutorService refresher = Executors.newSingleThreadExecutor();
    /** Servers that failed during this session; tried last until one connects. */
    private final Set<String> failed = Collections.synchronizedSet(new HashSet<>());
    private OpenVpnSession openVpn;
    private List<GateServer> servers = new ArrayList<>();
    private GateServer current;
    private String phase = "IDLE", target = "", country = "AUTO";
    private int index, round;
    private long duration, deadline;
    private boolean closing, launched, established, loading, waitingNetwork;
    private String lastFailure = "";
    private long trafficSince, trafficIn, trafficOut;
    private boolean trafficChecked;
    private ConnectivityManager.NetworkCallback networkCallback;
    private final Runnable connectTimeout = () -> retry("El servidor no respondió a tiempo");
    private final Runnable recoverTimeout = () -> switchServer("El servidor dejó de responder");
    private final Runnable loadRound = this::loadServers;
    private final Runnable tick = this::tick;
    private final Runnable launchTimeout = () -> {
        if ("READY".equals(phase) && !launched) end("No se abrió la aplicación · VPN desconectada");
    };

    @Override public void onCreate() {
        super.onCreate();
        active = true;
        if (Build.VERSION.SDK_INT >= 26) {
            getSystemService(NotificationManager.class).createNotificationChannel(
                    new NotificationChannel(CHANNEL, "BoxiLink VPN", NotificationManager.IMPORTANCE_LOW));
        }
        watchNetwork();
    }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        String action = intent == null ? null : intent.getAction();
        if ("IDLE".equals(phase) && !closing) startForeground(ID, notification("Preparando BoxiLink…"));
        if (STOP.equals(action)) {
            if (!closing) Diagnostic.stage(this, "STOP_BY_USER");
            end("Desconectado");
        }
        else if (LAUNCHED.equals(action) && !launched && established) {
            launched = true;
            main.removeCallbacks(launchTimeout);
            if (duration == Core.PERMANENT) {
                if (!"CONNECTING".equals(phase)) update("RUNNING", connectedText() + " · permanente");
            } else {
                deadline = SystemClock.elapsedRealtime() + duration * 1000;
                tick();
            }
        } else if (START.equals(action) && "IDLE".equals(phase) && !closing) {
            boolean embedded = intent.getBooleanExtra(EMBEDDED, false);
            target = embedded ? getPackageName() : intent.getStringExtra("target");
            country = intent.getStringExtra("country");
            duration = intent.getLongExtra("duration", -1);
            // Inside a host app there is no other app to open: the session runs as if launched.
            launched = embedded;
            if (target == null || target.isEmpty() || !Core.validDuration(duration)
                    || (!"AUTO".equals(country) && !Core.isCountry(country))) {
                end("No se pudo preparar la sesión");
            } else {
                Diagnostic.newAttempts(this);
                update("CONNECTING", "Buscando los servidores más rápidos…");
                loadServers();
            }
        } else if (action == null) end("Sesión anterior finalizada");
        return START_NOT_STICKY;
    }

    /**
     * Gets the list, measures it from this device and starts trying. A saved list is used at once
     * and refreshed in the background, so a slow VPN Gate site does not hold the connection.
     */
    private void loadServers() {
        if (closing || loading) return;
        if (!hasNetwork()) {
            waitForNetwork();
            return;
        }
        loading = true;
        // Every second round wants a fresh list: servers come and go during the day.
        boolean wantFresh = round % 2 == 1;
        String lastGood = prefs().getString("lastUdpServer", "");
        Network underlay = Underlay.find(this);
        worker.execute(() -> {
            try {
                VpnGateFeed feed = feed(underlay);
                long savedAge = feed.savedAge();
                List<GateServer> builtIn = StableServers.builtIn(this, country);
                boolean haveList = savedAge <= VpnGateFeed.MAX_CACHE_AGE_MS;
                // Servers already on the device: the saved list, the built-in ones or both.
                boolean saved = !wantFresh && (haveList || !builtIn.isEmpty());
                Diagnostic.stage(this, !saved ? "FETCH_VPNGATE" : haveList ? "USE_SAVED_LIST" : "USE_BUILT_IN");
                List<GateServer> found;
                if (saved) {
                    found = StableServers.merge(feed.savedServers(country), builtIn);
                } else {
                    try {
                        found = StableServers.merge(feed.servers(country, RECENT_MS), builtIn);
                        Diagnostic.stage(this, feed.viaHttp ? "LIST_READY_HTTP" : "LIST_READY");
                    } catch (IOException e) {
                        if (builtIn.isEmpty() || worker.isShutdown()) throw e;
                        Diagnostic.stage(this, "REFRESH_FAILED");
                        Diagnostic.failure(this, e);
                        found = builtIn;
                    }
                }
                List<GateServer> ranked = measure(found, lastGood, underlay);
                int answered = answering(ranked);
                if (worker.isShutdown()) return; // Cancelled by the user.
                if (saved && answered == 0) {
                    // Nothing in the saved list is alive: only now is a download worth the wait.
                    message("Actualizando la lista de servidores…");
                    Diagnostic.stage(this, "FETCH_VPNGATE");
                    try {
                        List<GateServer> fresh = StableServers.merge(feed.servers(country, RECENT_MS), builtIn);
                        Diagnostic.stage(this, feed.viaHttp ? "LIST_READY_HTTP" : "LIST_READY");
                        List<GateServer> measured = measure(fresh, lastGood, underlay);
                        if (!measured.isEmpty()) {
                            found = fresh;
                            ranked = measured;
                            answered = answering(measured);
                        }
                    } catch (IOException e) {
                        if (ranked.isEmpty()) throw e;
                        Diagnostic.stage(this, "REFRESH_FAILED");
                        Diagnostic.failure(this, e);
                    }
                } else if (saved && savedAge > VpnGateFeed.FRESH_MS) {
                    refreshInBackground(underlay);
                }
                SharedPreferences.Editor edit = prefs().edit().putInt("publicCount", found.size())
                        .putInt("answeredCount", answered);
                if (answered > 0) {
                    GateServer best = ranked.get(0);
                    edit.putString("bestServer", Core.countryName(best.country) + " · " + best.transport() + " · "
                            + best.rtt + " ms");
                }
                edit.apply();
                List<GateServer> result = ranked;
                main.post(() -> {
                    loading = false;
                    if (closing) return;
                    if (result.isEmpty()) {
                        Diagnostic.stage(this, "NO_CANDIDATES");
                        roundFailed("Sin servidores disponibles · " + Core.countryName(country));
                        return;
                    }
                    servers = result;
                    index = 0;
                    tryNext();
                });
            } catch (IOException | RuntimeException e) {
                if (worker.isShutdown()) return; // Cancelled by the user: not a failure.
                Diagnostic.stage(this, e instanceof VpnGateFeed.SlowDownload
                        ? "DOWNLOAD_TIMEOUT" : "CATALOG_FAILED");
                Diagnostic.failure(this, e);
                String detail = e instanceof VpnGateFeed.HttpError
                        ? " · HTTP " + ((VpnGateFeed.HttpError) e).status
                        : e instanceof VpnGateFeed.SlowDownload ? " · muy lento" : "";
                main.post(() -> {
                    loading = false;
                    roundFailed("No se pudo consultar VPN Gate" + detail);
                });
            }
        });
    }

    private List<GateServer> measure(List<GateServer> found, String lastGood, Network underlay) {
        message("Midiendo " + Math.min(found.size(), ServerProbe.MAX_PROBED)
                + " servidores desde este equipo…");
        Diagnostic.stage(this, "PROBE_SERVERS");
        Set<String> avoid;
        synchronized (failed) {
            avoid = new HashSet<>(failed);
        }
        return ServerProbe.rank(found, lastGood, avoid,
                ServerProbe.network(Underlay.binder(underlay)));
    }

    private static int answering(List<GateServer> ranked) {
        int answered = 0;
        for (GateServer server : ranked) if (server.rtt >= 0) answered++;
        return answered;
    }

    /** Shows search progress from the worker thread. */
    private void message(String text) {
        main.post(() -> {
            if (!closing && "CONNECTING".equals(phase)) update("CONNECTING", text);
        });
    }

    private void refreshInBackground(Network underlay) {
        refresher.execute(() -> {
            try {
                feed(underlay).servers(country, VpnGateFeed.FRESH_MS);
            } catch (IOException | RuntimeException ignored) {
                // The saved list is still usable; the next round asks again if needed.
            }
        });
    }

    private void tryNext() {
        if (closing || loading) return;
        int limit = Math.min(ATTEMPTS_PER_ROUND, servers.size());
        if (index >= limit) {
            roundFailed(lastFailure.isEmpty() ? "Ningún servidor respondió" : lastFailure);
            return;
        }
        if (!hasNetwork()) {
            waitForNetwork();
            return;
        }
        GateServer server = servers.get(index++);
        current = server;
        update("CONNECTING", (established ? "Reconectando · " : "Conectando · ") + describe(server)
                + " · intento " + index + "/" + limit);
        worker.execute(() -> {
            try {
                VpnProfile profile = OpenVpnProfile.parse(this, server,
                        path -> feed(Underlay.find(this)).download(path));
                main.post(() -> startTunnel(server, profile));
            } catch (Exception | LinkageError e) {
                Diagnostic.failure(this, e);
                main.post(() -> retry("No se pudo preparar el perfil"));
            }
        });
    }

    /** All servers of the current list failed: measure again (after a pause) or give up. */
    private void roundFailed(String message) {
        if (closing) return;
        lastFailure = message;
        if (!hasNetwork()) {
            waitForNetwork();
            return;
        }
        round++;
        if (!established && round >= FIRST_CONNECT_ROUNDS) {
            end("Sin conexión VPN · " + message);
            return;
        }
        long wait = ROUND_BACKOFF_MS[Math.min(round, ROUND_BACKOFF_MS.length - 1)];
        update("CONNECTING", message + " · nueva búsqueda en " + Math.max(1, wait / 1000) + " s");
        servers = new ArrayList<>();
        main.removeCallbacks(loadRound);
        main.postDelayed(loadRound, wait);
    }

    private void startTunnel(GateServer server, VpnProfile profile) {
        if (closing) return;
        try {
            openVpn = new OpenVpnSession(this, main, profile, new OpenVpnSession.Events() {
                @Override public void ready() {
                    connected(server);
                }

                @Override public void replied() {
                    if (!"CONNECTING".equals(phase)) return;
                    Diagnostic.stage(SessionService.this, "SERVER_REPLIED");
                    main.removeCallbacks(connectTimeout);
                    main.postDelayed(connectTimeout, HANDSHAKE_TIMEOUT_MS);
                }

                @Override public void traffic(long received, long sent) {
                    checkTraffic(received, sent);
                }

                @Override public void lost(boolean noNetwork) {
                    dropped(noNetwork);
                }

                @Override public void failed(String message) {
                    if ("CONNECTING".equals(phase)) retry(message);
                    else switchServer(message);
                }
            });
            Diagnostic.stage(this, "OPENVPN_START");
            openVpn.start(profile, target);
            main.postDelayed(connectTimeout, REPLY_TIMEOUT_MS);
        } catch (RuntimeException | LinkageError e) {
            Diagnostic.failure(this, e);
            retry("No se pudo iniciar el motor OpenVPN");
        }
    }

    private void connected(GateServer server) {
        if (closing) return;
        main.removeCallbacks(connectTimeout);
        main.removeCallbacks(recoverTimeout);
        boolean again = established;
        established = true;
        round = 0;
        lastFailure = "";
        trafficSince = trafficIn = trafficOut = 0;
        trafficChecked = false;
        prefs().edit().putString("lastUdpServer", server.id()).apply();
        if ("CONNECTING".equals(phase)) {
            Diagnostic.stage(this, again ? "OPENVPN_RECONNECTED" : "OPENVPN_CONNECTED");
            Diagnostic.attempt(this, index, "CONNECTED_" + server.transport(), true, 0, 0, null);
        }
        if (!launched) {
            if (!"READY".equals(phase)) {
                update("READY", connectedText() + " · abriendo aplicación");
                main.removeCallbacks(launchTimeout);
                main.postDelayed(launchTimeout, 120_000L);
            }
        } else if (duration == Core.PERMANENT) {
            update("RUNNING", connectedText() + " · permanente");
        } else {
            // Embedded sessions start counting when the tunnel first comes up.
            if (deadline == 0) deadline = SystemClock.elapsedRealtime() + duration * 1000;
            tick();
        }
    }

    /**
     * Some public servers accept the connection but forward nothing. Checked once per connection,
     * while the app is in use: if what it sends gets no answers, move to another server.
     */
    private void checkTraffic(long received, long sent) {
        if (closing || trafficChecked || !launched || !"RUNNING".equals(phase)) return;
        long now = SystemClock.elapsedRealtime();
        if (trafficSince == 0) {
            trafficSince = now;
            return;
        }
        trafficIn += received;
        trafficOut += sent;
        if (trafficIn >= DEAD_RECEIVED) {
            trafficChecked = true;
            failed.clear();
        } else if (trafficOut >= DEAD_SENT && now - trafficSince >= DEAD_AFTER_MS) {
            trafficChecked = true;
            Diagnostic.stage(this, "NO_TRAFFIC");
            prefs().edit().remove("lastUdpServer").apply();
            switchServer("El servidor no entrega internet");
        }
    }

    private VpnGateFeed feed(Network underlay) {
        return new VpnGateFeed(getCacheDir(), Underlay.opener(underlay));
    }

    /** The tunnel dropped after working. The engine retries by itself; switch if it can't. */
    private void dropped(boolean noNetwork) {
        if (closing || !established || "CONNECTING".equals(phase)) return;
        main.removeCallbacks(recoverTimeout);
        if (noNetwork) {
            // Nothing to gain from switching servers without internet. The engine resumes when
            // the network returns and then reports progress, which arms the timer below.
            update(phase, "Sin internet · la VPN se reanudará sola");
            return;
        }
        update(phase, "Conexión inestable · recuperando…");
        main.postDelayed(recoverTimeout, RECOVER_MS);
    }

    private void switchServer(String message) {
        if (closing) return;
        main.removeCallbacks(recoverTimeout);
        main.removeCallbacks(connectTimeout);
        lastFailure = message;
        if (current != null) failed.add(current.id());
        Diagnostic.attempt(this, index, "DROPPED", true, 0, 0, null);
        if (!closeTunnel()) {
            end("Revisa el estado de la VPN en Android");
            return;
        }
        update("CONNECTING", message + " · cambiando de servidor");
        main.postDelayed(this::tryNext, 750);
    }

    private void retry(String message) {
        if (closing) return;
        main.removeCallbacks(connectTimeout);
        String code = openVpn == null ? "PROFILE_FAILED" : openVpn.failureCode();
        switch (code) {
            case "CERTIFICATE_FAILED": message = "Certificado rechazado"; break;
            case "CIPHER_FAILED": message = "Falló la negociación de cifrado"; break;
            case "CONFIG_FAILED": message = "OpenVPN rechazó el perfil"; break;
            default: break;
        }
        lastFailure = message;
        if (current != null) failed.add(current.id());
        Diagnostic.attempt(this, index, code, false, 0, 0, null);
        if (!closeTunnel()) {
            end("Revisa el estado de la VPN en Android");
            return;
        }
        update("CONNECTING", message + " · probando el siguiente");
        main.postDelayed(this::tryNext, 750);
    }

    private void tick() {
        main.removeCallbacks(tick);
        long remaining = deadline - SystemClock.elapsedRealtime();
        if (remaining <= 0) {
            end("Tiempo cumplido · VPN desconectada");
            return;
        }
        if ("READY".equals(phase) || "RUNNING".equals(phase)) {
            update("RUNNING", connectedText() + " · quedan " + (remaining + 999) / 1000 + " s");
        }
        main.postDelayed(tick, Math.min(1000L, remaining));
    }

    private String connectedText() {
        return current == null ? "Conectado" : "Conectado · " + Core.countryName(current.country)
                + " · " + current.transport();
    }

    private static String describe(GateServer server) {
        return Core.countryName(server.country) + " · " + server.transport()
                + (server.rtt >= 0 ? " · " + server.rtt + " ms" : "");
    }

    // --- Network -------------------------------------------------------------------------

    private boolean hasNetwork() {
        // The real connection, not the tunnel: inside a host app the tunnel is this app's
        // default network even while it is down.
        return Underlay.find(this) != null;
    }

    private void waitForNetwork() {
        waitingNetwork = true;
        Diagnostic.stage(this, "WAITING_NETWORK");
        update("CONNECTING", "Sin internet · se conectará apenas vuelva la red");
    }

    private void watchNetwork() {
        try {
            networkCallback = new ConnectivityManager.NetworkCallback() {
                @Override public void onAvailable(Network network) {
                    // Give the new network a moment to finish DHCP/DNS before using it.
                    main.postDelayed(SessionService.this::networkBack, 1500);
                }
            };
            NetworkRequest realInternet = new NetworkRequest.Builder()
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN).build();
            getSystemService(ConnectivityManager.class).registerNetworkCallback(realInternet, networkCallback);
        } catch (RuntimeException e) {
            networkCallback = null;
        }
    }

    private void networkBack() {
        if (closing || !waitingNetwork || loading || openVpn != null) return;
        if (!hasNetwork()) return;
        waitingNetwork = false;
        if (servers.isEmpty() || index >= Math.min(ATTEMPTS_PER_ROUND, servers.size())) loadServers();
        else tryNext();
    }

    // --- Plumbing ------------------------------------------------------------------------

    private SharedPreferences prefs() {
        return getSharedPreferences(Core.PREFS, MODE_PRIVATE);
    }

    private Notification notification(String text) {
        int flags = PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE;
        PendingIntent stop = PendingIntent.getService(this, 1,
                new Intent(this, SessionService.class).setAction(STOP), flags);
        Notification.Builder notification = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(this, CHANNEL) : new Notification.Builder(this);
        // Tapping the notification opens the app that runs this session (BoxiLink or the host).
        Intent launch = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (launch == null) launch = getPackageManager().getLeanbackLaunchIntentForPackage(getPackageName());
        if (launch != null) notification.setContentIntent(PendingIntent.getActivity(this, 0, launch, flags));
        return notification.setSmallIcon(R.drawable.ic_shield).setContentTitle(title())
                .setContentText(text).setOngoing(true).setOnlyAlertOnce(true)
                .addAction(new Notification.Action.Builder(null, "Desconectar", stop).build()).build();
    }

    private String title() {
        try {
            return getApplicationInfo().loadLabel(getPackageManager()) + " · VPN";
        } catch (RuntimeException e) {
            return "BoxiLink VPN";
        }
    }

    private void update(String state, String message) {
        phase = state;
        prefs().edit().putString("phase", state).putString("status", message)
                .putString("target", target).apply();
        if (!"IDLE".equals(state)) getSystemService(NotificationManager.class).notify(ID, notification(message));
        sendBroadcast(new Intent(ACTION).setPackage(getPackageName()).putExtra("phase", state)
                .putExtra("message", message));
    }

    private boolean closeTunnel() {
        if (openVpn == null) return true;
        try {
            openVpn.stop();
            return true;
        } catch (RuntimeException e) {
            Diagnostic.failure(this, e);
            return false;
        } finally {
            openVpn = null;
        }
    }

    private void end(String message) {
        if (closing) return;
        closing = true;
        main.removeCallbacksAndMessages(null);
        if (networkCallback != null) {
            try {
                getSystemService(ConnectivityManager.class).unregisterNetworkCallback(networkCallback);
            } catch (RuntimeException ignored) {
                // Already unregistered.
            }
            networkCallback = null;
        }
        if (!closeTunnel()) message = "Revisa el estado de la VPN en Android";
        active = false;
        // Unblocks a download or measurement still in progress.
        worker.shutdownNow();
        refresher.shutdownNow();
        update("IDLE", message);
        stopForeground(STOP_FOREGROUND_REMOVE);
        stopSelf();
    }

    @Override public void onDestroy() {
        if (!closing) end("Servicio VPN detenido");
        super.onDestroy();
    }

    @Override public IBinder onBind(Intent intent) {
        return null;
    }
}
