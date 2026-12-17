# Historial de cambios (Changelog)

Todos los cambios relevantes de **Proyecto Huitzilopochtli** y su compilador autocompilado **Xochiquetzal** se documentan en este archivo.

## [v1.1] - 2026-12-17

### Agregado
- **Códice `tepexi` (Criptografía auditada):**
  - `tepexi/cripto.hu`: SHA-256 (FIPS 180-4), HMAC-SHA256 (RFC 2104/4231), PBKDF2-HMAC-SHA256 (RFC 7914), Base64 estricto (RFC 4648), `igual_tiempo_constante` y `limpiar_seguro`.
  - `tepexi/aead.hu`: ChaCha20-Poly1305 AEAD (RFC 8439) con Poly1305 radix-$2^{26}$ y verificación de *tag* en tiempo constante.
  - `tepexi/azar.hu` (`getrandom`) y `tepexi/azar_win.hu` (`BCryptGenRandom`), con auto-enlazado en `./xochi` (`-lc` / `-lbcrypt`).
  - Auditoría `./pruebas/auditoria_tepexi.sh` (62 pruebas Linux + 62 Wine + 650 casos de fuzzing diferencial contra OpenSSL/`cryptography`), `ejemplos/48_tepexi_cripto_aead.hu`, sección 21 en `pruebas/probar_xochi.sh`, registro en `amaxcali.txt` y documentación en `docus/tepexi.md`.

## [v1.0] - 2026-12-16

### Agregado
- **Lanzamiento `v1.0` de Huitzilopochtli y Xochiquetzal:**
  - **Protocolo Tezcatlipoca (`tezcatlipoca/pruebas.hu`):** marco de pruebas unitarias nativo (`iniciar`, `asegurar`, `asegurar_igual`, `asegurar_texto`, `resumen`) y `ejemplos/46_pruebas_tezcatlipoca.hu`.
  - **Tzitzimime LSP (`./tzitzimime` / `extras/tzitzimime/tzitzimime.py`):** servidor LSP 3.17 sobre `stdio` con diagnósticos en vivo vía `./xochi chequemos`, autocompletado de códices y palabras clave, hover y símbolos del documento, conectado directamente a la extensión de VS Code / Antigravity (`extras/vscode-huitzilopochtli/extension.js` v1.0.0) e instalado automáticamente por `instalar_escritorio.sh`.
  - Banner del compilador actualizado a `Xochiquetzal v1.0`, catálogo `amaxcali.txt` con `tezcatlipoca` y sección 20 en `pruebas/probar_xochi.sh`.

## [v0.17] - 2026-12-16

### Agregado
- **Cierre de `tenoch` y ensamblador en línea (`asm`):**
  - `tenoch.texto`: `cuentaletra`, `comparaletra`, `buscaletra`, `convierteaent`, `conviertealetra` (Linux y Win64).
  - `tenoch.archivo`: `verificalo` (`access`/`GetFileAttributesA`) y `borralo` (`unlink`/`DeleteFileA`).
  - Sentencia `asm("...");` para insertar instrucciones NASM directamente en el flujo de la función.
- **Códice `texcoco`:** estructuras dinámicas `texcoco.lista` (`Lista`), `texcoco.mapa` (`Mapa` hash FNV-1a) y analizador `texcoco.json` (`JsonValor`).
- **Paynal dinámico (`amaxcali.txt`):** catálogo remoto de paquetes, selección de versión del compilador (`instalar todo [reciente|vX.Y]`, `instalar compilador [reciente|vX.Y]`, `versiones`, `usar <reciente|vX.Y>`).
- **Ejemplos y pruebas:** `ejemplos/44_tenoch_texto_archivo_asm.hu`, `ejemplos/45_texcoco_datos_json.hu` y sección 19 en `pruebas/probar_xochi.sh`.

## [v0.16] - 2026-12-16

