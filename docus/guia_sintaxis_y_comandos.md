# Guía práctica de sintaxis y primeros comandos — Huitzilopochtli

Esta guía cubre todo lo que **ya funciona hoy** en Huitzilopochtli (`.hu`) y el CLI `./xochi`.

---

## 1. Reglas de oro de la sintaxis

1. **Bloques por sangría (estilo Python)**:
   - Todo bloque (`funcion`, `si`, `sino_si`, `sino`, `mientras`) abre con `:` al final de la línea y se delimita con **4 espacios** (prohibido mezclar tabuladores).
2. **Sentencias con `;`**:
   - Toda instrucción simple termina en `;` (`variable`, `constante`, asignación, `retornar`, `romper`, `continuar`, llamadas a función).
3. **Código 100% ASCII sin acentos ni `ñ`**:
   - Identificadores y palabras clave van sin acentos (`funcion`, `si`, `retornar`, `logico`).
   - Los acentos y `ñ` sí se permiten en comentarios (`# ...`, `/* ... */`, `### ... ###`) y dentro de textos (`"..."`).
4. **Importar librerías**:
   - Se usa `codice<...>;` al inicio del archivo y se llama siempre con el nombre del módulo: `consola.escribir(...)`.

---

## 2. Estructura mínima de un programa

```hu
codice<tenoch.consola>;

funcion principal() -> ent64:
    consola.escribir("Hola desde Huitzilopochtli!\n");
    retornar 0;
```

---

## 3. Tipos disponibles hoy

| Tipo | Descripción | Tamaño | Ejemplo |
|---|---|---|---|
| `ent8` `ent16` `ent32` `ent64` | Entero con signo | 1, 2, 4, 8 bytes | `variable n: ent32 = -42;` |
| `nat8` `nat16` `nat32` `nat64` | Entero sin signo | 1, 2, 4, 8 bytes | `variable m: nat16 = 65535;` |
| `real32` `real64` | Decimal IEEE 754 (SSE2) | 4, 8 bytes | `variable pi: real64 = 3.14159;` |
| `carac` | Carácter ASCII (`nat8`) | 1 byte | `variable c: carac = 'A';` |
| `logico` | Booleano (`verdadero` / `falso`) | 1 byte | `variable ok: logico = verdadero;` |
| `texto` | Puntero terminado en `\0` | 8 bytes | `variable s: texto = "Hola";` |
| `puntero T` | Dirección de memoria a tipo `T` | 8 bytes | `variable p: puntero ent64 = dir(n);` |
| `T[n]` | Arreglo fijo en pila | `n * tam(T)` | `variable a: ent64[4];` |

- **Conversiones solas**: solo cuando no se pierde nada (`ent8` → `ent16` → `ent32` → `ent64`, `nat8` → `ent16`, `real32` → `real64`).
- **Conversiones explícitas**: `Tipo(x)`, por ejemplo `ent8(x)`, `nat64(x)`, `real32(x)`. Si no cabe, se cortan los bits altos.
- **Cuentas en 64 bits**: con `variable a: nat8 = 200;`, `a + 100` vale 300. El valor se recorta solo al guardarlo en algo más chico: `variable b: nat8 = a + 100;` deja 44.
- **Con signo y sin signo**: los tipos chicos se mezclan sin problema (la cuenta es de 64 bits). `nat64` con un entero con signo pide conversión.
- Un número escrito directamente toma el tipo del otro lado; si no cabe, es error.
- El resultado de una comparación vale 0 o 1 y se puede sumar o multiplicar sin convertir: `(a > 0) * 1000`.
- **Punteros y arreglos**: `dir(x)` obtiene la dirección, `p[0]` o `a[i]` lee/escribe el elemento, `s[i]` lee el byte `i` de un `texto`, `nulo` representa el puntero 0.

---

## 4. Variables, operadores y control de flujo

```hu
global CONTADOR: ent64 = 0;

funcion ejemplo(a: ent64, b: ent64) -> ent64:
    constante LIMITE: ent64 = 100;
    variable x: ent64;              # sin inicializar (0 instrucciones)
    x = a + b * 2;
    x += 5;
    x -= 1;
    x *= 3;
    x /= 2;
    x %= LIMITE;

    si x > 50 && b != 0:
        retornar x;
    sino_si x == 0 || !verdadero:
        retornar 1;
    sino:
        retornar 0;
```

Ciclos:
```hu
variable i: ent64 = 0;
mientras i < 10:
    i += 1;
    si (i % 2) == 0:
        continuar;
    si i == 7:
        romper;
```

Operadores bit a bit: `&`, `|`, `^`, `~`, `<<`, `>>`, y sus asignaciones `&=`, `|=`, `^=`, `<<=`, `>>=`. Los literales se pueden escribir en hexadecimal (`0xFF`) o binario (`0b1010_0101`). `>>` conserva el signo.

Precedencia, de menor a mayor: `||`, `&&`, `|`, `^`, `&`, `== !=`, `< <= > >=`, `<< >>`, `+ -`, `* / %`, y los unarios `- ! ~`. Como en C, `x & 1 == 1` se lee `x & (1 == 1)`.

Ciclo `para`:
```hu
para i en 0..10:        # 0 a 9
    ...
para i en 0..=10:       # 0 a 10
    ...
```

- El límite se calcula una sola vez, al entrar.
- El contador vive solo dentro del ciclo y toma el tipo de los límites (`ent64` si ambos son números).
- Si el inicio no es menor que el límite, no se repite ninguna vez. Solo cuenta hacia arriba.
- `romper` y `continuar` funcionan igual que en `mientras`.

### Punto flotante `real32` y `real64`

