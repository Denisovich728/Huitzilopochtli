# Especificación congelada — Huitzilopochtli v1 (`.hu`)

**Estado:** Congelada (Fase 0)  
**Autor:** @Felipe Alejandro Denis Canto  Alias:Denisovich728
**Fecha:** 12 dic 2026

---

## 1. Identidad y arquitectura

- **Lenguaje:** Huitzilopochtli (extensión `.hu`). Lenguaje compilado a ensamblador x86-64 (sintaxis Intel), sin recolector de basura, sin runtime oculto , maquinas virtuales, interpretes y sin clases/herencia/excepciones/genéricos/concurrencia en v1.
- **Compilador:** **Xochiquetzal** (carpeta `xochiquetzal/`), escrito en el propio Huitzilopochtli tras arrancar desde una semilla mínima en ensamblador NASM (`semilla/`).
- **Herramienta CLI:** `xochi`.
- **Librería base:** **Tenoch** (carpeta `tenoch/`), compuesta por los módulos mínimos `sistema`, `memoria`, `archivo`, `consola`, `texto`.
- **Importación de módulos:** `codice<...>;`.
- **Destinos de compilación desde el día uno:** `linux-x64` (ELF) y `windows-x64` (PE), sobre procesadores Intel y AMD de 64 bits.

---

## 2. Reglas léxicas

1. **Código fuente 100% ASCII sin acentos ni `ñ`**:
   - Todas las palabras clave, identificadores, nombres de archivo, carpetas, tipos y símbolos del código deben usar únicamente caracteres ASCII (`a-z`, `A-Z`, `0-9`, `_`).
   - Los acentos, `ñ` y UTF-8 en general están permitidos **únicamente** dentro de comentarios y literales de texto (`"..."`) o carácter (`'...'`).
2. **Terminación de sentencias y bloques por sangría (estilo Python)**:
   - Toda sentencia simple termina obligatoriamente en `;` (punto y coma).
   - Los bloques de código (`funcion`, `si`, `sino_si`, `sino`, `mientras`, `para`, `segun`, `caso`, `defecto`, `estructura`, `union`, `enumeracion`, `al_salir`, `asm`) abren con `:` al final del encabezado y se delimitan por **sangría** (`INDENT` / `DEDENT`).
   - La sangría debe usar espacios consistentes (recomendado 4 espacios); queda prohibido mezclar tabuladores y espacios. Se elimina `fin`.
3. **Comentarios**:
   - Comentario de línea: `# hasta el final de la línea`.
   - Comentario de bloque: `/* ... */` y `### ... ###` (no anidables en v1).
4. **Literales**:
   - Enteros: decimales (`42`, `1_000`), hexadecimales (`0xFF`), binarios (`0b1010`).
   - Reales: `3.14`, `1.0e-5`.
   - Texto: `"Hola\n"` (terminado automáticamente en byte nulo `\0` en `.rodata`).
   - Carácter: `'A'`, `'\n'`, `'\0'` (tipo `carac`, 1 byte).
   - Lógicos: `verdadero`, `falso`.
   - Puntero nulo: `nulo`.

---

## 3. Palabras clave v1

Todas en minúsculas y sin acentos:

```
al_salir      arena         asm           altera        carac
caso          codice        constante     continuar     defecto
dir           empaquetada   en            ent8          ent16
ent32         ent64         entra         enumeracion   estructura
exportar      externa       falso         fija          funcion
global        logico        mientras      nat8          nat16
nat32         nat64         nulo          para          publico
puntero       real32        real64        retornar      romper
sale          segun         si            sino          sino_si
texto         union         usa           variable      verdadero
volatil
```

*(Identificadores reservados en contexto de tipo/módulo: `principal` como punto de entrada).*

---

## 4. Sistema de tipos

