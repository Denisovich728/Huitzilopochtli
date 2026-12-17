# Itzamná: documentación de Huitzilopochtli

Dec 13, 2026 · @Felipe Denis

## Qué hace hoy

Huitzilopochtli es un lenguaje en español que se compila a ensamblador x86-64 para Linux y Windows. Su compilador, Xochiquetzal, está escrito en el mismo lenguaje y se compila a sí mismo.

- Enteros de 8 a 64 bits y reales de 32 y 64 bits, con cuentas de 64 bits por defecto.
- Funciones (hasta 12 parámetros), condiciones, `segun`/`caso`/`defecto`, ciclos `mientras` y `para`, arreglos, punteros, punteros a función, estructuras (`estructura`, `fija`, `empaquetada`, bitfields, arreglos internos), `union`, `enumeracion`, métodos ligados a tipos, constantes globales (`constante`), `externa funcion` (FFI), módulos propios y `al_salir`.
- Códices `tenoch` para consola, sistema, archivos, matemáticas y memoria.
- La Purga: al ejecutable solo entran las funciones, variables globales y rutinas que se usan.
- Errores con `archivo:linea`, línea de código y sugerencias en español; lo que no se reconoce no se compila.
- Identificadores y palabras clave con `ñ` y acentos UTF-8 (`códice`, `función`, `público`, `lógico`, `año`, `cálculo`).

```hu
codice<tenoch.consola>;

funcion principal() -> ent64:
    consola.escribir("Hola, mundo\n");
    retornar 0;
```

Se compila y ejecuta con `./xochi ejecutemos hola.hu`. Windows se ha probado con Wine, no en una máquina real.

## Comandos

Todo se maneja con `./xochi <comando> archivo.hu`, desde Linux.

| Comando | Qué hace | Opciones |
| --- | --- | --- |
| `compilemos` | Genera el ejecutable | `-o salida`, `--destino=linux-x64` o `windows-x64` |
| `ejecutemos` | Compila y ejecuta | `--destino` |
| `chequemos` | Revisa errores sin dejar ejecutable |  |
| `ensamblemos` | Entrega el ASM (NASM) | `-o salida.asm`, `--destino` |
| `observemos` | Muestra el ASM o la IR en pantalla | `--destino`, `--ir` |
| `mostremos` | Lista códices, funciones y lo que sobrevive a La Purga |  |
| `auditemos` | Tamaño del binario y símbolos emitidos | `--destino` |
| `depuremos` | Binario con símbolos de depuración | `-o salida`, `--destino` |
| `gemelos` | Compila para Linux y Windows a la vez | `-o prefijo` |
| `comparemos` | Mide tu `.hu` contra un `.c` con `gcc -O2` | `archivo.hu archivo.c` |
| `probemos` | Sin archivo: batería completa. Con archivo: compara Linux y Windows |  |
| `revisemos` | Versión, arquitectura y extensiones del procesador |  |
| `creemos` | Crea un proyecto nuevo | `nombre` |
| `formateemos` | Cambia tabuladores por espacios y quita espacios sobrantes |  |
| `empaquemos` | Valida el archivo y lo copia como `.codice.hu` | `-o salida` |
| `limpiemos` | Borra temporales |  |

**Compilador directo.** `xochiquetzal entrada.hu salida.asm [windows-x64] [--sin-optimizar] [--ver-ir]` genera el ASM (y vuelca la IR con `--ver-ir`). `--sin-optimizar` no está disponible a través de `./xochi`.

**Herramientas necesarias.** `nasm` y `ld` para Linux. Para Windows, `nasm` y `lld-link` con `libkernel32.a`; para ejecutar el `.exe` desde Linux, Wine. En Windows se usa `xochiquetzal.exe` y después se ensambla y enlaza.

## Términos y sintaxis

Los bloques abren con `:` y se marcan con sangría de espacios (sin tabuladores). Las sentencias terminan con `;`.

