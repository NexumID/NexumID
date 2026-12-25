package cl.smartboxconnect.boxilink;

import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;
import java.util.concurrent.locks.ReentrantLock;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.net.ssl.HttpsURLConnection;

final class VpnGateFeed {
    private static final String ORIGIN = "https://www.vpngate.net";
    /** Older than this, the saved list is refreshed in the background. */
    static final long FRESH_MS = 10 * 60_000L;
    // A stale list is still far better than no list: VPN Gate's site is often slow or blocked,
    // and every saved server is measured again before it is used.
    static final long MAX_CACHE_AGE_MS = 7 * 24 * 60 * 60_000L;
    /** Hard limit for one download, retry included: DNS, connection and the whole body. */
    static final long DOWNLOAD_BUDGET_MS = 25_000L;
    /** For the optional web list, when the main one already gave some servers. */
    private static final long EXTRA_BUDGET_MS = 8_000L;
    private static final long PROFILE_BUDGET_MS = 10_000L;
    /** One list download at a time; whoever waits then reuses the result. */
    private static final ReentrantLock DOWNLOADING = new ReentrantLock();
    // Network calls run here so that one stuck in DNS can be abandoned.
    private static final ExecutorService IO = Executors.newCachedThreadPool(task -> {
        Thread thread = new Thread(task, "boxilink-download");
        thread.setDaemon(true);
        return thread;
    });
    private static final int MAX_LIST = 4 * 1024 * 1024;
    private static final Pattern DOWNLOAD_PAGE =
            Pattern.compile("(?i)href\\s*=\\s*['\"](?:/en/|\\./)?do_openvpn\\.aspx\\?([^'\"]+)['\"]");

    static final class HttpError extends IOException {
        final int status;

        HttpError(int status) {
            super("VPN Gate HTTP " + status);
            this.status = status;
        }
    }

    interface Decoder {
        byte[] decode(String base64);
    }

    /** Opens a connection on a chosen network (the real one, outside the VPN). */
    interface Opener {
        URLConnection open(URL url) throws IOException;
    }

    /** The download did not finish within its time limit. */
    static final class SlowDownload extends IOException {
        SlowDownload() {
            super("VPN Gate no respondió a tiempo");
        }
    }

    private final File directory;
    private final Opener opener;
    private final Decoder decoder;

    VpnGateFeed(File directory, Opener opener) {
        this(directory, opener, text -> Base64.decode(text, Base64.DEFAULT));
    }

    VpnGateFeed(File directory, Opener opener, Decoder decoder) {
        this.directory = directory;
        this.opener = opener;
        this.decoder = decoder;
    }

    String download(String path) throws IOException {
        return bounded(path, GateProfile.MAX_PROFILE, PROFILE_BUDGET_MS);
    }

    /** Age of the saved list in milliseconds, or Long.MAX_VALUE when there is none. */
    long savedAge() {
        return age(new File(directory, "vpngate.csv"));
    }

    private static long age(File file) {
        if (!file.isFile()) return Long.MAX_VALUE;
        long age = System.currentTimeMillis() - file.lastModified();
        return age < 0 ? Long.MAX_VALUE : age;
    }

    /** Servers from the saved list only: never touches the network, so it is immediate. */
    List<GateServer> savedServers(String country) throws IOException {
        return servers(country, MAX_CACHE_AGE_MS, true);
    }

    /**
     * Servers for a country. A saved list no older than {@code maxAgeMs} is used without touching
     * the network; otherwise it is downloaded, falling back to the saved one if that fails.
     */
    List<GateServer> servers(String country, long maxAgeMs) throws IOException {
        return servers(country, maxAgeMs, false);
    }

    private List<GateServer> servers(String country, long maxAgeMs, boolean savedOnly)
            throws IOException {
        if (!"AUTO".equals(country) && !Core.isCountry(country)) {
            throw new IOException("País inválido");
        }
        final String csv = savedOnly ? saved(new File(directory, "vpngate.csv"), maxAgeMs)
                : cached("vpngate.csv", "/api/iphone/", maxAgeMs, DOWNLOAD_BUDGET_MS);
        if (csv == null) return new ArrayList<>();
        Map<String, String> countries = new LinkedHashMap<>();
        Map<String, GateServer> servers = csvServers(csv, countries, decoder);
        servers.values().removeIf(server -> !matches(country, server.country));
        // The CSV often carries a TCP-only profile for a server. When few UDP profiles remain,
        // add the separate official UDP profiles that servers publish on the web list.
        if (!countries.isEmpty() && servers.size() < 6) {
            try {
                String html = savedOnly ? saved(new File(directory, "vpngate.html"), maxAgeMs)
                        : cached("vpngate.html", "/en/", maxAgeMs,
                                servers.isEmpty() ? DOWNLOAD_BUDGET_MS : EXTRA_BUDGET_MS);
                if (html != null) addUdpDownloads(html, countries, country, servers);
            } catch (IOException e) {
                if (servers.isEmpty()) throw e;
            }
        }
        return new ArrayList<>(servers.values());
    }

