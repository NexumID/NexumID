package cl.smartboxconnect.boxilink;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.Test;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public class ServerProbeTest {
    private static GateServer server(String country, String ip, long score) {
        return new GateServer(country, ip, 1194, score, "x", null);
    }

    @Test public void fastestAnsweringServerWinsOverJapaneseScore() {
        List<GateServer> list = new ArrayList<>();
        for (int i = 1; i <= 20; i++) list.add(server("JP", "1.0.0." + i, 1_000_000 - i));
        GateServer us = server("US", "2.0.0.1", 10);
        GateServer kr = server("KR", "3.0.0.1", 20);
        list.add(us);
        list.add(kr);
        Map<String, Long> rtt = new HashMap<>();
        for (GateServer s : list) rtt.put(s.ip, s.country.equals("JP") ? 280L : -1L);
        rtt.put(us.ip, 90L);
        rtt.put(kr.ip, 210L);
        List<GateServer> ranked = ServerProbe.rank(list, "", (s, timeout) -> rtt.get(s.ip));
        assertEquals("US", ranked.get(0).country);
        assertEquals("KR", ranked.get(1).country);
        assertEquals(22, ranked.size());
    }

    @Test public void silentServersGoLastButAreKept() {
        GateServer dead = server("JP", "1.0.0.1", 100);
        GateServer alive = server("CA", "2.0.0.1", 1);
        List<GateServer> ranked = ServerProbe.rank(List.of(dead, alive), "",
                (s, timeout) -> s == alive ? 300L : -1L);
        assertEquals(alive, ranked.get(0));
        assertEquals(dead, ranked.get(1));
    }

    @Test public void spreadInterleavesCountriesSoAllGetMeasured() {
        List<GateServer> list = new ArrayList<>();
        for (int i = 1; i <= 100; i++) list.add(server("JP", "1.0." + i / 250 + "." + i % 250, 10_000 - i));
        list.add(server("US", "2.0.0.1", 5));
        list.add(server("TH", "3.0.0.1", 4));
        List<GateServer> spread = ServerProbe.spread(list);
        List<String> firstThree = List.of(spread.get(0).country, spread.get(1).country, spread.get(2).country);
        assertTrue(firstThree.contains("US"));
        assertTrue(firstThree.contains("TH"));
        assertEquals(102, spread.size());
    }

    @Test public void hardResetIsAnOpenVpnClientReset() {
        byte[] packet = ServerProbe.hardReset();
        assertEquals(14, packet.length);
        assertEquals(7, (packet[0] & 0xff) >> 3);
        assertEquals(0, packet[0] & 0x07);
    }

    @Test public void udpProbeMeasuresAFakeOpenVpnServer() throws Exception {
        try (DatagramSocket fake = new DatagramSocket(0, InetAddress.getLoopbackAddress())) {
            Thread responder = new Thread(() -> {
                try {
                    byte[] buffer = new byte[64];
                    DatagramPacket in = new DatagramPacket(buffer, buffer.length);
                    fake.receive(in);
                    byte[] reply = new byte[26];
                    reply[0] = (byte) (8 << 3);
                    fake.send(new DatagramPacket(reply, reply.length, in.getSocketAddress()));
                } catch (Exception ignored) {
                }
            });
            responder.start();
            long rtt = ServerProbe.udp("127.0.0.1", fake.getLocalPort(), 1500);
            assertTrue("rtt=" + rtt, rtt >= 0 && rtt < 1500);
        }
    }

    private static long probeTcp(byte[] answer) throws Exception {
        try (ServerSocket fake = new ServerSocket(0, 5, InetAddress.getLoopbackAddress())) {
            Thread responder = new Thread(() -> {
                try (Socket client = fake.accept()) {
                    byte[] request = new byte[16];
                    new java.io.DataInputStream(client.getInputStream()).readFully(request);
                    // Length prefix 14, then a client hard reset: what SoftEther recognizes.
                    if (request[0] == 0 && request[1] == 14 && request[2] == 0x38) {
                        client.getOutputStream().write(answer);
                    }
                    Thread.sleep(700);
                } catch (Exception ignored) {
                }
            });
            responder.start();
            return ServerProbe.tcp("127.0.0.1", fake.getLocalPort(), 500, null);
        }
    }

    @Test public void tcpProbeNeedsAnOpenVpnAnswerNotJustAnOpenPort() throws Exception {
        byte[] openVpn = new byte[28];
        openVpn[1] = 26;
        openVpn[2] = (byte) (8 << 3);
        assertTrue(probeTcp(openVpn) >= 0);
        assertEquals(-1, probeTcp("HTTP/1.1 400 Bad Request\r\n\r\n".getBytes()));
        assertEquals(-1, probeTcp(new byte[0]));
    }

    @Test public void secondAttemptUsesTheOtherTransport() {
        String tcp = "client\ndev tun\nproto tcp-client\n";
        GateServer u1 = server("JP", "1.0.0.1", 1), u2 = server("JP", "1.0.0.2", 1), u3 = server("JP", "1.0.0.3", 1);
        GateServer t1 = new GateServer("JP", "1.0.0.4", 443, 1, tcp, null);
        Map<GateServer, Long> rtt = Map.of(u1, 100L, u2, 110L, u3, 120L, t1, 280L);
        List<GateServer> ranked = ServerProbe.rank(List.of(u1, u2, u3, t1), "", (s, timeout) -> rtt.get(s));
        assertEquals(List.of(u1, t1, u2, u3), ranked);
    }

    @Test public void udpProbeTimesOutOnSilence() throws Exception {
        try (DatagramSocket silent = new DatagramSocket(0, InetAddress.getLoopbackAddress())) {
            assertEquals(-1, ServerProbe.udp("127.0.0.1", silent.getLocalPort(), 400));
        }
    }
}
