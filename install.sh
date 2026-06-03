#!/bin/bash
set -e

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$HOME/.local/bin" "$HOME/.local/share/kio/servicemenus"

cp "$SRC_DIR/convert2srt.sh" "$HOME/.local/bin/convert2srt.sh"
chmod +x "$HOME/.local/bin/convert2srt.sh"

cp "$SRC_DIR/convert2srt.desktop" "$HOME/.local/share/kio/servicemenus/convert2srt.desktop"
chmod +x "$HOME/.local/share/kio/servicemenus/convert2srt.desktop"

echo "Installation abgeschlossen."
echo ""
echo "Führe kbuildsycoca5 aus oder starte Dolphin neu,"
echo "damit das Menü erscheint."
