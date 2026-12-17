---
name: dental-wissen
description: >
  This skill should be used when a zollsoft hunter or sales colleague asks about the German
  dental software market or how tomedo.dental compares to competitors, e.g. "welche Zahnarztsoftware
  hat welchen Marktanteil", "was sagen wir gegen Dampsoft / Z1 / CHARLY / evident / teemer",
  "Unterschied tomedo.dental zu CHARLY", "USPs von tomedo.dental", "was kann tomedo.dental nicht",
  "Einwand Windows", "welche Software ist in Bayern stark", "welcher Hunter ist für PLZ 70 zuständig",
  "wie übergebe ich einen Dental-Lead", or needs the Akquiseleitfaden. KFO-Spezialsoftware is out of scope.
metadata:
  version: "0.1.0"
---

# Wissen: Zahnarztsoftware-Markt, Wettbewerb und tomedo.dental

Answer questions of the hunter team about the dental PVS market, competitors, tomedo.dental and the
acquisition process. Answer in German, short and usable on the phone: lead with the answer, then 2–5 bullet
points, then the source line.

## Reference files (load only what the question needs)

All paths are relative to this skill's base directory.

| Question about | Read |
|---|---|
| Market size, market shares, regions/KZV, trends, Wechselanlässe | `references/markt.md` |
| A competitor, comparison matrix, how to recognise a system, objections per system | `references/wettbewerb.md` |
| tomedo.dental features, USPs, gaps, prices, contacts | `references/produkt.md` |
| Call scripts, qualification questions, objections, handover to Dental-Vertrieb | `references/leitfaden.md` |
| Which hunter owns which PLZ, estimated practices per territory | `references/gebiete.md` |
| A specific practice already researched (software, source, hunter) | `references/praxen.json` (search with grep/jq by name, Ort or PLZ; do not load whole file) |

## Rules

- Quote numbers exactly as in the references and name the source and date (e.g. "KZBV EDV-Statistik Q4/2025").
  Never invent figures, prices or features. If something is marked "?" or "unklar", say so.
- Keep the honesty rule: when a hunter asks whether tomedo.dental can do something listed under
  "Ehrliche Lücken" in `produkt.md`, say clearly that it must not be promised and name who can confirm
  (Dental-Vertrieb, #dental-dkv for data conversion).
- For prices, always answer: individuell, über den Dental-Vertrieb (03641 79 79 362, vertrieb.dental@zollsoft.de).
- Data conversion: confirmed converters only for DS-Win, Z1/Z1.PRO (incl. Praxisarchiv), CHARLY, evident.
  For all other systems answer "vorab mit dem DKV-Team in #dental-dkv klären".
- Territory questions: map the first two digits of the PLZ with `references/gebiete.md`.
- The knowledge was compiled in 12/2026. For questions about newer events (new releases, acquisitions,
  price changes) run a web search first if available and say which part is new.
- For a full call preparation for one practice, hand over to the skill `dental-gespraech-vorbereiten`;
  for finding new practices, to `dental-praxen-recherchieren`.
