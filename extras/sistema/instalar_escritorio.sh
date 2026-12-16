#!/usr/bin/env bash
set -euo pipefail

# Instalador automático de icono del sistema (.hu) y resaltado de sintaxis para IDEs/editores

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
MIME_DIR="$DATA_DIR/mime"
ICON_BASE="$DATA_DIR/icons/hicolor"
EXT_SRC="$RAIZ/extras/vscode-huitzilopochtli"

mkdir -p "$MIME_DIR/packages" "$ICON_BASE/scalable/mimetypes"

cp "$RAIZ/extras/sistema/huitzilopochtli.xml" "$MIME_DIR/packages/huitzilopochtli.xml"
cp "$RAIZ/assets/logo.svg" "$ICON_BASE/scalable/mimetypes/text-x-huitzilopochtli.svg"

# Tamaños fijos PNG + Breeze para KDE Plasma / Dolphin
if command -v rsvg-convert >/dev/null 2>&1; then
    for sz in 48 64; do
        mkdir -p "$ICON_BASE/${sz}x${sz}/mimetypes"
        rsvg-convert -w "$sz" -h "$sz" "$RAIZ/assets/logo.svg" -o "$ICON_BASE/${sz}x${sz}/mimetypes/text-x-huitzilopochtli.png"
    done
fi

for theme in breeze breeze-dark; do
    mkdir -p "$DATA_DIR/icons/$theme/mimetypes/64"
    cp "$RAIZ/assets/logo.svg" "$DATA_DIR/icons/$theme/mimetypes/64/text-x-huitzilopochtli.svg"
done

if command -v update-mime-database >/dev/null 2>&1; then
    update-mime-database "$MIME_DIR"
fi

if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "$ICON_BASE" >/dev/null 2>&1 || true
fi

if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
elif command -v kbuildsycoca5 >/dev/null 2>&1; then
    kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

echo "[OK] Tipo MIME text/x-huitzilopochtli e icono instalados para *.hu."

# Auto-detección de IDEs compatibles con extensiones VS Code / TextMate
ides_detectados=0
for ide_dir in "$HOME/.antigravity-ide" "$HOME/.antigravity" "$HOME/.vscode" "$HOME/.vscode-insiders" "$HOME/.vscode-oss" "$HOME/.cursor" "$HOME/.windsurf"; do
    if [[ -d "$ide_dir" ]]; then
        ext_dir="$ide_dir/extensions"
        mkdir -p "$ext_dir"
        rm -rf "$ext_dir/huitzilopochtli-lang" "$ext_dir/felipedenis.huitzilopochtli-lang-0.1.0" "$ext_dir/felipedenis.huitzilopochtli-lang-1.0.0"
        cp -r "$EXT_SRC" "$ext_dir/felipedenis.huitzilopochtli-lang-1.0.0"
        if [[ -f "$RAIZ/extras/tzitzimime/tzitzimime.py" ]]; then
            cp "$RAIZ/extras/tzitzimime/tzitzimime.py" "$ext_dir/felipedenis.huitzilopochtli-lang-1.0.0/tzitzimime.py"
        fi
        echo "[OK] Resaltado, icono .hu y Tzitzimime LSP instalados en: $ext_dir/felipedenis.huitzilopochtli-lang-1.0.0"
        ides_detectados=$((ides_detectados + 1))
    fi
done

if [[ -f "$RAIZ/tzitzimime" ]]; then
    mkdir -p "$HOME/.local/bin"
    ln -sf "$RAIZ/tzitzimime" "$HOME/.local/bin/tzitzimime"
    echo "[OK] Enlace LSP instalado en: $HOME/.local/bin/tzitzimime"
fi

if [[ $ides_detectados -eq 0 ]]; then
    echo "[INFO] No se detectaron carpetas de IDE (~/.antigravity-ide, ~/.vscode, ~/.cursor, etc.)."
fi

# Soporte básico para GNU nano si está disponible
if command -v nano >/dev/null 2>&1; then
    mkdir -p "$HOME/.nano"
    cat <<'EOF' > "$HOME/.nano/huitzilopochtli.nanorc"
syntax "huitzilopochtli" "\.hu$"
comment "#"
color brightcyan "\b(codice|códice|funcion|función|variable|constante|global|estructura|fija|empaquetada|union|unión|enumeracion|enumeración|externa|publico|público|exportar)\b"
color brightmagenta "\b(si|sino_si|sino|mientras|para|en|romper|continuar|retornar|al_salir|segun|según|caso|defecto)\b"
color green "\b(ent8|ent16|ent32|ent64|nat8|nat16|nat32|nat64|real32|real64|carac|logico|lógico|texto|puntero|nada)\b"
color yellow "\b(verdadero|falso|nulo)\b"
color brightyellow ""([^"\\]|\\.)*"|'([^'\\]|\\.)*'"
color brightblack "#.*$"
EOF
    if [[ -f "$HOME/.nanorc" ]]; then
        if ! grep -q "huitzilopochtli.nanorc" "$HOME/.nanorc"; then
            echo "include \"$HOME/.nano/huitzilopochtli.nanorc\"" >> "$HOME/.nanorc"
        fi
    else
        echo "include \"$HOME/.nano/huitzilopochtli.nanorc\"" > "$HOME/.nanorc"
    fi
    echo "[OK] Resaltado de sintaxis instalado para GNU nano (~/.nano/huitzilopochtli.nanorc)."
fi
