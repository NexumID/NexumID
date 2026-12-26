package cl.smartboxconnect.boxilink;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.cert.Certificate;
import java.util.Base64;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import javax.net.ssl.HttpsURLConnection;
import org.junit.Before;
import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

/** The search must not wait for a slow VPN Gate site when there is a usable saved list. */
public class SavedListTest {
    @Rule public final TemporaryFolder folder = new TemporaryFolder();
    private final AtomicInteger requests = new AtomicInteger();
    private File csv;

    @Before public void setUp() {
        csv = new File(folder.getRoot(), "vpngate.csv");
    }

    private static String list(String... ips) {
        StringBuilder text = new StringBuilder("*vpn_servers\n#HostName,IP,Score,Ping,Speed,CountryLong,"
                + "CountryShort,NumVpnSessions,Uptime,TotalUsers,TotalTraffic,LogType,Operator,Message,"
                + "OpenVPN_ConfigData_Base64\n");
        for (String ip : ips) {
            String profile = "dev tun\nproto udp\nremote " + ip + " 1194\ncipher AES-128-CBC\nauth SHA1\n"
                    + "<ca>\nYQ==\n</ca>\n<cert>\nYg==\n</cert>\n<key>\nYw==\n</key>\n";
            text.append("h,").append(ip).append(",9,20,1,Japan,JP,5,1,1,1,2weeks,Op,Msg,")
                    .append(Base64.getEncoder().encodeToString(profile.getBytes(StandardCharsets.UTF_8)))
                    .append('\n');
        }
        return text.append("*\n").toString();
    }

    private void save(String text, long ageMs) throws IOException {
        Files.write(csv.toPath(), text.getBytes(StandardCharsets.UTF_8));
        assertTrue(csv.setLastModified(System.currentTimeMillis() - ageMs));
    }

    /** A null body never finishes: it sends one byte now and then, like a very slow site. */
    private VpnGateFeed feed(String body) {
        return new VpnGateFeed(folder.getRoot(), url -> {
            requests.incrementAndGet();
            return new Site(url, body);
        }, text -> Base64.getMimeDecoder().decode(text));
    }

    @Test public void savedListNeverTouchesTheNetwork() throws Exception {
        save(list("1.2.3.4", "1.2.3.5"), 3 * 60 * 60_000L);
        List<GateServer> servers = feed(null).savedServers("AUTO");
        assertEquals(2, servers.size());
        assertEquals(0, requests.get());
    }

    @Test(timeout = 60_000) public void aDrippingDownloadIsCutAndFallsBackToTheSavedList() throws Exception {
        save(list("1.2.3.4"), 3 * 60 * 60_000L);
        long start = System.nanoTime();
        List<GateServer> servers = feed(null).servers("AUTO", 0);
        long seconds = (System.nanoTime() - start) / 1_000_000_000L;
        assertEquals(1, servers.size());
        assertTrue("took " + seconds + " s", seconds <= 36);
    }

    @Test(timeout = 60_000) public void aDrippingDownloadWithoutSavedListFailsWithItsReason() throws Exception {
        try {
            feed(null).servers("AUTO", 0);
            fail("expected a time limit");
        } catch (VpnGateFeed.SlowDownload expected) {
            // The session can now say why instead of searching forever.
        }
    }

    @Test(timeout = 10_000) public void cancellingReleasesTheSearchAtOnce() throws Exception {
        Thread search = new Thread(() -> {
            try {
                feed(null).servers("AUTO", 0);
            } catch (IOException ignored) {
            }
        });
        search.start();
        Thread.sleep(300);
        search.interrupt();
        search.join(2_000);
        assertTrue(!search.isAlive());
        assertEquals(1, feed(list("1.2.3.4")).servers("AUTO", 0).size());
    }

    private VpnGateFeed feed(String https, String http) {
        return new VpnGateFeed(folder.getRoot(), url -> {
            requests.incrementAndGet();
            return new Site(url, "https".equals(url.getProtocol()) ? https : http);
        }, text -> Base64.getMimeDecoder().decode(text));
    }

