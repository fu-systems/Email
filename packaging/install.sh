#!/bin/sh
# Installs a release build of Look In for the current user (or system-wide
# with PREFIX=/usr/local and sudo).
#
#   flutter build linux --release
#   ./packaging/install.sh            # installs into ~/.local
#   ./packaging/install.sh --uninstall
set -eu

PREFIX=${PREFIX:-$HOME/.local}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
BUNDLE="$ROOT/build/linux/x64/release/bundle"
APP_DIR="$PREFIX/lib/look-in"
BIN="$PREFIX/bin/look_in"
DESKTOP="$PREFIX/share/applications/systems.fu.look_in.desktop"
ICON="$PREFIX/share/icons/hicolor/scalable/apps/systems.fu.look_in.svg"
METAINFO="$PREFIX/share/metainfo/systems.fu.look_in.metainfo.xml"

refresh_caches() {
  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$(dirname "$DESKTOP")" >/dev/null 2>&1 || true
  fi
  if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "$PREFIX/share/icons/hicolor" >/dev/null 2>&1 || true
  fi
}

if [ "${1:-}" = "--uninstall" ]; then
  rm -rf "$APP_DIR"
  rm -f "$BIN" "$DESKTOP" "$ICON" "$METAINFO"
  refresh_caches
  echo "Look In removed from $PREFIX (your mail data in ~/.local/share/systems.fu.look_in was kept)."
  exit 0
fi

if [ ! -x "$BUNDLE/look_in" ]; then
  echo "No release build found. Run 'flutter build linux --release' first." >&2
  exit 1
fi

rm -rf "$APP_DIR"
mkdir -p "$APP_DIR" "$PREFIX/bin" "$(dirname "$DESKTOP")" \
  "$(dirname "$ICON")" "$(dirname "$METAINFO")"
cp -R "$BUNDLE/." "$APP_DIR/"
ln -sf "$APP_DIR/look_in" "$BIN"
sed "s|^Exec=look_in|Exec=$APP_DIR/look_in|" \
  "$ROOT/packaging/systems.fu.look_in.desktop" > "$DESKTOP"
cp "$ROOT/packaging/icons/systems.fu.look_in.svg" "$ICON"
cp "$ROOT/packaging/systems.fu.look_in.metainfo.xml" "$METAINFO"
refresh_caches

echo "Installed Look In to $APP_DIR"
echo "Start it from your applications menu or run: $BIN"
echo "To open email links in Look In: File > Options > Make Default."
