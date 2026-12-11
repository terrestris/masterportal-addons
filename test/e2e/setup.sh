#!/usr/bin/env bash
# Builds a Masterportal (LTS) with all addons from test/e2e/config/addonsConf.json
# and the e2e portal. Used by CI and for local e2e runs.
#
# Settings, from environment or a local (not committed) .env in the repo root:
#   MASTERPORTAL_TAG  Masterportal tag to build against (default below; CI: repo variable, see e2e.yml)
#   ADDONS            space separated addon list (default: keys of addonsConf.json)
#   MP_DIR            Masterportal checkout (default: .masterportal in repo root)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
if [ -f "$ROOT/.env" ]; then
    # MASTERPORTAL_TAG from the environment (CI) wins over .env
    ENV_TAG="${MASTERPORTAL_TAG:-}"
    # shellcheck disable=SC1091
    . "$ROOT/.env"
    MASTERPORTAL_TAG="${ENV_TAG:-${MASTERPORTAL_TAG:-}}"
fi
MASTERPORTAL_TAG="${MASTERPORTAL_TAG:-v3.27.1}"
MASTERPORTAL_REPO="${MASTERPORTAL_REPO:-https://gitlab.opencode.de/lgvhh/urban-data-solutions/masterportal}"
MP_DIR="${MP_DIR:-.masterportal}"
[[ "$MP_DIR" = /* ]] || MP_DIR="$ROOT/$MP_DIR"
CONF="$ROOT/test/e2e/config/addonsConf.json"
ADDONS="${ADDONS:-$(node -p "Object.keys(require('$CONF')).join(' ')")}"

if [ -n "${GITHUB_OUTPUT:-}" ]; then
    # shellcheck disable=SC2086
    echo "addons=$(node -p "JSON.stringify(process.argv.slice(1))" $ADDONS)" >> "$GITHUB_OUTPUT"
fi

if [ ! -d "$MP_DIR" ]; then
    git clone --branch "$MASTERPORTAL_TAG" --depth 1 "$MASTERPORTAL_REPO" "$MP_DIR"
fi

CURRENT_TAG="$(git -C "$MP_DIR" describe --tags --exact-match 2>/dev/null || echo unknown)"
if [ "$CURRENT_TAG" != "$MASTERPORTAL_TAG" ]; then
    echo "error: $MP_DIR is at '$CURRENT_TAG', expected '$MASTERPORTAL_TAG'. Remove it or set MP_DIR." >&2
    exit 1
fi

cd "$MP_DIR"
if [ ! -d node_modules ]; then
    npm ci --ignore-scripts
fi

for ADDON in $ADDONS; do
    echo "Copying addon $ADDON"
    rm -rf "addons/$ADDON"
    mkdir -p "addons/$ADDON"
    tar -C "$ROOT/$ADDON" --exclude=node_modules -cf - . | tar -C "addons/$ADDON" -xf -
    if [ -f "addons/$ADDON/package-lock.json" ]; then
        (cd "addons/$ADDON" && npm ci)
    elif [ -f "addons/$ADDON/package.json" ]; then
        (cd "addons/$ADDON" && npm install)
    fi
done

# masterportal >= 3.27 needs at least two portals for the build, "basic" is kept
rm -rf portal/e2e
cp -r "$ROOT/test/e2e/config" portal/e2e
cp "$CONF" addons/addonsConf.json

# the build task asks for the portal folder, empty input = default "portal"
echo "" | NODE_OPTIONS="${NODE_OPTIONS:---max-old-space-size=3072}" npm run build
test -f dist/e2e/index.html
echo "Build done: $MP_DIR/dist"
