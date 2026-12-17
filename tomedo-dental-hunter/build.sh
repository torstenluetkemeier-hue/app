#!/usr/bin/env bash
# Packt das Plugin neu: ./build.sh  ->  dist/tomedo-dental-hunter.plugin
set -euo pipefail
cd "$(dirname "$0")"
if command -v claude >/dev/null; then claude plugin validate . ; fi
mkdir -p dist
rm -f dist/tomedo-dental-hunter.plugin
zip -qr dist/tomedo-dental-hunter.plugin .claude-plugin skills README.md LICENSE -x "*.DS_Store"
cp dist/tomedo-dental-hunter.plugin dist/tomedo-dental-hunter.zip
echo "Fertig: dist/tomedo-dental-hunter.plugin"
# Installationsseite aktualisieren: Plugin-Daten neu einbetten
python3 -c "import base64;open('install-seite/plugin-data.js','w').write('window.PLUGIN_B64=\"%s\";\n'%base64.b64encode(open('dist/tomedo-dental-hunter.zip','rb').read()).decode())"
echo "Installationsseite aktualisiert: install-seite/ (danach in Claude neu veröffentlichen lassen)"
