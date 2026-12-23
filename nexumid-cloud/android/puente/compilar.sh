#!/usr/bin/env bash
# Genera app/libs/puente.aar. Requiere Go 1.27 y el NDK de Android.
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PATH:$(go env GOPATH)/bin"
V=$(go list -m -f '{{.Version}}' golang.org/x/mobile)
go install "golang.org/x/mobile/cmd/gomobile@$V" "golang.org/x/mobile/cmd/gobind@$V"
mkdir -p ../app/libs
# El tamaño de página de 16 KB lo exigen los teléfonos nuevos con Android 15 o superior
gomobile bind -target=android/arm64,android/arm,android/amd64 -androidapi 26 -javapkg cl.nexumid.puente -trimpath \
  -ldflags "-s -w -linkmode=external -extldflags=-Wl,-z,max-page-size=16384" -o ../app/libs/puente.aar .
