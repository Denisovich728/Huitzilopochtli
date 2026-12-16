# Tzitzimime — Servidor de Lenguaje (LSP) para Huitzilopochtli

**Tzitzimime** implementa el protocolo LSP 3.17 sobre `stdio` (JSON-RPC 2.0) sin dependencias externas, usando Python 3 y `./xochi chequemos`.

## Capacidades
- **Diagnósticos en tiempo real** (`textDocument/publishDiagnostics`) invocando `./xochi chequemos`.
- **Autocompletado** (`textDocument/completion`, disparado también con `.`) para palabras clave, tipos nativos y funciones de los códices (`tenoch.*`, `uxmal.*`, `chichen.*`, `chacmultun.*`, `texcoco.*`, `tezcatlipoca.*`).
- **Documentación al pasar el cursor** (`textDocument/hover`).
- **Símbolos del documento** (`textDocument/documentSymbol`) para funciones, estructuras, uniones, enumeraciones, globales y constantes.

## Ejecución
```bash
./tzitzimime
```
Cualquier editor compatible con LSP (VS Code, Neovim, Helix, Zed) puede apuntar al ejecutable `tzitzimime` en la raíz del proyecto.