### Agregado
- **Constantes globales con expresiones y `real64`/`real32`:** evaluación en tiempo de compilación (`+ - * / % << >> & | ^`, paréntesis y referencias a constantes previas) y soporte de constantes reales con signo (`ejemplos/43_constantes_y_win64_ffi.hu`).
- **Alineamiento automático de pila 16-byte en Win64 FFI:** todas las llamadas `externa funcion` (`0..12` parámetros) alinean `rsp` automáticamente para cumplir la ABI Win64 en instrucciones SIMD (`movaps`).
- **Optimizador IR v2:** nuevas pasadas peephole (`push rax; pop rax`, `add/sub rax, 0`, `mov rax, rax`).
- **`chichen` completo:** UDP y timeouts en `chichen.red`, paridad completa en `chichen.red_win` (DNS `resolver`, `ahora_ms`, UDP y timeouts), y cliente HTTPS/TLS `chichen.tls` sobre `libssl` (`ejemplos/42_chichen_udp_https.hu`).

## [v0.15] - 2026-12-15

### Agregado
- **Arquitectura modular de Xochiquetzal (`xochiquetzal/modulos/`):**
  - Extracción en módulos caja negra: `util_texto.hu` (UTF-8, crecimiento dinámico y utilidades de texto), `palabras_clave.hu` (tabla léxica), `aritmetica_magica.hu` (división mágica 64-bit de Warren) y `emisor_asm.hu` (búfer dinámico NASM).
  - Verificación de autocompilación Etapa 2 == Etapa 3 idéntica byte a byte (`156704` bytes).
- **Códice de multihilos `chacmultun`:**
  - `chacmultun/hilos.hu` (`pthread` / `libc` en Linux) y `chacmultun/hilos_win.hu` (`CreateThread` + `CRITICAL_SECTION` en Windows).
  - Ejemplo `ejemplos/41_hilos_chacmultun.hu` y sección 18 en `pruebas/probar_xochi.sh`.
- **Gestor de paquetes `paynal` e integración de escritorio:**
  - `./paynal` (`instalar`, `actualizar`, `quitar`, `listar`) e instalador remoto `extras/sistema/instalar_huitzilopochtli.sh` sobre la rama `main` de GitHub.
  - Tipo MIME e icono `.hu` (`extras/sistema/instalar_escritorio.sh`) y extensión TextMate para VS Code (`extras/vscode-huitzilopochtli/`).
  - Licencia Apache-2.0 (`LICENSE`), atribución (`NOTICE`) y limpieza del repositorio (`.gitignore`).

## [v0.14] - 2026-12-15

### Agregado
- **Wayland nativo (`uxmal/wayland.hu`):**
  - Cliente de protocolo binario Wayland directo sobre socket UNIX (`wl_display`, `wl_registry`, `wl_compositor`, `wl_shm`, `xdg_wm_base`/`xdg_surface`/`xdg_toplevel` y `wl_seat`), enlazado únicamente a `libc` (cero `libX11` y cero `libwayland-client`).
  - Renderizado directo en RAM con **triple búfer `wl_shm`** (`memfd_create` + `mmap` + `wl_buffer.release`) sin parpadeos, fuente bitmap 5×7 integrada (`texto_en`), `pixel`, `rectangulo`, `limpiar`, ratón (`clic`, `raton_x`, `raton_y`), teclado y pantalla completa con restauración automática de tamaño.
- **Mejoras en `uxmal.ventana` (X11) y `uxmal.ventana_win` (Win32):**
  - Doble búfer X11 (`XCreatePixmap` + `XCopyArea`), soporte completo de pantalla completa (`pantalla_completa`, `alternar_pantalla_completa`, `ancho`, `alto`) y eventos de clic de ratón.
