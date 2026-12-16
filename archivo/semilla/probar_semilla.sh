#!/usr/bin/env bash
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
cd "$RAIZ"

mkdir -p /tmp/huitzi_test

echo "=== 1. Ensamblando semilla nativa Linux y Windows ==="
nasm -f elf64 semilla/semilla_linux.asm -o /tmp/huitzi_test/semilla_linux.o
ld /tmp/huitzi_test/semilla_linux.o -o semilla/semilla_linux

nasm -f win64 semilla/semilla_windows.asm -o /tmp/huitzi_test/semilla_windows.obj
lld-link /tmp/huitzi_test/semilla_windows.obj \
    /subsystem:console /entry:mainCRTStartup \
    /usr/lib/wine/x86_64-windows/libkernel32.a \
    /out:semilla/semilla_windows.exe

echo "OK: semilla_linux y semilla_windows.exe compiladas."

EJEMPLOS=(
    "01_hola_mundo.hu"
    "02_variables_aritmetica.hu"
    "03_condicionales.hu"
    "04_ciclo_mientras.hu"
    "05_funciones_recursion.hu"
    "06_punteros_arreglos.hu"
    "08_bits_operaciones.hu"
)

echo "=== 2. Probando ejemplos 01..05 en linux-x64 y windows-x64 ==="
for ej in "${EJEMPLOS[@]}"; do
    base="${ej%.hu}"
    src="ejemplos/$ej"

    # Linux
    ./semilla/semilla_linux "$src" -o "/tmp/huitzi_test/${base}_lin.asm" --destino=linux-x64
    nasm -f elf64 "/tmp/huitzi_test/${base}_lin.asm" -o "/tmp/huitzi_test/${base}_lin.o"
    ld "/tmp/huitzi_test/${base}_lin.o" -o "/tmp/huitzi_test/${base}_lin"
    out_lin="$("/tmp/huitzi_test/${base}_lin")"

    # Windows
    ./semilla/semilla_linux "$src" -o "/tmp/huitzi_test/${base}_win.asm" --destino=windows-x64
    nasm -f win64 "/tmp/huitzi_test/${base}_win.asm" -o "/tmp/huitzi_test/${base}_win.obj"
    lld-link "/tmp/huitzi_test/${base}_win.obj" \
        /subsystem:console /entry:mainCRTStartup \
        /usr/lib/wine/x86_64-windows/libkernel32.a \
        /out:"/tmp/huitzi_test/${base}_win.exe"
    out_win="$(WINEDEBUG=-all wine "/tmp/huitzi_test/${base}_win.exe" | tr -d '\r')"

    if [[ "$out_lin" != "$out_win" ]]; then
        echo "FALLO en $ej:"
        echo "  Linux:   [$out_lin]"
        echo "  Windows: [$out_win]"
        exit 1
    fi
    echo "[PASS] $ej -> $out_lin"
done

echo "=== 3. Probando lectura de teclado + matematica (calculadora_teclado.hu) ==="
./xochi ensamblemos ejemplos/calculadora_teclado.hu -o /tmp/huitzi_test/calc_lin.asm --destino=linux-x64
nasm -f elf64 /tmp/huitzi_test/calc_lin.asm -o /tmp/huitzi_test/calc_lin.o
ld -s /tmp/huitzi_test/calc_lin.o -o /tmp/huitzi_test/calc_lin
out_calc_lin="$(printf 'Denis\n20\n6\n3.5\n' | /tmp/huitzi_test/calc_lin)"

./xochi ensamblemos ejemplos/calculadora_teclado.hu -o /tmp/huitzi_test/calc_win.asm --destino=windows-x64
nasm -f win64 /tmp/huitzi_test/calc_win.asm -o /tmp/huitzi_test/calc_win.obj
lld-link /tmp/huitzi_test/calc_win.obj \
    /subsystem:console /entry:mainCRTStartup \
    /usr/lib/wine/x86_64-windows/libkernel32.a \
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
echo "[PASS] calculadora_teclado.hu identico en Linux y Windows."