| Término | Para qué sirve |
| --- | --- |
| `codice<tenoch.consola>;` | Importar un códice; `codice<tenoch>;` importa todos |
| `funcion nombre(a: ent64) -> ent64:` | Declarar una función (máximo 12 parámetros) |
| `principal` | Punto de entrada; retorna un entero |
| `variable x: ent64 = 1;` | Variable local; el valor inicial es opcional |
| `constante x: ent64 = 1;` | Local que no se puede cambiar |
| `global x: ent64 = 1;` | Variable de todo el archivo |
| `publico`, `exportar` | `exportar` conserva la función aunque nadie la llame |
| `si`, `sino_si`, `sino` | Condiciones |
| `mientras` | Ciclo con condición |
| `para i en a..b:` | Ciclo de `a` hasta antes de `b`; `..=` incluye `b` |
| `romper`, `continuar` | Salir del ciclo o pasar a la siguiente vuelta |
| `retornar` | Devolver un valor |
| `al_salir` | Dejar algo pendiente para cuando termine el bloque |
| `verdadero`, `falso`, `nulo` | Valores fijos |
| `dir(x)` | Dirección de una variable o arreglo |

**Operadores**, de menor a mayor precedencia: `||`, `&&`, `|`, `^`, `&`, `== !=`, `< <= > >=`, `<< >>`, `+ -`, `* / %`, y los unarios `- ! ~`. Como en C, `x & 1 == 1` se lee `x & (1 == 1)`.

**Asignaciones:** `= += -= *= /= %= &= |= ^= <<= >>=`, también sobre elementos (`a[i] += 1`).

**Números y texto:** `42`, `1_000_000`, `0xFF`, `0b1010`, `3.14`, `1.5e3`, `'A'`, `"texto\n"`. Comentarios: `#`, `### ... ###` y `/* ... */`.

### al\_salir

```hu
variable a: puntero nat8 = memoria.creaarena(4096);
al_salir memoria.terminaarena(a);
al_salir:
    consola.escribir("esto corre primero\n");
```

Se ejecuta al terminar el bloque y también con `romper`, `continuar` o `retornar`, del último al primero. No corre si el programa acaba con `sistema.terminalo`. Dentro no se declaran variables, no se sale del bloque y no va otro `al_salir`.

## Tipos y números

Las cuentas enteras se hacen en 64 bits; los tipos chicos sirven para ahorrar memoria y recortan el valor solo al guardarlo.

| Tipo | Qué guarda | Bytes |
| --- | --- | --- |
| `ent64` (el normal) | Entero con signo | 8 |
| `ent8`, `ent16`, `ent32` | Entero con signo chico | 1, 2, 4 |
| `nat8`, `nat16`, `nat32`, `nat64` | Entero sin signo | 1, 2, 4, 8 |
| `real64` (el normal) | Decimal IEEE 754 | 8 |
| `real32` | Decimal de precisión simple | 4 |
| `carac`, `logico` | Carácter; `verdadero` o `falso` | 1 |
| `texto` | Cadena terminada en `\0` | 8 |
| `puntero T` | Dirección de un `T` | 8 |
| `T[n]` | Arreglo fijo | n × tamaño de T |

```hu
variable a: ent32 = 2000000000;
consola.escribir_ent(a + a);      # 4000000000: la cuenta es de 64 bits
variable b: ent32 = a + a;        # al guardar en 32 bits queda -294967296
```

- Se convierte solo cuando no se pierde nada: `ent8` → `ent16` → `ent32` → `ent64`, `real32` → `real64`.
- Lo demás se pide: `ent32(x)`, `nat8(x)`, `real64(x)`, `ent64(x)` (este corta los decimales).
- Un número escrito directo toma el tipo del otro lado; si al guardarlo no cabe, es error.
- `nat64` es el único que opera sin signo en 64 bits; no se mezcla solo con enteros con signo.
- Enteros y reales no se mezclan solos: `real64(n) * 0.5`. Un número entero escrito directo sí se acepta: `x * 2`.
- Una división entre enteros es entera: para 0.75 escribe `3.0 / 4`.

