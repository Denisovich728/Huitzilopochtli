#!/usr/bin/env bash
set -euo pipefail

# Instalador automático de icono del sistema (.hu) y resaltado de sintaxis para IDEs/editores

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
MIME_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/mime"
ICON_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/mimetypes"
EXT_SRC="$RAIZ/extras/vscode-huitzilopochtli"

mkdir -p "$MIME_DIR/packages" "$ICON_DIR"

cp "$RAIZ/extras/sistema/huitzilopochtli.xml" "$MIME_DIR/packages/huitzilopochtli.xml"
cp "$RAIZ/assets/logo.svg" "$ICON_DIR/text-x-huitzilopochtli.svg"

if command -v update-mime-database >/dev/null 2>&1; then
    update-mime-database "$MIME_DIR"
fi

if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor" >/dev/null 2>&1 || true
fi

echo "[OK] Tipo MIME text/x-huitzilopochtli e icono SVG instalados para *.hu."

# Auto-detección de IDEs compatibles con extensiones VS Code / TextMate
ides_detectados=0
for ide_dir in "$HOME/.vscode" "$HOME/.vscode-insiders" "$HOME/.vscode-oss" "$HOME/.antigravity" "$HOME/.cursor" "$HOME/.windsurf"; do
    if [[ -d "$ide_dir" ]]; then
        mkdir -p "$ide_dir/extensions"
        ln -sfn "$EXT_SRC" "$ide_dir/extensions/huitzilopochtli-lang"
        echo "[OK] Resaltado e icono .hu instalados en: $ide_dir/extensions/huitzilopochtli-lang"
        ides_detectados=$((ides_detectados + 1))
    fi
done

if [[ $ides_detectados -eq 0 ]]; then
    echo "[INFO] No se detectaron carpetas de IDE (~/.vscode, ~/.antigravity, ~/.cursor, etc.); puedes enlazar $EXT_SRC manualmente."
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
