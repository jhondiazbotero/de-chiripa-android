# ¡De Chiripa! para Android

App de Android de [¡De Chiripa!](https://github.com/jhondiazbotero/de-chiripa): ruleta, dados de 2 a 100 caras, moneda, números al azar, barajar y echar suertes.

**Descargar el APK:** [de-chiripa.apk](https://github.com/jhondiazbotero/de-chiripa-android/releases/latest/download/de-chiripa.apk)

## Cómo instalarla

1. Abre el enlace de descarga desde el celular.
2. Cuando termine, toca el archivo `de-chiripa.apk`.
3. Si Android lo pide, permite instalar apps de este origen. El permiso es solo para el navegador o la app de archivos con la que lo abriste.
4. Toca «Instalar».

La app pide Android 7 o más reciente. Para abrir la app a pantalla completa, el celular necesita Chrome o un navegador compatible.

## Qué es

Es una Trusted Web Activity: la app abre la página publicada en `jhondiazbotero.github.io/de-chiripa/` a pantalla completa, sin barra de dirección. Por eso:

- Los cambios de la página llegan a la app sin publicar otro APK.
- Después de abrirla una vez, funciona sin internet, porque la página guarda sus archivos.
- Pesa poco más de 1 MB.

Android confirma que la app y la página son del mismo dueño con el archivo [`assetlinks.json`](https://jhondiazbotero.github.io/.well-known/assetlinks.json) del sitio. La huella SHA-256 de la llave de firma es:

```
EE:68:CD:2D:AC:13:59:65:D4:10:3C:BF:8E:12:09:96:B5:A4:A2:28:F1:3F:A9:2B:C6:B0:53:6F:49:A4:CB:9A
```

Para comprobar un APK descargado, compara su SHA-256 con `SHA256SUMS.txt` de la versión.

## Cómo compilarla

Necesitas Node 18 o más reciente, JDK 17 y el Android SDK con `platforms;android-36` y `build-tools;36.0.0`.

```bash
cd tools && npm install && cd ..
node tools/generar.js        # rehace el proyecto desde el manifiesto publicado
KEYSTORE=/ruta/llave.keystore KEYSTORE_PASS_FILE=/ruta/clave.txt tools/construir.sh
```

El APK firmado queda en `dist/de-chiripa.apk` y el paquete para Play Store en `dist/de-chiripa.aab`. La llave de firma no está en el repositorio. Sin ella no se pueden publicar actualizaciones de esta misma app.

Para una versión nueva, sube `APP_VERSION` y `APP_VERSION_CODE` al correr `generar.js`.

## Licencia

MIT. El proyecto Android lo genera [Bubblewrap](https://github.com/GoogleChromeLabs/bubblewrap), con licencia Apache 2.0.
