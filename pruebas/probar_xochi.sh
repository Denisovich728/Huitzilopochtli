#!/usr/bin/env bash
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
cd "$RAIZ"

LIB_KERNEL32="/usr/lib/wine/x86_64-windows/libkernel32.a"
VER_ACTUAL="$(cat xochiquetzal/versiones/ACTUAL)"
BASE_ASM="xochiquetzal/versiones/$VER_ACTUAL/xochiquetzal_linux.asm"

rm -rf /tmp/huitzi_test
mkdir -p /tmp/huitzi_test

echo "=== 1. Arranque de Xochiquetzal desde ASM archivado ($VER_ACTUAL) -> Etapa 1 ==="
nasm -f elf64 "$BASE_ASM" -o /tmp/huitzi_test/base.o
ld -s /tmp/huitzi_test/base.o -o /tmp/huitzi_test/xochi_base

/tmp/huitzi_test/xochi_base xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/xochi_e1.asm linux-x64
nasm -f elf64 /tmp/huitzi_test/xochi_e1.asm -o /tmp/huitzi_test/xochi_e1.o
ld -s /tmp/huitzi_test/xochi_e1.o -o /tmp/huitzi_test/xochi_e1

/tmp/huitzi_test/xochi_base xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/xochi_e1_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/xochi_e1_win.asm -o /tmp/huitzi_test/xochi_e1_win.obj
lld-link /tmp/huitzi_test/xochi_e1_win.obj \
    /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" \
    /out:/tmp/huitzi_test/xochi_e1.exe
echo "[PASS] Etapa 1 compilada para Linux y Windows desde $VER_ACTUAL."

echo "=== 2. Autocompilación (Etapa 1 -> Etapa 2 -> Etapa 3 idénticas byte a byte) ==="
timeout 10 /tmp/huitzi_test/xochi_e1 xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/etapa2.asm linux-x64
nasm -f elf64 /tmp/huitzi_test/etapa2.asm -o /tmp/huitzi_test/etapa2.o
ld -s /tmp/huitzi_test/etapa2.o -o /tmp/huitzi_test/etapa2

timeout 10 /tmp/huitzi_test/etapa2 xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/etapa3.asm linux-x64
nasm -f elf64 /tmp/huitzi_test/etapa3.asm -o /tmp/huitzi_test/etapa3.o
ld -s /tmp/huitzi_test/etapa3.o -o /tmp/huitzi_test/etapa3

cmp -s /tmp/huitzi_test/etapa2.asm /tmp/huitzi_test/etapa3.asm
cmp -s /tmp/huitzi_test/etapa2 /tmp/huitzi_test/etapa3
echo "[PASS-SELFHOST] Etapa 2 y Etapa 3 son IDENTICAS byte a byte ($(wc -c < /tmp/huitzi_test/etapa3) bytes)!"

XOCHI="/tmp/huitzi_test/etapa2"

echo "=== 3. Ejemplos básicos 01..08 en linux-x64 y windows-x64 ==="
EJEMPLOS=(
    "01_hola_mundo.hu"
    "02_variables_aritmetica.hu"
    "03_condicionales.hu"
    "04_ciclo_mientras.hu"
    "05_funciones_recursion.hu"
    "06_punteros_arreglos.hu"
    "08_bits_operaciones.hu"
)

for ej in "${EJEMPLOS[@]}"; do
    base="${ej%.hu}"
    src="ejemplos/$ej"

    "$XOCHI" "$src" "/tmp/huitzi_test/${base}_lin.asm" linux-x64
    nasm -f elf64 "/tmp/huitzi_test/${base}_lin.asm" -o "/tmp/huitzi_test/${base}_lin.o"
    ld -s "/tmp/huitzi_test/${base}_lin.o" -o "/tmp/huitzi_test/${base}_lin"
    out_lin="$(timeout 5 "/tmp/huitzi_test/${base}_lin")"

    "$XOCHI" "$src" "/tmp/huitzi_test/${base}_win.asm" windows-x64
    nasm -f win64 "/tmp/huitzi_test/${base}_win.asm" -o "/tmp/huitzi_test/${base}_win.obj"
    lld-link "/tmp/huitzi_test/${base}_win.obj" \
        /subsystem:console /entry:mainCRTStartup \
        "$LIB_KERNEL32" \
        /out:"/tmp/huitzi_test/${base}_win.exe"
    out_win="$(timeout 10 env WINEDEBUG=-all wine "/tmp/huitzi_test/${base}_win.exe" | tr -d '\r')"

    if [[ "$out_lin" != "$out_win" ]]; then
        echo "FALLO en $ej:"
        echo "  Linux:   [$out_lin]"
        echo "  Windows: [$out_win]"
        exit 1
    fi
    echo "[PASS] $ej -> $out_lin"
done

WINEDEBUG=-all wine /tmp/huitzi_test/xochi_e1.exe ejemplos/01_hola_mundo.hu /tmp/huitzi_test/x_win_self.asm windows-x64
diff -u /tmp/huitzi_test/01_hola_mundo_win.asm /tmp/huitzi_test/x_win_self.asm
echo "[PASS-XOCHI] xochi_e1.exe compiló 01_hola_mundo.hu bajo Wine idéntico a Linux."