| Categoría | Tipos | Tamaño | Notas |
|---|---|---|---|
| Enteros con signo | `ent8`, `ent16`, `ent32`, `ent64` | 1, 2, 4, 8 bytes | Complemento a 2 |
| Enteros sin signo | `nat8`, `nat16`, `nat32`, `nat64` | 1, 2, 4, 8 bytes | Sin signo |
| Punto flotante | `real32`, `real64` | 4, 8 bytes | IEEE 754 nativo vía SSE2 |
| Lógico | `logico` | 1 byte | `verdadero` (1) / `falso` (0) |
| Carácter | `carac` | 1 byte | Equivalente en representación a `nat8` |
| Texto | `texto` | 8 bytes | Solo puntero (`puntero nat8`) terminado en `\0`; sin longitud oculta |
| Puntero | `puntero T` | 8 bytes | `dir(x)` obtiene dirección; `p[0]` o `p[i]` desreferencia; `nulo` = 0 |
| Arreglo fijo | `T[n]` | `n * tam(T)` | Contiguo en pila/global/estructura |
| Puntero a función | `funcion(T1, T2) -> R` | 8 bytes | Sin captura de entorno (puntero directo a código) |

### Conversiones de tipo
- **Sin pérdida**: implícitas (ej. `ent8` → `ent16` → `ent32` → `ent64`, `nat8` → `nat16` → `nat32` → `nat64`, `nat8` → `ent16`, `real32` → `real64`).
- **Con posible pérdida o cambio de signo/representación**: prohibidas implícitamente; requieren conversión explícita con sintaxis de llamada al tipo destino: `ent32(x)`, `nat64(p)`, `real64(n)`.

---

## 5. Declaraciones y estructuras compuestas

### Variables, constantes y globales
- **Variable local**: `variable x: ent64 = 10;` o `variable x: ent64;` (sin valor inicial queda **sin inicializar**, cero instrucciones extra).
- **Constante local/módulo**: `constante MAX: ent64 = 1024;` (inmutable en ejecución; si su inicializador es constante en compilación, el compilador la propaga/pliega).
- **Global**: `global contador: ent64 = 0;` (solo inicializadores constantes en compilación; las globales en cero van a `.bss`).
- **Modificador `volatil`**: `global volatil puerto: nat64 = 0;` evita optimización de lecturas/escrituras y protege de La Purga.

### Estructuras, uniones y enumeraciones
- **`estructura Nombre:`**: el compilador **reordena** los campos de mayor a menor alineación para minimizar el relleno (*padding*) en RAM.
- **`estructura fija Nombre:`**: respeta estrictamente el orden escrito (compatible con ABI C / hardware / semilla).
- **`estructura empaquetada Nombre:`**: alineación de 1 byte, cero relleno entre campos.
- **Campos de bits (*bitfields*)**: permitidos dentro de estructuras sobre tipos enteros (`banderas: nat8:3; modo: nat8:5;`).
- **`union Nombre:`**: sin etiqueta oculta (tipo C); todos los campos comparten el desplazamiento `0`.
- **`enumeracion Nombre:`**: enteros constantes con nombre (por defecto base `ent32` o tipo explícito `enumeracion Nombre: nat8:`).

### Inicialización de estructuras
- Por nombre de campo: `Punto { x: 10, y: 20 }`.
- Posicional: `Punto { 10, 20 }`.

### Funciones y métodos (ligadas a tipos)
- Función libre:
  ```
  funcion sumar(a: ent64, b: ent64) -> ent64:
      retornar a + b;
  ```
- Método ligado a tipo (Estilo B):
  ```
  funcion (este: puntero Punto) mover(dx: ent64, dy: ent64):
      este[0].x += dx;
      este[0].y += dy;
  ```
  Se invoca con `p.mover(1, 2);` o `ptr.mover(1, 2);` (el compilador pasa `dir(p)` si `p` es valor y `ptr` si ya es `puntero Punto`).

---

## 6. Operadores y precedencia (mayor a menor)

