package cl.smartboxconnect.boxilink;

import java.io.IOException;

/** One OpenVPN endpoint (UDP or TCP) published by VPN Gate. */
final class GateServer {
    interface Downloader {
        String get(String path) throws IOException;
    }

    final String country, ip, config, download;
    final int port;
    final boolean tcp;
    final long score;
    /** Round-trip time measured from this device, or -1 when the server did not answer. */
    volatile long rtt = -1;

    GateServer(String country, String ip, int port, long score, String config,
               String download) {
        this.country = country;
        this.ip = ip;
        this.port = port;
        this.score = score;
        this.config = config;
        this.tcp = config != null && GateProfile.tcp(config);
        this.download = download;
    }

    String id() {
        return country + "/" + ip + ":" + port + (tcp ? "/tcp" : "");
    }

    /** One of VPN Gate's own long-running servers. */
    boolean stable() {
        return StableServers.isStable(ip);
    }

    String transport() {
        return tcp ? "TCP" : "UDP";
    }

    String configuration(Downloader downloader) throws IOException {
        if (config != null) return config;
        return GateProfile.normalize(downloader.get(download), ip, port);
    }
}
