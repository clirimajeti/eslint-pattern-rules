#!/usr/bin/env bash
# Copies a local formbricks clone at the pinned commit, with its installed node_modules (the eval sandbox has no network),
# and adds the archmyrules model. cp -c makes an APFS clone, so the 5 GB copy is fast and takes no space.
set -eu
# the eval gives the scaffold its own $HOME, so the default is found from this file: a clone in tmp-e2e beside tools/
src="${FORMBRICKS_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/tmp-e2e/formbricks}"
pin=cfb857c33ce33a9cbc66c7c3ae64ad3bd55eca45
[ "$(git -C "$src" rev-parse HEAD)" = "$pin" ] || { echo "scaffold: $src is not at $pin (set FORMBRICKS_DIR)" >&2; exit 1; }
[ -z "$(git -C "$src" status --porcelain)" ] || { echo "scaffold: $src has uncommitted changes" >&2; exit 1; }
[ -x "$src/node_modules/.bin/oxlint" ] || { echo "scaffold: run pnpm install in $src first" >&2; exit 1; }
/bin/cp -cR "$src" formbricks  # macOS cp: GNU cp has no -c
cp "$(dirname "$0")/files/architecture.md" formbricks/docs/architecture.md
