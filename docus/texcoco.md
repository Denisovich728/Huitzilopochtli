# Códice `texcoco` — Estructuras de datos dinámicas y JSON

El códice `texcoco` proporciona colecciones dinámicas sobre `tenoch.memoria` y un analizador JSON ligero, portables entre Linux x86-64 y Windows x64.

## Módulos

### `texcoco.lista`
Arreglo dinámico de enteros/punteros de 64 bits (`ent64`).

```hu
codice<texcoco.lista>;
```

| Función | Descripción |
|---|---|
| `lista.crear(cap_ini)` | Crea una `puntero Lista` con capacidad inicial |
| `lista.destruir(l)` | Libera el arreglo interno y la estructura `Lista` |
| `lista.agregar(l, val)` | Agrega `val` al final (redimensiona automáticamente) |
| `lista.obtener(l, idx)` | Devuelve el elemento en `idx` (o `0` si está fuera de rango) |
| `lista.poner(l, idx, val)` | Reemplaza el elemento en `idx` |
| `lista.quitar_ultimo(l)` | Extrae y devuelve el último elemento |
| `lista.longitud(l)` | Devuelve la cantidad de elementos |
| `lista.limpiar(l)` | Reinicia la longitud a `0` sin liberar la capacidad |

### `texcoco.mapa`
Tabla hash (`texto -> ent64`) con direccionamiento abierto y hash FNV-1a de 64 bits.

```hu
codice<texcoco.mapa>;
```

| Función | Descripción |
|---|---|
| `mapa.crear(cap_ini)` | Crea un `puntero Mapa` |
| `mapa.destruir(m)` | Libera claves duplicadas, arreglos internos y la estructura `Mapa` |
| `mapa.poner(m, clave, valor)` | Inserta o actualiza `clave -> valor` (con rehash automático) |
| `mapa.obtener(m, clave)` | Devuelve el valor asociado o `0` si no existe |
| `mapa.tiene(m, clave)` | Devuelve `1` si la clave existe, `0` si no |
| `mapa.eliminar(m, clave)` | Elimina `clave` y devuelve `1` si existía |
| `mapa.longitud(m)` | Devuelve el número de entradas activas |

### `texcoco.json`
Analizador JSON ligero construido sobre `texcoco.lista` y `texcoco.mapa`.

```hu
codice<texcoco.json>;
```

Constantes de tipo: `json.JSON_NULO` (`0`), `json.JSON_LOGICO` (`1`), `json.JSON_ENTERO` (`2`), `json.JSON_TEXTO` (`3`), `json.JSON_ARREGLO` (`4`), `json.JSON_OBJETO` (`5`).

| Función | Descripción |
|---|---|
| `json.analizar(src)` | Analiza un texto JSON y devuelve `puntero JsonValor` |
| `json.destruir(v)` | Libera recursivamente el árbol `JsonValor` |
| `json.campo(v, clave)` | Obtiene el `puntero JsonValor` de una clave en un objeto |
| `json.elem(v, idx)` | Obtiene el `puntero JsonValor` en `idx` de un arreglo |
| `json.como_ent(v)` | Extrae el valor `ent64` |
| `json.como_texto(v)` | Extrae el valor `texto` |
| `json.como_logico(v)` | Extrae `1` o `0` de un valor lógico |

Ejemplo completo en [45_texcoco_datos_json.hu](file:///mnt/Ardent-Prayer/Proyecto%20Huitzilopochtli/ejemplos/45_texcoco_datos_json.hu).
