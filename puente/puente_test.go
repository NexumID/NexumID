package puente

import (
	"bufio"
	"context"
	"encoding/base64"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"
)

func TestProxy(t *testing.T) {
	seguir := make(chan struct{})
	casa := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("Proxy-Authorization") != "" || r.Header.Get("X-Forwarded-For") != "" {
			t.Error("Se filtró una cabecera del proxy")
		}
		switch r.URL.Path {
		case "/chat":
			io.WriteString(w, "uno\n")
			w.(http.Flusher).Flush()
			<-seguir
			io.WriteString(w, "dos\n")
		default:
			b, _ := io.ReadAll(r.Body)
			w.WriteHeader(201)
			io.WriteString(w, r.Method+" "+r.Host+" "+r.URL.RequestURI()+" "+r.Header.Get("Authorization")+" "+string(b))
		}
	}))
	defer casa.Close()
	marcar := func(ctx context.Context, red, d string) (net.Conn, error) {
		if strings.HasPrefix(d, "192.") {
			return nil, io.ErrUnexpectedEOF
		}
		return net.Dial(red, casa.Listener.Addr().String())
	}
	p := httptest.NewServer(proxy(marcar, "k"))
	defer p.Close()
	u, _ := url.Parse(p.URL)
	c := &http.Client{Transport: &http.Transport{Proxy: http.ProxyURL(u)}}
	pide := func(clave, m, dir, cuerpo string) *http.Response {
		r, _ := http.NewRequest(m, dir, strings.NewReader(cuerpo))
		r.Header.Set("Proxy-Authorization", "Bearer "+clave)
		r.Header.Set("Authorization", "token x")
		s, err := c.Do(r)
		if err != nil {
			t.Fatal(err)
		}
		return s
	}
	if s := pide("mala", "GET", "http://100.64.0.1:3000/", ""); s.StatusCode != 407 || s.Header.Get("Proxy-Authenticate") == "" {
		t.Error("clave mala", s.StatusCode)
	}
	for _, x := range [][2]string{{"k", "http://8.8.8.8/"}, {"k", "http://example.com/"}, {"k", "http://127.0.0.1:1/"}} {
		if s := pide(x[0], "GET", x[1], ""); s.StatusCode != 403 {
			t.Error(x, s.StatusCode)
		}
	}
	s := pide("k", "POST", "http://100.64.0.1:3000/api/a%2Fb?q=1", "hola")
	b, _ := io.ReadAll(s.Body)
	if s.StatusCode != 201 || string(b) != "POST 100.64.0.1:3000 /api/a%2Fb?q=1 token x hola" {
		t.Error(s.StatusCode, string(b))
	}
	if s := pide("k", "GET", "http://192.168.1.6:3000/", ""); s.StatusCode != 502 || s.Header.Get("X-Puente") == "" {
		t.Error("No avisó que no llegó")
	}
	// Como el WebView: usuario y clave, y CONNECT para los WebSocket
	basica := "Proxy-Authorization: Basic " + base64.StdEncoding.EncodeToString([]byte("boxihub:k")) + "\r\n"
	for _, x := range [][3]string{{"100.64.0.1:2283", basica, "200"}, {"100.64.0.1:2283", "", "407"}, {"example.com:443", basica, "403"}, {"192.168.1.6:2283", basica, "502"}} {
		n, err := net.Dial("tcp", p.Listener.Addr().String())
		if err != nil {
			t.Fatal(err)
		}
		io.WriteString(n, "CONNECT "+x[0]+" HTTP/1.1\r\nHost: "+x[0]+"\r\n"+x[1]+"\r\n")
		b := bufio.NewReader(n)
		s, err := http.ReadResponse(b, &http.Request{Method: "CONNECT"})
		if err != nil || s.Status[:3] != x[2] {
			t.Error(x, s, err)
		} else if x[2] == "200" {
			io.WriteString(n, "GET /hola HTTP/1.1\r\nHost: casa\r\n\r\n")
			if s, err := http.ReadResponse(b, nil); err != nil || s.StatusCode != 201 {
				t.Error("túnel", s, err)
			}
		}
		n.Close()
	}
	l := bufio.NewReader(pide("k", "GET", "http://nube:8090/chat", "").Body)
	if x, _ := l.ReadString('\n'); x != "uno\n" { // llega antes de que termine la respuesta
		t.Error(x)
	}
	if Activas() != 1 {
		t.Error("Activas", Activas())
	}
	close(seguir)
	if x, _ := l.ReadString('\n'); x != "dos\n" {
		t.Error(x)
	}
}
