# Software einer Zahnarztpraxis öffentlich erkennen

Reihenfolge nach Ergiebigkeit (Erfahrung aus der Recherche 12/2026 mit ≈1.300 geprüften Anzeigen):

## 1. Praxis-Website (2 Minuten, oft eindeutig)
| Fundstelle | Hinweis | Bedeutung |
|---|---|---|
| Online-Termin-Link / iFrame | `*.termin.dampsoft.net`, „DAMPSOFT GmbH … Webanwendung Online-Terminmanagement" | Dampsoft DS-Win (hoch) |
| Online-Termin-Link | `otv.ds4.dampsoft.de` | Dampsoft DS4 (hoch) |
| Online-Termin | „O-TIS", `web.online-tis.de` | EVIDENT (hoch, O-TIS ist exklusiv EVIDENT) |
| Online-Termin | ClickDoc | Hinweis auf CGM (mittel – ClickDoc gibt es auch ohne Z1) |
| Online-Termin | Doctolib, Dr. Flex, samedi | kein PVS-Hinweis |
| Datenschutzerklärung | Auftragsverarbeiter/Software-Dienstleister genannt | je nach Nennung |
| Karriereseite | „Wir arbeiten mit …", „Kenntnisse in … von Vorteil" | hoch, wenn aktuell |
| Anamnese/Patienten-App | „Athena" (Dampsoft), „Patienten-App von evident" | hoch |

## 2. Stellenanzeigen (ZFA, ZMV, ZMP, DH, Rezeption, Abrechnung)
- Quellen: medi-karriere.de (sehr ergiebig für Süddeutschland), stepstone.de (JSON-LD der Jobseite enthält den vollen Text), Jobbörse der Arbeitsagentur, jooble (Suchseiten je Software und Bundesland, z. B. `de.jooble.org/stellenangebote-dampsoft/Bayern`), join.com, zfajobs, Stellenbörsen der Kammern (LZK Hessen, BZK Pfalz, ZÄK Saar, ZÄK Bremen).
- Suchmuster: `"ZFA" "Dampsoft" <Ort>`, `"Kenntnisse in Charly" Zahnarztpraxis <Ort>`, `"Z1.PRO" Zahnarzt Stellenangebot <Region>`, `"EVIDENT" ZFA <Ort>`.
- Nur ≈6 % der Anzeigen nennen eine Software.
- **Vorsicht:** Aufzählungen wie „z. B. Dampsoft, Z1, Charly oder vergleichbar" sind KEIN Beleg → software „unbekannt", Konfidenz niedrig. Personaldienstleister-Anzeigen (ContentCut, PD personaldental) nennen oft die echte Praxis im Text.
- Bei Ketten (Lieblings-Zahnarzt = CHARLY, KU64 = Z1.PRO, DTD Dental Team Deutschland = je Standort verschieden) Kettenstandard nur mit Konfidenz „mittel" auf Standorte übertragen.

## 3. Herstellerreferenzen und Fachpresse
- dampsoft.de/unternehmen/referenzen, solutio.de/referenzen, evident.de/referenzen, teemer.de (Kundenstimmen), ivoris.de, CGM-Kundenmagazin „uptodate" (cgm.com, Anwenderberichte Z1.PRO), ZWP online / zm-online Anwenderberichte.
- Oft älter → Konfidenz „mittel", außer Bericht aus 2025/2026.

## 4. Wechselanlässe finden
- Neugründungen/Übernahmen: ZWP-online Branchenmeldungen, zm-online, Lokalpresse, Praxisbörsen, Anzeigen „Zahnarzt mit Perspektive Praxisübernahme", „neu eröffnete Praxis".
- Abkündigungen: ErgoDent-, CHREMASOFT-, diosZX-, VISIdent-Praxen (höchste Dringlichkeit).
- Ketten-Zukäufe (z. B. GPNZ-Gruppe seit 21.09.2026 bei MyDent) → IT-Konsolidierung.

## Konfidenz
- **hoch:** Software explizit in aktueller (2025/2026) Anzeige, Karriereseite, Referenz oder Datenschutzerklärung/Online-Termin der Praxis.
- **mittel:** ältere Referenz, abgelaufene Anzeige, „von Vorteil"-Formulierung, Kettenstandard übertragen.
- **niedrig:** nur Vermutung oder Software-Aufzählung.
