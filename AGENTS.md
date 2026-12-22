# AGENTS.md

Buildings written in ArchLang (`.arch`) and compiled into floor plans, social cards and 3D previews.
The language, its CLI and the 3D package live in the main repository,
[ChanMeng666/archlang](https://github.com/ChanMeng666/archlang). This repository only holds plans and
the scripts that render them.

Entry files hold rules and pointers to indexes only; do not add new current-state or 'for X read Y' paragraphs here — write state in its home (showcase plan state: `docs/plans/showcase-redesign/handoff.md` in ChanMeng666/archlang; topic homes: `docs/ecosystem/archlang-context.md` §2 in ChanMeng666/ChanMeng666).

## Layout

- `plans/<slug>/plan.arch` is the source. `README.md` (the story), `social.json` and `overlay.json`
  are hand-written. Everything else in the folder is generated (`plans/README.md` has the layout).
- `scripts/*.mjs` are the generators behind the npm scripts. `assets/3d-manifest.json` lists the 3D
  previews.
- `CONTRIBUTING.md` lists the steps for a new plan and the checks to run before a PR
  (`npm run links:check`, `npm run doors:check`).

## Commands

```bash
npm install
npm run render [slug]       # plan.svg + plan.png (one per level for multi-storey plans)
npm run overlay <slug>      # plan-annotated.svg/.png from overlay.json
npm run social <slug>       # cover.png (and code.png) from social.json
npm run preview3d [slug]    # 3D poster and GLB; preview3d:check verifies them
npm run gallery             # rebuild the README gallery
npm run links && npm run doors   # regenerate links and the "Try it" block; *:check verifies
```

Author a plan with the ArchLang loop (`compile`, `describe`, `validate --strict`, `lint`, then
`finish`) through `npx -y @chanmeng666/archlang <cmd>` or the ArchLang MCP server. The language is in
`npx -y @chanmeng666/archlang spec`.

## Cloud sessions

- Attach this repository alone for plan, card, gallery, link and doors work; attach ChanMeng666/archlang
  as well (or let setup clone it) to regenerate 3D previews or to compare doors with the live JSON.
- Setup: `bash scripts/cloud-setup.sh` (npm ci, brand fonts, then the three `*:check` scripts,
  reported but not fatal). With `CLOUD_SIBLINGS=archlang` it also clones and builds ArchLang at
  `$ARCHLANG_DIR` (default `../archlang`) and installs Playwright's Chromium and ffmpeg for
  `npm run preview3d`.
- `data/doors.json` is refreshed daily by `.github/workflows/doors.yml` (CONTRIBUTING.md).
- No secrets are needed. `out/` and `assets/fonts/` are regenerated, never only on one machine.

## Planned change: read before editing plans

The main repository's showcase-redesign programme (card SR5, ruling SR-D4) redoes this repository. Its
plan and resume point are `docs/plans/showcase-redesign/README.md` and `handoff.md` in
ChanMeng666/archlang.

Done (SR5a):

- `@chanmeng666/archlang` is `^1.71.0`.
- `villa-rotonda` (drawn after Palladio's plate in *I quattro libri*), `railroad-apartment` and
  `tweet-house` are redrawn with that release, `validate --strict` and `lint` clean, each with a 3D
  preview.
- The eight film, TV and game recreations are retired: off the gallery, still in git history.
- Every generator was re-run.

Done (SR5b):

- Four public-domain historic buildings, each drawn after a named published plan, `validate
  --strict` and `lint` clean on 1.71.0, each with a 3D preview: `pantheon` (after Middleton, *The
  Remains of Ancient Rome*, Fig. 67), `monticello` (after HABS VA-241, sheet 3), `tempietto`
  (after Palladio, *I quattro libri*, Book IV) and `house-of-the-faun` (after Mau, *Pompeii: Its
  Life and Art*, Fig. 137). Each README says which sizes the source prints and which are the
  drawing's reading; each sheet's notes table says the same.

Done (SR5c):

- Three original designs, not drawn after any real building, `validate --strict` and `lint` clean
  on 1.71.0, each with a 3D preview: `mountain-hut` (two storeys, one stair shaft, `plan.L1`/`plan.L2`
  per storey), `fire-station` (a drive-through two-bay station, rooms grouped in zones) and
  `tea-pavilion` (a garden pavilion on a 20 x 14 m lot, at 1:50). Each README gives the brief, the
  `describe` numbers and the lint result. `social.mjs` counts rooms, doors, windows and area over
  every storey of a multi-level plan.

Still to come:

- SR5d: sync back to the main repository. Its `docs-site/public/showcase/*.png` and the `#z=` links
  in its `docs/showcase.md` are copied from here, so update them there too.

Add no recreation of a film, TV or game set.
