package cl.smartboxconnect.boxilink;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.SocketTimeoutException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CompletionService;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorCompletionService;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/**
 * Measures which servers actually answer from this device and how fast, then orders the list
 * so the best ones are tried first. VPN Gate lists its servers by a score measured from Japan,
 * which is why picking them in list order almost always ended on a Japanese server.
 */
final class ServerProbe {
    /** Binds a probe socket to a specific network (the real one, outside the VPN). */
    interface SocketBinder {
        void bind(DatagramSocket socket) throws IOException;
    }

    interface Prober {
        /** Round-trip time in milliseconds, or -1 when the server did not answer. */
        long measure(GateServer server, int timeoutMs);
    }

    static final int TIMEOUT_MS = 1600;
    static final int MAX_PROBED = 64;
    private static final int THREADS = MAX_PROBED;
    private static final long BUDGET_MS = 2000;
    /** With this many answers there is enough to choose from: the first to answer are the fastest. */
    private static final int ENOUGH = 6;
    private static final long GRACE_MS = 200;
    /** A server that already connected on this device beats an unproven one this much faster. */
    private static final long LAST_GOOD_BONUS_MS = 150;
    private static final SecureRandom RANDOM = new SecureRandom();

    private ServerProbe() {}

    /**
     * Probes up to {@link #MAX_PROBED} servers in parallel and returns them ordered: servers that
     * answered first (fastest first), then the ones that did not answer, as a last resort.
     */
    static List<GateServer> rank(List<GateServer> servers, String lastGood, Prober prober) {
        return rank(servers, lastGood, Collections.emptySet(), prober);
    }

    /** Same, but servers in {@code failed} go after every other server that answered. */
    static List<GateServer> rank(List<GateServer> servers, String lastGood, Set<String> failed,
                                 Prober prober) {
        List<GateServer> candidates = spread(servers);
        List<GateServer> probed = new ArrayList<>(candidates.subList(0, Math.min(MAX_PROBED, candidates.size())));
        for (GateServer server : servers) server.rtt = -1;
        ExecutorService pool = Executors.newFixedThreadPool(Math.max(1, Math.min(THREADS, probed.size())));
        try {
            CompletionService<Long> results = new ExecutorCompletionService<>(pool);
            Map<Future<Long>, GateServer> tasks = new HashMap<>();
            for (GateServer server : probed) {
                tasks.put(results.submit(() -> prober.measure(server, TIMEOUT_MS)), server);
            }
            long deadline = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(BUDGET_MS);
            int good = 0;
            for (int i = 0; i < tasks.size(); i++) {
                Future<Long> done = results.poll(Math.max(1, deadline - System.nanoTime()),
                        TimeUnit.NANOSECONDS);
                if (done == null) break;
                GateServer server = tasks.get(done);
                try {
                    Long rtt = done.get();
                    server.rtt = rtt == null ? -1 : rtt;
                } catch (ExecutionException failedProbe) {
                    // A failed probe simply counts as no answer.
                }
                if (server.rtt >= 0 && !failed.contains(server.id()) && ++good == ENOUGH) {
                    deadline = Math.min(deadline,
                            System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(GRACE_MS));
                }
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } finally {
            pool.shutdownNow();
        }
        List<GateServer> answered = new ArrayList<>();
        List<GateServer> silent = new ArrayList<>();
        for (GateServer server : candidates) (server.rtt >= 0 ? answered : silent).add(server);
        answered.sort(Comparator.comparing((GateServer server) -> failed.contains(server.id()))
                .thenComparingLong(server -> cost(server, lastGood)));
        answered.addAll(silent);
        return answered;
    }

    static long cost(GateServer server, String lastGood) {
        long cost = server.rtt;
        if (server.id().equals(lastGood)) cost -= LAST_GOOD_BONUS_MS;
        return cost;
    }

    /**
     * Interleaves countries (keeping VPN Gate's order inside each one) so a list dominated by a
     * single country still gets every country probed.
     */
    static List<GateServer> spread(List<GateServer> servers) {
        Map<String, List<GateServer>> byCountry = new LinkedHashMap<>();
        List<GateServer> ordered = new ArrayList<>(servers);
        ordered.sort(Comparator.comparingLong((GateServer server) -> -server.score));
        for (GateServer server : ordered) {
            byCountry.computeIfAbsent(server.country, key -> new ArrayList<>()).add(server);
        }
        List<GateServer> result = new ArrayList<>();
        for (int round = 0; result.size() < ordered.size(); round++) {
            for (List<GateServer> list : byCountry.values()) {
                if (round < list.size()) result.add(list.get(round));
            }
        }
        return result;
    }

    /** OpenVPN P_CONTROL_HARD_RESET_CLIENT_V2 with no tls-auth, as VPN Gate servers expect. */
    static byte[] hardReset() {
        byte[] packet = new byte[14];
        packet[0] = (byte) (7 << 3);
        byte[] session = new byte[8];
        RANDOM.nextBytes(session);
        System.arraycopy(session, 0, packet, 1, 8);
        // packet[9]: no ACKs; packet[10..13]: packet id 0.
        return packet;
    }

    /** True for P_CONTROL_HARD_RESET_SERVER_V2 or an ACK, i.e. a live OpenVPN server. */
    static boolean openVpnReply(byte[] data, int offset, int length) {
        if (length < 9) return false;
        int opcode = (data[offset] & 0xff) >> 3;
        return opcode == 8 || opcode == 5;
    }

    static Prober network(SocketBinder binder) {
        return (server, timeoutMs) -> {
            try {
                return udp(server.ip, server.port, timeoutMs, binder);
            } catch (IOException | RuntimeException e) {
                return -1;
            }
        };
    }

    static long udp(String ip, int port, int timeoutMs) throws IOException {
        return udp(ip, port, timeoutMs, null);
    }

    static long udp(String ip, int port, int timeoutMs, SocketBinder binder) throws IOException {
        try (DatagramSocket socket = new DatagramSocket()) {
            if (binder != null) binder.bind(socket);
            InetAddress address = InetAddress.getByName(ip);
            byte[] probe = hardReset();
            byte[] buffer = new byte[2048];
            // Two sends cover a single lost datagram on a weak Wi-Fi or mobile link.
            int[] waits = {timeoutMs / 2, timeoutMs - timeoutMs / 2};
            for (int wait : waits) {
                long start = System.nanoTime();
                socket.send(new DatagramPacket(probe, probe.length, address, port));
                long until = start + TimeUnit.MILLISECONDS.toNanos(wait);
                while (true) {
                    long left = TimeUnit.NANOSECONDS.toMillis(until - System.nanoTime());
                    if (left <= 0) break;
                    socket.setSoTimeout((int) left);
                    DatagramPacket reply = new DatagramPacket(buffer, buffer.length);
                    try {
                        socket.receive(reply);
                    } catch (SocketTimeoutException timeout) {
                        break;
                    }
                    if (address.equals(reply.getAddress()) && reply.getPort() == port
                            && openVpnReply(reply.getData(), reply.getOffset(), reply.getLength())) {
                        return TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - start);
                    }
                }
            }
            return -1;
        }
    }
}