## Códices tenoch

Cada función se llama con el nombre del códice y entra al ejecutable solo si se usa.

### consola

| Función | Qué hace |
| --- | --- |
| `consola.escribir(s)` | Imprime un texto |
| `consola.escribir_ent(n)` | Imprime un entero |
| `consola.escribir_real(x)` | Imprime un real con hasta 6 decimales; desde 1e12 usa notación `e+` |
| `consola.leer_linea()` | Lee una línea (búfer reutilizable de 8 KB) |
| `consola.leer_ent()`, `consola.leer_real()` | Leen un número |
| `consola.leer_carac()` | Lee un carácter |
| `consola.tecla_sin_espera()` | Tecla pulsada o `0`, sin esperar Enter |

### sistema

| Función | Qué hace |
| --- | --- |
| `sistema.queargumentos()` | Cuántos argumentos hay |
| `sistema.cualargumento(i)` | El argumento `i` |
| `sistema.quees(nombre)` | Variable de entorno |
| `sistema.dormir_ms(ms)` | Pausa |
| `sistema.terminalo(codigo)` | Termina el programa |

### archivo

| Función | Qué hace |
| --- | --- |
| `archivo.leelo(ruta)` | Devuelve el contenido (hasta 512 KB, en un búfer que la siguiente lectura reescribe) o `nulo` |
| `archivo.escribelo(ruta, texto)` | Escribe; devuelve 0 si salió bien y -1 si no |

### mate

| Función | Qué hace |
| --- | --- |
| `mate.raizcuadrada(x)` | Raíz cuadrada |
| `mate.potencia(base, exp)` | Con dos enteros da entero (exponente negativo no); con algún real da real, por ejemplo `potencia(2.0, 0.5)` |
| `mate.leytlatoani(x)` | Valor absoluto |
| `mate.minimo(a, b)`, `mate.maximo(a, b)` | El menor o el mayor |

### memoria

| Función | Qué hace |
| --- | --- |
| `memoria.creaarena(bytes)` | Aparta una arena; `nulo` si no se puede. No crece |
| `memoria.damebytes(arena, n)` | Da `n` bytes de la arena, alineados a 16; `nulo` si no caben |
| `memoria.terminaarena(arena)` | Libera la arena completa |
| `memoria.damebloque(n)` | Bloque suelto; los chicos se reutilizan |
| `memoria.adiosbloque(p)` | Libera un bloque de `damebloque`, una sola vez |
| `memoria.copialoya(destino, origen, n)` | Copia `n` bytes; las zonas no deben encimarse |
| `memoria.llenaloya(destino, valor, n)` | Llena `n` bytes con `valor` |

Un bloque reutilizado conserva datos anteriores: inicíalo antes de leerlo.

## Xochiquetzal por dentro

El compilador está en un solo archivo, `xochiquetzal/xochiquetzal.hu`, y trabaja en este orden:

1. **Lectura:** separa el texto en símbolos y convierte la sangría en bloques.
2. **Índice:** registra globales y firmas de funciones.
3. **La Purga:** marca lo alcanzable desde `principal` y lo marcado con `exportar`.
4. **Revisión:** revisa también las funciones sin uso, para que sus errores no se escondan, y desecha su código.
5. **Generación:** escribe el ASM de lo marcado, con sus rutinas y datos.

**Arranque.** Xochiquetzal arranca desde su propio ensamblador archivado en `xochiquetzal/versiones/` (señalado por `xochiquetzal/versiones/ACTUAL`), se compila a sí mismo en dos etapas y verifica que dos generaciones seguidas salgan idénticas byte a byte. La semilla original en ASM quedó archivada en `archivo/semilla/`. Para guardar una nueva versión estable del compilador se usa `./xochiquetzal/guardar_version.sh <version> [nota]`.

