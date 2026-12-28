package puente

import (
	"context"
	"crypto/subtle"
	"encoding/base64"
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
	bearer := []byte("Bearer " + clave)
	basica := []byte("Basic " + base64.StdEncoding.EncodeToString([]byte("boxihub:"+clave))) // así la manda el WebView
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		k := []byte(r.Header.Get("Proxy-Authorization"))
		if subtle.ConstantTimeCompare(k, bearer)|subtle.ConstantTimeCompare(k, basica) != 1 {
			w.Header().Set("Proxy-Authenticate", `Basic realm="BoxiHub"`)
			w.WriteHeader(http.StatusProxyAuthRequired)
			return
		}
		if r.Method == http.MethodConnect {
			tunel(w, r, marcar)
			return
		}
		if r.URL.Scheme != "http" || !permitido(r.URL.Hostname()) {
			w.WriteHeader(http.StatusForbidden)
			return
		}
		activas.Add(1)
		defer activas.Add(-1)
		rp.ServeHTTP(w, r)
	})
}

// tunel atiende CONNECT: el WebView lo usa para los avisos en vivo (WebSocket) de Fotos.
// No cuenta como actividad, porque queda abierto mientras se vea la página.
func tunel(w http.ResponseWriter, r *http.Request, marcar func(context.Context, string, string) (net.Conn, error)) {
	host, _, err := net.SplitHostPort(r.Host)
	h, ok := w.(http.Hijacker)
	if err != nil || !ok || !permitido(host) {
		w.WriteHeader(http.StatusForbidden)
		return
	}
	ctx, fin := context.WithTimeout(r.Context(), 25*time.Second)
	casa, err := marcar(ctx, "tcp", r.Host)
	fin()
	if err != nil {
		w.Header().Set("X-Puente", "sin-llegar")
		w.WriteHeader(http.StatusBadGateway)
		return
	}
	defer casa.Close()
	app, b, err := h.Hijack()
	if err != nil {
		return
	}
	defer app.Close()
	if _, err := io.WriteString(app, "HTTP/1.1 200 OK\r\n\r\n"); err != nil {
		return
	}
	listo := make(chan struct{}, 2)
	go func() { io.Copy(casa, b); listo <- struct{}{} }()
	go func() { io.Copy(app, casa); listo <- struct{}{} }()
	<-listo
}
