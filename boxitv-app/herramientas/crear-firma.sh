#!/usr/bin/env bash
# Crea la firma de Boxi TV (UNA SOLA VEZ) y muestra el texto para el secreto BOXI_KEYSTORE_BASE64.
# Guarda boxi-firma.jks y tus claves en un lugar seguro: si se pierden, las apps instaladas
# no podrán recibir actualizaciones encima.
set -e
read -rp "Clave para la firma (mín. 6 caracteres): " PASS
keytool -genkeypair -v -keystore boxi-firma.jks -alias boxitv -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "$PASS" -keypass "$PASS" -dname "CN=Boxi TV, OU=Smartboxconnect, O=Smartboxconnect, C=CL"
echo
echo "== Copia TODO este texto en el secreto BOXI_KEYSTORE_BASE64 =="
base64 -w0 boxi-firma.jks 2>/dev/null || base64 boxi-firma.jks | tr -d '\n'
echo
echo
echo "BOXI_KEYSTORE_PASSWORD = la clave que escribiste"
echo "BOXI_KEY_ALIAS         = boxitv"
echo "BOXI_KEY_PASSWORD      = la misma clave"