**Optimizaciones que hace hoy:** representación intermedia (IR) por función con pasadas de eliminación de saltos redundantes, código muerto, etiquetas sin referencia y fusión peephole; división/módulo entero por constante mediante multiplicación mágica de 64 bits; hasta 4 variables enteras por función en registros (`r12`–`r15`), prólogo/epílogo mínimo con omisión de `rbp`, llamadas de 1 argumento sin `push`/`pop`, comparación directa registro-inmediato/registro, multiplicación por 2/3/4/5/8/9 con `shl`/`lea` y números dentro de la instrucción.

**Herramientas externas.** Todavía usa NASM para ensamblar y `ld` o `lld-link` para enlazar. El ejecutable de Linux no usa `libc`; el de Windows llama a `kernel32`.

**Límites:** 12 parámetros por función; búferes de fuente, símbolos, cadenas y ensamblador dinámicos con `tenoch.memoria`; tablas de símbolos en `.bss` ampliadas (4096 funciones/globales/constantes, 2048 locales, 1024 estructuras, 8192 campos, 32768 instrucciones IR por función).

**Pruebas:** `./xochi probemos` corre la batería sin semilla en `pruebas/probar_xochi.sh`.

## El panteón

Un nombre aquí reserva la pieza; la columna de estado dice si ya existe.

| Nombre | Qué es | Estado |
| --- | --- | --- |
| Huitzilopochtli | El lenguaje (`.hu`, `huitzil`) | En uso |
| Xochiquetzal | El compilador (`xochi`) | En uso |
| Itzamná | La documentación | Este documento |
| Paynal y sus paynani | Instalación y gestor de paquetes | En uso (`./paynal`) |
| Amaxcali | Registro de paquetes | En uso (`amaxcali.txt`) |
| La Red de los Paynani | Manifiesto del proyecto | Pendiente |
| Mictlantecuhtli | Depurador | Pendiente |
| Protocolo Tezcatlipoca | Marco de pruebas | En uso (`tezcatlipoca.pruebas`) |
| Tzitzimime | Servidor de lenguaje (LSP) | En uso (`./tzitzimime`) |
| Cipactónal y Oxomoco | Formateador | Pendiente (`formateemos` es provisional) |
| Cihuacóatl | Linter | Pendiente |

**Ciudades fundadoras (códices).** `tenoch` (base, en uso), `uxmal` (interfaz gráfica mínima: `uxmal.wayland` Wayland nativo `wl_shm` en Linux, `uxmal.ventana` X11 en Linux y `uxmal.ventana_win` Win32 en Windows, en uso), `chichen` (red TCP/UDP/TLS mínima: `chichen.red`, `chichen.red_win`, `chichen.tls`, en uso), `chacmultun` (multihilos y candados: `chacmultun.hilos` pthread en Linux y `chacmultun.hilos_win` Win32 en Windows, en uso), `texcoco` (datos: `texcoco.lista`, `texcoco.mapa`, `texcoco.json`, en uso), `tepexi` (criptografía: SHA-256, HMAC, PBKDF2, Base64, CSPRNG, ChaCha20-Poly1305, en uso) y `tezcatlipoca` (pruebas unitarias, en uso).

**Conceptos.** La Purga: solo se compila lo que se usa. Códice: la forma de importar. Ley del tlatoani: valor absoluto, ningún negativo en su dominio.

## Lo que todavía falta

Nada de esto compila hoy; el compilador lo rechaza con un error.

| Área | Falta |
| --- | --- |
| Lenguaje | la forma `arena nombre(tamaño);` |
| Ejemplos | 17, 19 y 20 |

Además, el optimizador aún no hace lo que pide el diseño: integración de funciones, eliminación de cálculos repetidos, asignación de registros por coloreo ni ajuste por modelo de procesador. Tampoco hay verificación de límites de arreglos.