1. Acceso / llamada / postfijo: `()`, `[]`, `.`
2. Unarios: `!` (lógico), `~` (bits), `-` (negación), `dir(x)`, cast `Tipo(x)`
3. Multiplicativos: `*`, `/`, `%`
4. Aditivos: `+`, `-`
5. Desplazamiento: `<<`, `>>`
6. Relacionales: `<`, `<=`, `>`, `>=`
7. Igualdad: `==`, `!=`
8. AND bit a bit: `&`
9. XOR bit a bit: `^`
10. OR bit a bit: `|`
11. AND lógico: `&&` (cortocircuito)
12. OR lógico: `||` (cortocircuito)
13. Rangos: `..` (exclusivo), `..=` (inclusivo)
14. Asignación y compuestos: `=`, `+=`, `-=`, `*=`, `/=`, `%=`, `&=`, `|=`, `^=`, `<<=`, `>>=`

---

## 7. Control de flujo y `al_salir`

- **Condicional**:
  ```
  si cond1:
      ...
  sino_si cond2:
      ...
  sino:
      ...
  ```
- **Ciclo `mientras`**:
  ```
  mientras condicion:
      ...
  ```
- **Ciclo `para` con rangos**:
  ```
  para i en 0..10:       # 0 a 9
      ...
  para i en 0..=10:      # 0 a 10
      ...
  ```
- **Selección `segun`**:
  ```
  segun valor:
      caso 1:
          ...
      caso 2, 3:
          ...
      defecto:
          ...
  ```
- **Saltos**: `romper;`, `continuar;`, `retornar expr;` (o `retornar;`).
- **`al_salir`**: `al_salir llamada();` o bloque `al_salir:` con sangría. Se ejecuta al salir del bloque actual (por flujo normal, `romper`, `continuar` o `retornar`) en orden **LIFO** (inverso al de registro).

---

## 8. Módulos, visibilidad, `principal` y FFI

- **Importación con `codice<...>;`**:
  - `codice<tenoch.consola>;` → se accede calificado como `consola.escribir(...)`.
  - `codice<tenoch>;` → habilita `tenoch.consola.escribir(...)`, `tenoch.sistema...`, etc.
  - Módulos locales: `codice<mi_modulo>;` busca `mi_modulo.hu`; `codice<carpeta.sub>;` busca `carpeta/sub.hu`.
  - El acceso es **siempre calificado** (sin importaciones globales implícitas).
- **Visibilidad**:
  - Por defecto (sin modificador): privado al archivo `.hu`.
  - `publico`: visible para otros módulos `.hu`, pero **sí** es eliminado por La Purga si nadie lo alcanza.
  - `exportar`: símbolo público en la ABI del binario y **raíz fija** de La Purga.
- **Punto de entrada `principal`**:
  - Puede declararse `funcion principal()` (retorna `0` al SO) o `funcion principal() -> ent32` / `ent64`.
  - Los argumentos de línea de comandos (`argc`/`argv`) se consultan mediante el módulo `tenoch.sistema`.
- **FFI (`externa funcion`)**:
  ```
  externa funcion ExitProcess(codigo: nat32);
  externa funcion GetStdHandle(nStdHandle: ent32) -> puntero nat8;
  ```
  Usa la convención de llamada nativa del destino (`SysV AMD64` en `linux-x64`, `Win64` en `windows-x64`).

---

## 9. RAM, seguridad, errores y optimización

1. **Límites de arreglos (`T[n]`) — Enfoque híbrido (Opción C)**:
   - En modo desarrollo / `--depurar` / `--verificar-limites`: todo acceso `arr[i]` verifica `i < n`; si falla, aborta con código de error y traceback (si está activo).
   - En modo producción (compilación estándar): la verificación se elimina para lograr velocidad y tamaño de binario mínimos, salvo que se pase explícitamente `--verificar-limites`.
2. **Manejo de errores y traceback**:
   - Sin tablas de unwinding, sin excepciones y sin mensajes de pánico pesados en producción.
   - Errores recuperables mediante códigos de error (`ent32`/`ent64` o campo de estado).
   - La tabla compacta de nombres para `traceback` se genera **solo** con `--depurar`; en producción La Purga la elimina por completo (0 bytes extra).
3. **Arenas y asignador manual (`tenoch.memoria`)**:
   - `arena a(tamano);`: arena dinámica autocalculada. Puede devolver `nulo` al agotarse o encadenar un nuevo bloque según configuración; liberación total en O(1) al destruir/salir.
   - `reservar` / `liberar`: asignador propio minimalista en `.hu` directo sobre el SO (`mmap`/`munmap` en Linux, `VirtualAlloc`/`VirtualFree` en Windows), diseñado para ser escalable y evitar `libc`.
