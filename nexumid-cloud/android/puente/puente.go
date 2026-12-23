// Package puente conecta NexumID Cloud a la red privada del usuario con tsnet,
// la biblioteca de código abierto de Tailscale (licencia BSD de 3 cláusulas).
//
// Funciona dentro del proceso de la app: no usa la VPN de Android. La app abre
// conexiones a un puerto local, protegido con una clave aleatoria, y el puente
// las lleva cifradas hasta el servidor de casa.
package puente

import (
	"bufio"
	"context"
	"crypto/rand"
	"crypto/subtle"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"net"
	"net/netip"
	"os"
	"path/filepath"
	"runtime/debug"
	"strings"
	"sync"
	"time"

	"tailscale.com/envknob"
	"tailscale.com/ipn"
	"tailscale.com/net/netmon"
	"tailscale.com/tsnet"
)

// Telefono es lo que el puente necesita de Android.
type Telefono interface {
	// Interfaces de red en JSON: Android no deja que Go las consulte.
	Interfaces() (string, error)
	// Leer y Guardar usan almacenamiento cifrado con Android Keystore.
	Leer(clave string) (string, error)
	Guardar(clave, valor string) error
}

var (
	mu       sync.Mutex
	telefono Telefono
	carpeta  string
	nombre   string
	control  string

	servidor *tsnet.Server
	escucha  net.Listener
	secreto  string
	fallo    string
)

// Preparar se llama una vez al abrir la app. controlPropio va vacío salvo en pruebas.
func Preparar(t Telefono, dir, nombreEquipo, controlPropio string) {
	mu.Lock()
	defer mu.Unlock()
	telefono, carpeta, nombre, control = t, dir, nombreEquipo, controlPropio
	// Android no define estas carpetas y la biblioteca las necesita
	for k, v := range map[string]string{"HOME": dir, "XDG_CACHE_HOME": filepath.Join(dir, "cache"), "XDG_CONFIG_HOME": filepath.Join(dir, "config"), "TS_LOGS_DIR": dir} {
		os.Setenv(k, v)
	}
	// No envía registros de uso a Tailscale
	envknob.SetNoLogsNoSupport()
	netmon.RegisterInterfaceGetter(interfaces)
}

// Iniciar enciende la conexión. Si ya está encendida no hace nada.
func Iniciar() (err error) {
	mu.Lock()
	defer mu.Unlock()
	// Una falla interna no debe cerrar la app
	defer func() {
		if p := recover(); p != nil {
			log.Printf("puente: %v\n%s", p, debug.Stack())
			fallo = fmt.Sprint(p)
			err = errors.New(fallo)
		}
	}()
	if servidor != nil {
		return nil
	}
	if telefono == nil {
		return errors.New("puente sin preparar")
	}
	fallo = ""
	s := &tsnet.Server{
		Dir:        carpeta,
		Hostname:   nombre,
		Store:      boveda{telefono},
		ControlURL: control,
		Logf:       func(string, ...any) {},
		UserLogf:   func(string, ...any) {},
	}
	if control != "" { // solo en la prueba automática
		s.Logf, s.UserLogf = log.Printf, log.Printf
	}
	if err := s.Start(); err != nil {
		s.Close()
		fallo = err.Error()
		return err
	}
	lc, err := s.LocalClient()
	if err == nil {
		ctx, fin := context.WithTimeout(context.Background(), 10*time.Second)
		defer fin()
		// Acepta la ruta hacia el servidor de casa que se aprobó en la consola
		_, err = lc.EditPrefs(ctx, &ipn.MaskedPrefs{Prefs: ipn.Prefs{RouteAll: true}, RouteAllSet: true})
	}
	var l net.Listener
	if err == nil {
		l, err = net.Listen("tcp4", "127.0.0.1:0")
	}
	if err != nil {
		s.Close()
		fallo = err.Error()
		return err
	}
	b := make([]byte, 24)
	rand.Read(b)
	servidor, escucha, secreto = s, l, hex.EncodeToString(b)
	go atender(l, s, secreto)
	return nil
}

// Detener apaga la conexión y conserva la autorización.
func Detener() {
	mu.Lock()
	s, l := servidor, escucha
	servidor, escucha, secreto = nil, nil, ""
	mu.Unlock()
	if l != nil {
		l.Close()
	}
	if s != nil {
		s.Close()
	}
}

// Olvidar cierra la sesión de este teléfono en la red privada.
func Olvidar() error {
	mu.Lock()
	s := servidor
	mu.Unlock()
	if s == nil {
		return nil
	}
	lc, err := s.LocalClient()
	if err == nil {
		ctx, fin := context.WithTimeout(context.Background(), 10*time.Second)
		defer fin()
		err = lc.Logout(ctx)
	}
	return err
}

// Puerto local del puente, o 0 si está apagado.
func Puerto() int {
	mu.Lock()
	defer mu.Unlock()
	if escucha == nil {
		return 0
	}
	return escucha.Addr().(*net.TCPAddr).Port
}

// Clave que debe presentar cada conexión local.
func Clave() string {
	mu.Lock()
	defer mu.Unlock()
	return secreto
}

