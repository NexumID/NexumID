package puente

import (
	"context"
	"crypto/subtle"
	"io"
	"log"
	"net"
	"net/http"
	"net/http/httputil"
	"net/netip"
	"strings"
	"sync/atomic"
	"time"
)

var activas atomic.Int64

// Activas dice cuántas peticiones están en curso.
func Activas() int { return int(activas.Load()) }

// permitido limita el proxy a la red privada: nunca sale a internet.
func permitido(host string) bool {
	if ip, err := netip.ParseAddr(host); err == nil {
		return ip.IsPrivate() || netip.MustParsePrefix("100.64.0.0/10").Contains(ip)
	}
	return !strings.Contains(host, ".") || strings.HasSuffix(host, ".ts.net") || strings.HasSuffix(host, ".local") || strings.HasSuffix(host, ".lan")
}

// proxy atiende peticiones "GET http://equipo:puerto/ruta". Cuando no llega al equipo
// responde con la cabecera X-Puente, para distinguirlo de un error del servidor.
func proxy(marcar func(context.Context, string, string) (net.Conn, error), clave string) http.Handler {
	rp := &httputil.ReverseProxy{
		Rewrite:       func(*httputil.ProxyRequest) {},
		FlushInterval: -1, // Boxi responde de a trozos
		ErrorLog:      log.New(io.Discard, "", 0),
		Transport: &http.Transport{
			DialContext: func(ctx context.Context, red, destino string) (net.Conn, error) {
				ctx, fin := context.WithTimeout(ctx, 25*time.Second)
				defer fin()
				return marcar(ctx, red, destino)
			},
			DisableCompression:  true,
			MaxIdleConnsPerHost: 6,
			IdleConnTimeout:     45 * time.Second,
		},
		ErrorHandler: func(w http.ResponseWriter, _ *http.Request, _ error) {
			w.Header().Set("X-Puente", "sin-llegar")
			w.WriteHeader(http.StatusBadGateway)
		},
	}
	esperada := []byte("Bearer " + clave)
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if subtle.ConstantTimeCompare([]byte(r.Header.Get("Proxy-Authorization")), esperada) != 1 ||
			r.URL.Scheme != "http" || !permitido(r.URL.Hostname()) {
			w.WriteHeader(http.StatusForbidden)
			return
		}
		activas.Add(1)
		defer activas.Add(-1)
		rp.ServeHTTP(w, r)
	})
}