- **Auto-enlazado en `./xochi`:** soporte para `uxmal.wayland` y unificación de `resolver_extra_libs` también dentro de `./xochi auditemos`.
- **Nuevos juegos y demos de estrés:**
  - `ejemplos/35_snake_gui.hu`: Snake con GUI nativa.
  - `ejemplos/36_tetris_gui.hu`: Tetris completo con pieza fantasma, *wall-kicks* y marcador.
  - `ejemplos/37_space_invaders_gui.hu`: Space Invaders con escudos destructibles, OVNI y sistema de 128 partículas de explosión.
  - `ejemplos/38_raycaster_3d.hu`: Raycaster 3D DDA con minimapa y pantalla completa (`F11`/`F`).
  - `ejemplos/39_estres_particulas.hu` y `ejemplos/40_particulas_wayland.hu`: benchmarks interactivos de hasta 20,000 partículas en X11 y Wayland nativo (`30,328` bytes de binario final).

## [v0.13] - 2026-12-15

### Agregado
- **Códice GUI mínimo `uxmal`:**
  - `uxmal/ventana.hu`: ventanas nativas en Linux mediante FFI a X11 (`libX11`).
  - `uxmal/ventana_win.hu`: ventanas nativas en Windows mediante FFI a Win32 y GDI32 (`user32`, `gdi32`).
  - `ejemplos/32_ventana_uxmal.hu`: ventana interactiva con dibujo de rectángulos, texto y lectura de teclado.
- **Códice de red mínimo `chichen`:**
  - `chichen/red.hu`: sockets TCP POSIX en Linux (`libc`), resolución DNS IPv4 (`resolver` con `getaddrinfo`/`freeaddrinfo`) y reloj monotónico en milisegundos (`ahora_ms` con `clock_gettime`).
  - `chichen/red_win.hu`: sockets TCP en Windows (`ws2_32` / Winsock2).
  - `ejemplos/33_red_chichen.hu`: prueba TCP loopback cliente-servidor en `127.0.0.1`.
  - `ejemplos/34_ping_https.hu`: herramienta de ping TCP por URL (`https://...`, `http://...`, host o `:puerto`) con resolución DNS y estadísticas de RTT (`min`, `prom`, `max`).
- **Auto-enlazado en `./xochi`:** detección automática de `uxmal.ventana` (`-lX11 -lc` / `-luser32 -lgdi32`) y `chichen.red` (`-lc` / `-lws2_32`).
- **Pruebas:** secciones 16 (`uxmal`) y 17 (`chichen` Linux POSIX + Windows Winsock2 bajo Wine) en `pruebas/probar_xochi.sh`.
- **Documentación:** creación de `README.md`, `CHANGELOG.md` y actualización de `docus/itzamna.md`.

## [v0.12] - 2026-12-15

### Agregado
- **Tablas dinámicas sin límites fijos:** crecimiento dinámico vía `tenoch.memoria` para `buf_asm`, `buf_fuente_total`, `tok_*` y `cad_*`, y expansión de tablas internas del compilador.
- **Núcleo v1 completo del lenguaje:**
  - `enumeracion` y sentencia `segun` / `caso` / `defecto`.
  - `union`, bitfields y arreglos internos dentro de `estructura` y `union`.
  - Punteros a función (`funcion(T) -> R`).
- **Pruebas:** sección 15 en `pruebas/probar_xochi.sh` verificando `ejemplos/12_segun_enumeracion.hu`, `ejemplos/14_empaquetada_bitfields_union.hu` y `ejemplos/18_punteros_funcion.hu` en Linux y Windows.

## [v0.11] - 2026-12-15

### Agregado
- **Hasta 12 parámetros por función** siguiendo ABI SysV AMD64 (Linux) y Win64 (Windows) con paso por pila y alineación a 16 bytes.
- **FFI nativa (`externa funcion`):** enlace directo con bibliotecas externas del sistema (`-l<lib>` en `./xochi`), integrado con La Purga.
- **Módulos propios de usuario:** importación de archivos locales (`codice<mi_modulo>;`, `codice<carpeta.sub>;`) con visibilidad `publico`/privada, prefijado de símbolos y La Purga entre módulos.
- **Ejemplos y pruebas:** `ejemplos/mod_mate_extra.hu`, `ejemplos/31_modulos_ffi_params.hu` y sección 14 (incluyendo prueba FFI bajo Wine).