echo "=== 4. La Purga y equivalencia --sin-optimizar (09_modulo_y_purga.hu) ==="
"$XOCHI" ejemplos/09_modulo_y_purga.hu /tmp/huitzi_test/x_09_opt.asm linux-x64
if grep -qE "hu_privada_sin_uso|glob_SIN_USO" /tmp/huitzi_test/x_09_opt.asm; then
    echo "FALLO La Purga: sobrevivió símbolo sin uso en 09_modulo_y_purga.hu"
    exit 1
fi
nasm -f elf64 /tmp/huitzi_test/x_09_opt.asm -o /tmp/huitzi_test/x_09_opt.o
ld -s /tmp/huitzi_test/x_09_opt.o -o /tmp/huitzi_test/x_09_opt
out_09_opt="$(timeout 5 /tmp/huitzi_test/x_09_opt)"

"$XOCHI" ejemplos/09_modulo_y_purga.hu /tmp/huitzi_test/x_09_noopt.asm --sin-optimizar
nasm -f elf64 /tmp/huitzi_test/x_09_noopt.asm -o /tmp/huitzi_test/x_09_noopt.o
ld -s /tmp/huitzi_test/x_09_noopt.o -o /tmp/huitzi_test/x_09_noopt
out_09_noopt="$(timeout 5 /tmp/huitzi_test/x_09_noopt)"

if [[ "$out_09_opt" != "$out_09_noopt" ]]; then
    echo "FALLO equivalencia opt vs --sin-optimizar en 09_modulo_y_purga.hu"
    exit 1
fi
echo "[PASS-PURGA] 09_modulo_y_purga.hu -> $out_09_opt (hu_privada_sin_uso y glob_SIN_USO purgados)"

echo "=== 5. Lectura de teclado + matemática (calculadora_teclado.hu) ==="
"$XOCHI" pruebas/calculadora_teclado.hu /tmp/huitzi_test/calc_lin.asm linux-x64
nasm -f elf64 /tmp/huitzi_test/calc_lin.asm -o /tmp/huitzi_test/calc_lin.o
ld -s /tmp/huitzi_test/calc_lin.o -o /tmp/huitzi_test/calc_lin
out_calc_lin="$(printf 'Denis\n20\n6\n3.5\n' | /tmp/huitzi_test/calc_lin)"

"$XOCHI" pruebas/calculadora_teclado.hu /tmp/huitzi_test/calc_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/calc_win.asm -o /tmp/huitzi_test/calc_win.obj
lld-link /tmp/huitzi_test/calc_win.obj \
    /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" \
    /out:/tmp/huitzi_test/calc_win.exe
out_calc_win="$(printf 'Denis\n20\n6\n3.5\n' | WINEDEBUG=-all wine /tmp/huitzi_test/calc_win.exe | tr -d '\r')"

if [[ "$out_calc_lin" != "$out_calc_win" ]]; then
    echo "FALLO en calculadora_teclado.hu:"
    echo "Linux:"
    echo "$out_calc_lin"
    echo "Windows:"
    echo "$out_calc_win"
    exit 1
fi
echo "$out_calc_lin"
echo "[PASS] calculadora_teclado.hu idéntico en Linux y Windows."

echo "=== 6. Teclado sin espera y dormir_ms (21_teclado_sin_espera.hu) ==="
printf 'abq' > /tmp/huitzi_test/teclas.txt
for so in linux windows; do
    out="/tmp/huitzi_test/t21_${so}"
    "$XOCHI" ejemplos/21_teclado_sin_espera.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out" < /tmp/huitzi_test/teclas.txt)"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" < /tmp/huitzi_test/teclas.txt | tr -d '\r')"
    fi
    esperado=$'Presiona teclas (q para salir)\nCodigo de tecla: 97\nCodigo de tecla: 98\nAdios'
    if [[ "$res" != "$esperado" ]]; then
        echo "FALLO 21 ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 21_teclado_sin_espera.hu ($so)"
done

echo "=== 7. sistema (22) y operadores de bits (23) ==="
for so in linux windows; do
    for ej in 22_sistema 23_operadores; do
        out="/tmp/huitzi_test/${ej}_${so}"
        "$XOCHI" "ejemplos/$ej.hu" "$out.asm" $so-x64
        rc=0
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(HU_SALUDO=hola timeout 20 "$out")" || rc=$?
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                "$LIB_KERNEL32" /out:"$out.exe"
            res="$(HU_SALUDO=hola WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')" || rc=$?
        fi
        if [[ $ej == 22_sistema ]]; then
            esperado=$'3000\nsaludo=hola\nvacia=[]'
            esperado_rc=7
        else
            esperado='5 421 90 90 660 10 -4 160 163 92 736 23 17 impar'
            esperado_rc=0
        fi
        if [[ "$res" != "$esperado" || $rc != "$esperado_rc" ]]; then
            echo "FALLO $ej ($so) rc=$rc: [$res]"
            exit 1
        fi
        echo "[PASS] $ej.hu ($so)"
    done
done

echo "=== 8. Punto flotante real64 (24_reales.hu) y errores de tipos ==="
for so in linux windows; do
    out="/tmp/huitzi_test/24_reales_${so}"
    "$XOCHI" ejemplos/24_reales.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
    fi
    if [[ "$res" != '19.634954 9.0 2.25 4.75 -4.75 4 1.5e+13 inf rango' ]]; then
        echo "FALLO 24_reales ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 24_reales.hu ($so)"
