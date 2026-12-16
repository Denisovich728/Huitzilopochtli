# Tzitzimime — Servidor de Lenguaje (LSP) para Huitzilopochtli

**Tzitzimime** implementa el protocolo LSP 3.17 sobre `stdio` (JSON-RPC 2.0) sin dependencias externas, usando Python 3 y `./xochi chequemos`.

## Capacidades
- **Diagnósticos en tiempo real** (`textDocument/publishDiagnostics`) invocando `./xochi chequemos`.
- **Autocompletado** (`textDocument/completion`, disparado también con `.`) para palabras clave, tipos nativos y funciones de los códices (`tenoch.*`, `uxmal.*`, `chichen.*`, `chacmultun.*`, `texcoco.*`, `tezcatlipoca.*`).
- **Documentación al pasar el cursor** (`textDocument/hover`).
- **Símbolos del documento** (`textDocument/documentSymbol`) para funciones, estructuras, uniones, enumeraciones, globales y constantes.

## Ejecución y conexión con VS Code / Antigravity
```bash
./tzitzimime
```
La extensión en [extras/vscode-huitzilopochtli/](file:///mnt/Ardent-Prayer/Proyecto%20Huitzilopochtli/extras/vscode-huitzilopochtli/) incluye el cliente LSP (`extension.js` v1.0.0, cero dependencias externas) y se instala automáticamente con:
```bash
./extras/sistema/instalar_escritorio.sh
```
Opciones de configuración en el editor:
- `huitzilopochtli.habilitarLsp` (`true` por defecto)
- `huitzilopochtli.tzitzimimePath` (ruta opcional al ejecutable `tzitzimime`)
- Comando `Huitzilopochtli: Reiniciar servidor LSP (Tzitzimime)` (`huitzilopochtli.reiniciarLsp`).