    private static boolean matches(String selected, String country) {
        return "AUTO".equals(selected) || selected.equals(country);
    }

    static Map<String, GateServer> csvServers(String csv, Map<String, String> countries,
                                              Decoder decoder) throws IOException {
        Map<String, GateServer> servers = new LinkedHashMap<>();
        try (java.io.BufferedReader reader = new java.io.BufferedReader(new java.io.StringReader(csv))) {
            if (!"*vpn_servers".equals(reader.readLine())) throw new IOException("CSV inválido");
            String header = reader.readLine();
            if (header == null || !header.startsWith("#HostName,IP,")
                    || !header.endsWith(",OpenVPN_ConfigData_Base64")) {
                throw new IOException("Cabecera de VPN Gate inválida");
            }
            String line;
            while ((line = reader.readLine()) != null && !"*".equals(line)) {
                // HostName,IP,Score,Ping,Speed,CountryLong,CountryShort,... The Base64 config
                // is always the final field; operator and message in between may hold commas.
                String[] fields = line.split(",", 8);
                if (fields.length != 8) continue;
                String ip = fields[1];
                String country = fields[6];
                if (!Core.isCountry(country) || !GateProfile.publicAddress(ip)) continue;
                String previous = countries.putIfAbsent(ip, country);
                if (previous != null && !previous.equals(country)) continue;
                String encoded = line.substring(line.lastIndexOf(',') + 1).trim();
                if (encoded.length() > GateProfile.MAX_PROFILE * 2) continue;
                try {
                    String raw = new String(decoder.decode(encoded), StandardCharsets.UTF_8);
                    String config = GateProfile.normalize(raw, ip, 0);
                    GateServer server = new GateServer(country, ip, GateProfile.port(config),
                            number(fields[2]), config, null);
                    servers.putIfAbsent(server.id(), server);
                } catch (IllegalArgumentException | IOException ignored) {
                    // A TCP-only or malformed CSV profile can still have a published UDP download.
                }
            }
            if (line == null) throw new IOException("CSV de VPN Gate incompleto");
        }
        return servers;
    }

