 # Preguntas de diseño — Proyecto Huitzilopochtli (`.hu`)

Responde debajo de cada `> Respuesta:` (puedes escribir "propón tú lo óptimo" en las que prefieras que yo sugiera el estándar). Cuando termines, avísame y lo leo.

---

## 1. Sintaxis y gramática (`.hu`)

**1. Operadores lógicos y bit a bit**
¿Prefieres palabras en español (`y`, `o`, `no`) o símbolos (`&&`, `||`, `!`) para lógica? Para operaciones de bits, ¿símbolos estándar (`&`, `|`, `^`, `~`, `<<`, `>>`)?
> Respuesta: simbolos para logica y standar

**2. Asignación y mutabilidad**
- ¿Habrá operadores compuestos (`+=`, `-=`, `*=`, `&=`, etc.) o solo `=`?
- ¿`constante` significa *evaluada en compilación* (`comptime`), o *variable inmutable en ejecución*? ¿Necesitamos distinguir ambas? constante es variable inmutable en ejecucion y si hecesitamos operadores compuestos
- ¿El tipo en `variable` y `constante` es siempre obligatorio (`variable x: ent64 = 1`) o permitimos inferencia local (`variable x = 1`)?
> Respuesta: variable, nombre de variable, tipo = valor

**3. Estructuras de control**
- En `si`: ¿cómo se encadenan ramas, `sino si` o `sino_si`?
- En `para`: ¿qué sintaxis prefieres? Ejemplos: `para i en 0..10`, `para i = 0 hasta 10 paso 1`, o estilo C.
- ¿Incluimos `segun` / `elegir` (tipo `switch`) en la v1, o solo `si`/`sino`?
> Respuesta: sino_si, en para i en ...10

