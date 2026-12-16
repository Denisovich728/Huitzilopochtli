; ============================================================================
; Semilla de Huitzilopochtli - Punto de compilacion nativo para Linux x86-64
; Ensamblar: nasm -f elf64 semilla/semilla_linux.asm -o semilla_linux.o
; Enlazar:   ld semilla_linux.o -o semilla/semilla_linux
; ============================================================================
bits 64
default rel

%define SO_LINUX 1
%define DESTINO_POR_DEFECTO 0

%include "semilla/nucleo/constantes.asm"
%include "semilla/so_linux.asm"
%include "semilla/nucleo/buffer.asm"
%include "semilla/nucleo/tablas.asm"
%include "semilla/nucleo/errores.asm"
%include "semilla/nucleo/lexico.asm"
%include "semilla/nucleo/emisor.asm"
%include "semilla/nucleo/analizador.asm"