    private static long number(String value) {
        try {
            return Long.parseLong(value.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    static void addUdpDownloads(String html, Map<String, String> countries, String selected,
                                Map<String, GateServer> servers) {
        Matcher links = DOWNLOAD_PAGE.matcher(html);
        while (links.find()) {
            Map<String, String> query = new LinkedHashMap<>();
            for (String item : links.group(1).replace("&amp;", "&").split("&")) {
                String[] pair = item.split("=", 2);
                if (pair.length == 2) query.put(pair[0], pair[1]);
            }
            String ip = query.get("ip");
            String country = countries.get(ip);
            String hid = query.getOrDefault("hid", "");
            String sid = query.getOrDefault("sid", "");
            String udp = query.getOrDefault("udp", "");
            if (country == null || !matches(selected, country) || !hid.matches("[0-9]{1,16}")
                    || !sid.matches("[0-9]{1,16}") || !udp.matches("[0-9]{1,5}")) continue;
            int port = Integer.parseInt(udp);
            if (port < 1 || port > 65535) continue;
            String path = "/common/openvpn_download.aspx?/vpngate_" + ip + "_udp_" + port
                    + ".ovpn&hid=" + hid + "&host=" + ip + "&port=" + port + "&sid=" + sid + "&udp=1";
            GateServer server = new GateServer(country, ip, port, 0, null, path);
            servers.putIfAbsent(server.id(), server);
        }
    }

    private String cached(String filename, String path, long maxAgeMs, long budgetMs)
            throws IOException {
        File file = new File(directory, filename);
        String saved = saved(file, maxAgeMs);
        if (saved != null) return saved;
        long asked = System.currentTimeMillis();
        try {
            if (!DOWNLOADING.tryLock(budgetMs, TimeUnit.MILLISECONDS)) {
                saved = saved(file, MAX_CACHE_AGE_MS);
                if (saved != null) return saved;
                throw new SlowDownload();
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Búsqueda cancelada");
        }
        try {
            // Another search may have finished this same download while we waited.
            if (file.isFile() && file.lastModified() >= asked) {
                saved = saved(file, MAX_CACHE_AGE_MS);
                if (saved != null) return saved;
            }
            String data = bounded(path, MAX_LIST, budgetMs);
            if (filename.endsWith(".csv")) csvServers(data, new LinkedHashMap<>(), decoder);
            if (filename.endsWith(".html") && !DOWNLOAD_PAGE.matcher(data).find()) {
                throw new IOException("Lista web de VPN Gate inválida");
            }
            save(file, data);
            return data;
        } catch (IOException error) {
            saved = Thread.currentThread().isInterrupted() ? null : saved(file, MAX_CACHE_AGE_MS);
            if (saved != null) return saved;
            throw error;
        } finally {
            DOWNLOADING.unlock();
        }
    }

    private static String saved(File file, long maxAgeMs) {
        if (age(file) > maxAgeMs) return null;
        try (InputStream in = new FileInputStream(file)) {
            return read(in, MAX_LIST);
        } catch (IOException unreadable) {
            return null;
        }
    }

    private void save(File file, String data) {
        try {
            File temporary = File.createTempFile("vpngate-", ".tmp", directory);
            try {
                try (FileOutputStream out = new FileOutputStream(temporary)) {
                    out.write(data.getBytes(StandardCharsets.UTF_8));
                }
                temporary.renameTo(file);
            } finally {
                temporary.delete();
            }
        } catch (IOException ignored) {
            // A failed cache write does not discard a valid response.
        }
    }

    /**
     * Downloads with a hard time limit. The connection's own timeouts are not enough: they skip
     * DNS and start over with every byte received, so a slow site could hold the search for
     * minutes. Cancelling the session interrupts this wait too.
     */
    private String bounded(String path, int maxBytes, long budgetMs) throws IOException {
        AtomicReference<HttpsURLConnection> open = new AtomicReference<>();
        Future<String> task = IO.submit(() -> getWithRetry(path, maxBytes, open));
        try {
            return task.get(budgetMs, TimeUnit.MILLISECONDS);
        } catch (TimeoutException e) {
            throw new SlowDownload();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Búsqueda cancelada");
        } catch (ExecutionException e) {
            Throwable cause = e.getCause();
            if (cause instanceof IOException) throw (IOException) cause;
            throw new IOException(cause);
        } finally {
            if (!task.isDone()) {
                task.cancel(true);
                HttpsURLConnection connection = open.get();
                // Closing can block as well, so it does not run on the caller's thread.
                if (connection != null) IO.execute(connection::disconnect);
            }
        }
    }

    private String getWithRetry(String path, int maxBytes, AtomicReference<HttpsURLConnection> open)
            throws IOException {
        try {
            return get(path, maxBytes, open);
        } catch (HttpError error) {
            if (error.status < 500) throw error;
        } catch (IOException transientError) {
            // One more try covers a dropped connection or a slow first DNS lookup.
            if (Thread.currentThread().isInterrupted()) throw transientError;
        }
        return get(path, maxBytes, open);
    }

    private String get(String path, int maxBytes, AtomicReference<HttpsURLConnection> open)
            throws IOException {
        HttpsURLConnection connection = (HttpsURLConnection) opener.open(new URL(ORIGIN + path));
        open.set(connection);
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(8000);
        connection.setReadTimeout(12000);
        try {
            int status = connection.getResponseCode();
            if (status != 200) throw new HttpError(status);
            try (InputStream in = connection.getInputStream()) {
                return read(in, maxBytes);
            }
        } finally {
            connection.disconnect();
        }
    }

    private static String read(InputStream in, int maximum) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int count;
        while ((count = in.read(buffer)) != -1) {
            if (Thread.currentThread().isInterrupted() || out.size() + count > maximum) {
                throw new IOException("Lectura de VPN Gate interrumpida o demasiado grande");
            }
            out.write(buffer, 0, count);
        }
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }
}