echo "=== 4. Probando Xochiquetzal v0.3 (.hu) compilando ejemplos 01..05 (Etapa 1) ==="
./semilla/semilla_linux xochiquetzal/xochiquetzal.hu -o /tmp/huitzi_test/xochi_lin.asm --destino=linux-x64
nasm -f elf64 /tmp/huitzi_test/xochi_lin.asm -o /tmp/huitzi_test/xochi_lin.o
ld -s /tmp/huitzi_test/xochi_lin.o -o /tmp/huitzi_test/xochi_lin

./semilla/semilla_linux xochiquetzal/xochiquetzal.hu -o /tmp/huitzi_test/xochi_win.asm --destino=windows-x64
nasm -f win64 /tmp/huitzi_test/xochi_win.asm -o /tmp/huitzi_test/xochi_win.obj
lld-link /tmp/huitzi_test/xochi_win.obj \
    /subsystem:console /entry:mainCRTStartup \
    /usr/lib/wine/x86_64-windows/libkernel32.a \
    /out:/tmp/huitzi_test/xochi_win.exe

EJEMPLOS_XOCHI=(
    "01_hola_mundo.hu"
    "02_variables_aritmetica.hu"
    "03_condicionales.hu"
    "04_ciclo_mientras.hu"
    "05_funciones_recursion.hu"
)

for ej in "${EJEMPLOS_XOCHI[@]}"; do
    base="${ej%.hu}"
    src="ejemplos/$ej"

    /tmp/huitzi_test/xochi_lin "$src" "/tmp/huitzi_test/x_${base}_lin.asm"
    nasm -f elf64 "/tmp/huitzi_test/x_${base}_lin.asm" -o "/tmp/huitzi_test/x_${base}_lin.o"
    ld -s "/tmp/huitzi_test/x_${base}_lin.o" -o "/tmp/huitzi_test/x_${base}_lin"
    out_xl="$(timeout 5 "/tmp/huitzi_test/x_${base}_lin")"

    /tmp/huitzi_test/xochi_lin "$src" "/tmp/huitzi_test/x_${base}_win.asm" windows-x64
    nasm -f win64 "/tmp/huitzi_test/x_${base}_win.asm" -o "/tmp/huitzi_test/x_${base}_win.obj"
    lld-link "/tmp/huitzi_test/x_${base}_win.obj" \
        /subsystem:console /entry:mainCRTStartup \
        /usr/lib/wine/x86_64-windows/libkernel32.a \
        /out:"/tmp/huitzi_test/x_${base}_win.exe"
    out_xw="$(timeout 5 env WINEDEBUG=-all wine "/tmp/huitzi_test/x_${base}_win.exe" | tr -d '\r')"

    if [[ "$out_xl" != "$out_xw" ]]; then
        echo "FALLO Xochiquetzal en $ej"
        exit 1
    fi
    echo "[PASS-XOCHI] $ej -> $out_xl"
done

# Verificar La Purga y equivalencia --sin-optimizar en 09_modulo_y_purga.hu
/tmp/huitzi_test/xochi_lin ejemplos/09_modulo_y_purga.hu /tmp/huitzi_test/x_09_opt.asm
if grep -qE "hu_privada_sin_uso|glob_SIN_USO" /tmp/huitzi_test/x_09_opt.asm; then
    echo "FALLO La Purga: sobrevivio simbolo sin uso en 09_modulo_y_purga.hu"
    exit 1
fi
nasm -f elf64 /tmp/huitzi_test/x_09_opt.asm -o /tmp/huitzi_test/x_09_opt.o
ld -s /tmp/huitzi_test/x_09_opt.o -o /tmp/huitzi_test/x_09_opt
out_09_opt="$(timeout 5 /tmp/huitzi_test/x_09_opt)"

/tmp/huitzi_test/xochi_lin ejemplos/09_modulo_y_purga.hu /tmp/huitzi_test/x_09_noopt.asm --sin-optimizar
nasm -f elf64 /tmp/huitzi_test/x_09_noopt.asm -o /tmp/huitzi_test/x_09_noopt.o
ld -s /tmp/huitzi_test/x_09_noopt.o -o /tmp/huitzi_test/x_09_noopt
out_09_noopt="$(timeout 5 /tmp/huitzi_test/x_09_noopt)"

