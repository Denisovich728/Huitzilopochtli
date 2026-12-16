# Subconjunto de la semilla en ASM (`semilla/`)

**Propósito:** Definir exactamente qué parte de Huitzilopochtli v1 compila la semilla escrita a mano en ensamblador NASM, para mantener la semilla mínima, verificable y capaz de compilar la **Etapa 1** de Xochiquetzal (`xochiquetzal/`).

---

## 1. Arquitectura multiplataforma de la semilla

La semilla corre **nativamente en Linux y Windows**, y emite ensamblador NASM sintaxis Intel válido para ambos destinos (`--destino=linux-x64` y `--destino=windows-x64`):

- `semilla/nucleo/` (lógica compartida 100% independiente del SO):
  - `lexico.asm`: tokenizador ASCII de `.hu` (`;`, `:`, tokens `INDENT`/`DEDENT` por sangría, identificadores, literales, comentarios `#`, `/*...*/`, `###...###`).
  - `tablas.asm`: tabla de símbolos, tipos y estructuras fijas en memoria estática o arenas simples vía capa de SO.
  - `analizador.asm`: parser descendente recursivo de un solo paso o AST mínimo + chequeo básico de tipos.
  - `emisor_linux.asm`: generación de ASM Intel para ELF64 (`SysV AMD64`, `syscall`).
  - `emisor_windows.asm`: generación de ASM Intel para PE64 (`Win64`, `kernel32.dll`, shadow space, `.pdata`/`.xdata`).
- `semilla/so_linux.asm`: punto de entrada `_start`, lectura de argumentos, apertura/lectura/escritura de archivos y reserva de memoria con `syscall` (`sys_read`, `sys_write`, `sys_open`, `sys_close`, `sys_mmap`, `sys_exit`).
- `semilla/so_windows.asm`: punto de entrada, argumentos y E/S/memoria vía `kernel32.dll` (`GetCommandLineA`, `CreateFileA`, `ReadFile`, `WriteFile`, `CloseHandle`, `VirtualAlloc`, `ExitProcess`).

---

## 2. Subconjunto del lenguaje soportado por la semilla

### Tipos incluidos
- `ent64` (entero con signo de 64 bits)
- `nat8` y `carac` (1 byte sin signo)
- `logico` (1 byte: `verdadero` / `falso`)
- `texto` (puntero de 8 bytes terminado en `\0`)
- `puntero T` (`dir(x)`, `p[0]` / `p[i]`, `nulo`)
- `T[n]` (arreglos de tamaño constante)
- `estructura fija Nombre:` con campos por sangría (sin reordenar campos, sin campos de bits)

### Construcciones incluidas
- Módulos y visibilidad: `codice<...>;`, `publico`, `exportar`, `externa funcion`.
- Declaraciones: `global`, `variable` (con o sin inicializador), `constante` simple, `funcion` (libres, incluido `principal`).
- Control de flujo: `si` / `sino_si` / `sino`, `mientras`, `romper;`, `continuar;`, `retornar [expr];`.
- Operadores:
  - Aritméticos: `+`, `-`, `*`, `/`, `%`
  - Comparación: `==`, `!=`, `<`, `<=`, `>`, `>=`
  - Lógicos: `&&`, `||`, `!`
  - Bit a bit: `&`, `|`, `^`, `~`, `<<`, `>>`
  - Asignación: `=`, `+=`, `-=`
- Conversiones explícitas básicas: `ent64(x)`, `nat8(x)`, `carac(x)`, `puntero T(x)`.

---

## 3. Construcciones excluidas de la semilla (nacen en `xochiquetzal/` en `.hu`)

Para no inflar el código en ensamblador escrito a mano, la semilla **no** implementa:
- `ent8`, `ent16`, `ent32`, `nat16`, `nat32`, `nat64` (basta `ent64` y `nat8`/`carac` para escribir la Etapa 1).
- Punto flotante (`real32`, `real64`) ni instrucciones SSE/AVX.
- `para` con rangos (`..`, `..=`), `segun`, `enumeracion`, `union`.
- `estructura` con reordenamiento automático, `estructura empaquetada` y campos de bits.
- Métodos ligados a tipos (`funcion (este: ...) ...`).
- `arena`, `al_salir`, `asm` en línea y presets.
- Optimizador SSA, coloreo de grafos y La Purga completa (la semilla emite código directo usando pila/registros simples; la Etapa 1 escrita en `.hu` ya activa La Purga y el optimizador completo).

---

## 4. Criterio de cierre de la Fase 1

La semilla se considera terminada cuando:
1. Se ensambla de forma nativa en Linux (`nasm -f elf64`) y en Windows (`nasm -f win64`).
2. Compila los **10 ejemplos de semilla** (`ejemplos/01_*.hu` a `ejemplos/10_*.hu`) tanto para `linux-x64` como para `windows-x64`.
3. Las salidas de los 10 ejemplos coinciden en Linux y Windows (probado con `wine` o Windows nativo).
