# AGENTS.md

Buildings written in ArchLang (`.arch`) and compiled into floor plans, social cards and 3D previews.
The language, its CLI and the 3D package live in the main repository,
[ChanMeng666/archlang](https://github.com/ChanMeng666/archlang). This repository only holds plans and
the scripts that render them.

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

## Planned change: read before editing plans

The main repository's showcase-redesign programme (card SR5, ruling SR-D4) redoes this repository. Its
plan and resume point are `docs/plans/showcase-redesign/README.md` and `handoff.md` in
ChanMeng666/archlang. It covers:

- Bump `@chanmeng666/archlang` from `^1.55.0` to the newest release.
- Redraw `villa-rotonda`, `railroad-apartment` and `tweet-house` with that release and give each a 3D
  preview.
- Retire the eight film, TV and game recreations (`bag-end`, `dunder-mifflin`, `dust2`,
  `evergreen-terrace`, `friends-apartments`, `mccallister-house`, `skeld`, `west-wing`): take them off
  the public gallery and leave them in git history. Do not redraw them.
- Add original designs and public-domain historic buildings.
- Re-run every generator. The main repository's `docs-site/public/showcase/*.png` and the `#z=` links
  in its `docs/showcase.md` are copied from here, so update them there too.

Until that card is done, add no new recreation of a film, TV or game set.
