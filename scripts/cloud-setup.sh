#!/usr/bin/env bash
# Set up a fresh Linux cloud session (Ubuntu, Node 22+) for this repository.
#
#   bash scripts/cloud-setup.sh                         # npm ci + brand fonts: render, overlay, social, gallery, links, doors
#   CLOUD_SIBLINGS=archlang bash scripts/cloud-setup.sh  # also an ArchLang checkout for `npm run preview3d` and doors sync
#
# The ArchLang checkout goes to $ARCHLANG_DIR (default: ../archlang, beside this repo). It is
# cloned with `gh` when available, else over HTTPS with $GH_TOKEN, else anonymously (it is public).
# The 3D generator also needs Playwright's Chromium and ffmpeg, which this script installs.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

npm ci
# Rebuild the brand faces into assets/fonts/ (gitignored, derived from node_modules).
node --input-type=module -e "import('./scripts/fonts.mjs').then((m) => console.log('fonts:', m.brandFontFiles().length, 'faces'))"

SIBLINGS="${CLOUD_SIBLINGS:-}"
for sibling in ${SIBLINGS//,/ }; do
  case "$sibling" in
    archlang)
      AL="${ARCHLANG_DIR:-$ROOT/../archlang}"
      if [ ! -d "$AL/.git" ]; then
        if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
          gh repo clone ChanMeng666/archlang "$AL" -- --depth 1
        elif [ -n "${GH_TOKEN:-}" ]; then
          git clone --depth 1 "https://x-access-token:${GH_TOKEN}@github.com/ChanMeng666/archlang.git" "$AL"
          git -C "$AL" remote set-url origin https://github.com/ChanMeng666/archlang.git
        else
          git clone --depth 1 https://github.com/ChanMeng666/archlang.git "$AL"
        fi
      fi
      (cd "$AL" && npm ci && npm run build && npx playwright-core install --with-deps chromium)
      if ! command -v ffmpeg >/dev/null 2>&1; then
        SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
        $SUDO apt-get update -qq && $SUDO apt-get install -y -qq ffmpeg
      fi
      ;;
    "") ;;
    *) echo "cloud-setup: unknown sibling '$sibling' (known: archlang)" >&2; exit 2 ;;
  esac
done

# Report drift without failing setup: a stale vendored doors.json is work for the session, not a setup error.
for check in links:check doors:check preview3d:check; do
  npm run -s "$check" || echo "cloud-setup: $check reports drift (see above)" >&2
done
