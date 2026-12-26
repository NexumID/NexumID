package cl.smartboxconnect.boxilink;

import android.content.Context;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;

/**
 * VPN Gate's long-running servers in Japan. A few of them travel inside the app, in the same
 * format VPN Gate publishes, so a new installation can connect while the site is down. The
 * client key in them is the public one VPN Gate gives to everybody: it is not a secret.
 */
final class StableServers {
    private static final String NETWORK = "219.100.37.";

    private StableServers() {}

    static boolean isStable(String ip) {
        return ip.startsWith(NETWORK);
    }

    /** Built-in servers for a country; empty when there are none or they cannot be read. */
    static List<GateServer> builtIn(Context context, String country) {
        try (InputStream in = context.getResources().openRawResource(R.raw.boxilink_estables)) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            int count;
            while ((count = in.read(buffer)) != -1) out.write(buffer, 0, count);
            return parse(new String(out.toByteArray(), StandardCharsets.UTF_8), country,
                    text -> Base64.decode(text, Base64.DEFAULT));
        } catch (IOException | RuntimeException e) {
            return new ArrayList<>();
        }
    }

    static List<GateServer> parse(String csv, String country, VpnGateFeed.Decoder decoder)
            throws IOException {
        List<GateServer> servers =
                new ArrayList<>(VpnGateFeed.csvServers(csv, new LinkedHashMap<>(), decoder).values());
        servers.removeIf(server -> !"AUTO".equals(country) && !country.equals(server.country));
        return servers;
    }

    /** The published list plus the built-in servers it does not mention. */
    static List<GateServer> merge(List<GateServer> published, List<GateServer> builtIn) {
        Set<String> known = new HashSet<>();
        for (GateServer server : published) known.add(server.id());
        List<GateServer> all = new ArrayList<>(published);
        for (GateServer server : builtIn) if (known.add(server.id())) all.add(server);
        return all;
    }
}
