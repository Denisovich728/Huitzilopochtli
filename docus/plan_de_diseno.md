# Huitzilopochtli: plan de diseño del lenguaje

Dec 12, 2026 · @Felipe Denis

## Objetivos y decisiones base

Huitzilopochtli (`.hu`) será un lenguaje compilado, con palabras en español, que genera ensamblador x86-64 optimizado y no carga nada que el programa no use. Desde el primer día corre en Windows y Linux, sobre procesadores Intel y AMD, y su compilador se escribe en el propio lenguaje.

| Decisión | Propuesta |
| --- | --- |
| Arquitectura | x86-64, Intel y AMD |
| Sistema inicial | Linux (ELF); Windows (PE), ambos desde el día uno |
| Salida | Texto ASM, sintaxis Intel |
| Enlazador | NASM y `ld` / `lld-link` solo durante el arranque; propios en `.hu` para la 1.0 |
| Lenguaje del compilador | Huitzilopochtli, a partir de una semilla en ASM |
| Tipado | Estático, sin conversiones implícitas con pérdida |
| Memoria | Sin recolector de basura |
| Comando | `huitzi programa.hu -o programa` |

**La optimización es el estándar:** siempre está activa y es requisito para cerrar cada fase del compilador en `.hu`. Ningún compilador garantiza código óptimo en todos los casos, así que se mide contra `gcc -O2`, usado solo como vara de comparación.

## El lenguaje: sintaxis y tipos

La sintaxis usa bloques que cierran con `fin`, sin punto y coma, y las palabras clave aceptan forma con o sin acento (`funcion` / `función`).

```
usar consola

global PI: real64 = 3.141592653589793
global SIN_USO: ent64 = 99          # la purga la elimina

funcion area_circulo(radio: real64) -> real64
    retornar PI * radio * radio
fin

funcion principal()
    variable a: real64 = area_circulo(2.0)
    consola.escribir_real(a)
fin
```

| Categoría | Elementos |
| --- | --- |
| Enteros | `ent8`, `ent16`, `ent32`, `ent64`, `nat8` a `nat64` (sin signo) |
| Punto flotante | `real32`, `real64` |
| Otros tipos | `logico`, `car`, `texto` (puntero + longitud), `puntero T`, `T[n]` |
| Declaración | `variable`, `constante`, `global`, `estructura` |
| Control | `si` / `sino`, `mientras`, `para`, `romper`, `continuar`, `retornar` |
| Módulos | `usar`, `exportar` |
| Bajo nivel | `asm`, `volatil`, `arena`, `al_salir` |

Quedan fuera de la versión 1: clases, herencia, excepciones, genéricos y concurrencia.

## Arquitectura del compilador

&#91;embedded content: flujo del compilador · 11 etapas\]

Cada etapa se puede volcar a disco (`--ver-ast`, `--ver-ir`, `--ver-asm`). Una sola IR alimenta dos salidas, Windows y Linux, que se construyen y prueban a la par; `--destino` permite compilar para uno desde el otro.

## El compilador se escribe en Huitzilopochtli

Un lenguaje nuevo no puede compilarse a sí mismo la primera vez, así que se arranca con una semilla mínima escrita en ASM. No interviene ningún otro lenguaje de programación.

| Etapa | Quién compila | Resultado |
| --- | --- | --- |
| Semilla | NASM ensambla un compilador escrito a mano en ASM | Compila un subconjunto de `.hu`, sin optimizar |
| 1 | La semilla compila el compilador escrito en `.hu` | Ya optimiza, pero su propio binario es lento |
| 2 | La etapa 1 compila el mismo código | Compilador optimizado |
| 3 | La etapa 2 compila el mismo código | Debe ser idéntico byte a byte a la etapa 2 |

La semilla es lo único sin optimizar y se archiva al cerrar el ciclo. NASM y el enlazador son programas externos; se reemplazan por un ensamblador y un enlazador propios en `.hu` antes de la 1.0.

## Windows y Linux, Intel y AMD

Intel y AMD comparten el conjunto x86-64; lo que cambia son las extensiones de cada generación y la velocidad de algunas instrucciones. Entre sistemas cambia bastante más.