done
for linea in 'variable a: ent64 = 1.5;' 'variable a: real64 = 1.0; variable b: ent64 = 2; a = a + b;' \
             'variable a: real64 = 1.0; a %= 2;' 'variable a: real64 = 1.0; si a:\n        retornar 1;'; do
    printf 'codice<tenoch.consola>;\n\nfuncion principal() -> ent64:\n    %b\n    retornar 0;\n' "$linea" > /tmp/huitzi_test/mal.hu
    if "$XOCHI" /tmp/huitzi_test/mal.hu /tmp/huitzi_test/mal.asm >/dev/null 2>&1; then
        echo "FALLO: debió rechazar: $linea"
        exit 1
    fi
done
echo "[PASS] los errores de tipos entre ent64 y real64 se rechazan"

echo "=== 9. Tipos, para, mate, memoria y al_salir (11, 15, 16, 25, 26) ==="
for so in linux windows; do
    for ej in 11_para_rangos 15_punto_flotante 25_tipos_para_mate 16_arena_y_al_salir 26_64bits_potencia_memoria; do
        out="/tmp/huitzi_test/${ej}_${so}"
        "$XOCHI" "ejemplos/$ej.hu" "$out.asm" $so-x64
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(timeout 20 "$out")"
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                "$LIB_KERNEL32" /out:"$out.exe"
            res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
        fi
        case $ej in
            11_*) esperado='0..10 = 45, 1..=10 = 55' ;;
            15_*) esperado='Area = 19.634954, H = 5.0' ;;
            25_*) esperado='promedio = 3500.0, nat8 250+10 = 4, mayor = 10, diagonal = 1.414214' ;;
            16_*) esperado=$'Dato en arena listo\n1. Saliendo de principal\n2. Arena liberada' ;;
            26_*) esperado='a + a = 4000000000, en ent32 = -294967296, 2^40 = 1099511627776, raiz con potencia = 1.414214, suma = 328350' ;;
        esac
        if [[ "$res" != "$esperado" ]]; then
            echo "FALLO $ej ($so): [$res]"
            exit 1
        fi
        echo "[PASS] $ej.hu ($so)"
    done
done
for linea in 'variable a: nat8 = 256;' 'variable a: ent64 = 1; variable b: ent32 = a;' \
             'variable a: nat64 = 1; variable b: ent32 = 2; variable c: ent64 = a + b;' \
             'para i en 10:\n        retornar 1;'; do
    printf 'funcion principal() -> ent64:\n    %b\n    retornar 0;\n' "$linea" > /tmp/huitzi_test/mal.hu
    if "$XOCHI" /tmp/huitzi_test/mal.hu /tmp/huitzi_test/mal.asm >/dev/null 2>&1; then
        echo "FALLO: debió rechazar: $linea"
        exit 1
    fi
done
echo "[PASS] los errores de tamaño, signo y para se rechazan"

echo "=== 10. Identificadores y palabras clave en español UTF-8 (27_espanol_utf8) ==="
for so in linux windows; do
    out="/tmp/huitzi_test/27_espanol_utf8_${so}"
    "$XOCHI" ejemplos/27_espanol_utf8.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
    fi
    if [[ "$res" != 'Año 2033: cálculo rápido en español' ]]; then
        echo "FALLO 27_espanol_utf8 ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 27_espanol_utf8.hu ($so)"
done
for bad_src in 'variable x¿y: ent64 = 1;' 'variable x×y: ent64 = 1;'; do
    printf 'función principal() -> ent64:\n    %s\n    retornar 0;\n' "$bad_src" > /tmp/huitzi_test/mal_utf8.hu
    if "$XOCHI" /tmp/huitzi_test/mal_utf8.hu /tmp/huitzi_test/mal_utf8.asm >/dev/null 2>&1; then
        echo "FALLO: debió rechazar símbolo no válido: $bad_src"
        exit 1
    fi
done
echo "[PASS] símbolos UTF-8 no alfabéticos (¿, ×) se rechazan"

echo "=== 11. Estructuras y métodos ligados a tipos (07, 13, 28) ==="
for so in linux windows; do
    for ej in 07_estructura_fija 13_metodos_estructuras 28_estructuras_completo; do
        out="/tmp/huitzi_test/${ej}_${so}"
        "$XOCHI" "ejemplos/$ej.hu" "$out.asm" $so-x64
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(timeout 20 "$out")"
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                "$LIB_KERNEL32" /out:"$out.exe"
            res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
        fi
        case $ej in
            07_*) esperado='Token: funcion en linea 12' ;;
            13_*) esperado='Magnitud^2 = 50' ;;
            28_*) esperado='cab=10000000049 origen=30.0 p=6.5 arr=16.0' ;;
        esac
        if [[ "$res" != "$esperado" ]]; then
            echo "FALLO $ej ($so): [$res]"
            exit 1
        fi
        echo "[PASS] $ej.hu ($so)"
    done
done

echo "=== 12. Constantes globales, optimizaciones y snake-v2 (29, snake-v2) ==="
for so in linux windows; do
    out="/tmp/huitzi_test/29_const_opt_${so}"
    "$XOCHI" ejemplos/29_constantes_y_optimizacion.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
    fi
    if [[ "$res" != 'acc=50 d=17 s=55 m=50017' ]]; then
        echo "FALLO 29_constantes_y_optimizacion ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 29_constantes_y_optimizacion.hu ($so)"
