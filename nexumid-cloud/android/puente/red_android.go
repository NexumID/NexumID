package puente

import "tailscale.com/net/netmon"

func avisarRed(interfaz, puerta string) {
	netmon.UpdateLastKnownDefaultGateway(puerta)
	netmon.UpdateLastKnownDefaultRouteInterface(interfaz)
}
