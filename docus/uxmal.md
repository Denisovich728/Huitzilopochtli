# Códice `uxmal` (Interfaz gráfica nativa)

`uxmal` provee ventanas gráficas, dibujo 2D, entrada de teclado/ratón y pantalla completa usando FFI directa al sistema operativo sin dependencias externas pesadas.

## Backends disponibles

| Módulo | Plataforma | Tecnología | Auto-enlazado (`./xochi`) |
| --- | --- | --- | --- |
| `uxmal.wayland` | Linux (Wayland) | Protocolo binario Wayland + triple búfer `wl_shm` + `xdg-shell` | `-lc` (cero `libX11`, cero `libwayland-client`) |
| `uxmal.ventana` | Linux (X11 / XWayland) | `libX11` con doble búfer (`XCreatePixmap` + `XCopyArea`) | `-lX11 -lc` |
| `uxmal.ventana_win` | Windows (`windows-x64`) | Win32 + GDI32 (`user32`, `gdi32`) | `-luser32 -lgdi32` |

---

## API pública unificada

Todos los backends comparten exactamente las mismas funciones públicas (cambia solo el prefijo del módulo: `wayland.`, `ventana.` o `ventana_win.`):

| Función | Firma | Descripción |
| --- | --- | --- |
| `color` | `color(r: ent64, g: ent64, b: ent64) -> ent64` | Empaqueta color RGB `0..255` en formato nativo |
| `abrir` | `abrir(titulo: texto, ancho: ent64, alto: ent64) -> logico` | Abre la ventana; devuelve `verdadero` si tuvo éxito |
| `abierta` | `abierta() -> logico` | Indica si la ventana sigue abierta |
| `procesar_eventos` | `procesar_eventos() -> ent64` | Procesa eventos pendientes y devuelve el código de tecla |
| `tecla` | `tecla() -> ent64` | Último código de tecla presionada en el cuadro |
| `clic` | `clic() -> ent64` | `1` si hubo clic izquierdo en el cuadro actual; `0` si no |
| `raton_x` / `raton_y` | `raton_x() -> ent64`, `raton_y() -> ent64` | Posición del puntero en coordenadas de ventana |
| `ancho` / `alto` | `ancho() -> ent64`, `alto() -> ent64` | Dimensiones actuales de la ventana (se actualizan al redimensionar o entrar a pantalla completa) |
| `pantalla_completa` | `pantalla_completa(activo: logico)` | Activa o desactiva pantalla completa |
| `alternar_pantalla_completa` | `alternar_pantalla_completa() -> logico` | Alterna pantalla completa y devuelve el nuevo estado |
| `es_pantalla_completa` | `es_pantalla_completa() -> logico` | Consulta si la ventana está en pantalla completa |
| `limpiar` | `limpiar(c: ent64)` | Rellena todo el lienzo con el color `c` |
| `pixel` | `pixel(x: ent64, y: ent64, c: ent64)` | Dibuja un píxel en `(x, y)` (disponible en `uxmal.wayland`) |
| `rectangulo` | `rectangulo(x: ent64, y: ent64, w: ent64, h: ent64, c: ent64)` | Dibuja un rectángulo relleno |
| `texto_en` | `texto_en(x: ent64, y: ent64, s: texto, c: ent64)` | Dibuja texto (fuente 5×7 integrada en Wayland; fuente del sistema en X11/Win32) |
| `presentar` | `presentar()` | Muestra el cuadro dibujado (`wl_surface.commit` / `XCopyArea` / `GdiFlush`) |
| `cerrar` | `cerrar()` | Libera memoria compartida, búferes y cierra la ventana |

### Códigos de tecla comunes (`procesar_eventos()`)

- `27`: `ESC`
- `32`: `Espacio`
- `65293`: `Enter`
- `65361` / `65362` / `65363` / `65364`: Flechas `Izquierda` / `Arriba` / `Derecha` / `Abajo`
- `65480`: `F11`
- Letras ASCII (`97..122` para `a..z`) y dígitos (`48..57` para `0..9`)

---

## Ejemplo mínimo (`uxmal.wayland`)

```hu
códice<tenoch.sistema>;
códice<uxmal.wayland>;

función principal() -> ent64:
    si !wayland.abrir("Mi ventana Wayland", 640, 400):
        retornar 1;

    mientras wayland.abierta():
        variable t: ent64 = wayland.procesar_eventos();
        si t == 27:
            romper;
        si t == 65480:
            wayland.alternar_pantalla_completa();

        wayland.limpiar(wayland.color(20, 22, 34));
        wayland.rectangulo(40, 40, 120, 80, wayland.color(166, 227, 161));
        wayland.texto_en(40, 160, "HOLA WAYLAND", wayland.color(255, 255, 255));
        wayland.presentar();
        sistema.dormir_ms(16);

    wayland.cerrar();
    retornar 0;
```

Ver ejemplos completos: [32_ventana_uxmal.hu](../ejemplos/32_ventana_uxmal.hu), [38_raycaster_3d.hu](../ejemplos/38_raycaster_3d.hu) y [40_particulas_wayland.hu](../ejemplos/40_particulas_wayland.hu).
