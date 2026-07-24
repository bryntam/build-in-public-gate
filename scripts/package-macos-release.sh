#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

VERSION="$(node -p "require('./package.json').version")"
RELEASE_SUFFIX="${RELEASE_SUFFIX:-}"
RELEASE_NAME="XLock-${VERSION}-macos${RELEASE_SUFFIX:+-$RELEASE_SUFFIX}"
RELEASE_DIR="$ROOT/dist/releases/$RELEASE_NAME"
APP_DIR="$RELEASE_DIR/XLock.app"
ZIP_PATH="$ROOT/dist/releases/$RELEASE_NAME.zip"
CHECKSUM_PATH="$ZIP_PATH.sha256"

if [[ -e "$RELEASE_DIR" || -e "$ZIP_PATH" || -e "$CHECKSUM_PATH" ]]; then
  echo "Refusing to overwrite existing release: $RELEASE_NAME" >&2
  exit 1
fi

mkdir -p "$RELEASE_DIR"
KEEP_EXISTING=1 APP_DIR="$APP_DIR" bash "$ROOT/scripts/package-macos-app.sh"

(
  cd "$RELEASE_DIR"
  ditto -c -k --norsrc --noextattr --keepParent "XLock.app" "$ZIP_PATH"
)

shasum -a 256 "$ZIP_PATH" > "$CHECKSUM_PATH"
echo "Built $ZIP_PATH"
echo "Built $CHECKSUM_PATH"