if [[ "$out_09_opt" != "$out_09_noopt" ]]; then
    echo "FALLO equivalencia opt vs --sin-optimizar en 09_modulo_y_purga.hu"
    exit 1
fi
echo "[PASS-PURGA] 09_modulo_y_purga.hu -> $out_09_opt (hu_privada_sin_uso y glob_SIN_USO purgados)"

WINEDEBUG=-all wine /tmp/huitzi_test/xochi_win.exe ejemplos/01_hola_mundo.hu /tmp/huitzi_test/x_win_self.asm windows-x64
diff -u /tmp/huitzi_test/x_01_hola_mundo_win.asm /tmp/huitzi_test/x_win_self.asm
echo "[PASS-XOCHI] xochi_win.exe compilo 01_hola_mundo.hu bajo Wine identico a Linux."

echo "=== 5. Autocompilacion (Etapa 1 -> Etapa 2 -> Etapa 3 identicas byte a byte) ==="
timeout 10 /tmp/huitzi_test/xochi_lin xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/etapa2.asm
nasm -f elf64 /tmp/huitzi_test/etapa2.asm -o /tmp/huitzi_test/etapa2.o
ld -s /tmp/huitzi_test/etapa2.o -o /tmp/huitzi_test/etapa2

timeout 10 /tmp/huitzi_test/etapa2 xochiquetzal/xochiquetzal.hu /tmp/huitzi_test/etapa3.asm
nasm -f elf64 /tmp/huitzi_test/etapa3.asm -o /tmp/huitzi_test/etapa3.o
ld -s /tmp/huitzi_test/etapa3.o -o /tmp/huitzi_test/etapa3

cmp -s /tmp/huitzi_test/etapa2.asm /tmp/huitzi_test/etapa3.asm
cmp -s /tmp/huitzi_test/etapa2 /tmp/huitzi_test/etapa3
echo "[PASS-SELFHOST] Etapa 2 y Etapa 3 son IDENTICAS byte a byte ($(wc -c < /tmp/huitzi_test/etapa3) bytes)!"

echo "=== 6. Probando semilla_windows.exe nativa bajo Wine ==="
WINEDEBUG=-all wine semilla/semilla_windows.exe ejemplos/01_hola_mundo.hu -o /tmp/huitzi_test/win_self.asm --destino=windows-x64
diff -u /tmp/huitzi_test/01_hola_mundo_win.asm /tmp/huitzi_test/win_self.asm
echo "[PASS] semilla_windows.exe genero exactamente el mismo ASM que semilla_linux."

echo "=== 7. Teclado sin espera y dormir_ms (21_teclado_sin_espera.hu) ==="
# Entrada desde archivo: Wine no soporta PeekNamedPipe sobre tuberias de Unix.
printf 'abq' > /tmp/huitzi_test/teclas.txt
for comp in semilla xochi; do
    for so in linux windows; do
        out="/tmp/huitzi_test/t21_${comp}_${so}"
        if [[ $comp == semilla ]]; then
            ./semilla/semilla_linux ejemplos/21_teclado_sin_espera.hu -o "$out.asm" --destino=$so-x64
        else
            /tmp/huitzi_test/xochi_lin ejemplos/21_teclado_sin_espera.hu "$out.asm" $so-x64
        fi
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(timeout 20 "$out" < /tmp/huitzi_test/teclas.txt)"
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                /usr/lib/wine/x86_64-windows/libkernel32.a /out:"$out.exe"
            res="$(WINEDEBUG=-all timeout 60 wine "$out.exe" < /tmp/huitzi_test/teclas.txt | tr -d '\r')"
        fi
        esperado=$'Presiona teclas (q para salir)\nCodigo de tecla: 97\nCodigo de tecla: 98\nAdios'
        if [[ "$res" != "$esperado" ]]; then
            echo "FALLO 21 ($comp, $so): [$res]"
            exit 1
        fi
        echo "[PASS] 21_teclado_sin_espera.hu ($comp, $so)"
    done
done

