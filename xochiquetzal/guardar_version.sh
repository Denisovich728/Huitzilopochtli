#!/usr/bin/env bash
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
XOCHI_DIR="$RAIZ/xochiquetzal"
FUENTE="$XOCHI_DIR/xochiquetzal.hu"
VER_DIR="$XOCHI_DIR/versiones"
LIB_KERNEL32="/usr/lib/wine/x86_64-windows/libkernel32.a"

VERSION="${1:-}"
NOTA="${2:-Sin nota}"

if [[ -z "$VERSION" ]]; then
    echo "Uso: $0 <version> [nota]" >&2
    echo "Ejemplo: $0 v0.6 \"Versión base sin semilla\"" >&2
    exit 1
fi

DEST_DIR="$VER_DIR/$VERSION"
if [[ -e "$DEST_DIR" ]]; then
    echo "Error: la versión '$VERSION' ya existe en $DEST_DIR" >&2
    exit 1
fi

mkdir -p "$VER_DIR"
TMP="$(mktemp -d /tmp/xochi_ver_XXXXXX)"
trap 'rm -rf "$TMP"' EXIT

# Determinar compilador base de arranque
if [[ -f "$VER_DIR/ACTUAL" ]]; then
    VER_BASE="$(cat "$VER_DIR/ACTUAL")"
    BASE_ASM="$VER_DIR/$VER_BASE/xochiquetzal_linux.asm"
    if [[ ! -f "$BASE_ASM" ]]; then
        echo "Error: no existe el ASM base $BASE_ASM" >&2
        exit 1
    fi
    echo "=== Arrancando desde versión archivada: $VER_BASE ==="
    nasm -f elf64 "$BASE_ASM" -o "$TMP/base.o"
    ld -s "$TMP/base.o" -o "$TMP/base"
    BASE_BIN="$TMP/base"
else
    if [[ ! -x "$XOCHI_DIR/xochiquetzal_bin" ]]; then
        echo "Error: no existe xochiquetzal_bin ni versiones/ACTUAL para el primer archivado" >&2
        exit 1
    fi
    echo "=== Primer archivado: usando xochiquetzal_bin existente ==="
    BASE_BIN="$XOCHI_DIR/xochiquetzal_bin"
fi

echo "=== Etapa 1: base -> e1 ==="
"$BASE_BIN" "$FUENTE" "$TMP/e1.asm" linux-x64
nasm -f elf64 "$TMP/e1.asm" -o "$TMP/e1.o"
ld -s "$TMP/e1.o" -o "$TMP/e1"

echo "=== Etapa 2: e1 -> e2 (Linux y Windows) ==="
"$TMP/e1" "$FUENTE" "$TMP/e2_linux.asm" linux-x64
nasm -f elf64 "$TMP/e2_linux.asm" -o "$TMP/e2.o"
ld -s "$TMP/e2.o" -o "$TMP/e2"

"$TMP/e1" "$FUENTE" "$TMP/e2_windows.asm" windows-x64
nasm -f win64 "$TMP/e2_windows.asm" -o "$TMP/e2_win.obj"
lld-link "$TMP/e2_win.obj" /subsystem:console /entry:mainCRTStartup "$LIB_KERNEL32" /out:"$TMP/e2.exe"

echo "=== Etapa 3: e2 -> e3 (verificación byte a byte) ==="
"$TMP/e2" "$FUENTE" "$TMP/e3_linux.asm" linux-x64
nasm -f elf64 "$TMP/e3_linux.asm" -o "$TMP/e3.o"
ld -s "$TMP/e3.o" -o "$TMP/e3"

if ! cmp -s "$TMP/e2_linux.asm" "$TMP/e3_linux.asm"; then
    echo "ERROR: e2_linux.asm y e3_linux.asm NO son idénticos." >&2
    exit 1
fi
if ! cmp -s "$TMP/e2" "$TMP/e3"; then
    echo "ERROR: los binarios e2 y e3 NO son idénticos byte a byte." >&2
    exit 1
fi
echo "OK: Etapa 2 y Etapa 3 son idénticas byte a byte ($(wc -c < "$TMP/e2") bytes)."

mkdir -p "$DEST_DIR"
cp "$FUENTE" "$DEST_DIR/xochiquetzal.hu"
if [[ -d "$XOCHI_DIR/modulos" ]]; then
    cp -r "$XOCHI_DIR/modulos" "$DEST_DIR/modulos"
fi
cp "$TMP/e2_linux.asm" "$DEST_DIR/xochiquetzal_linux.asm"
cp "$TMP/e2_windows.asm" "$DEST_DIR/xochiquetzal_windows.asm"
cp "$TMP/e2" "$DEST_DIR/xochiquetzal_linux"
cp "$TMP/e2.exe" "$DEST_DIR/xochiquetzal_windows.exe"
chmod +x "$DEST_DIR/xochiquetzal_linux"

FECHA_ISO="$(date -Iseconds)"
{
    echo "version: $VERSION"
    echo "fecha: $FECHA_ISO"
    echo "nota: $NOTA"
    echo "tamanos:"
    wc -c "$DEST_DIR/xochiquetzal.hu" \
          "$DEST_DIR/xochiquetzal_linux.asm" \
          "$DEST_DIR/xochiquetzal_windows.asm" \
          "$DEST_DIR/xochiquetzal_linux" \
          "$DEST_DIR/xochiquetzal_windows.exe"
    echo "sha256:"
    (cd "$DEST_DIR" && sha256sum xochiquetzal.hu xochiquetzal_linux.asm xochiquetzal_windows.asm xochiquetzal_linux xochiquetzal_windows.exe)
} > "$DEST_DIR/VERSION.txt"

echo "$VERSION" > "$VER_DIR/ACTUAL"

cp "$TMP/e2" "$XOCHI_DIR/xochiquetzal_bin"
chmod +x "$XOCHI_DIR/xochiquetzal_bin"
cp "$TMP/e2.exe" "$XOCHI_DIR/xochiquetzal.exe"

echo "=== Versión $VERSION archivada en $DEST_DIR ==="