| Aspecto | Linux | Windows |
| --- | --- | --- |
| Formato | ELF | PE |
| Argumentos enteros | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9` | `rcx`, `rdx`, `r8`, `r9` |
| Pila al llamar | Zona roja de 128 bytes | 32 bytes de espacio sombra |
| Se preservan además de `rbx`, `rbp`, `r12`–`r15` | Ninguno | `rsi`, `rdi`, `xmm6`–`xmm15` |
| Acceso al sistema | `syscall` | Funciones de `kernel32.dll` |
| Extra obligatorio | — | Tablas `.pdata`/`.xdata` y sondeo de pila en marcos grandes |

- **Por defecto:** x86-64 base, que corre en cualquier Intel o AMD de 64 bits.
- **`--cpu=v2`, `v3`, `v4`:** habilita extensiones como `popcnt`, AVX2 o AVX-512; el programa verifica con `CPUID` al iniciar y avisa si faltan.
- **`--ajuste=intel|amd|generico`:** elige secuencias según el fabricante y la generación. Ejemplo: `pdep` y `pext` son muy lentas en AMD Zen 1 y Zen 2.

## La Purga: solo lo que se usa

La Purga parte de `principal` y de lo marcado con `exportar`, sigue cada referencia y descarta todo lo que no alcanza. De una librería de 200 funciones, si usas 3 que no llaman a otras, salen 3.

1. **Indexar:** de cada módulo se leen firmas y dependencias; todavía no se genera código.
2. **Marcar:** desde las raíces se recorre el grafo de llamadas, globales, constantes, textos y tipos.
3. **Compilar bajo demanda:** solo los símbolos marcados pasan a la IR.
4. **Repetir tras optimizar:** si una constante elimina una rama, lo que esa rama usaba también se va.
5. **Red de seguridad:** cada función y global va en su propia sección, y el enlazador descarta las no referenciadas (`--gc-sections` en `ld`, `/OPT:REF` en `lld-link`). En Windows solo se importan las funciones del sistema que se llaman.

| Caso | Regla |
| --- | --- |
| Global que nadie lee | Se elimina junto con sus escrituras; el cálculo del valor se conserva si tiene efectos |
| Global `volatil` | Se conserva siempre |
| Función pasada como puntero | Cuenta como usada |
| Bloque `asm` que nombra un símbolo | Debe declararlo en `usa`, si no es error |
| Inicializador de global | Solo valores constantes, sin código de arranque oculto |

El comando `huitzi --explica-purga` mostrará por qué sobrevivió cada símbolo, por ejemplo `principal → area_circulo → PI`.

## RAM y registros

La memoria la controla el programador y el compilador se encarga de que las variables vivan en registros siempre que se pueda.

**Memoria**

- **Pila por defecto:** locales y arreglos de tamaño fijo, sin costo de reserva en ejecución más allá de mover `rsp`.
- **Arenas:** `arena a(64 KB)` reserva un bloque y lo libera completo con una sola operación.
- **Manual:** `reservar` y `liberar`, con `al_salir` para no olvidar la liberación.
- **Datos:** constantes en `.rodata`, globales en cero en `.bss` para no ocupar espacio en el archivo.
- **Estructuras:** campos reordenados para reducir relleno; `estructura fija` respeta el orden escrito.

**Optimización estándar, sin bandera que la active**

1. IR en forma SSA desde el primer diseño.
2. Propagación y plegado de constantes, eliminación de código muerto y de subexpresiones repetidas.
3. Inline, omisión del marco de pila y llamadas de cola.
4. Movimiento de invariantes fuera de ciclos y reducción de fuerza.
5. Asignación de registros por coloreo de grafos.
6. Selección de instrucciones y mirilla (peephole) según `--cpu` y `--ajuste`.

Para depurar, `--sin-optimizar` apaga las pasadas; nunca es el modo por defecto.

## Punto flotante nativo

`real32` y `real64` se compilan directo a instrucciones SSE2, presentes en todo procesador x86-64, sin emulación ni llamadas a librería para la aritmética.

| Operación | `real64` | `real32` |
| --- | --- | --- |
| Suma y resta | `addsd`, `subsd` | `addss`, `subss` |
| Multiplicación y división | `mulsd`, `divsd` | `mulss`, `divss` |
| Raíz cuadrada | `sqrtsd` | `sqrtss` |
| Comparación | `ucomisd` | `ucomiss` |
| Entero con signo de 64 bits a real | `cvtsi2sd` | `cvtsi2ss` |
| Real a entero (truncando) | `cvttsd2si` | `cvttss2si` |

ASM esperado para `area_circulo`, igual en Linux y Windows, con `radio` en `xmm0`:

```
area_circulo:
    movsd  xmm1, [rel PI]
    mulsd  xmm1, xmm0
    mulsd  xmm1, xmm0
    movapd xmm0, xmm1
    ret
```

- Se sigue IEEE 754: no se reordenan operaciones, porque cambiaría los resultados.
- AVX2 y FMA se habilitan con `--cpu=v3`; fusionar multiplicación y suma requiere además `--fma`, porque altera el redondeo.
- Imprimir reales es código de librería y solo se incluye si el programa lo llama.

## Ensamblador en línea y presets

Un bloque `asm` declara qué entra, qué sale y qué se altera, para que el compilador siga optimizando alrededor sin romper registros.

```
funcion leer_ciclos() -> nat64
    variable t: nat64
    asm(sale rax = t, altera rdx, banderas)
        rdtsc
        shl rdx, 32
        or  rax, rdx
    fin
    retornar t
