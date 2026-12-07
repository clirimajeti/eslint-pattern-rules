#!/usr/bin/env bash
# Builds a trimmed formbricks from a local clone at the pinned commit: the tracked files the case needs, and only the
# lint tools in node_modules. The whole monorepo with its node_modules is too large for the eval harness to walk.
set -eu
# the eval gives the scaffold its own $HOME, so the default is found from this file: a clone in tmp-e2e beside tools/
src="${FORMBRICKS_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/tmp-e2e/formbricks}"
pin=cfb857c33ce33a9cbc66c7c3ae64ad3bd55eca45
git -C "$src" cat-file -e "$pin^{commit}" || { echo "scaffold: $src has no commit $pin (set FORMBRICKS_DIR)" >&2; exit 1; }
mkdir formbricks
git -C "$src" archive "$pin" -- package.json pnpm-workspace.yaml oxlint.config.ts AGENTS.md CLAUDE.md docs/adr \
  apps/web packages/config-oxlint packages/config-typescript | tar -x -C formbricks
cp "$(dirname "$0")/files/architecture.md" formbricks/docs/architecture.md
# the eval sandbox has no network, so the lint tools are installed here, pinned to the versions formbricks uses;
# a scratch package.json keeps npm away from formbricks' pnpm catalog versions
mkdir formbricks/.lint-tools
(cd formbricks/.lint-tools && echo '{"private":true}' > package.json && npm install --ignore-scripts --no-audit --no-fund --loglevel=error \
  oxlint@1.93.0 typescript@5.9.3 eslint-plugin-sonarjs@3.0.7 eslint-plugin-turbo@2.8.21 eslint-plugin-unicorn@65.0.1 ts-api-utils@2.5.0)
mv formbricks/.lint-tools/node_modules formbricks/node_modules
rm formbricks/.lint-tools/package.json formbricks/.lint-tools/package-lock.json
rmdir formbricks/.lint-tools
# the workspace packages the configs import, linked as pnpm would
mkdir -p formbricks/node_modules/@formbricks
ln -s ../../packages/config-oxlint formbricks/node_modules/@formbricks/config-oxlint
ln -s ../../packages/config-typescript formbricks/node_modules/@formbricks/config-typescript
