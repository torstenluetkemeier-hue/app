# Installation – tomedo-dental-hunter

Diese Anleitung ist für die Vertriebsleitung (einmalig verteilen) und für alle Hunter (installieren und loslegen).

---

## 1. Voraussetzungen (einmal prüfen)

1. **Claude-Konto der zollsoft-Organisation**, also ein Team- oder Enterprise-Konto.
2. **Websuche ist an.** In Claude: Einstellungen → Funktionen → „Websuche“. Ohne Websuche kann das Plugin keine Praxen recherchieren.
3. **Artifacts-Connector ist verbunden**, damit Claude den Stand im Dashboard lesen und schreiben kann. In Claude: Einstellungen → Connectors. In der Regel ist er bei zollsoft schon aktiv.
4. **Zugriff auf das Dashboard.** Die Vertriebsleitung teilt das Dashboard mit jedem Hunter, und zwar mit mindestens dem Recht **„Contributor“** (siehe Abschnitt 4). Mit reinem Leserecht kann man keinen Status speichern.

---

## 2. Installation für Hunter

> **Am einfachsten:** Die Installationsseite öffnen und den 4 Schritten folgen. Dort gibt es einen Download-Knopf, einen Testsatz zum Kopieren und eine Hilfe.
> https://claude.ai/artifact/XfSrUnGtkn3SHFmK6ihbKK
> (Die Vertriebsleitung muss die Seite einmal mit allen Huntern teilen, siehe Abschnitt 4.)

### Variante A: Claude Desktop / Cowork (empfohlen)

1. Die Datei **`tomedo-dental-hunter.zip`** (oder `.plugin`) über die Installationsseite herunterladen. **Nicht entpacken.**
2. In Claude: Einstellungen → Plugins → **Plugin hochladen**.
3. Die Datei auswählen und auf **„Installieren“** klicken.
4. Fertig. Unter Einstellungen → Plugins steht jetzt „tomedo-dental-hunter“.

Ist das Plugin schon für die ganze Organisation freigeschaltet (Abschnitt 3, Variante A), entfallen die Schritte 1 bis 3. Dann muss es höchstens unter Einstellungen → Plugins eingeschaltet werden.

### Variante B: Claude Code (Terminal)

Diesen Weg nimmst du, wenn du den Ordner `tomedo-dental-hunter` lokal hast, etwa aus dem Git-Repository:

```bash
claude plugin marketplace add torstenluetkemeier-hue/zollsoft-dental-hunter
claude plugin install tomedo-dental-hunter@zollsoft-dental
```

Danach Claude Code neu starten.

### Testen, ob es funktioniert

Neues Gespräch öffnen und schreiben:

> Was sage ich einer Praxis, die Dampsoft DS-Win nutzt?

Wenn Claude mit einer Battlecard zu DS-Win antwortet (Stärken, Schwächen, Hebel, Einstiegssatz), läuft das Plugin.

---

## 3. Verteilung im Team (Vertriebsleitung)

### Variante A: Als Organisations-Plugin (am bequemsten)

Ein Admin der zollsoft-Organisation lädt die `.plugin`-Datei einmal hoch: claude.ai → Admin-Einstellungen → Plugins, dort hochladen und für die Gruppe „Vertrieb“ oder für alle freigeben. Danach haben alle Hunter das Plugin automatisch und bekommen auch Updates zentral.

### Variante B: Datei verteilen

Die `.plugin`-Datei im Vertriebs-Slack-Kanal oder im Drive ablegen. Jeder Hunter installiert sie dann nach Abschnitt 2A.

### Updates

1. Änderungen in den Dateien vornehmen. Neue Praxen, Gebiete oder Battlecards stehen in `skills/…/references/`.
2. In `.claude-plugin/plugin.json` die Versionsnummer erhöhen, zum Beispiel `0.1.0` auf `0.2.0`.
3. `./build.sh` ausführen. Das prüft das Plugin, packt es nach `dist/` und bettet es neu in die Installationsseite ein (`install-seite/`).
4. Committen und pushen. Dann Claude bitten: „Veröffentliche install-seite neu als Artifact XfSrUnGtkn3SHFmK6ihbKK“. Alternativ die Datei aus `dist/` beim Admin neu hochladen.

Den Stand im Dashboard (Status, Notizen, Wiedervorlagen) betrifft ein Plugin-Update nicht. Diese Daten liegen im Dashboard selbst.

---

## 4. Dashboard und Installationsseite teilen (einmalig, Vertriebsleitung)

0. Die Installationsseite öffnen (https://claude.ai/artifact/XfSrUnGtkn3SHFmK6ihbKK), auf **„Teilen“** klicken und alle Hunter hinzufügen. Hier reicht Leserecht.
1. Das Dashboard öffnen: https://claude.ai/artifact/66M92eNWMG58gxnwQqRdRu
2. Oben rechts auf **„Teilen“** klicken.
3. Die Hunter einzeln oder als Gruppe hinzufügen, Recht **„Contributor“**.
4. Kurzer Test mit einem Hunter: eine Praxis auf „kontaktiert“ setzen und die Seite neu laden. Der Status muss stehen bleiben, und die anderen müssen ihn auch sehen.

---

## 5. Typische Fragen an das Plugin

- „Zeig mir die A-Praxen in meinem Gebiet.“ (Nenne dabei deinen Namen, zum Beispiel „Ich bin Robin“.)
- „Bereite meinen Anruf morgen bei Zahnarztpraxis Dr. Schmidt in Fulda vor.“
- „Welche Software nutzt die Praxis Dr. Weber in Göttingen?“
- „Finde 10 neue Zahnarztpraxen in PLZ 34 mit CHARLY oder Z1.“
- „Die Praxis sagt: ‚Wir sind mit Dampsoft zufrieden.‘ Was antworte ich?“
- „Setz Praxis Dr. Müller Würzburg auf Termin am 12.01., Notiz: Chef will Demo.“
- (Teamleitung) „Wochenreport Dental-Hunter“

---

## 6. Wenn etwas nicht klappt

| Problem | Lösung |
|---|---|
| Das Plugin reagiert nicht | Unter Einstellungen → Plugins prüfen, ob es eingeschaltet ist, und ein neues Gespräch starten. |
| „Keine Websuche möglich“ | Websuche in den Einstellungen einschalten. |
| Status wird nicht gespeichert | Du hast nur Leserecht. Die Vertriebsleitung muss dich als Contributor eintragen. |
| Claude findet das Dashboard nicht | Prüfen, ob der Artifacts-Connector verbunden ist und das Dashboard mit dir geteilt wurde. |
| Daten veraltet | Die Teamleitung pflegt neue Praxen ein, siehe „Dashboard pflegen“. |

Ansprechpartner: Vertriebsleitung Hunter-Team.