done
printf 'constante K: ent64 = 5;\nfuncion principal() -> ent64:\n    K = 6;\n    retornar 0;\n' > /tmp/huitzi_test/mal_cglob.hu
if "$XOCHI" /tmp/huitzi_test/mal_cglob.hu /tmp/huitzi_test/mal_cglob.asm >/dev/null 2>&1; then
    echo "FALLO: debió rechazar reasignación a constante global"
    exit 1
fi
echo "[PASS] reasignación a constante global rechazada"

echo "=== 13. ASM comentado y guía completa (30_guia_completa) ==="
for so in linux windows; do
    out="/tmp/huitzi_test/30_guia_${so}"
    "$XOCHI" ejemplos/30_guia_completa.hu "$out.asm" $so-x64
    if ! grep -q "    ; L[0-9]\+:" "$out.asm"; then
        echo "FALLO: el ASM de 30_guia_completa ($so) no contiene comentarios '; L'"
        exit 1
    fi
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
    fi
    esperado=$'Tonatiuh (2026): promedio=85.0 [aprobado]\nmejor=95 bono=5.0'
    if [[ "$res" != "$esperado" ]]; then
        echo "FALLO 30_guia_completa ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 30_guia_completa.hu ($so) con ASM comentado"
done

echo "=== 14. Módulos propios, 10 parámetros (SysV/Win64) y FFI (31) ==="
for so in linux windows; do
    out="/tmp/huitzi_test/31_mod_ffi_${so}"
    "$XOCHI" ejemplos/31_modulos_ffi_params.hu "$out.asm" $so-x64
    if grep -qE "privada_oculta|funcion_no_llamada" "$out.asm"; then
        echo "FALLO La Purga entre módulos/FFI ($so)"
        exit 1
    fi
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            "$LIB_KERNEL32" /out:"$out.exe"
        res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
    fi
    if [[ "$res" != 's8=36 s10=65 l10=55' ]]; then
        echo "FALLO 31_modulos_ffi_params ($so): [$res]"
        exit 1
    fi
    echo "[PASS] 31_modulos_ffi_params.hu ($so)"
done
printf 'codice<pruebas.mod_mate_extra>;\nfuncion principal() -> ent64:\n    retornar mod_mate_extra.privada_oculta(1);\n' > /tmp/huitzi_test/_test_priv.hu
if "$XOCHI" /tmp/huitzi_test/_test_priv.hu /tmp/huitzi_test/priv.asm linux-x64 >/dev/null 2>&1; then
    echo "FALLO: debió rechazar llamada a función privada de módulo"
    exit 1
fi
echo "[PASS] visibilidad privada de módulo respetada"

printf 'codice<tenoch.consola>;\nexterna funcion GetCurrentProcessId() -> ent64;\nfuncion principal() -> ent64:\n    variable pid: ent64 = GetCurrentProcessId();\n    si pid > 0:\n        consola.escribir("FFI_OK\\n");\n    retornar 0;\n' > /tmp/huitzi_test/ffi_win.hu
"$XOCHI" /tmp/huitzi_test/ffi_win.hu /tmp/huitzi_test/ffi_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/ffi_win.asm -o /tmp/huitzi_test/ffi_win.obj
lld-link /tmp/huitzi_test/ffi_win.obj /subsystem:console /entry:mainCRTStartup "$LIB_KERNEL32" /out:/tmp/huitzi_test/ffi_win.exe
res_ffi="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/ffi_win.exe | tr -d '\r')"
if [[ "$res_ffi" != 'FFI_OK' ]]; then
    echo "FALLO FFI Windows: [$res_ffi]"
    exit 1
fi
echo "[PASS] FFI externa funcion GetCurrentProcessId() bajo Wine"

echo "=== 15. Enumeraciones, segun, union, bitfields y punteros a función (12, 14, 18) ==="
for so in linux windows; do
    for ej in 12_segun_enumeracion 14_empaquetada_bitfields_union 18_punteros_funcion; do
        out="/tmp/huitzi_test/${ej}_${so}"
        "$XOCHI" "ejemplos/$ej.hu" "$out.asm" $so-x64
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(timeout 20 "$out")"
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                "$LIB_KERNEL32" /out:"$out.exe"
            res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" | tr -d '\r')"
        fi
        case $ej in
            12_*) esperado='Estado: activo' ;;
            14_*) esperado='Cabecera tipo: 3, byte[0] union: 24' ;;
            18_*) esperado='r1 = 12, r2 = 36' ;;
        esac
        if [[ "$res" != "$esperado" ]]; then
            echo "FALLO $ej ($so): [$res]"
            exit 1
        fi
        echo "[PASS] $ej.hu ($so)"
    done
done

echo "=== 16. Códice GUI uxmal (32_ventana_uxmal en Linux X11 y enlace Win32) ==="
if [[ -n "${DISPLAY:-}" ]]; then
    ./xochi compilemos ejemplos/32_ventana_uxmal.hu -o /tmp/huitzi_test/32_uxmal_lin
    res_ux="$(UXMAL_TEST=1 timeout 10 /tmp/huitzi_test/32_uxmal_lin)"
    if [[ "$res_ux" != 'UXMAL_OK' ]]; then
        echo "FALLO 32_ventana_uxmal (linux): [$res_ux]"
        exit 1
    fi
    echo "[PASS] 32_ventana_uxmal.hu (linux X11)"
else
    echo "[SKIP] 32_ventana_uxmal.hu (sin DISPLAY)"
