#!/usr/bin/env bash
# Compila y firma el APK de ¡De Chiripa!. La llave y su contraseña viven fuera del repo.
# Uso: KEYSTORE=/ruta/llave.keystore KEYSTORE_PASS_FILE=/ruta/clave.txt tools/construir.sh
set -euo pipefail
cd "$(dirname "$0")/.."

: "${JAVA_HOME:?Falta JAVA_HOME (JDK 17)}"
: "${ANDROID_HOME:?Falta ANDROID_HOME (Android SDK con build-tools 36)}"
: "${KEYSTORE:?Falta KEYSTORE: ruta de la llave de firma}"
: "${KEYSTORE_PASS_FILE:?Falta KEYSTORE_PASS_FILE: archivo con la contraseña de la llave}"
BT="$ANDROID_HOME/build-tools/36.0.0"

echo "sdk.dir=$ANDROID_HOME" > local.properties
./gradlew assembleRelease bundleRelease --no-daemon -q

rm -rf dist && mkdir dist
"$BT/zipalign" -f -p 4 app/build/outputs/apk/release/app-release-unsigned.apk dist/alineado.apk
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-key-alias dechiripa --ks-pass "file:$KEYSTORE_PASS_FILE" \
  --out dist/de-chiripa.apk dist/alineado.apk
rm -f dist/alineado.apk dist/*.idsig
cp app/build/outputs/bundle/release/app-release.aab dist/de-chiripa.aab
"$JAVA_HOME/bin/jarsigner" -keystore "$KEYSTORE" -storepass:file "$KEYSTORE_PASS_FILE" dist/de-chiripa.aab dechiripa > /dev/null

"$BT/apksigner" verify --print-certs dist/de-chiripa.apk | grep 'certificate SHA-256'
(cd dist && sha256sum de-chiripa.apk > SHA256SUMS.txt && cat SHA256SUMS.txt)
