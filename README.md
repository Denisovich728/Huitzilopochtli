<p align="center">
  <img src="assets/logo.svg" alt="Logo Proyecto Huitzilopochtli" width="220" />
</p>

# Proyecto Huitzilopochtli

Lenguaje de programación compilado en español para arquitectura **x86-64** (Linux y Windows), con compilador propio autocompilado (**Xochiquetzal**) escrito en el mismo lenguaje.

## Características técnicas

- **Sintaxis en español (UTF-8):** palabras clave e identificadores con `ñ` y acentos (`códice`, `función`, `público`, `lógico`, `año`, `cálculo`).
- **Tipos nativos:** enteros con y sin signo de 8 a 64 bits (`ent8`–`ent64`, `nat8`–`nat64`), reales IEEE 754 (`real32`, `real64`), `carac`, `logico`, `texto`, arreglos fijos y punteros.
- **Tipos compuestos y control:** `estructura` (`fija`, `empaquetada`, bitfields, arreglos internos), `union`, `enumeracion`, métodos ligados a tipos, punteros a función, `segun`/`caso`/`defecto`, `para` con rangos y `al_salir`.
- **Módulos y FFI:** importación de módulos locales (`codice<mi_modulo>;`) con visibilidad `publico`/privada y enlace directo a bibliotecas del sistema mediante `externa funcion` (hasta 12 parámetros en SysV AMD64 y Win64).
- **Optimizador y La Purga:** representación intermedia (IR) por función (`--ver-ir`), optimización multipasada, división mágica de 64 bits, comentarios `; L<linea>:` en el ensamblador y eliminación de código muerto entre módulos (**La Purga**).
- **Gráficos y red nativos:**
  - `uxmal.wayland`: protocolo binario Wayland directo sobre socket UNIX con triple búfer `wl_shm` en RAM, `xdg-shell`, `wl_seat` y pantalla completa (enlazado únicamente a `libc`).
  - `uxmal.ventana` / `uxmal.ventana_win`: X11 con doble búfer en Linux y Win32/GDI32 en Windows.
  - `chichen.red` / `chichen.red_win`: sockets TCP POSIX/Winsock2, resolución DNS IPv4 (`getaddrinfo`) y reloj monotónico (`ahora_ms`).
- **Doble objetivo nativo:** generación de ensamblador NASM para `linux-x64` (ELF64) y `windows-x64` (PE64/Win64).

## Muestras en ejecución

<p align="center">
  <img src="assets/demos/huitzilopochtli_terminal.svg" alt="Compilación y autocompilado de Huitzilopochtli en terminal" width="760" />
</p>

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/demos/huitzilopochtli_raycaster.gif" alt="Raycaster 3D DDA" width="100%" /><br />
      <sub><strong>Raycaster 3D DDA</strong> (<code>ejemplos/38_raycaster_3d.hu</code>) — minimapa y pantalla completa</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/demos/huitzilopochtli_particulas.gif" alt="Estrés de 20,000 partículas en Wayland" width="100%" /><br />
      <sub><strong>20,000 partículas en Wayland nativo</strong> (<code>ejemplos/40_particulas_wayland.hu</code>) — <code>wl_shm</code> sin <code>libX11</code></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="assets/demos/huitzilopochtli_space_invaders.gif" alt="Space Invaders GUI" width="100%" /><br />
      <sub><strong>Space Invaders</strong> (<code>ejemplos/37_space_invaders_gui.hu</code>) — escudos y 128 partículas</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/demos/huitzilopochtli_tetris.gif" alt="Tetris GUI con bot automático" width="100%" /><br />
      <sub><strong>Tetris GUI</strong> (<code>ejemplos/36_tetris_gui.hu</code>) — pieza fantasma, <em>wall-kicks</em> y marcador</sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <img src="assets/demos/huitzilopochtli_snake.gif" alt="Snake GUI con bot automático" width="560" /><br />
      <sub><strong>Snake GUI</strong> (<code>ejemplos/35_snake_gui.hu</code>) — interfaz nativa sobre <code>uxmal</code></sub>
    </td>
  </tr>
</table>

## Requisitos

- **Linux (`linux-x64`):** `bash`, `nasm`, `ld`. Para `uxmal.wayland` y `chichen.red` solo se requiere `libc`; para `uxmal.ventana` se requiere `libX11`.
- **Windows (`windows-x64`, compilación cruzada desde Linux):** `nasm`, `lld-link`, bibliotecas de importación de Wine (`libkernel32.a`, `libuser32.a`, `libgdi32.a`, `libws2_32.a`) y `wine`.