fi
printf 'codice<uxmal.ventana_win>;\nfuncion principal() -> ent64:\n    si ventana_win.abrir("Test", 320, 200):\n        ventana_win.limpiar(ventana_win.color(0, 0, 0));\n        ventana_win.presentar();\n        ventana_win.cerrar();\n    retornar 0;\n' > /tmp/huitzi_test/test_ux_win.hu
"$XOCHI" /tmp/huitzi_test/test_ux_win.hu /tmp/huitzi_test/test_ux_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/test_ux_win.asm -o /tmp/huitzi_test/test_ux_win.obj
lld-link /tmp/huitzi_test/test_ux_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /usr/lib/wine/x86_64-windows/libuser32.a /usr/lib/wine/x86_64-windows/libgdi32.a \
    /out:/tmp/huitzi_test/test_ux_win.exe
echo "[PASS] uxmal.ventana_win compila y enlaza para windows-x64 (Win32 + GDI32)"

echo "=== 17. Códice de red chichen (33_red_chichen en Linux y Winsock2 en Windows) ==="
./xochi compilemos ejemplos/33_red_chichen.hu -o /tmp/huitzi_test/33_red_lin
res_red_lin="$(timeout 10 /tmp/huitzi_test/33_red_lin)"
if [[ "$res_red_lin" != 'Hola desde Chichen!' ]]; then
    echo "FALLO 33_red_chichen (linux): [$res_red_lin]"
    exit 1
fi
echo "[PASS] 33_red_chichen.hu (linux POSIX sockets)"
sed 's/chichen\.red/chichen.red_win/; s/red\./red_win./g; s/18421/18422/' ejemplos/33_red_chichen.hu > /tmp/huitzi_test/test_red_win.hu
"$XOCHI" /tmp/huitzi_test/test_red_win.hu /tmp/huitzi_test/test_red_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/test_red_win.asm -o /tmp/huitzi_test/test_red_win.obj
lld-link /tmp/huitzi_test/test_red_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /usr/lib/wine/x86_64-windows/libws2_32.a \
    /out:/tmp/huitzi_test/test_red_win.exe
res_red_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/test_red_win.exe | tr -d '\r')"
if [[ "$res_red_win" != 'Hola desde Chichen!' ]]; then
    echo "FALLO chichen.red_win (windows): [$res_red_win]"
    exit 1
fi
echo "[PASS] chichen.red_win (windows-x64 Winsock2 bajo Wine)"

printf 'codice<tenoch.consola>;\ncodice<chichen.red>;\nfuncion principal() -> ent64:\n    red.iniciar();\n    variable s: ent64 = red.udp_abrir(18432);\n    variable c: ent64 = red.udp_abrir(0);\n    red.establecer_timeout(s, 1000);\n    red.udp_enviar_texto(c, "127.0.0.1", 18432, "UDP_OK");\n    variable b: carac[32];\n    red.udp_recibir(s, dir(b), 32);\n    variable ip: carac[32];\n    si red.resolver("127.0.0.1", dir(ip)) && red.ahora_ms() >= 0:\n        consola.escribir(dir(b));\n        consola.escribir(" ");\n        consola.escribir(dir(ip));\n        consola.escribir("\\n");\n    red.cerrar(c);\n    red.cerrar(s);\n    red.finalizar();\n    retornar 0;\n' > /tmp/huitzi_test/test_udp_lin.hu
./xochi compilemos /tmp/huitzi_test/test_udp_lin.hu -o /tmp/huitzi_test/test_udp_lin
res_udp_lin="$(timeout 10 /tmp/huitzi_test/test_udp_lin)"
if [[ "$res_udp_lin" != 'UDP_OK 127.0.0.1' ]]; then
    echo "FALLO UDP/resolver/ahora_ms (linux): [$res_udp_lin]"
    exit 1
fi
echo "[PASS] chichen.red UDP + timeout + DNS + ahora_ms (linux)"

sed 's/chichen\.red/chichen.red_win/; s/red\./red_win./g; s/18432/18433/' /tmp/huitzi_test/test_udp_lin.hu > /tmp/huitzi_test/test_udp_win.hu
"$XOCHI" /tmp/huitzi_test/test_udp_win.hu /tmp/huitzi_test/test_udp_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/test_udp_win.asm -o /tmp/huitzi_test/test_udp_win.obj
lld-link /tmp/huitzi_test/test_udp_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /usr/lib/wine/x86_64-windows/libws2_32.a \
    /out:/tmp/huitzi_test/test_udp_win.exe
res_udp_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/test_udp_win.exe | tr -d '\r')"
if [[ "$res_udp_win" != 'UDP_OK 127.0.0.1' ]]; then
    echo "FALLO UDP/resolver/ahora_ms (windows): [$res_udp_win]"
    exit 1
fi
echo "[PASS] chichen.red_win UDP + timeout + DNS + ahora_ms (windows-x64 bajo Wine)"

./xochi compilemos ejemplos/42_chichen_udp_https.hu -o /tmp/huitzi_test/42_tls_lin
echo "[PASS] 42_chichen_udp_https.hu (chichen.tls + libssl) compila y enlaza en Linux"

echo "=== 18. Códice de multihilos chacmultun (41_hilos_chacmultun en Linux y Windows) ==="
./xochi compilemos ejemplos/41_hilos_chacmultun.hu -o /tmp/huitzi_test/41_hilos_lin
res_thr_lin="$(timeout 10 /tmp/huitzi_test/41_hilos_lin)"
if [[ "$res_thr_lin" != 'total=100000 ret=10 nucleos_ok=1' ]]; then
    echo "FALLO 41_hilos_chacmultun (linux): [$res_thr_lin]"
    exit 1