    @Test(timeout = 20_000) public void httpHelpsWhenHttpsIsStuck() throws Exception {
        long start = System.nanoTime();
        VpnGateFeed feed = feed(null, list("1.2.3.4", "1.2.3.5"));
        assertEquals(2, feed.servers("AUTO", 0).size());
        assertTrue(feed.viaHttp);
        assertTrue((System.nanoTime() - start) / 1_000_000_000L < 20);
    }

    @Test public void httpIsNotUsedWhileHttpsWorks() throws Exception {
        String many = list("1.2.3.1", "1.2.3.2", "1.2.3.3", "1.2.3.4", "1.2.3.5", "1.2.3.6");
        VpnGateFeed feed = feed(many, list("9.9.9.9"));
        assertEquals(6, feed.servers("AUTO", 0).size());
        assertTrue(!feed.viaHttp);
        assertEquals(1, requests.get());
    }

    @Test(timeout = 20_000) public void aWifiLoginPageIsNotTakenAsAList() throws Exception {
        String portal = "<html>Inicia sesión en el Wi-Fi</html>";
        try {
            feed(portal, portal).servers("AUTO", 0);
            fail("expected an invalid list");
        } catch (IOException expected) {
            assertTrue(!csv.exists());
        }
    }

    @Test public void measuringStopsOnceThereAreEnoughFastServers() {
        List<GateServer> servers = new java.util.ArrayList<>();
        for (int i = 1; i <= 40; i++) servers.add(new GateServer("JP", "1.0.0." + i, 1194, 1, "x", null));
        long start = System.nanoTime();
        List<GateServer> ranked = ServerProbe.rank(servers, "", (server, timeout) -> {
            int n = Integer.parseInt(server.ip.substring(6));
            try {
                Thread.sleep(n <= 14 ? 50 : timeout);
            } catch (InterruptedException e) {
                return -1;
            }
            return n <= 14 ? 50 + n : -1;
        });
        assertEquals("1.0.0.1", ranked.get(0).ip);
        assertEquals(40, ranked.size());
        assertTrue((System.nanoTime() - start) / 1_000_000L < 1_500);
    }

    @Test public void aGoodDownloadReplacesTheSavedList() throws Exception {
        save(list("1.2.3.4"), 60 * 60_000L);
        assertEquals(3, feed(list("1.2.3.4", "1.2.3.5", "1.2.3.6")).servers("AUTO", 0).size());
        assertEquals(3, feed(null).savedServers("AUTO").size());
    }

    @Test public void serversThatFailedGoAfterTheOthersThatAnswered() {
        GateServer fast = new GateServer("JP", "1.0.0.1", 1194, 1, "x", null);
        GateServer slow = new GateServer("JP", "1.0.0.2", 1194, 1, "x", null);
        GateServer silent = new GateServer("JP", "1.0.0.3", 1194, 1, "x", null);
        List<GateServer> ranked = ServerProbe.rank(List.of(fast, slow, silent), "", Set.of(fast.id()),
                (server, timeout) -> server == fast ? 50L : server == slow ? 300L : -1L);
        assertEquals(List.of(slow, fast, silent), ranked);
    }

    private static final class Site extends HttpsURLConnection {
        private final String body;

        Site(URL url, String body) {
            super(url);
            this.body = body;
        }

        @Override public int getResponseCode() {
            return 200;
        }

        @Override public InputStream getInputStream() {
            if (body != null) return new ByteArrayInputStream(body.getBytes(StandardCharsets.UTF_8));
            return new InputStream() {
                @Override public int read() throws IOException {
                    try {
                        Thread.sleep(200);
                    } catch (InterruptedException e) {
                        throw new IOException(e);
                    }
                    return ' ';
                }

                @Override public int read(byte[] buffer, int offset, int length) throws IOException {
                    buffer[offset] = (byte) read();
                    return 1;
                }
            };
        }

        @Override public String getCipherSuite() { return ""; }
        @Override public Certificate[] getLocalCertificates() { return null; }
        @Override public Certificate[] getServerCertificates() { return null; }
        @Override public void disconnect() {}
        @Override public boolean usingProxy() { return false; }
        @Override public void connect() {}
    }
}