4. **La Purga (5 fases)**:
   - Indexar → Marcar desde `principal` y `exportar` → Compilar bajo demanda → Repetir tras plegado de constantes → Red de seguridad (`--gc-sections` / `/OPT:REF` y tablas de importación mínimas).
5. **Optimizador estándar (siempre activo salvo `--sin-optimizar`)**:
   - IR en forma SSA, propagación/plegado de constantes, DCE, CSE, inline, omisión de marco de pila, llamadas de cola, LICM, reducción de fuerza, asignación de registros por coloreo de grafos y mirilla (*peephole*) por `--cpu` y `--ajuste`.
6. **Ensamblador en línea y presets**:
   - `asm(entra ..., sale ..., altera ..., usa ...):` seguido de bloque con sangría.
   - Presets integrados sin costo de llamada: `copiar`, `llenar`, `raiz`, `contar_bits`, `leer_ciclos`, `sistema`, `pausa`.

---

## 10. ABI de destinos (`linux-x64` y `windows-x64`)

| Aspecto | `linux-x64` | `windows-x64` |
|---|---|---|
| Formato ejecutable | ELF64 | PE32+ (64 bits) |
| Argumentos enteros | `rdi, rsi, rdx, rcx, r8, r9` | `rcx, rdx, r8, r9` |
| Argumentos flotantes | `xmm0..xmm7` | `xmm0..xmm3` |
| Pila al llamar | Zona roja de 128 bytes | 32 bytes de espacio sombra (*shadow space*) |
| Preservados extra | — | `rsi, rdi, xmm6..xmm15` |
| Llamada al SO | `syscall` directo | Importaciones mínimas de `kernel32.dll` |
| Metadatos obligatorios | — | `.pdata` / `.xdata` y sondeo de pila (`__chkstk`) en marcos >= 4 KB |

---

## 11. CLI `xochi`

### Subcomandos
| Subcomando | Comportamiento |
|---|---|
| `xochi compilemos <archivo.hu> [banderas]` | Compila a ejecutable ELF/PE optimizado |
| `xochi ejecutemos <archivo.hu> [banderas]` | Compila a binario temporal y lo ejecuta de inmediato |
| `xochi chequemos <archivo.hu> [banderas]` | Solo verifica sintaxis, semántica y tipos |
| `xochi probemos [ruta]` | Ejecuta la suite de pruebas del proyecto |
| `xochi auditemos <archivo.hu> [banderas]` | Muestra reporte de La Purga, tamaño de estructuras y secciones |
| `xochi ensamblemos <archivo.hu> [banderas]` | Compila solo hasta `.asm` (sin ensamblar ni enlazar) |
| `xochi comparemos <archivo.hu> [archivo.c]` | Compara rendimiento y tamaño contra `gcc -O2` |
| `xochi revisemos` | Muestra versión de `xochi`, arquitectura y extensiones de CPU |

### Banderas
- `-o <ruta>`: archivo de salida.
- `--destino=linux-x64|windows-x64`: sistema y formato objetivo.
- `--cpu=base|v2|v3|v4`: nivel de instrucciones x86-64 (verifica con `CPUID` al arrancar si > base).
- `--ajuste=intel|amd|generico`: ajuste de secuencias de instrucciones.
- `--fma`: habilita fusión multiplicación-suma (requiere `--cpu=v3` o superior).
- `--depurar`: incluye tabla compacta de `traceback` y activa `--verificar-limites`.
- `--verificar-limites`: fuerza chequeo de límites en arreglos incluso en producción.
- `--sin-optimizar`: desactiva pasadas de optimización.
- `--sin-pasada=<nombre>`: desactiva una pasada específica del optimizador.
- `--ver-ast`, `--ver-ir`, `--ver-asm`: vuelca representaciones intermedias.
- `--explica-purga`: imprime cadena de alcance de cada símbolo superviviente.
- `--reporte-memoria`: imprime tamaño, alineación y bytes ahorrados de cada `estructura` y tamaño de `.text`/`.rodata`/`.data`/`.bss`.

