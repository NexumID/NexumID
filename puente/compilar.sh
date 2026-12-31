#!/usr/bin/env bash
# Genera app/libs/puente.aar. Requiere Go 1.27 y el NDK de Android.
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PATH:$(go env GOPATH)/bin"
# Versiones fijadas en go.mod y go.sum
go install tool
mkdir -p ../app/libs
# El tamaño de página de 16 KB lo exigen los teléfonos nuevos con Android 15 o superior
gomobile bind -target="${OBJETIVOS:-android/arm64,android/arm,android/amd64}" -androidapi 26 -javapkg cl.nexumid.puente -trimpath \
  -ldflags "-s -w -linkmode=external -extldflags=-Wl,-z,max-page-size=16384" -o ../app/libs/puente.aar .
