#!/usr/bin/env bash
set -euo pipefail

# Instalador Paynal-first de Proyecto Huitzilopochtli para Linux
# 1. Descarga Paynal en ~/.huitzilopochtli/paynal y enlaza ~/.local/bin/paynal
# 2. Usa Paynal para instalar el compilador y tenoch (y enlaza ~/.local/bin/xochi)

REPO="${HUITZI_REPO:-Denisovich728/Huitzilopochtli}"
RAMA="${HUITZI_RAMA:-main}"
DESTINO="${HUITZI_HOME:-$HOME/.huitzilopochtli}"
BIN_DIR="${HOME}/.local/bin"
RAW_BASE="https://raw.githubusercontent.com/${REPO}/${RAMA}"

command -v curl >/dev/null 2>&1 || { echo "Error: se requiere 'curl'." >&2; exit 1; }
command -v tar >/dev/null 2>&1 || { echo "Error: se requiere 'tar'." >&2; exit 1; }

mkdir -p "$DESTINO" "$BIN_DIR"

echo "1/3 Descargando gestor de paquetes Paynal..."
curl -fsSL "${RAW_BASE}/paynal" -o "$DESTINO/paynal"
chmod +x "$DESTINO/paynal"
ln -sf "$DESTINO/paynal" "$BIN_DIR/paynal"

echo "2/4 Instalando compilador Xochiquetzal y códice base tenoch vía Paynal..."
HUITZI_REPO="$REPO" HUITZI_RAMA="$RAMA" "$DESTINO/paynal" instalar compilador
HUITZI_REPO="$REPO" HUITZI_RAMA="$RAMA" "$DESTINO/paynal" instalar tenoch
ln -sf "$DESTINO/xochi" "$BIN_DIR/xochi"

echo "3/4 Configurando icono .hu y resaltado en IDEs detectados vía Paynal..."
HUITZI_REPO="$REPO" HUITZI_RAMA="$RAMA" "$DESTINO/paynal" instalar escritorio

echo "4/4 Instalación lista en: $DESTINO"
echo "Comandos enlazados en: $BIN_DIR/paynal y $BIN_DIR/xochi"
echo "Para instalar códices extra:"
echo "  paynal instalar uxmal"
echo "  paynal instalar chichen"
echo "  paynal instalar chacmultun"