echo "=== 8. sistema (22) y operadores de bits (23) ==="
for comp in semilla xochi; do
    for so in linux windows; do
        for ej in 22_sistema 23_operadores; do
            out="/tmp/huitzi_test/${ej}_${comp}_${so}"
            if [[ $comp == semilla ]]; then
                ./semilla/semilla_linux "ejemplos/$ej.hu" -o "$out.asm" --destino=$so-x64
            else
                /tmp/huitzi_test/xochi_lin "ejemplos/$ej.hu" "$out.asm" $so-x64
            fi
            rc=0
            if [[ $so == linux ]]; then
                nasm -f elf64 "$out.asm" -o "$out.o"
                ld -s "$out.o" -o "$out"
                res="$(HU_SALUDO=hola timeout 20 "$out")" || rc=$?
            else
                nasm -f win64 "$out.asm" -o "$out.obj"
                lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                    /usr/lib/wine/x86_64-windows/libkernel32.a /out:"$out.exe"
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
                echo "FALLO $ej ($comp, $so) rc=$rc: [$res]"
                exit 1
            fi
            echo "[PASS] $ej.hu ($comp, $so)"
        done
    done
done

echo "=== 9. Punto flotante real64 (24_reales.hu) y errores de tipos ==="
for so in linux windows; do
    out="/tmp/huitzi_test/24_reales_${so}"
    /tmp/huitzi_test/xochi_lin ejemplos/24_reales.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            /usr/lib/wine/x86_64-windows/libkernel32.a /out:"$out.exe"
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
    if /tmp/huitzi_test/xochi_lin /tmp/huitzi_test/mal.hu /tmp/huitzi_test/mal.asm >/dev/null; then
        echo "FALLO: debio rechazar: $linea"
        exit 1
    fi
done
echo "[PASS] los errores de tipos entre ent64 y real64 se rechazan"

echo "=== 10. Tipos, para, mate, memoria y al_salir (11, 15, 16, 25, 26) ==="
for so in linux windows; do
    for ej in 11_para_rangos 15_punto_flotante 25_tipos_para_mate 16_arena_y_al_salir 26_64bits_potencia_memoria; do
        out="/tmp/huitzi_test/${ej}_${so}"
        /tmp/huitzi_test/xochi_lin ejemplos/$ej.hu "$out.asm" $so-x64
        if [[ $so == linux ]]; then
            nasm -f elf64 "$out.asm" -o "$out.o"
            ld -s "$out.o" -o "$out"
            res="$(timeout 20 "$out")"
        else
            nasm -f win64 "$out.asm" -o "$out.obj"
            lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
                /usr/lib/wine/x86_64-windows/libkernel32.a /out:"$out.exe"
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
    if /tmp/huitzi_test/xochi_lin /tmp/huitzi_test/mal.hu /tmp/huitzi_test/mal.asm >/dev/null; then
        echo "FALLO: debio rechazar: $linea"
        exit 1
    fi
done
echo "[PASS] los errores de tamano, signo y para se rechazan"

echo "=== 11. Identificadores y palabras clave en español UTF-8 (27_espanol_utf8) ==="
for so in linux windows; do
    out="/tmp/huitzi_test/27_espanol_utf8_${so}"
    /tmp/huitzi_test/xochi_lin ejemplos/27_espanol_utf8.hu "$out.asm" $so-x64
    if [[ $so == linux ]]; then
        nasm -f elf64 "$out.asm" -o "$out.o"
        ld -s "$out.o" -o "$out"
        res="$(timeout 20 "$out")"
    else
        nasm -f win64 "$out.asm" -o "$out.obj"
        lld-link "$out.obj" /subsystem:console /entry:mainCRTStartup \
            /usr/lib/wine/x86_64-windows/libkernel32.a /out:"$out.exe"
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
    if /tmp/huitzi_test/xochi_lin /tmp/huitzi_test/mal_utf8.hu /tmp/huitzi_test/mal_utf8.asm >/dev/null 2>&1; then
        echo "FALLO: debio rechazar simbolo no valido: $bad_src"
        exit 1
    fi
done
echo "[PASS] simbolos UTF-8 no alfabeticos (¿, ×) se rechazan"
