# Códice `tenoch` (Biblioteca base)

`tenoch` es el códice integrado del núcleo de Huitzilopochtli. Se importa de forma modular o completa:

```hu
códice<tenoch>;                  # Importa todos los submódulos
códice<tenoch.consola>;          # Solo consola
códice<tenoch.sistema>;          # Solo sistema
códice<tenoch.archivo>;          # Solo archivos
códice<tenoch.memoria>;          # Solo memoria
códice<tenoch.mate>;             # Solo matemáticas
códice<tenoch.texto>;            # Solo cadenas de texto
```

Solo las rutinas realmente invocadas entran al binario final (**La Purga**).

---

## `tenoch.consola` — Entrada y salida estándar

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `escribir` | `consola.escribir(s: texto)` | Imprime una cadena terminada en `\0` |
| `escribir_ent` | `consola.escribir_ent(n: ent64)` | Imprime entero con signo (64-bit) o sin signo (`nat64`) |
| `escribir_real` | `consola.escribir_real(x: real64)` | Imprime número decimal `real64` |
| `leer_linea` | `consola.leer_linea() -> texto` | Lee una línea de teclado (sin `\n`) |
| `leer_ent` | `consola.leer_ent() -> ent64` | Lee un entero desde entrada estándar |
| `leer_real` | `consola.leer_real() -> real64` | Lee un decimal `real64` desde entrada estándar |
| `leer_carac` | `consola.leer_carac() -> carac` | Lee un carácter |
| `tecla_sin_espera` | `consola.tecla_sin_espera() -> carac` | Lectura no bloqueante; devuelve `'\0'` si no hay tecla |

---

## `tenoch.sistema` — Proceso, argumentos y tiempo

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `queargumentos` | `sistema.queargumentos() -> ent64` | Cantidad de argumentos (`argc`) |
| `cualargumento` | `sistema.cualargumento(i: ent64) -> texto` | Argumento en índice `i` (`0` es el programa) |
| `quees` | `sistema.quees(nombre: texto) -> texto` | Lee variable de entorno; `""` si no existe |
| `dormir_ms` | `sistema.dormir_ms(ms: ent64)` | Pausa la ejecución `ms` milisegundos |
| `terminalo` | `sistema.terminalo(codigo: ent64)` | Finaliza el proceso inmediatamente (no corre `al_salir`) |

---

## `tenoch.archivo` — Lectura y escritura de archivos

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `leelo` | `archivo.leelo(ruta: texto) -> texto` | Lee el archivo completo a memoria; `nulo` si falla |
| `escribelo` | `archivo.escribelo(ruta: texto, contenido: texto) -> ent64` | Escribe/sobrescribe archivo; `0` si éxito |
| `verificalo` | `archivo.verificalo(ruta: texto) -> ent64` | Devuelve `1` si el archivo existe, `0` si no |
| `borralo` | `archivo.borralo(ruta: texto) -> ent64` | Elimina el archivo; devuelve `0` si éxito, `-1` si falla |

---

## `tenoch.memoria` — Bloques y arenas

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `damebloque` | `memoria.damebloque(bytes: ent64) -> puntero nat8` | Reserva bloque dinámico en el montículo |
| `adiosbloque` | `memoria.adiosbloque(p: puntero nat8)` | Libera un bloque reservado |
| `damebytes` | `memoria.damebytes(arena: puntero nat8, bytes: ent64) -> puntero nat8` | Asigna `bytes` dentro de una arena |
| `creaarena` | `memoria.creaarena(tam: ent64) -> puntero nat8` | Crea una arena lineal de `tam` bytes |
| `terminaarena` | `memoria.terminaarena(arena: puntero nat8)` | Libera la arena completa |
| `copialoya` | `memoria.copialoya(dst: puntero nat8, src: puntero nat8, n: ent64)` | Copia `n` bytes (`memcpy`) |
| `llenaloya` | `memoria.llenaloya(dst: puntero nat8, val: ent64, n: ent64)` | Rellena `n` bytes con `val` (`memset`) |

---

## `tenoch.mate` — Operaciones matemáticas

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `raizcuadrada` | `mate.raizcuadrada(x: real64) -> real64` | Raíz cuadrada (`sqrtsd`) |
| `leytlatoani` | `mate.leytlatoani(x: ent64\|real64)` | Valor absoluto (Ley del tlatoani: ningún negativo) |
| `minimo` | `mate.minimo(a, b)` | Mínimo entre dos enteros o dos reales |
| `maximo` | `mate.maximo(a, b)` | Máximo entre dos enteros o dos reales |
| `potencia` | `mate.potencia(base, exp)` | Potencia entera o real |

---

## `tenoch.texto` — Utilidades de cadenas terminadas en `\0`

| Función | Firma / Uso | Descripción |
| --- | --- | --- |
| `cuentaletra` | `texto.cuentaletra(s: texto) -> ent64` | Longitud de la cadena (sin `\0`) |
| `comparaletra` | `texto.comparaletra(a: texto, b: texto) -> ent64` | `0` si son iguales, `< 0` si `a < b`, `> 0` si `a > b` |
| `buscaletra` | `texto.buscaletra(pajar: texto, aguja: texto) -> ent64` | Índice base-0 de `aguja` en `pajar`, o `-1` si no aparece |
| `convierteaent` | `texto.convierteaent(s: texto) -> ent64` | Convierte texto decimal con signo a `ent64` |
| `conviertealetra` | `texto.conviertealetra(n: ent64) -> texto` | Convierte `ent64` a cadena decimal en búfer interno |