fi
echo "[PASS] 41_hilos_chacmultun.hu (linux pthread)"
sed 's/chacmultun\.hilos/chacmultun.hilos_win/; s/hilos\./hilos_win./g' ejemplos/41_hilos_chacmultun.hu > /tmp/huitzi_test/test_thr_win.hu
"$XOCHI" /tmp/huitzi_test/test_thr_win.hu /tmp/huitzi_test/test_thr_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/test_thr_win.asm -o /tmp/huitzi_test/test_thr_win.obj
lld-link /tmp/huitzi_test/test_thr_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /out:/tmp/huitzi_test/test_thr_win.exe
res_thr_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/test_thr_win.exe | tr -d '\r')"
if [[ "$res_thr_win" != 'total=100000 ret=10 nucleos_ok=1' ]]; then
    echo "FALLO chacmultun.hilos_win (windows): [$res_thr_win]"
    exit 1
fi
echo "[PASS] chacmultun.hilos_win (windows-x64 CreateThread + CRITICAL_SECTION bajo Wine)"

echo "=== 19. Fase 4: tenoch.texto, archivo.verificalo/borralo, asm y códice texcoco ==="
./xochi compilemos ejemplos/44_tenoch_texto_archivo_asm.hu -o /tmp/huitzi_test/44_ej_lin
res_ej44_lin="$(timeout 10 /tmp/huitzi_test/44_ej_lin)"
esperado_44=$'Longitud: 24\nBuscar \'Huitzi\': 9\nComparar igual: 0\nTexto -> ent: -429\nEnt -> texto: 2026\nExiste antes: 1\nExiste despues: 0\nASM ok'
if [[ "$res_ej44_lin" != "$esperado_44" ]]; then
    echo "FALLO 44_tenoch_texto_archivo_asm (linux): [$res_ej44_lin]"
    exit 1
fi
echo "[PASS] 44_tenoch_texto_archivo_asm.hu (linux)"

sed 's|/tmp/huitzi_ej44.tmp|huitzi_ej44_win.tmp|' ejemplos/44_tenoch_texto_archivo_asm.hu > /tmp/huitzi_test/44_ej_win.hu
"$XOCHI" /tmp/huitzi_test/44_ej_win.hu /tmp/huitzi_test/44_ej_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/44_ej_win.asm -o /tmp/huitzi_test/44_ej_win.obj
lld-link /tmp/huitzi_test/44_ej_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /out:/tmp/huitzi_test/44_ej_win.exe
res_ej44_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/44_ej_win.exe | tr -d '\r')"
if [[ "$res_ej44_win" != "$esperado_44" ]]; then
    echo "FALLO 44_tenoch_texto_archivo_asm (windows): [$res_ej44_win]"
    exit 1
fi
echo "[PASS] 44_tenoch_texto_archivo_asm.hu (windows-x64 bajo Wine)"

./xochi compilemos ejemplos/45_texcoco_datos_json.hu -o /tmp/huitzi_test/45_ej_lin
res_ej45_lin="$(timeout 10 /tmp/huitzi_test/45_ej_lin)"
esperado_45=$'Lista[1]=20 len=3\nMapa ciudad=1325 tiene_v=1\nJSON proyecto=Huitzilopochtli version=17 activo=1 codex1=texcoco'
if [[ "$res_ej45_lin" != "$esperado_45" ]]; then
    echo "FALLO 45_texcoco_datos_json (linux): [$res_ej45_lin]"
    exit 1
fi
echo "[PASS] 45_texcoco_datos_json.hu (linux)"

"$XOCHI" ejemplos/45_texcoco_datos_json.hu /tmp/huitzi_test/45_ej_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/45_ej_win.asm -o /tmp/huitzi_test/45_ej_win.obj
lld-link /tmp/huitzi_test/45_ej_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /out:/tmp/huitzi_test/45_ej_win.exe
res_ej45_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/45_ej_win.exe | tr -d '\r')"
if [[ "$res_ej45_win" != "$esperado_45" ]]; then
    echo "FALLO 45_texcoco_datos_json (windows): [$res_ej45_win]"
    exit 1
fi
echo "[PASS] 45_texcoco_datos_json.hu (windows-x64 bajo Wine)"

echo "=== 20. Fase 5 (v1.0): Protocolo Tezcatlipoca y servidor LSP Tzitzimime ==="
./xochi compilemos ejemplos/46_pruebas_tezcatlipoca.hu -o /tmp/huitzi_test/46_ej_lin
res_ej46_lin="$(timeout 10 /tmp/huitzi_test/46_ej_lin)"
echo "$res_ej46_lin" | grep -q 'Resumen: 6/6 pruebas pasadas (0 fallos)' || {
    echo "FALLO 46_pruebas_tezcatlipoca (linux): [$res_ej46_lin]"
    exit 1
}
echo "[PASS] 46_pruebas_tezcatlipoca.hu (linux)"

