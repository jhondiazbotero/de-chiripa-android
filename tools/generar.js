// Genera el proyecto Android (TWA) de ¡De Chiripa! a partir del manifiesto publicado.
// Uso: node tools/generar.js  (desde la raíz del repo). Vuelve a crear los archivos del proyecto.
const path = require('path');
const { TwaManifest, TwaGenerator, ConsoleLog } = require('@bubblewrap/core');

const ROOT = path.resolve(__dirname, '..');
const MANIFEST_URL = 'https://jhondiazbotero.github.io/de-chiripa/manifest.webmanifest';
const VERSION = { name: process.env.APP_VERSION || '1.0.0', code: Number(process.env.APP_VERSION_CODE || 1) };

(async () => {
  const log = new ConsoleLog('generar');
  const twa = await TwaManifest.fromWebManifest(MANIFEST_URL);
  twa.packageId = 'io.github.jhondiazbotero.dechiripa';
  twa.name = '¡De Chiripa!';
  twa.launcherName = 'De Chiripa';
  twa.appVersionName = VERSION.name;
  twa.appVersionCode = VERSION.code;
  twa.signingKey = { path: process.env.KEYSTORE_PATH || './android.keystore', alias: 'dechiripa' };
  twa.enableNotifications = false;
  twa.fallbackType = 'customtabs';
  twa.orientation = 'default';
  twa.generatorApp = 'bubblewrap-core';
  const problems = twa.validate();
  if (problems) throw new Error(problems);
  await twa.saveToFile(path.join(ROOT, 'twa-manifest.json'));
  await new TwaGenerator().createTwaProject(ROOT, twa, log);
  console.log(`Proyecto listo: ${twa.packageId} ${twa.appVersionName} (${twa.appVersionCode})`);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