## Inicio rápido

Crea `hola.hu`:

```hu
códice<tenoch.consola>;

función principal() -> ent64:
    consola.escribir("Hola desde Huitzilopochtli\n");
    retornar 0;
```

Compila y ejecuta:

```bash
./xochi ejecutemos hola.hu
```

## Instalación rápida y gestor de paquetes (`paynal`)

Instalación directa desde GitHub (rama `main`):

**Linux (`bash`):**
```bash
curl -fsSL https://raw.githubusercontent.com/Denisovich728/Huitzilopochtli/main/extras/sistema/instalar_huitzilopochtli.sh | bash
```

**Windows (`PowerShell`):**
```powershell
irm https://raw.githubusercontent.com/Denisovich728/Huitzilopochtli/main/extras/sistema/instalar_huitzilopochtli.ps1 | iex
```

Para instalar o actualizar códices individuales al estilo `pip` (en Linux usa `./paynal` o `paynal`; en Windows usa `paynal` o `.\paynal.ps1`):

```bash
# Linux (bash)
./paynal listar
./paynal instalar todo reciente
./paynal instalar compilador v1.0
./paynal versiones
./paynal usar reciente
./paynal actualizar
```

```powershell
# Windows (PowerShell)
paynal listar
paynal instalar todo reciente
paynal instalar compilador v1.0
paynal versiones
paynal usar reciente
paynal actualizar
```

## Comandos principales de `./xochi`

| Comando | Descripción |
| --- | --- |
| `./xochi compilemos archivo.hu [-o salida] [--destino=linux-x64\|windows-x64]` | Compila a binario nativo |
| `./xochi ejecutemos archivo.hu [--destino=...]` | Compila y ejecuta |
| `./xochi chequemos archivo.hu` | Verifica sintaxis y tipos |
| `./xochi ensamblemos archivo.hu -o salida.asm [--destino=...]` | Genera ensamblador NASM |
| `./xochi observemos archivo.hu [--ir] [--destino=...]` | Imprime ASM o IR |
| `./xochi mostremos archivo.hu` | Lista códices, funciones y símbolos tras La Purga |
| `./xochi auditemos archivo.hu [--destino=...]` | Reporta peso del binario, secciones y símbolos |
| `./xochi gemelos archivo.hu [-o prefijo]` | Compila para Linux y Windows |
| `./xochi probemos [archivo.hu]` | Ejecuta la batería completa o compara Linux vs Windows |

## Códices

| Códice | Estado | Descripción |
| --- | --- | --- |
| `tenoch` | En uso | `consola`, `sistema`, `archivo`, `mate`, `memoria`, `texto` |
| `uxmal` | En uso | `uxmal.wayland` (Wayland `wl_shm`), `uxmal.ventana` (X11), `uxmal.ventana_win` (Win32) |
| `chichen` | En uso | `chichen.red` (POSIX/UDP/DNS/reloj), `chichen.red_win` (Winsock2), `chichen.tls` (HTTPS) |
| `chacmultun` | En uso | `chacmultun.hilos` (`pthread` en Linux), `chacmultun.hilos_win` (`CreateThread`/`CRITICAL_SECTION` en Windows) |
| `texcoco` | En uso | `texcoco.lista`, `texcoco.mapa` (hash FNV-1a), `texcoco.json` |
| `tepexi` | En uso | `tepexi.cripto` (SHA-256, HMAC, PBKDF2, Base64), `tepexi.aead` (ChaCha20-Poly1305), `tepexi.azar`/`azar_win` |
| `tezcatlipoca` | En uso | `tezcatlipoca.pruebas` (marco de pruebas unitarias) |

## Ejemplos destacados

