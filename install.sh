#!/bin/bash
set -e

BIN="$HOME/.local/bin"
mkdir -p "$BIN"

cp unawin.sh "$BIN/unawin"
chmod +x "$BIN/unawin"

echo "Instalado em $BIN/unawin"
echo "Se não funcionar, adicione ~/.local/bin ao PATH"
