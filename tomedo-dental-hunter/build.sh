#!/usr/bin/env bash
# Packt das Plugin neu: ./build.sh  ->  dist/tomedo-dental-hunter.plugin und .zip
# Das Paket enthält bewusst nur plugin.json, Icon und skills/ (kein marketplace.json, kein HTML).
set -euo pipefail
cd "$(dirname "$0")"
if command -v claude >/dev/null; then claude plugin validate . ; fi
mkdir -p dist
rm -f dist/tomedo-dental-hunter.plugin dist/tomedo-dental-hunter.zip
zip -qrX dist/tomedo-dental-hunter.plugin .claude-plugin/plugin.json .claude-plugin/icon.png skills -x "*.DS_Store"
cp dist/tomedo-dental-hunter.plugin dist/tomedo-dental-hunter.zip
python3 -c "import base64;open('install-seite/plugin-data.js','w').write('window.PLUGIN_B64=\"%s\";\n'%base64.b64encode(open('dist/tomedo-dental-hunter.zip','rb').read()).decode())"
echo "Fertig: dist/ und install-seite/plugin-data.js aktualisiert"