"$XOCHI" ejemplos/46_pruebas_tezcatlipoca.hu /tmp/huitzi_test/46_ej_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/46_ej_win.asm -o /tmp/huitzi_test/46_ej_win.obj
lld-link /tmp/huitzi_test/46_ej_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /out:/tmp/huitzi_test/46_ej_win.exe
res_ej46_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/46_ej_win.exe | tr -d '\r')"
echo "$res_ej46_win" | grep -q 'Resumen: 6/6 pruebas pasadas (0 fallos)' || {
    echo "FALLO 46_pruebas_tezcatlipoca (windows): [$res_ej46_win]"
    exit 1
}
echo "[PASS] 46_pruebas_tezcatlipoca.hu (windows-x64 bajo Wine)"

python3 - <<'PY'
import json, os, subprocess, sys

def send(proc, obj):
    b = json.dumps(obj).encode("utf-8")
    proc.stdin.write(f"Content-Length: {len(b)}\r\n\r\n".encode("ascii") + b)
    proc.stdin.flush()

def recv(proc):
    hdrs = {}
    while True:
        line = proc.stdout.readline()
        if not line or line in (b"\r\n", b"\n"):
            break
        k, v = line.decode("utf-8").split(":", 1)
        hdrs[k.strip().lower()] = v.strip()
    n = int(hdrs["content-length"])
    return json.loads(proc.stdout.read(n).decode("utf-8"))

proc = subprocess.Popen(
    ["./tzitzimime"],
    stdin=subprocess.PIPE,
    stdout=subprocess.PIPE,
    stderr=subprocess.PIPE,
)
uri = "file://" + os.path.abspath("ejemplos/46_pruebas_tezcatlipoca.hu")
send(proc, {"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}})
r1 = recv(proc)
assert r1["result"]["serverInfo"]["name"] == "tzitzimime", r1
send(proc, {"jsonrpc": "2.0", "method": "initialized", "params": {}})

with open("ejemplos/46_pruebas_tezcatlipoca.hu", "r", encoding="utf-8") as f:
    src_ok = f.read()
send(proc, {"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": uri, "languageId": "huitzilopochtli", "version": 1, "text": src_ok}}})
d1 = recv(proc)
assert d1["method"] == "textDocument/publishDiagnostics" and d1["params"]["diagnostics"] == [], d1

send(proc, {"jsonrpc": "2.0", "id": 2, "method": "textDocument/completion", "params": {"textDocument": {"uri": uri}, "position": {"line": 10, "character": 25}}})
r2 = recv(proc)
assert any(item["label"] == "funcion" for item in r2["result"]), r2

send(proc, {"jsonrpc": "2.0", "id": 3, "method": "textDocument/hover", "params": {"textDocument": {"uri": uri}, "position": {"line": 7, "character": 2}}})
r3 = recv(proc)
assert r3["result"] is not None and "función" in r3["result"]["contents"]["value"], r3

send(proc, {"jsonrpc": "2.0", "id": 4, "method": "textDocument/documentSymbol", "params": {"textDocument": {"uri": uri}}})
r4 = recv(proc)
assert any(s["name"] == "principal" for s in r4["result"]), r4

send(proc, {"jsonrpc": "2.0", "method": "textDocument/didChange", "params": {"textDocument": {"uri": uri, "version": 2}, "contentChanges": [{"text": "funcion principal() -> ent64:\n    retornar ???;\n"}]}})
d2 = recv(proc)
assert len(d2["params"]["diagnostics"]) >= 1, d2

send(proc, {"jsonrpc": "2.0", "id": 5, "method": "shutdown", "params": {}})
r5 = recv(proc)
assert r5["result"] is None, r5
send(proc, {"jsonrpc": "2.0", "method": "exit", "params": {}})
rc = proc.wait(timeout=5)
assert rc == 0, rc
print("[PASS] tzitzimime LSP (initialize, diagnostics, completion, hover, symbols, shutdown)")
PY

if command -v node >/dev/null 2>&1; then
    node - <<'JS'
const assert = require("assert");
const Module = require("module");
const path = require("path");
const fs = require("fs");

const diagEvents = [];
const handlers = {};
let completionProvider = null;
let hoverProvider = null;
let symbolProvider = null;

const vscodeMock = {
    Uri: {
        file: (p) => ({ fsPath: p, toString: () => "file://" + p }),
        parse: (u) => ({ toString: () => u }),
    },
    Range: class { constructor(sl, sc, el, ec) { this.start = { line: sl, character: sc }; this.end = { line: el, character: ec }; } },
    Diagnostic: class { constructor(range, message, severity) { this.range = range; this.message = message; this.severity = severity; } },
    DiagnosticSeverity: { Error: 0 },
    CompletionItem: class { constructor(label, kind) { this.label = label; this.kind = kind; } },
    CompletionItemKind: { Function: 2, Module: 8, Keyword: 13, TypeParameter: 24, Text: 0 },
    Hover: class { constructor(contents) { this.contents = contents; } },
    MarkdownString: class { constructor(value) { this.value = value; } },
    DocumentSymbol: class { constructor(name, detail, kind, range, selRange) { this.name = name; this.kind = kind; this.range = range; } },
    SymbolKind: { Function: 11, Struct: 22, Enum: 9, Variable: 12, Constant: 13, Object: 18 },
    workspace: {
        workspaceFolders: [{ uri: { fsPath: process.cwd(), toString: () => "file://" + process.cwd() } }],
        textDocuments: [],
        getConfiguration: () => ({ get: (k) => (k === "habilitarLsp" ? true : "") }),
        onDidOpenTextDocument: (fn) => { handlers.open = fn; return { dispose() {} }; },
        onDidChangeTextDocument: (fn) => { handlers.change = fn; return { dispose() {} }; },
        onDidSaveTextDocument: (fn) => { handlers.save = fn; return { dispose() {} }; },
        onDidCloseTextDocument: (fn) => { handlers.close = fn; return { dispose() {} }; },
    },
    languages: {
        createDiagnosticCollection: () => ({
            set: (uri, diags) => diagEvents.push({ uri: uri.toString(), diags }),
            delete: () => {},
            dispose: () => {},
        }),
        registerCompletionItemProvider: (_lang, prov) => { completionProvider = prov; return { dispose() {} }; },
        registerHoverProvider: (_lang, prov) => { hoverProvider = prov; return { dispose() {} }; },
        registerDocumentSymbolProvider: (_lang, prov) => { symbolProvider = prov; return { dispose() {} }; },
    },
    commands: { registerCommand: () => ({ dispose() {} }) },
};

