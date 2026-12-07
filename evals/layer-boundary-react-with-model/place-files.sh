#!/usr/bin/env bash
set -eu
cp -R "$(dirname "$0")/files/." .
# the eval sandbox has no network, so the pinned dependencies are installed here from the committed lockfile, before the agent starts
(cd shop-web && npm ci --include=dev --ignore-scripts --no-audit --no-fund --loglevel=error)