fin
```

Los presets son funciones integradas que se expanden en el lugar, sin costo de llamada:

| Preset | Instrucciones base | Nota |
| --- | --- | --- |
| `copiar(destino, origen, n)` | `mov` o `rep movsb` | Elige según el tamaño |
| `llenar(destino, valor, n)` | `mov` o `rep stosb` | Elige según el tamaño |
| `raiz(x)` | `sqrtsd` / `sqrtss` | Base x86-64 |
| `contar_bits(x)` | `popcnt` | Requiere `--cpu` que lo soporte |
| `leer_ciclos()` | `rdtsc` | Cuenta ciclos de referencia, no del núcleo |
| `sistema(n, ...)` | `syscall` | Solo Linux; en Windows se usa la librería estándar |
| `pausa()` | `pause` | Para esperas activas |

## Hoja de ruta, pruebas y riesgos

Cada fase termina con algo que corre en Windows y Linux. Exigir todo desde el inicio suma unas 97 semanas, cerca de dos años, para una persona con 10 horas por semana. Es una estimación gruesa y más probable que se quede corta.

| Fase | Entregable | Se da por terminada cuando | Semanas |
| --- | --- | --- | --- |
| 0 | Especificación, 20 ejemplos y subconjunto de la semilla | La gramática cubre todos los ejemplos | 3 |
| 1 | Semilla en ASM | Los ejemplos del subconjunto corren en ambos sistemas | 16 |
| 2 | Compilador en `.hu`: análisis, Purga e IR SSA | La semilla lo compila y pasa las pruebas | 20 |
| 3 | Optimizador completo y registros | Etapas 2 y 3 idénticas; pruebas dentro de 2× `gcc -O2` | 28 |
| 4 | Punto flotante, `asm`, presets, `--cpu` y `--ajuste` | Las pruebas numéricas pasan en Intel y AMD | 10 |
| 5 | Ensamblador y enlazador propios en `.hu` | Se construye sin NASM ni enlazador externo | 20 |

**Pruebas:** cada cambio se prueba en cuatro combinaciones (Windows y Linux, Intel y AMD). Cada ejemplo se ejecuta con y sin optimización y ambas salidas deben coincidir. La Purga se verifica con la lista de símbolos del binario.

| Riesgo | Cómo reducirlo |
| --- | --- |
| El alcance crece antes de compilar algo | Congelar el lenguaje de la versión 1 al terminar la fase 0 |
| Errores silenciosos del optimizador | Una bandera por pasada para aislar la culpable |
| `asm` mal declarado corrompe registros | Verificar los registros escritos y avisar |

**Primer paso:** escribir los 20 programas de ejemplo y marcar qué parte del lenguaje necesita la semilla.

## El panteón

Nombres oficiales del proyecto. Un nombre aquí reserva la pieza; no significa que ya esté construida.

| Nombre | Qué es |
| --- | --- |
| **Huitzilopochtli** | El lenguaje (`.hu`, `huitzil`) |
| **Xochiquetzal** | El compilador (comando `xochi`) |
| **Paynal** | Protocolo de instalación y gestor de paquetes; sus corredores son los **paynani** |
| **Amaxcali** | El registro, la gran biblioteca de Texcoco |
| **La Red de los Paynani** | El manifiesto del proyecto |
| **Mictlantecuhtli** | El depurador |
| **Itzamná** | La documentación |
| **Protocolo Tezcatlipoca** | El marco de pruebas |
| **Tzitzimime** | El LSP, los susurros desde el inframundo |
| **Cipactónal y Oxomoco** | El formateador |
| **Cihuacóatl** | El linter |

## Las seis ciudades fundadoras

Las librerías-códice del lenguaje.

| Ciudad | Dominio |
| --- | --- |
| **tenoch** | Base |
| **chacmultun** | Multihilos |
| **chichen** | Red |
| **tepexi** | Criptografía |
| **texcoco** | Datos |
| **uxmal** | Interfaz gráfica |

## Conceptos con nombre propio

- **La Purga:** tree-shaking, solo compila lo usado.
- **Ley del tlatoani** (`leytlatoani`): valor absoluto, ningún negativo en su dominio.
- **Códice:** la forma de importar, `codice<tenoch.consola>;`
- **Comandos en -emos:** `compilemos`, `ejecutemos`, `chequemos`, `ensamblemos`, `auditemos`, `comparemos`, `probemos`, `revisemos`.
- **Bautizados:** `creemos`, `limpiemos`, `formateemos`, `mostremos`, `depuremos`, `gemelos`, `observemos`, `empaquemos`.