## Rumbo y puntos críticos por revisar

**Meta:** que Huitzilopochtli sirva como estándar de programación para hispanohablantes y para que quien empieza aprenda cómo funciona una máquina sin traducir mentalmente al español.

| Punto crítico | Por qué importa | Propuesta |
| --- | --- | --- |
| No acepta `ñ` ni acentos en nombres (`año` da error) | Obliga a escribir mal el español, contra la meta | **Hecho:** letras UTF-8 en nombres y palabras clave |
| Acentos en la consola de Windows sin probar | El texto podría salir ilegible | **Hecho en código:** configura `CP 65001` (UTF-8) en Windows; falta probar en máquina real |
| Los mensajes de error van sin acentos y son breves | Son la primera explicación que recibe quien aprende | **Hecho:** mensajes con acentos, línea de contexto y guía |
| El ASM generado no dice de qué línea viene | Es la ventana para aprender cómo trabaja la máquina | **Hecho (v0.10):** comenta `; L<linea>: <código>` en cada sentencia |
| El ASM se genera conforme se lee el código | El optimizador que pide el diseño necesita una representación intermedia | **Hecho (v0.9):** IR por función (`--ver-ir`) y optimizador multipasada |
| La semilla debe compilar a Xochiquetzal | El compilador no puede usar `para`, los tipos nuevos ni lo que venga | **Hecho:** arranca desde `xochiquetzal/versiones/` y la semilla se archivó en `archivo/semilla/` |
| Faltan estructuras | Sin ellas no se pueden escribir programas medianos | **Hecho:** `estructura`, `fija`, `empaquetada` y métodos ligados a tipos |
| Windows solo se ha probado con Wine | Un estándar tiene que funcionar en equipos reales | Probar la batería en Windows |
| El panteón abarca muchos proyectos | Repartirse demasiado frena el núcleo | Apartar gestor de paquetes, LSP, red, interfaz y criptografía; la criptografía requiere revisión de especialistas |
| La especificación y el compilador no coinciden en todo | Un estándar necesita una sola referencia | Marcar en la especificación qué está implementado y versionarla |

**Hoja de ruta (`v0.14` → `v1.0`)**

1. ~~**Fase 1 (`v0.14`) — `uxmal` Wayland nativo:** protocolo Wayland directo con `wl_shm` (framebuffer en RAM) + `xdg-shell` + `wl_seat` sin depender de XWayland ni `libwayland-client`.~~ (**Hecho:** triple búfer `wl_shm`, teclado/ratón y pantalla completa)
2. ~~**Fase 2 (`v0.15`) — `chacmultun` y `chichen` completo:** hilos y mutex (`pthread` / `CreateThread`), DNS/reloj en `chichen.red_win`, UDP y TLS/HTTPS.~~ (**Hecho**)
3. ~~**Fase 3 (`v0.16`) — Optimizador IR v2:** propagación de constantes, eliminación de subexpresiones repetidas, *inlining* de funciones pequeñas y expresiones/`real64` en `constante` global.~~ (**Hecho:** `constante` con expresiones/`real64`, alineamiento Win64 FFI e IR peephole v2)
4. ~~**Fase 4 (`v0.17`) — Cierre del núcleo v1 y `texcoco`:** `asm` en línea, `tenoch.texto` completo, `archivo.verificalo`/`borralo`, `amaxcali.txt` / `paynal` versionado y estructuras de datos (`lista`, `mapa`, JSON).~~ (**Hecho**)
5. ~~**Fase 5 (`v1.0`) — Ecosistema y lanzamiento:** marco de pruebas **Tezcatlipoca** (`tezcatlipoca.pruebas`) y servidor de lenguaje **Tzitzimime** (LSP).~~ (**Hecho**) *(Pendiente: validación adicional en hardware Windows nativo fuera de Wine.)*
