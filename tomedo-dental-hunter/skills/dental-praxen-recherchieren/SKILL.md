---
name: dental-praxen-recherchieren
description: >
  This skill should be used when a hunter wants to find dental practices or find out which practice
  software a dental practice uses, e.g. "finde Zahnarztpraxen in PLZ 70 mit Dampsoft",
  "welche Software nutzt Zahnarztpraxis Dr. X", "recherchiere neue Praxen in meinem Gebiet",
  "suche Neugründungen und Übernahmen bei Zahnärzten in Würzburg", "ergänze das Dashboard um neue Praxen",
  "/dental-praxen-recherchieren <PLZ-Zone oder Ort>". Pure orthodontic (KFO) practices are excluded.
metadata:
  version: "0.1.0"
---

# Zahnarztpraxen recherchieren und Software erkennen

Find dental practices in a hunter's territory with public evidence of the practice software or a
switching occasion, and add them to the tomedo.dental Hunter-Dashboard.

Shared knowledge: `../dental-wissen/references/` (relative to this skill's base directory);
detection methods: `references/software-erkennung.md` (read it before searching).

## Inputs
- A PLZ zone (2 digits), a city/region, a hunter name (→ zones via `../dental-wissen/references/gebiete.md`),
  or a single practice to check.
- Optional filter: software (e.g. only Z1), only Wechselanlässe, number of practices (default 15).

## Steps

1. **Load what is already known** to avoid duplicates:
   - `../dental-wissen/references/praxen.json` (snapshot, 258 practices from 12/2026) – grep by PLZ prefix or Ort.
   - If claude-artifacts tools are available: `db_list` on artifact `293cd2a9-0f03-4f1b-908c-4f1bd04e19d4`,
     collection `eigene` (practices added by hunters).
2. **Search** following `references/software-erkennung.md`: job ads with software names per region,
   practice websites (Online-Termin, Datenschutz, Karriere), manufacturer references, press on
   Neugründungen/Übernahmen. Prefer depth over volume; stop after the requested number of new practices
   or when searches stop yielding.
3. **Qualify each practice:** exclude pure KFO practices and existing tomedo.dental customers (list them
   separately as "Bestandskunde"). Assign Konfidenz per the rules. Determine the hunter from the PLZ.
4. **Score priority** like the dashboard does (so lists match):
   base by software – ErgoDent 45, CGM-Altprodukt (CHREMASOFT/HIGHDENT/XDENT) 40, Z1 32, CHARLY 30,
   DS-Win 28, evident 26, Z1.PRO 22, andere 20, D1 18, DENSoffice/LinuDent 16, unbekannt 15, ivoris 14,
   DS4 12, teemer 8; +30 Neugründung/Übernahme/Nachfolge, +8 other Anlass; +10 BAG/MVZ/ZMVZ;
   +12 Konfidenz hoch, +6 mittel; max 100. A ≥ 55, B ≥ 38, else C.
5. **Present the result** as a table sorted by priority: Praxis · PLZ Ort · Software · Konfidenz ·
   Anlass · Prio · Quelle. Below it, 2–3 sentences on patterns (e.g. "Kette X nutzt überall CHARLY").
6. **Add to the dashboard (ask first: "Soll ich die N Praxen ins Dashboard eintragen?").**
   - If `db_write` is available: write one document per practice to `eigene/<id>` on artifact
     `293cd2a9-0f03-4f1b-908c-4f1bd04e19d4`, where `<id>` is a short unique slug
     (lowercase name + PLZ, ASCII, hyphens). Fields exactly as below plus `id` (the same slug), `by` (hunter name) and
     `at` (e.g. "17.12.2026 10:15"). The dashboard shows them immediately, marked "ergänzt"; their status
     lives at `status/own-<id>`.
   - Otherwise: give the hunter the records so they can use "Praxis hinzufügen" in the dashboard
     (https://claude.ai/artifact/66M92eNWMG58gxnwQqRdRu), or post the JSON to Torsten for the next data refresh.

## Record format (same as dashboard praxen.json)
```json
{"praxis":"","inhaber":"","strasse":"","plz":"","ort":"","hunter":"Lena|Justin|Dennis|Michael|André|Jonas|Robin|Christian",
 "software":"Dampsoft DS-Win|Dampsoft DS4|CGM Z1|CGM Z1.PRO|solutio CHARLY|evident|DENSoffice|LinuDent|D1|ivoris|teemer|ErgoDent|tomedo.dental|unbekannt|<anderes>",
 "evidenz":"kurzer Beleg mit Datum","quelle":"https://…","konfidenz":"hoch|mittel|niedrig",
 "typ":"Einzelpraxis|BAG|ZMVZ|unbekannt","groesse_hinweis":"","website":"https://…","anlass":""}
```

## Rules
- Every software assignment needs a source URL (https). Never infer software without evidence;
  use "unbekannt".
- Only public business information (practice name, address, owners as named on the practice website,
  job ads). No private data of employees, no personal phone numbers or e-mails from private sources.
- Respect websites: no mass crawling; a handful of page fetches per practice.
- Report honestly how many searches were made and how many practices were found without software evidence.
