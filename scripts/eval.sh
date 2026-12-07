#!/usr/bin/env bash
# Runs this plugin's eval suite. The *-with-model cases hand a convention to archmyrules, and an eval run loads only plugins
# that live inside the plugin under test, so archmyrules is copied into .eval-deps/ (git-ignored) from its sibling checkout first.
# Extra arguments go to `claude plugin eval`, for example --case layer-boundary-react-with-model or --runs 3.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
arch="${ARCHMYRULES_DIR:-$(dirname "$root")/archmyrules}"
[ -f "$arch/.claude-plugin/plugin.json" ] || { echo "eval: $arch is not a checkout of archmyrules (set ARCHMYRULES_DIR)" >&2; exit 1; }
rm -rf "$root/.eval-deps" && mkdir -p "$root/.eval-deps"
rsync -a --exclude .git --exclude notes --exclude evals --exclude node_modules "$arch/" "$root/.eval-deps/archmyrules/"
exec claude plugin eval "$root" --scaffold --allow-tools Bash Write Edit --no-publish "$@"