---

## 12. Gramática formal (EBNF)

```ebnf
programa        = { importacion } { decl_top } ;
importacion     = "codice" "<" ruta_mod ">" ";" ;
ruta_mod        = IDENT { "." IDENT } ;

decl_top        = [ "publico" | "exportar" ] ( decl_funcion | decl_metodo | decl_externa
                  | decl_global | decl_const | decl_estructura | decl_union | decl_enum ) ;

decl_funcion    = "funcion" IDENT "(" [ params ] ")" [ "->" tipo ] ":" bloque ;
decl_metodo     = "funcion" "(" IDENT ":" tipo ")" IDENT "(" [ params ] ")" [ "->" tipo ] ":" bloque ;
decl_externa    = "externa" "funcion" IDENT "(" [ params ] ")" [ "->" tipo ] ";" ;
params          = param { "," param } ;
param           = IDENT ":" tipo ;

decl_global     = "global" [ "volatil" ] IDENT ":" tipo "=" expr ";" ;
decl_const      = "constante" IDENT ":" tipo "=" expr ";" ;

decl_estructura = "estructura" [ "fija" | "empaquetada" ] IDENT ":" INDENT { campo_est } DEDENT ;
campo_est       = IDENT ":" tipo [ ":" ENTERO ] ";" ;
decl_union      = "union" IDENT ":" INDENT { IDENT ":" tipo ";" } DEDENT ;
decl_enum       = "enumeracion" IDENT [ ":" tipo ] ":" INDENT { IDENT [ "=" expr ] ";" } DEDENT ;

tipo            = "ent8" | "ent16" | "ent32" | "ent64"
                | "nat8" | "nat16" | "nat32" | "nat64"
                | "real32" | "real64" | "logico" | "carac" | "texto"
                | "puntero" tipo
                | tipo "[" ENTERO "]"
                | "funcion" "(" [ tipos ] ")" [ "->" tipo ]
                | IDENT ;
tipos           = tipo { "," tipo } ;

bloque          = INDENT { sentencia } DEDENT ;
sentencia       = decl_var | decl_const | sent_si | sent_mientras | sent_para
                | sent_segun | sent_al_salir | sent_arena | sent_asm
                | "romper" ";" | "continuar" ";" | "retornar" [ expr ] ";"
                | asignacion ";" | expr ";" ;

decl_var        = "variable" IDENT ":" tipo [ "=" expr ] ";" ;
sent_si         = "si" expr ":" bloque { "sino_si" expr ":" bloque } [ "sino" ":" bloque ] ;
sent_mientras   = "mientras" expr ":" bloque ;
sent_para       = "para" IDENT "en" expr ( ".." | "..=" ) expr ":" bloque ;
sent_segun      = "segun" expr ":" INDENT { "caso" expr { "," expr } ":" bloque } [ "defecto" ":" bloque ] DEDENT ;
sent_al_salir   = "al_salir" ( sentencia_simple | ":" bloque ) ;
sent_arena      = "arena" IDENT "(" expr ")" ";" ;
sent_asm        = "asm" "(" [ lista_asm ] ")" ":" INDENT TEXTO_ASM DEDENT ;

asignacion      = expr ( "=" | "+=" | "-=" | "*=" | "/=" | "%=" | "&=" | "|=" | "^=" | "<<=" | ">>=" ) expr ;
```

### Cobertura de los 20 ejemplos de Fase 0
- `01..10`: cubren el subconjunto de la semilla (ver [subconjunto_semilla.md](file:///mnt/Ardent-Prayer/Proyecto%20Huitzilopochtli/docus/subconjunto_semilla.md)).
- `11..20`: cubren `para` (`..` y `..=`), `segun`, `enumeracion`, métodos estilo B, `estructura empaquetada`, bitfields, `union`, `real32`/`real64`, `arena`, `al_salir`, `reservar`/`liberar`, punteros a función, `asm` en línea, presets y manejo de archivos.
