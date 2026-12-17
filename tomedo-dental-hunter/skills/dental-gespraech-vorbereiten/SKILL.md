---
name: dental-gespraech-vorbereiten
description: >
  This skill should be used when a hunter wants to prepare a call or visit with a specific dental
  practice, e.g. "bereite meinen Anruf bei Zahnarztpraxis Dr. X in Y vor", "Gesprächsvorbereitung
  Praxis Müller Würzburg", "Briefing für meinen Besuch morgen bei …", "was sage ich der Praxis XY",
  "/dental-gespraech-vorbereiten <Praxis> <Ort>". It produces a one-page call briefing with detected
  software, battlecard arguments, opening lines, qualification questions and next step.
metadata:
  version: "0.1.0"
---

# Gesprächsvorbereitung für eine Zahnarztpraxis

Produce a one-page briefing (German) that a hunter can read in two minutes before calling or visiting.

Knowledge lives in the sibling skill `dental-wissen`. From this skill's base directory, its files are in
`../dental-wissen/references/` (`wettbewerb.md`, `produkt.md`, `leitfaden.md`, `gebiete.md`, `praxen.json`).

## Steps

1. **Identify the practice.** Take name and Ort/PLZ from the request. If ambiguous (several matches),
   ask one short question.
2. **Check existing research.** Search `../dental-wissen/references/praxen.json` for the name, Ort or PLZ
   (e.g. `grep -i` on the file). If found, reuse software, Fundstelle (quelle), Konfidenz and Anlass.
   If the dashboard tools are available (claude-artifacts `db_get`/`db_list`, artifact slug
   `293cd2a9-0f03-4f1b-908c-4f1bd04e19d4`), read `status/<id>` for the team's current status and notes,
   and look in the `eigene` collection for practices added by hunters.
3. **Research live (if web search/fetch is available).** Spend at most ~6 searches:
   - Practice website: team size, Zahnärzt:innen, Schwerpunkte, Standorte, Karriere page.
   - Software detection, in this order: Datenschutzerklärung / Online-Termin
     (`termin.dampsoft.net`, `otv.ds4.dampsoft.de` = Dampsoft; `online-tis.de` / O-TIS = EVIDENT;
     ClickDoc = Hinweis auf CGM), job ads ("ZFA" + practice name, look for "Kenntnisse in …"),
     manufacturer reference pages. See the full method in
     `../dental-praxen-recherchieren/references/software-erkennung.md`.
   - Recent events: Übernahme, Neugründung, Umzug, new partner, Kette/Investor.
   Mark every finding with its URL. Never guess the software; if not found, write "unbekannt – an der
   Rezeption erfragen".
4. **Pick the argument set.** Read the matching battlecard in `wettbewerb.md` and the USPs/gaps in
   `produkt.md`. Choose the 2–3 levers that fit this practice (e.g. Mac in use → CHARLY argument;
   Z1 → Z1.PRO migration; MKG → MKG-Modus; Gründerin → monatlich kündbar, kostenloses Leihgerät).
5. **Determine the owner.** Hunter via PLZ in `gebiete.md`; note if the Dental-Vertrieb area is
   unbesetzt (Bayern, VG 3/5/6 → Stefanie Peschel).
6. **Write the briefing** in exactly this structure:

```
## <Praxis> – <PLZ Ort>
**Kurzbild:** <Typ, Zahnärzt:innen, Standorte, Schwerpunkte> · Hunter: <Name>
**Software:** <System> (Beleg: <hoch/mittel/niedrig>, <Quelle-URL>) · Vertragsende: unbekannt → erfragen
**Anlass/Aufhänger:** <konkreter Anlass oder Markt-Anlass 2027>

**Einstieg Rezeption:** „…“
**Einstieg Entscheider:** „…“ (mit System und 1 Hebel)

**Unsere 3 Hebel für diese Praxis**
1. …
2. …
3. …

**Wahrscheinlicher Einwand → Antwort**
- „…“ → …

**Nicht zusagen:** <relevante Lücken aus produkt.md, z. B. eLABZ, DVT, volle KFO>

**Fragen, die ich klären muss:** <die 3–4 wichtigsten der 8 Qualifizierungsfragen>
**Ziel des Gesprächs:** Erstcall mit Dental-Vertrieb (<Name/Dispatching>) oder Wiedervorlage <Datum-Vorschlag>.
**Quellen:** <URLs>
```

7. **Offer follow-up actions** (do them only if the hunter agrees): save a note or status to the
   dashboard (`db_write` on `status/<id>` with fields `status`, `notiz`, `wv`, `by`, `at`; status values:
   neu, kontakt, termin, uebergeben, wv, kein, falsch), or draft a short handover text for kuto/HubSpot
   with the Pflichtinfos from `leitfaden.md`.

## Rules
- Keep the briefing under ~350 words. No invented facts, testimonials or prices.
- Use only public business information about the practice; do not collect private data of employees.
- If the practice is already a tomedo.dental customer (software = tomedo.dental), say so and stop:
  no acquisition, maybe use as reference.