- [ejemplos/30_guia_completa.hu](ejemplos/30_guia_completa.hu): síntesis del lenguaje.
- [ejemplos/31_modulos_ffi_params.hu](ejemplos/31_modulos_ffi_params.hu): módulos propios, FFI y 10–12 parámetros.
- [ejemplos/33_red_chichen.hu](ejemplos/33_red_chichen.hu) y [ejemplos/34_ping_https.hu](ejemplos/34_ping_https.hu): TCP loopback y ping HTTPS con DNS.
- [ejemplos/35_snake_gui.hu](ejemplos/35_snake_gui.hu), [ejemplos/36_tetris_gui.hu](ejemplos/36_tetris_gui.hu) y [ejemplos/37_space_invaders_gui.hu](ejemplos/37_space_invaders_gui.hu): juegos GUI nativos.
- [ejemplos/38_raycaster_3d.hu](ejemplos/38_raycaster_3d.hu): raycaster 3D DDA con pantalla completa (`F11`/`F`).
- [ejemplos/40_particulas_wayland.hu](ejemplos/40_particulas_wayland.hu): estrés de 20,000 partículas en Wayland nativo (`~30 KB` de binario, solo `libc`).
- [ejemplos/42_chichen_udp_https.hu](ejemplos/42_chichen_udp_https.hu): cliente UDP y HTTPS/TLS con `chichen.tls`.
- [ejemplos/44_tenoch_texto_archivo_asm.hu](ejemplos/44_tenoch_texto_archivo_asm.hu): `tenoch.texto`, `archivo.verificalo`/`borralo` y `asm` en línea.
- [ejemplos/45_texcoco_datos_json.hu](ejemplos/45_texcoco_datos_json.hu): estructuras dinámicas `Lista`, `Mapa` y analizador `JsonValor` (`texcoco`).
- [ejemplos/46_pruebas_tezcatlipoca.hu](ejemplos/46_pruebas_tezcatlipoca.hu): suite de pruebas unitarias con `tezcatlipoca.pruebas`.
- [ejemplos/47_raycaster_doom.hu](ejemplos/47_raycaster_doom.hu): raycaster 3D estilo Doom con movimiento fluido, pantalla completa, enemigos en Z-buffer y arma en Wayland nativo.
- [ejemplos/48_tepexi_cripto_aead.hu](ejemplos/48_tepexi_cripto_aead.hu): hashing SHA-256, PBKDF2, Base64, CSPRNG y ChaCha20-Poly1305 AEAD (`tepexi`).

## Integración en escritorio y editores (`.hu`)

- **Icono del sistema en Linux (`.hu`):** ejecuta `./extras/sistema/instalar_escritorio.sh` para asociar `*.hu` al tipo MIME `text/x-huitzilopochtli` con [assets/logo.svg](assets/logo.svg).
- **Resaltado de sintaxis (VS Code / VSCodium):** extensión lista en [extras/vscode-huitzilopochtli/](extras/vscode-huitzilopochtli/) con icono de archivo `.hu` y gramática TextMate completa.
- **Servidor de lenguaje LSP (`tzitzimime`):** ejecuta `./tzitzimime` para diagnósticos en vivo, autocompletado, hover y símbolos en editores compatibles con LSP.

## Pruebas y versionado

```bash
./xochi probemos
./xochiquetzal/guardar_version.sh v1.0 "Descripción de la versión"
```

## Documentación y licencia

- [docus/instalacion.md](docus/instalacion.md): guía de instalación para Linux y Windows y uso de `paynal`.
- [docus/compilador.md](docus/compilador.md): arquitectura modular de Xochiquetzal y comandos de `./xochi`.
- [docus/tenoch.md](docus/tenoch.md): referencia de `tenoch` (`consola`, `sistema`, `archivo`, `memoria`, `mate`, `texto`).
- [docus/uxmal.md](docus/uxmal.md): referencia de `uxmal` (`wayland`, `ventana` X11, `ventana_win` Win32).
- [docus/chichen.md](docus/chichen.md): referencia de `chichen` (`red` POSIX/DNS/reloj, `red_win` Winsock2, `tls`).
- [docus/chacmultun.md](docus/chacmultun.md): referencia de `chacmultun` (`hilos`, `hilos_win`).
- [docus/texcoco.md](docus/texcoco.md): referencia de `texcoco` (`lista`, `mapa`, `json`).
- [docus/tepexi.md](docus/tepexi.md): referencia de `tepexi` (`cripto`, `aead`, `azar`, `azar_win`) y auditoría.
- [docus/tezcatlipoca.md](docus/tezcatlipoca.md): marco de pruebas unitarias `tezcatlipoca.pruebas`.
- [docus/tzitzimime.md](docus/tzitzimime.md): servidor de lenguaje LSP `./tzitzimime`.
- [docus/itzamna.md](docus/itzamna.md): guía práctica y hoja de ruta.
- [docus/especificacion_v1.md](docus/especificacion_v1.md): especificación del lenguaje v1.
- [CHANGELOG.md](CHANGELOG.md): historial de versiones.
- **Licencia:** Apache License 2.0 ([LICENSE](LICENSE)) con atribución obligatoria en [NOTICE](NOTICE) — Copyright 2026 Felipe Denis.
