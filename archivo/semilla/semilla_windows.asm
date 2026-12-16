; ============================================================================
; Semilla de Huitzilopochtli - Punto de compilacion nativo para Windows x86-64
; Ensamblar: nasm -f win64 semilla/semilla_windows.asm -o semilla_windows.obj
; Enlazar:   lld-link semilla_windows.obj /subsystem:console /entry:mainCRTStartup libkernel32.a /out:semilla/semilla_windows.exe
; ============================================================================
bits 64
default rel

%define SO_WINDOWS 1
%define DESTINO_POR_DEFECTO 1

%include "semilla/nucleo/constantes.asm"
%include "semilla/so_windows.asm"
%include "semilla/nucleo/buffer.asm"
%include "semilla/nucleo/tablas.asm"
%include "semilla/nucleo/errores.asm"
%include "semilla/nucleo/lexico.asm"
%include "semilla/nucleo/emisor.asm"
%include "semilla/nucleo/analizador.asm"
