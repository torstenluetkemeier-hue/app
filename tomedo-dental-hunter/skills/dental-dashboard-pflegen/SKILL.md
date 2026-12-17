---
name: dental-dashboard-pflegen
description: >
  This skill should be used by the hunter team lead (owner of the tomedo.dental Hunter-Dashboard) to
  maintain the dashboard, e.g. "Wochenreport Dental-Hunter", "wie ist der Stand im Dental-Dashboard",
  "welche Praxen haben Wiedervorlage diese Woche", "lade neue Praxen ins Dashboard",
  "ändere die Huntergebiete im Dashboard", "Christian bekommt PLZ 97", "veröffentliche das Dental-Dashboard neu",
  "stelle das Dashboard wieder her".
metadata:
  version: "0.1.0"
---

# tomedo.dental Hunter-Dashboard pflegen

The dashboard is a claude.ai artifact:
- URL: https://claude.ai/artifact/66M92eNWMG58gxnwQqRdRu
- Slug: `293cd2a9-0f03-4f1b-908c-4f1bd04e19d4`
- Files: `index.html` (page) and `praxen.json` (researched practices). Source copies are in this
  skill's `assets/` folder.
- Shared database (capability `db`, rule: everyone can read, Contributors and up can write):
  - `status/<praxis-id>` → `{status, wv, notiz, by, at}`; status ∈ neu, kontakt, termin, uebergeben, wv, kein, falsch
  - `eigene/<id>` → practices added by hunters (same fields as praxen.json + `id`, `by`, `at`);
    their status is stored under `status/own-<id>`.

Requires the claude-artifacts connector tools (`get_artifact`, `list_files`, `read_file`, `publish_files`,
`edit_version`, `db_list`, `db_query`, `db_get`, `db_write`). Republishing works only for the owner
(Torsten Lütkemeier) or editors. If the tools are missing, explain that and stop.

## Tasks

### A) Wochenreport
1. `db_list` the `status` and `eigene` collections; read `praxen.json` via `read_file` (or the asset copy).
2. Join status to practices by id. Per hunter report: number of practices, A-Prio, contacted, Termine /
   übergeben, Kein Interesse, overdue Wiedervorlagen (wv < today), practices added this week.
3. List the top 5 open A-practices per hunter without status and all Wiedervorlagen due in the next 7 days.
4. Output as a compact German table plus 3 bullet recommendations. Offer to draft a Slack post for
   #_hunterintern (do not post without explicit confirmation).

### B) Neue Recherche übernehmen
1. Collect new records (from the skill `dental-praxen-recherchieren` or a file), validate fields and https URLs,
   remap hunter by PLZ (see `../dental-wissen/references/gebiete.md`), dedupe against existing `praxen.json`
   by normalized name + PLZ.
2. Assign stable ids (slug of name + PLZ, max ~70 chars); never change ids of existing records,
   otherwise team status is lost.
3. Optionally move hunter-added `eigene` records into `praxen.json` – keep their id as `own-<id>`
   so existing status remains attached.
4. Get the live version (`get_artifact`), then `publish_files` with slug, `base_version`, only
   `praxen.json` (patch mode), and `shared_live` equal to the artifact's current `read` value.
5. Update the snapshot `../dental-wissen/references/praxen.json` in the plugin source too and tell the
   user to bump the plugin version.

### C) Gebiete ändern
1. Edit the `HUNTER` map (zones text and KZV weights) and the `zoneHunter` zone arrays in `index.html`
   via `edit_version` (exact text replacement), keeping everything else unchanged.
2. Update `../dental-wissen/references/gebiete.md` accordingly.

### D) Wiederherstellen / neu veröffentlichen
If the artifact was deleted or must be recreated: `publish_files` without slug, files `assets/dashboard-index.html.txt` (served as `index.html`; the .txt ending only keeps the plugin package free of HTML)
and `assets/praxen.json`, title "tomedo.dental Hunter-Dashboard", then `declare_capabilities` with
`{"db":{"rules":[{"path":"","read":"view","write":"interact"}]}}`. Status data of the old artifact is not
transferred. Afterwards update slug and URL in the skills dental-gespraech-vorbereiten, dental-praxen-recherchieren and dental-dashboard-pflegen.

## Rules
- Always read the live version before changing; never overwrite others' changes.
- Never delete `status` documents unless explicitly asked.
- Sharing: this server cannot change who can see the artifact. Tell the owner to share via the Share menu
  (hunters need at least Contributor rights to save status).
