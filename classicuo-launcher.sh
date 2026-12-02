#!/bin/sh
set -eu

BUNDLED_LAUNCHER=/app/lib/classicuo-launcher/ClassicUOLauncher
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/ClassicUOLauncher"
LAUNCHER="$DATA_DIR/ClassicUOLauncher"
LAUNCHER_STAMP="$DATA_DIR/.bundled-launcher.sha256"

mkdir -p "$DATA_DIR"

# Run the launcher from a writable location. The launcher downloads ClassicUO
# into a "ClassicUO" directory next to its own executable, so this is required
# with a read-only /app. A new Flatpak build replaces a self-updated launcher.
wanted_hash="$(sha256sum "$BUNDLED_LAUNCHER" | awk '{print $1}')"
current_hash="$(cat "$LAUNCHER_STAMP" 2>/dev/null || true)"

if [ ! -x "$LAUNCHER" ] || [ "$wanted_hash" != "$current_hash" ]; then
    cp -f "$BUNDLED_LAUNCHER" "$LAUNCHER"
    chmod 755 "$LAUNCHER"
    printf '%s\n' "$wanted_hash" > "$LAUNCHER_STAMP"
fi

# RazorEnhanced is bundled read-only and copied here on first run because it
# needs to write its configuration, profiles and scripts.
RAZOR_SRC=/app/share/classicuo-launcher/RazorEnhanced
RAZOR_DST="$DATA_DIR/RazorEnhanced"
RAZOR_STAMP="$DATA_DIR/.razor-version"
RAZOR_VERSION=1.0.0.15

if [ -d "$RAZOR_SRC" ]; then
    current_razor="$(cat "$RAZOR_STAMP" 2>/dev/null || true)"
    if [ ! -d "$RAZOR_DST" ] || [ "$current_razor" != "$RAZOR_VERSION" ]; then
        rm -rf "$RAZOR_DST"
        cp -a "$RAZOR_SRC" "$RAZOR_DST"
        printf '%s\n' "$RAZOR_VERSION" > "$RAZOR_STAMP"
    fi
fi

exec "$LAUNCHER" "$@"
