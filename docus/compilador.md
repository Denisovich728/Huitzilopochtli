# Compilador Xochiquetzal y CLI `xochi`

**Xochiquetzal** es el compilador autocompilado de Huitzilopochtli. Traduce código fuente `.hu` a ensamblador NASM (`linux-x64` o `windows-x64`) pasando por análisis léxico UTF-8, análisis sintáctico/semántico, optimización de representación intermedia (IR) por función y **La Purga** de símbolos no utilizados.

## Arquitectura modular (`xochiquetzal/`)

- [xochiquetzal.hu](../xochiquetzal/xochiquetzal.hu): núcleo del compilador (cargador de módulos, parser, comprobación de tipos, generador x86-64, IR multipasada y La Purga).
- [modulos/util_texto.hu](../xochiquetzal/modulos/util_texto.hu): utilidades de texto, decodificación UTF-8 y crecimiento dinámico de búferes.
- [modulos/palabras_clave.hu](../xochiquetzal/modulos/palabras_clave.hu): tabla léxica de palabras clave (con y sin acentos).
- [modulos/aritmetica_magica.hu](../xochiquetzal/modulos/aritmetica_magica.hu): cálculo de multiplicadores mágicos de 64 bits con signo (algoritmo de Warren) para sustituir `idiv` por multiplicación y desplazamiento.
- [modulos/emisor_asm.hu](../xochiquetzal/modulos/emisor_asm.hu): búfer dinámico de emisión NASM.
- [versiones/](../xochiquetzal/versiones/): versiones archivadas y verificadas byte a byte (`ACTUAL` apunta a la versión activa).

---

## Comandos de `./xochi`

```bash
./xochi <comando> <archivo.hu> [opciones]
```

| Comando | Opciones | Descripción |
| --- | --- | --- |
| `compilemos` | `-o <salida>`, `--destino=linux-x64\|windows-x64`, `-l<lib>` | Compila, ensambla (`nasm`) y enlaza (`ld` o `lld-link`) |
| `ejecutemos` | `--destino=...`, `-l<lib>` | Compila a temporal y ejecuta (usa `wine` para `windows-x64`) |
| `chequemos` | `--destino=...` | Valida sintaxis y tipos sin emitir binario |
| `ensamblemos` | `-o <salida.asm>`, `--destino=...` | Entrega únicamente el código ensamblador NASM |
| `observemos` | `--ir`, `--destino=...` | Imprime el ASM o la IR por función en pantalla |
| `mostremos` | — | Muestra códices importados, funciones y símbolos que sobreviven a La Purga |
| `auditemos` | `--destino=...` | Reporta tamaño final en bytes, secciones (`.o`) y símbolos emitidos |
| `depuremos` | `-o <salida>`, `--destino=...` | Compila conservando símbolos de depuración |
| `gemelos` | `-o <prefijo>` | Genera binarios gemelos para Linux y Windows simultáneamente |
| `comparemos` | `<archivo.hu> <archivo.c>` | Compara tamaño y velocidad contra `gcc -O2` |
| `probemos` | `[archivo.hu]` | Sin argumento: ejecuta las 18 secciones de prueba; con archivo: compara salida Linux vs Windows |
| `revisemos` | — | Muestra arquitectura y extensiones del procesador |
| `creemos` | `<nombre>` | Crea la plantilla de un proyecto nuevo |
| `formateemos` | `<archivo.hu>` | Normaliza sangría a 4 espacios y limpia espacios finales |
| `empaquemos` | `-o <salida>` | Valida y empaqueta un módulo `.codice.hu` |
| `limpiemos` | — | Elimina archivos temporales de compilación |

### Auto-enlazado de códices

`./xochi` detecta automáticamente las importaciones en el archivo principal y añade las bibliotecas del sistema necesarias:
- `uxmal.wayland`, `chichen.red`, `chacmultun.hilos` (Linux): `-lc`
- `uxmal.ventana` (Linux): `-lX11 -lc`
- `uxmal.ventana_win` (Windows): `-luser32 -lgdi32`
- `chichen.red_win` (Windows): `-lws2_32`

### Uso directo del binario compilador

```bash
./xochiquetzal/xochiquetzal <entrada.hu> <salida.asm> [windows-x64] [--sin-optimizar] [--ver-ir]
```

### Autocompilación y archivado de versiones

```bash
./xochiquetzal/guardar_version.sh v0.15 "Nota de versión"
```

Compila Etapa 1 (desde `versiones/ACTUAL`), Etapa 2 (Linux + Windows) y Etapa 3, exigiendo **identidad byte a byte entre Etapa 2 y Etapa 3** antes de archivar.