## [v0.10] - 2026-12-15

### Agregado
- **Ensamblador comentado:** emisión de comentarios `; L<linea>: <código>` por sentencia en el ASM generado (`em_comentario_linea`), preservado de forma segura por el optimizador de IR.
- **Ejemplo guía completo:** `ejemplos/30_guia_completa.hu` cubriendo tipos, estructuras, métodos, `para`, `al_salir` y consola.

## [v0.9] - 2026-12-15

### Agregado
- **Representación intermedia (IR) por función:** optimizador multipasada (`optimizar_funcion_ir`) con eliminación de saltos redundantes, código muerto tras `jmp`/`ret`, etiquetas no referenciadas y fusión peephole `mov`/`lea`.
- **Inspección de IR:** bandera `--ver-ir` en `xochiquetzal` y `./xochi observemos <archivo.hu> --ir`.
- **División y módulo mágico 64-bit:** reemplazo de `idiv` por multiplicación mágica con signo (algoritmo de Warren) para divisores constantes positivos.

## [v0.8] - 2026-12-15

### Agregado
- **Constantes globales (`constante`):** soporte global usable también en tamaños de arreglos y rangos `para`.
- **Optimizaciones de generación de código:** registro mínimo de callee-saved (`r12`–`r15`), omisión de marco `rbp` cuando no hay pila local, llamadas de 1 argumento sin `push`/`pop`, `cmp` directo, reducción de fuerza con `lea` (`*3`, `*5`, `*9`) y eliminación de saltos muertos en `parse_si`.
- **Ejemplos:** `ejemplos/29_constantes_y_optimizacion.hu` y compilación cruzada de `ejemplos/snake-v2(1).hu`.

## [v0.7] - 2026-12-15

### Agregado
- **Estructuras completas:** `estructura` (reordenada por alineación), `estructura fija` y `estructura empaquetada`.
- **Inicializadores y acceso a campos:** inicialización posicional o nominal (`Tipo { ... }`), lectura/escritura y asignación compuesta sobre campos (`v.c`, `ptr[i].c`, `arr[i].c`).
- **Métodos ligados a tipos:** `funcion (este: puntero Tipo) metodo(...)`.
- **Pruebas:** `ejemplos/07_estructura_fija.hu`, `ejemplos/13_metodos_estructuras.hu` y `ejemplos/28_estructuras_completo.hu`.

## [v0.6] - 2026-12-15

### Agregado
- **Soporte UTF-8 en español:** identificadores y palabras clave con `ñ` y acentos (`códice`, `función`, `público`, `lógico`, `año`, `cálculo`) en `ejemplos/27_espanol_utf8.hu`.
- **Consola UTF-8 en Windows:** configuración automática de página de códigos `65001` cuando hay salida a consola.
- **Mensajes de error mejorados:** mensajes en español con acentos, línea de código fuente y marcador `^` alineado en UTF-8.
- **Jubilación de la semilla ASM y archivo de versiones:** traslado de `semilla/` a `archivo/semilla/`, creación de `xochiquetzal/guardar_version.sh` y arranque de `./xochi` desde `xochiquetzal/versiones/$(cat ACTUAL)/`.

## [v0.1 – v0.5] - Etapa inicial (semilla)

### Agregado
- Arranque del compilador **Xochiquetzal** y CLI `./xochi` para `linux-x64` y `windows-x64`.
- Tipos enteros con y sin signo (`ent8`–`ent64`, `nat8`–`nat64`), reales IEEE 754 (`real32`, `real64`), `carac`, `logico`, `texto`, arreglos y punteros.
- Códice base `tenoch` (`consola`, `sistema`, `archivo`, `mate`, `memoria`), `al_salir`, `para` con rangos y **La Purga** de símbolos no utilizados.