```hu
global PI: real64 = 3.141592653589793;

funcion area(radio: real64) -> real64:
    retornar PI * radio * radio;
```

- Hay `+ - * /`, comparaciones, `+= -= *= /=`, arreglos (`real32[n]`, `real64[n]`), globales, parámetros y retorno. `%` y los operadores de bits son solo para enteros.
- `ent64` y `real64` no se mezclan solos: convierte con `real64(x)` o `ent64(x)` (este último corta los decimales).
- Un número entero escrito directamente sí se acepta donde va un real: `x * 2`, `variable y: real64 = 7;`. Ojo: `3 / 4` entre dos enteros no, porque daría 0; escribe `3.0 / 4`.
- `consola.escribir_real` muestra hasta 6 decimales; desde un billón (1e12) usa notación `1.5e+13`, y muestra `inf` o `nan` cuando toca.
- La semilla no compila reales: usa `./xochi`, que ya compila con Xochiquetzal. En Windows usa `xochiquetzal/xochiquetzal.exe entrada.hu salida.asm windows-x64`.

### Errores de compilación

Lo que el compilador no reconoce no se compila: se detiene con `archivo:linea: error: ...`. Esto incluye funciones mal escritas, variables sin declarar, número incorrecto de argumentos, y partes del lenguaje que todavía no están implementadas.

---

## 5. Librería base `tenoch.consola`

```hu
codice<tenoch.consola>;
```

| Función | Qué hace |
|---|---|
| `consola.escribir(s)` | Imprime un `texto` en pantalla |
| `consola.escribir_ent(n)` | Imprime un `ent64` |
| `consola.escribir_real(x)` | Imprime un `real64` (hasta 6 decimales) |
| `consola.leer_linea()` | Lee una línea de teclado y devuelve `texto` |
| `consola.leer_ent()` | Lee un entero `ent64` desde teclado |
| `consola.leer_real()` | Lee un decimal `real64` desde teclado |
| `consola.leer_carac()` | Lee un carácter `carac` desde teclado |
| `consola.tecla_sin_espera()` | Devuelve la tecla pulsada como `carac`, o `0` si no hay ninguna; no espera Enter. Enter = 10, Retroceso = 8. Las flechas no son portables: en Linux llegan como 3 códigos y en Windows se ignoran |
| `sistema.dormir_ms(ms)` | Pausa el programa `ms` milisegundos; con 0 o negativo regresa de inmediato. Requiere `codice<tenoch.sistema>;` |

### `tenoch.mate`

```hu
codice<tenoch.mate>;
```

| Función | Qué hace |
|---|---|
| `mate.raizcuadrada(x)` | Raíz cuadrada; `real32` si `x` es `real32`, si no `real64` |
| `mate.potencia(base, exp)` | Dos enteros dan entero; con algún real da real (`potencia(2.0, 0.5)`) |
| `mate.leytlatoani(x)` | Valor absoluto, entero o real |
| `mate.minimo(a, b)` / `mate.maximo(a, b)` | El menor o el mayor de dos números |

Todas menos `potencia` se escriben en línea, sin llamada.

### `tenoch.memoria`

`creaarena(bytes)`, `damebytes(arena, n)`, `terminaarena(arena)`, `damebloque(n)`, `adiosbloque(p)`, `copialoya(destino, origen, n)`, `llenaloya(destino, valor, n)`.

### `al_salir`

`al_salir llamada();` o un bloque `al_salir:`. Se ejecuta al salir del bloque (también con `romper`, `continuar` y `retornar`), del último al primero.

La documentación completa está en Itzamná.

---

## 6. Comandos de `./xochi` (ya funcionando)

```bash
./xochi compilemos programa.hu -o programa
./xochi compilemos programa.hu -o programa.exe --destino=windows-x64
./xochi ejecutemos programa.hu
./xochi ejecutemos programa.hu --destino=windows-x64
./xochi chequemos programa.hu
./xochi ensamblemos programa.hu
./xochi auditemos programa.hu
./xochi comparemos programa.hu programa.c
./xochi probemos
./xochi revisemos

# Nuevos subcomandos bautizados
./xochi creemos mi_proyecto
./xochi limpiemos
./xochi formateemos programa.hu
./xochi mostremos programa.hu
./xochi depuremos programa.hu
./xochi gemelos programa.hu -o salida
./xochi observemos programa.hu
./xochi empaquemos mi_modulo.hu
```

---

## 7. Módulos de `tenoch` (nombres oficiales)

Esta es la lista de nombres reservados; los que aún no están implementados dan error al compilar.

| Módulo | Funciones |
|---|---|
| `tenoch.consola` | `escribir`, `escribir_ent`, `escribir_real`, `leer_linea`, `leer_ent`, `leer_real`, `leer_carac` |
| `tenoch.archivo` | `leelo(ruta)`, `escribelo(ruta, texto)`, `verificalo(ruta)`, `borralo(ruta)` |
| `tenoch.sistema` | `queargumentos()`, `cualargumento(i)`, `terminalo(cod)`, `quees(nombre)` |
| `tenoch.memoria` | `creaarena(tam)`, `damebytes(a, n)`, `terminaarena(a)`, `damebloque(n)`, `adiosbloque(p)`, `copialoya(dst, src, n)`, `llenaloya(dst, val, n)` |
| `tenoch.texto` | `cuentaletra(s)`, `comparaletra(a, b)`, `buscaletra(s, c)`, `conviertealetra(n, buf)`, `convierteaent(s)` |
| `tenoch.mate` | `raizcuadrada(x)`, `leytlatoani(x)`, `potencia(base, exp)`, `minimo(a, b)`, `maximo(a, b)` |