**4. Saltos de línea y comentarios**
- Sin punto y coma, ¿cada sentencia termina obligatoriamente con salto de línea? ¿Cómo se continúa una expresión larga en varias líneas (automático dentro de `()` o con `\`)?
- Además de `#` para comentario de línea, ¿quieres comentarios de bloque (ej. `/* ... */` o `### ... ###`)?
> Respuesta: cada sentencia se termina com ; y si acepta las otras sintaxis para comentarios

**5. Acentos e identificadores**
Las palabras clave aceptan con/sin acento (`funcion`/`función`). ¿Los identificadores del usuario permiten acentos/ñ (UTF-8), y `año` vs `ano` serían distintos?
> Respuesta: sin acento, solo en comentarios y textos imprimibles o en variables, es muy problematico acentos o ñ en codigo 

**6. Conversiones de tipo**
El documento prohíbe conversiones implícitas con pérdida. ¿Las conversiones *sin* pérdida (ej. `ent32` → `ent64`) serán implícitas o **todo** cast debe ser explícito? ¿Qué sintaxis prefieres para castear (`x como ent32` o `ent32(x)`)?
> Respuesta: la segunda sintacis y si seran implicitas a menos que se defina lo contrario pero podremos definir que tipo de variable se usara

---

## 2. Optimización de RAM (más ligero y eficiente que Rust)

**7. Empaquetado y bits en estructuras**
Ya tienes `estructura` (reordena campos para reducir relleno) y `estructura fija` (respeta orden escrito). ¿Añadimos `estructura empaquetada` (alineación 1 byte, cero relleno) y/o **campos de bits** (*bitfields*, ej. `banderas: nat8:3`)?
> Respuesta: sip añadelo

**8. Tamaño de `texto` y arreglos**
- Un `texto` como `(puntero, longitud)` ocupa 16 bytes si la longitud es `nat64`, o 12 bytes (empaquetado) / 16 bytes alineado si es `nat32`. ¿`texto` usa `nat64` para longitud, y es estrictamente slice inmutable sin `\0` obligatorio, o garantizamos `\0` al final en literales para evitar copias al llamar a APIs de Linux/Windows?
- ¿`car` es 1 byte (`nat8`) o un codepoint UTF-32 (`nat32`)?
- ¿Quieres un tipo vista/rebanada genérica (`vista T` o `T[]`, puntero + longitud) para pasar sub-arreglos sin copiar en RAM, o solo `puntero T` + longitud aparte?
> Respuesta: solo puntero y opcode de corte o salto de linea para no tener que marcar la longitud en el asm

**9. Inicialización de memoria**
¿Las variables locales sin valor inicial quedan sin inicializar (cero instrucciones, como en C) o se ponen a cero por defecto?
> Respuesta: no se inicializan

**10. Arenas y asignador manual**
- `arena a(64 KB)`: ¿su bloque vive en pila si es pequeño o siempre se pide al SO (`mmap`/`VirtualAlloc`), o se puede especificar (ej. `arena_pila` vs `arena`)? ¿Si se llena devuelve `nulo` o puede encadenar otro bloque?
- Para `reservar`/`liberar`: ¿diseñamos un asignador propio minimalista en `.hu` directo sobre el SO (sin depender de `libc`/`malloc`, con mínimo overhead por bloque), o en Windows usamos `HeapAlloc`?
> Respuesta: arena dinamica auto calculada, puede devolver nulo, o encadenar otro bloque, sip un asignador minimalista para el mvp pero con la capacidad de ser escalable

**11. Sin unwinding ni pánicos pesados**
- ¿Confirmamos que **no** habrá tablas de unwinding ni mensajes de pánico pesados (una gran fuente de peso en Rust)?
- ¿Cómo prefieres manejar errores recuperables en la v1: códigos de error, retorno múltiple (`-> (ent64, logico)`), o estructuras con campo de estado?
- ¿Verificación de límites en arreglos (`T[n]`): desactivada por defecto (máxima velocidad y cero código extra), o activable solo con una bandera de depuración?
> Respuesta: codigos de error y un traceback, los limites de arreglos desarrolla

**12. Orden de `al_salir`**
¿Confirmamos que `al_salir` se ejecuta al salir del bloque actual en orden inverso (LIFO, como `defer` en Zig)?
> Respuesta: si

---

## 3. Tipos compuestos, punteros y funciones

**13. Sintaxis de punteros**
Con `puntero T`, ¿cómo se obtiene la dirección de una variable (`&x` o `dir(x)`) y cómo se desreferencia (`*p`, `p^`, `p[0]` o `valor(p)`)? ¿La palabra para puntero nulo es `nulo`?
> Respuesta: dir(x) y p[0] y nulo

**14. Estructuras, uniones y enums**
- ¿Cómo se inicializa una estructura (por nombre de campo `Punto { x: 1, y: 2 }`, posicional, o ambos)?
- ¿Incluimos `enumeracion` (`enum` de enteros) y `union` (sin etiqueta, tipo C) en la v1? (Las uniones ahorran mucha RAM cuando se representan nodos de AST/IR en el propio compilador).
- ¿Habrá funciones ligadas a tipos o solo funciones libres (`modulo.funcion(instancia, ...)`)?
> Respuesta: ambos, si añade la union ,i ligadas a tipos, 
**15. Punteros a función**
El MD dice "Función pasada como puntero cuenta como usada". ¿Qué sintaxis tendrá el tipo puntero a función? Ej: `funcion(ent64) -> ent64`.
> Respuesta: si est abien tu ejemplo

**16. Retorno de `principal`**
¿`principal()` puede devolver `ent32`/`ent64` (código de salida al SO) y opcionalmente recibir argumentos de línea de comandos (`principal(args)`), o los argumentos se leen desde un módulo `sistema`?
> Respuesta: si podra devolver `ent32`/`ent64` y los argumentos de linea de comandos se tomaran desde el modulo sistema

---

## 4. Módulos, Purga y Librería Estándar

**17. Visibilidad (`exportar` vs `publico`)**
En el MD `exportar` marca una raíz para La Purga (símbolo que sobrevive aunque `principal` no lo llame). ¿Necesitamos diferenciar:
- `publico`: visible para otros módulos `.hu`, pero **sí** se purga si nadie lo usa.
- `exportar`: símbolo público de la ABI del binario y raíz fija de La Purga.
¿O prefieres otro esquema?
> Respuesta: me parece tu esquema

**18. Resolución de `usar`**
- Al escribir `usar consola`, ¿siempre se accede calificado (`consola.escribir`) o también permites alias (`usar consola como c`) e importación selectiva?
- ¿Cómo mapean los módulos a archivos? (Ej: `usar a.b` → `a/b.hu`).
> Respuesta: siempre accede calificado

**19. Librería estándar mínima para autocompilación**
Para que el compilador en `.hu` pueda compilarse a sí mismo sin dependencias externas, ¿qué módulos estándar mínimos definimos para v1? Propuesta base: `sistema` (args, salir, syscalls/kernel32), `memoria` (arenas, reservar/liberar), `archivo` (leer/escribir archivos), `consola` (stdout/stderr), `texto` (comparar, formatear números). ¿Quitarías o agregarías alguno?
> Respuesta: si me parecen bien 

**20. Funciones externas (`FFI`)**
En Windows hay que llamar a `kernel32.dll`. ¿Agregamos una sintaxis `externa funcion ...` para importar símbolos de DLL/SO (con su convención de llamada), o eso solo existe internamente en el compilador?
> Respuesta: porfavor añadelo

---

## 5. Comandos CLI (`huitzi`) y herramientas

**21. Estilo del CLI**
¿Prefieres estilo directo tipo GCC (`huitzi programa.hu -o programa [banderas]`) o subcomandos (`huitzi compilar`, `huitzi ejecutar`, `huitzi probar`)?
> Respuesta: subcomandos cuando los tengas me pasas la lista de comportamientos y yo los bautizo

**22. Valores de `--destino`**
¿Qué nombres exactos quieres? Ej: `linux` / `windows`, o explícitos con arquitectura como `linux-x64` / `windows-x64` (pensando a futuro si alguna vez añades ARM64).
> Respuesta: explicitos

**23. Banderas de diagnóstico y RAM**
Además de `--ver-ast`, `--ver-ir`, `--ver-asm`, `--explica-purga`, `--sin-optimizar`, `--cpu`, `--ajuste`, `--fma`, ¿quieres banderas como:
- `--reporte-memoria` (muestra tamaño y relleno ahorrado de cada `estructura`, y tamaño de `.text`/`.rodata`/`.data`/`.bss`)?
- `--sin-pasada=<nombre>` (para aislar bugs del optimizador, como sugiere la tabla de riesgos del MD)?
> Respuesta: si quiero las banderas

---

## 6. Nombres y estructura del repositorio

**24. Idioma interno del proyecto**
¿Carpetas, nombres de archivos, comentarios e identificadores internos del compilador (tanto en la semilla ASM como en el compilador `.hu`) irán **100% en español**?
> Respuesta: sip todo en español

**25. Estructura de directorios**
¿Te parece bien esta organización base o prefieres otra?
- `docs/` (especificación congelada v1, gramática formal, decisiones de ABI y RAM)
- `ejemplos/` (los 20 programas de la Fase 0)
- `semilla/` (compilador mínimo en ASM NASM)
- `compilador/` (el compilador real en `.hu`)
- `bib/` (librería estándar mínima en `.hu`)
- `pruebas/` (suite automatizada y benchmarks contra `gcc -O2`)
> Respuesta: docus/, ejemplos/ semilla/, copilador/, la primera libreria la base se llamara tenochtitlan o tenoch y pruebas/

---

## 7. Semilla en ASM y entorno de pruebas

**26. Alcance del subconjunto de la semilla**
Como la semilla se escribe a mano en ASM, mientras más pequeña sea, menos bugs y menos semanas toma. ¿Estás de acuerdo en que la semilla soporte **solo** el mínimo indispensable para compilar la Etapa 1 (enteros `ent64`/`nat8`, punteros, `estructura fija`, `si`/`sino`, `mientras`, `funcion`, `global`, `usar` simple, sin flotantes, sin `para`, sin `arena`, sin optimizaciones) y que todo lo demás nazca ya escrito en `.hu`?
> Respuesta: si estoy de acuerdp

**27. Plataforma donde corre la semilla**
¿La semilla en ASM necesita correr nativamente en Linux y Windows, o basta con que corra en Linux produciendo ensamblador válido para **ambos** destinos (`--destino=linux` y `--destino=windows`), y luego la Etapa 1/2 ya genera el compilador nativo de Windows?
> Respuesta: nativo en ambas 

**28. Herramientas disponibles en tu equipo**
En este entorno Linux, ¿tienes (o quieres instalar) `nasm`, `ld`, `lld-link`, `gcc` y `wine` para probar los ejecutables PE de Windows directamente desde Linux, o pruebas Windows en otra máquina/VM?
> Respuesta: si puedes instalarlos



. Últimos 6 micro-detalles para no asumir nada
Declaración de variables: ¿Confirmamos variable x: ent64 = 10; (con dos puntos :) y constante N: ent64 = 10;?
Rango para, segun y enumeracion:si
En para i en 0..10: ¿.. es exclusivo (0 a 9) y agregamos ..= inclusivo (0 a 10)?
¿Incluimos segun (switch) y enumeracion (enum de enteros) en la v1?
texto y car:si
Sobre tu idea de usar solo puntero + centinela (8 bytes en vez de 16 como Rust): ¿confirmamos usar byte nulo \0 como centinela de corte? (Así los textos pueden llevar saltos de línea \n adentro y además se pasan directo a kernel32.dll y syscalls de Linux sin copiar nada en RAM).
¿car = 1 byte (nat8)?si me parece bien
Sintaxis de funciones ligadas a tipos (métodos): ¿Cuál prefieres?
Estilo A: funcion Punto.mover(este: puntero Punto, dx: ent64)
Estilo B: funcion (este: puntero Punto) mover(dx: ent64)
Traceback y RAM: ¿Incluimos la tabla de nombres para traceback solo con bandera de depuración (0 bytes extra en el binario final de producción), o siempre con una tabla compacta?estilo b y solo la tabla en modo depuracion para produccion purga y que solo ejecute codigos de error 
Nombres de dos carpetas:
Para la librería base: ¿te quedas con tenoch/ o tenochtitlan/? tenoch, el comando para cargar librerias sera codice<tenoch>, codice<chichen> etc
Escribiste copilador/: ¿fue typo de compilador/ o lo quieres literal copilador/? el compilador buena cuestion se llamara Xochiquetzal