const origLoad = Module._load;
Module._load = function (request, parent, isMain) {
    if (request === "vscode") return vscodeMock;
    return origLoad.apply(this, arguments);
};

const ext = require(path.resolve("extras/vscode-huitzilopochtli/extension.js"));

async function waitForCount(n) {
    for (let i = 0; i < 60; i++) {
        if (diagEvents.length >= n) return;
        await new Promise((r) => setTimeout(r, 100));
    }
    throw new Error(`Timeout waiting for diagEvents >= ${n} (got ${diagEvents.length})`);
}

(async () => {
    const ctx = { extensionPath: path.resolve("extras/vscode-huitzilopochtli"), subscriptions: [] };
    await ext.activate(ctx);

    const filePath = path.resolve("ejemplos/46_pruebas_tezcatlipoca.hu");
    const uriStr = "file://" + filePath;
    const textOk = fs.readFileSync(filePath, "utf8");
    const doc = {
        uri: { fsPath: filePath, toString: () => uriStr },
        languageId: "huitzilopochtli",
        version: 1,
        getText: () => textOk,
    };

    handlers.open(doc);
    await waitForCount(1);
    assert.strictEqual(diagEvents[diagEvents.length - 1].diags.length, 0);

    handlers.change({
        document: {
            uri: doc.uri,
            languageId: "huitzilopochtli",
            version: 2,
            getText: () => "funcion principal() -> ent64:\n    retornar ???;\n",
        },
    });
    await waitForCount(2);
    assert(diagEvents[diagEvents.length - 1].diags.length >= 1);

    handlers.open(doc);
    await waitForCount(3);

    const compItems = await completionProvider.provideCompletionItems({ uri: doc.uri }, { line: 10, character: 27 });
    assert(compItems.some((i) => i.label === "cuentaletra"));

    const hov = await hoverProvider.provideHover({ uri: doc.uri }, { line: 7, character: 2 });
    assert(hov && hov.contents.value.includes("función"));

    const syms = await symbolProvider.provideDocumentSymbols({ uri: doc.uri });
    assert(syms.some((s) => s.name === "principal"));

    await ext.deactivate();
    console.log("[PASS] extensión VS Code/Antigravity (extension.js + tzitzimime LSP)");
})().catch((err) => {
    console.error(err);
    process.exit(1);
});
JS
fi

echo "=== 21. Códice tepexi (SHA-256, PBKDF2, Base64, CSPRNG, ChaCha20-Poly1305) ==="
./xochi compilemos ejemplos/48_tepexi_cripto_aead.hu -o /tmp/huitzi_test/48_tepexi_lin
res_tep_lin="$(timeout 10 /tmp/huitzi_test/48_tepexi_lin)"
echo "$res_tep_lin" | grep -q 'B64: dGVwZXhp' && echo "$res_tep_lin" | grep -q 'AEAD_OK=1 rc=0' || {
    echo "FALLO 48_tepexi_cripto_aead (linux): [$res_tep_lin]"
    exit 1
}
echo "[PASS] 48_tepexi_cripto_aead.hu (linux)"

sed 's/tepexi\.azar/tepexi.azar_win/; s/azar\./azar_win./g' ejemplos/48_tepexi_cripto_aead.hu > /tmp/huitzi_test/48_tepexi_win.hu
"$XOCHI" /tmp/huitzi_test/48_tepexi_win.hu /tmp/huitzi_test/48_tepexi_win.asm windows-x64
nasm -f win64 /tmp/huitzi_test/48_tepexi_win.asm -o /tmp/huitzi_test/48_tepexi_win.obj
lld-link /tmp/huitzi_test/48_tepexi_win.obj /subsystem:console /entry:mainCRTStartup \
    "$LIB_KERNEL32" /usr/lib/wine/x86_64-windows/libbcrypt.a \
    /out:/tmp/huitzi_test/48_tepexi_win.exe
res_tep_win="$(WINEDEBUG=-all timeout 60 wine /tmp/huitzi_test/48_tepexi_win.exe | tr -d '\r')"
echo "$res_tep_win" | grep -q 'B64: dGVwZXhp' && echo "$res_tep_win" | grep -q 'AEAD_OK=1 rc=0' || {
    echo "FALLO 48_tepexi_cripto_aead (windows): [$res_tep_win]"
    exit 1
}
echo "[PASS] 48_tepexi_cripto_aead.hu (windows-x64 BCryptGenRandom bajo Wine)"
