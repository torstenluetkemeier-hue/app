# tomedo-dental-hunter

Ein Claude-Plugin für das Hunter-Team von zollsoft. Es hilft dabei, Zahnarztpraxen für **tomedo.dental** zu finden, Gespräche vorzubereiten und den Stand im gemeinsamen Hunter-Dashboard zu pflegen.

**Datenstand:** Dezember 2026. Marktdaten stammen aus der KZBV-EDV-Statistik, die Praxisliste aus öffentlicher Webrecherche (258 Praxen). KFO-Praxen sind bewusst nicht enthalten.

## Installation (für Hunter)

**Einfach diesen Link öffnen und den 4 Schritten folgen:**
https://claude.ai/artifact/XfSrUnGtkn3SHFmK6ihbKK

Kurz gesagt: Plugin herunterladen, in Claude unter Einstellungen → Plugins hochladen, mit einem Testsatz prüfen. Details und Varianten (Organisations-Plugin, Claude Code) stehen in [INSTALLATION.md](INSTALLATION.md).

Claude Code (Terminal), wenn du Zugriff auf dieses Repository hast:

```
/plugin marketplace add torstenluetkemeier-hue/zollsoft-dental-hunter
/plugin install tomedo-dental-hunter@zollsoft-dental
```

## Was das Plugin kann

| Fähigkeit | Wofür | So fragst du zum Beispiel |
|---|---|---|
| **Dental-Wissen** | Markt, Marktanteile, Wettbewerber, USPs, Battlecards, Akquiseleitfaden, Einwandbehandlung | „Was sage ich gegen Dampsoft?“ · „Wie groß ist der Markt in Bayern?“ · „Welche Einwände kommen bei CHARLY-Praxen?“ |
| **Gespräch vorbereiten** | Ein einseitiges Briefing für einen Anruf oder Besuch: Praxis, vermutete Software, Hebel, Einstiegssatz, Fragen, Einwände | „Bereite meinen Anruf bei Zahnarztpraxis Dr. Müller in Würzburg vor“ |
| **Praxen recherchieren** | Neue Praxen im eigenen Gebiet finden und herausfinden, welche Software sie nutzen; Ergebnis landet auf Wunsch im Dashboard | „Finde Zahnarztpraxen in PLZ 70 mit Dampsoft“ · „Welche Software nutzt Praxis XY?“ |
| **Dashboard pflegen** (für die Teamleitung) | Wochenreport, neue Praxen übernehmen, Gebiete ändern, Dashboard wiederherstellen | „Wochenreport Dental-Hunter“ · „Welche Wiedervorlagen sind diese Woche fällig?“ |

Du musst keine Befehle lernen. Schreib Claude einfach, was du brauchst. Das Plugin erkennt das passende Thema selbst.

## Das Hunter-Dashboard

https://claude.ai/artifact/66M92eNWMG58gxnwQqRdRu

Im Dashboard stehen alle recherchierten Praxen, nach Hunter-Gebiet gefiltert und nach Priorität sortiert. Dort trägst du ein, wie der Stand bei jeder Praxis ist (zum Beispiel kontaktiert, Termin, kein Interesse), legst Wiedervorlagen an und schreibst Notizen. Das ganze Team sieht dieselben Daten.

## Gebiete (Stand 09/2026)

Lena, Justin, Dennis, Michael, André, Jonas, Robin, Christian. Welche Postleitzahlen zu wem gehören, steht in `skills/dental-wissen/references/gebiete.md`.

Annahme: Die früheren Gebiete von Michel (PLZ 80–87 und 90–96) gehören jetzt zu Christian Bammert. Bitte prüfen.

## Wichtige Regeln

- Preise nennt nur der Dental-Vertrieb. Das Plugin gibt keine verbindlichen Preise heraus.
- Datenübernahme aus der Altsoftware wird nur für DS-Win, Z1, CHARLY und evident zugesagt.
- Für die Recherche werden nur öffentliche Geschäftsdaten genutzt, also Website, Impressum und Terminbuchung.
- Was die Software angeht, ist jede Angabe ein Indiz mit Sicherheitsgrad und kein Beweis. Im Gespräch immer nachfragen.

## Pflege

Zuständig ist die Vertriebsleitung Hunter-Team. Neue Version: Version in `.claude-plugin/plugin.json` hochzählen, `./build.sh` ausführen (prüft, packt nach `dist/` und aktualisiert die Installationsseite), committen und die Installationsseite in Claude neu veröffentlichen lassen. Details in `INSTALLATION.md`.
