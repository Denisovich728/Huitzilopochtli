# Guía de instalación (Linux y Windows) y gestor `paynal`

**Paynal** es el gestor de paquetes oficial de Proyecto Huitzilopochtli (equivalente a `pip` para descargar e instalar el compilador `xochiquetzal`/`xochi` y los códices `tenoch`, `uxmal`, `chichen`, `chacmultun` y `ejemplos` directamente desde GitHub en la rama `main`).

El flujo recomendado es **instalar Paynal primero** y desde ahí descargar el compilador y las librerías que necesites.

---

## 1. Instalación en Linux

### Requisitos del sistema
- `curl`, `tar`, `bash`
- `nasm` y `ld` (`binutils`)
- Opcional para compilación cruzada a Windows: `lld-link` (`lld`), `wine` y bibliotecas de importación de Wine (`/usr/lib/wine/x86_64-windows/lib*.a`)
- Opcional para `uxmal.ventana` (X11): `libx11` (`uxmal.wayland` no requiere `libX11`, solo `libc`)

Ejemplo en Arch / CachyOS:
```bash
sudo pacman -S nasm binutils curl tar
```
Ejemplo en Ubuntu / Debian:
```bash
sudo apt install nasm binutils curl tar
```

### Instalar Paynal y el entorno base (un comando)
```bash
curl -fsSL https://raw.githubusercontent.com/Denisovich728/Huizilopochtli/main/extras/sistema/instalar_huitzilopochtli.sh | bash
```
Esto descarga `paynal`, instala el núcleo (`compilador` + `tenoch`) en `~/.huitzilopochtli` y crea los enlaces `paynal` y `xochi` en `~/.local/bin`.

### Instalar librerías (códices) adicionales con `paynal`
```bash
paynal listar                 # Ver paquetes disponibles y estado local
paynal instalar uxmal         # Códice GUI (Wayland nativo + X11 + Win32)
paynal instalar chichen       # Códice de red (TCP, DNS, reloj)
paynal instalar chacmultun    # Códice de multihilos y candados
paynal instalar ejemplos      # Ejemplos 01..41
paynal instalar todos         # Instala compilador + todos los códices + ejemplos
paynal actualizar             # Actualiza todos los paquetes instalados
paynal quitar uxmal           # Elimina un códice opcional
```

### Instalar icono `.hu` y resaltado de sintaxis en tus IDEs (automático)
Si tienes el repositorio clonado o instalaste el paquete `escritorio` (`paynal instalar escritorio`), ejecuta:
```bash
./extras/sistema/instalar_escritorio.sh
```
Este script instala automáticamente:
1. El tipo MIME `text/x-huitzilopochtli` (`*.hu`) y el logotipo vectorial [logo.svg](../assets/logo.svg) para que el explorador de archivos muestre tu icono en todos los `.hu`.
2. La extensión de resaltado de sintaxis e icono de archivo `.hu` en todos los IDEs compatibles detectados en tu equipo (`VS Code`, `VSCodium`, `VS Code Insiders`, `Antigravity`, `Cursor`, `Windsurf`) y soporte básico para `nano`.

---

## 2. Instalación en Windows (`windows-x64`)

### Requisitos del sistema
- Windows 10/11 (x64) con PowerShell
- `nasm` (https://www.nasm.us/ o `winget install NASM.NASM`)
- `lld-link` (LLVM: `winget install LLVM.LLVM`) y `libkernel32.a` / import libs de Windows SDK o MinGW/LLVM

### Instalar Paynal en PowerShell (un comando)
```powershell
irm https://raw.githubusercontent.com/Denisovich728/Huizilopochtli/main/extras/sistema/instalar_huitzilopochtli.ps1 | iex
```
Esto descarga [paynal.ps1](../paynal.ps1) en `%USERPROFILE%\.huitzilopochtli`, lo agrega al `PATH` del usuario y te permite instalar módulos igual que en Linux:

```powershell
paynal listar
paynal instalar compilador
paynal instalar tenoch
paynal instalar uxmal
paynal instalar chichen
paynal instalar chacmultun
paynal instalar todos
```

### Compilar un programa en Windows con `xochiquetzal.exe`
```powershell
$ver = Get-Content "$env:USERPROFILE\.huitzilopochtli\xochiquetzal\versiones\ACTUAL"
& "$env:USERPROFILE\.huitzilopochtli\xochiquetzal\versiones\$ver\xochiquetzal_windows.exe" hola.hu hola.asm windows-x64
nasm -f win64 hola.asm -o hola.obj
lld-link hola.obj /subsystem:console /entry:mainCRTStartup kernel32.lib /out:hola.exe
.\hola.exe
```
*(Si usas `uxmal.ventana_win` añade `user32.lib gdi32.lib`; si usas `chichen.red_win` añade `ws2_32.lib`.)*
