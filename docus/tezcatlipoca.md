# Protocolo Tezcatlipoca — Marco de pruebas unitarias

`tezcatlipoca.pruebas` es el marco ligero de pruebas unitarias en Huitzilopochtli.

```hu
codice<tezcatlipoca.pruebas>;
```

## API

| Función | Descripción |
|---|---|
| `pruebas.iniciar(nombre: texto)` | Reinicia contadores e imprime el encabezado de la suite |
| `pruebas.asegurar(cond: logico, desc: texto)` | Verifica que `cond` sea verdadero |
| `pruebas.asegurar_igual(esperado: ent64, actual: ent64, desc: texto)` | Verifica igualdad exacta de enteros |
| `pruebas.asegurar_texto(esperado: texto, actual: texto, desc: texto)` | Verifica igualdad de cadenas (`tenoch.texto`) |
| `pruebas.resumen() -> ent64` | Imprime el resumen y devuelve `0` si no hubo fallos, `1` en caso contrario |

Ejemplo completo en [46_pruebas_tezcatlipoca.hu](file:///mnt/Ardent-Prayer/Proyecto%20Huitzilopochtli/ejemplos/46_pruebas_tezcatlipoca.hu).