// Estado devuelve JSON: {"estado":"Running","url":"","error":""}
func Estado() string {
	mu.Lock()
	s, f := servidor, fallo
	mu.Unlock()
	r := map[string]string{"estado": "Apagado", "url": "", "error": f}
	if s != nil {
		if lc, err := s.LocalClient(); err != nil {
			r["error"] = err.Error()
		} else {
			ctx, fin := context.WithTimeout(context.Background(), 5*time.Second)
			defer fin()
			if st, err := lc.StatusWithoutPeers(ctx); err != nil {
				r["error"] = err.Error()
			} else {
				r["estado"], r["url"] = st.BackendState, st.AuthURL
			}
		}
	}
	b, _ := json.Marshal(r)
	return string(b)
}

// CambioRed avisa que el teléfono pasó, por ejemplo, de Wi-Fi a datos móviles.
func CambioRed(interfaz, puerta string) {
	avisarRed(interfaz, puerta)
	mu.Lock()
	s := servidor
	mu.Unlock()
	if s != nil {
		if m, ok := s.Sys().NetMon.GetOK(); ok {
			m.InjectEvent()
		}
	}
}

func atender(l net.Listener, s *tsnet.Server, clave string) {
	for {
		c, err := l.Accept()
		if err != nil {
			return
		}
		go pasar(c, s, clave)
	}
}

// pasar atiende una conexión: "clave\nip:puerto\n", responde un byte (0 = lista).
func pasar(c net.Conn, s *tsnet.Server, clave string) {
	defer c.Close()
	c.SetDeadline(time.Now().Add(30 * time.Second))
	r := bufio.NewReaderSize(c, 4096)
	k, err := linea(r)
	if err != nil || subtle.ConstantTimeCompare([]byte(k), []byte(clave)) != 1 {
		return
	}
	d, err := linea(r)
	if err != nil {
		return
	}
	destino, err := netip.ParseAddrPort(d)
	if err != nil || !destino.Addr().IsPrivate() {
		c.Write([]byte{2})
		return
	}
	ctx, fin := context.WithTimeout(context.Background(), 25*time.Second)
	defer fin()
	remoto, err := s.Dial(ctx, "tcp", destino.String())
	if err != nil {
		c.Write([]byte{1})
		return
	}
	defer remoto.Close()
	if _, err := c.Write([]byte{0}); err != nil {
		return
	}
	c.SetDeadline(time.Time{})
	listo := make(chan struct{}, 2)
	copiar := func(a net.Conn, de io.Reader) {
		io.Copy(a, de)
		if w, ok := a.(interface{ CloseWrite() error }); ok {
			w.CloseWrite()
		}
		listo <- struct{}{}
	}
	go copiar(remoto, r)
	go copiar(c, remoto)
	<-listo
	// Al terminar un sentido, el otro tiene un margen para vaciarse
	select {
	case <-listo:
	case <-time.After(60 * time.Second):
	}
}

func linea(r *bufio.Reader) (string, error) {
	b, err := r.ReadSlice('\n')
	if err != nil {
		return "", err
	}
	return strings.TrimSuffix(string(b), "\n"), nil
}

// boveda guarda las llaves de la red privada en el almacén cifrado del teléfono.
type boveda struct{ t Telefono }

func (b boveda) ReadState(id ipn.StateKey) ([]byte, error) {
	v, err := b.t.Leer(string(id))
	if err != nil {
		return nil, err
	}
	if v == "" {
		return nil, ipn.ErrStateNotExist
	}
	return base64.StdEncoding.DecodeString(v)
}

func (b boveda) WriteState(id ipn.StateKey, bs []byte) error {
	if bs == nil {
		return b.t.Guardar(string(id), "")
	}
	return b.t.Guardar(string(id), base64.StdEncoding.EncodeToString(bs))
}

type interfaz struct {
	Nombre    string   `json:"nombre"`
	Indice    int      `json:"indice"`
	MTU       int      `json:"mtu"`
	Activa    bool     `json:"activa"`
	Difusion  bool     `json:"difusion"`
	Local     bool     `json:"local"`
	Punto     bool     `json:"punto"`
	Multicast bool     `json:"multicast"`
	IPs       []string `json:"ips"`
}

func interfaces() ([]netmon.Interface, error) {
	j, err := telefono.Interfaces()
	if err != nil {
		return nil, err
	}
	var l []interfaz
	if err := json.Unmarshal([]byte(j), &l); err != nil {
		return nil, fmt.Errorf("interfaces: %w", err)
	}
	r := make([]netmon.Interface, 0, len(l))
	for _, i := range l {
		n := &net.Interface{Index: i.Indice, MTU: i.MTU, Name: i.Nombre}
		for _, x := range []struct {
			si bool
			f  net.Flags
		}{{i.Activa, net.FlagUp | net.FlagRunning}, {i.Difusion, net.FlagBroadcast}, {i.Local, net.FlagLoopback}, {i.Punto, net.FlagPointToPoint}, {i.Multicast, net.FlagMulticast}} {
			if x.si {
				n.Flags |= x.f
			}
		}
		dirs := []net.Addr{}
		for _, ip := range i.IPs {
			if p, err := netip.ParsePrefix(ip); err == nil {
				dirs = append(dirs, &net.IPNet{IP: p.Addr().AsSlice(), Mask: net.CIDRMask(p.Bits(), p.Addr().BitLen())})
			}
		}
		r = append(r, netmon.Interface{Interface: n, AltAddrs: dirs})
	}
	return r, nil
}
