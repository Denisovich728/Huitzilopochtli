; ============================================================================
; Capa de Sistema Operativo: Linux x86-64 (syscalls directos, cero libc)
; Convencion interna: rdi, rsi, rdx, rcx -> rax
; ============================================================================

section .rodata
    msg_uso_linux: db "Uso: semilla <entrada.hu> -o <salida.asm> [--destino=linux-x64|windows-x64]", 10, 0
    str_opt_o: db "-o", 0
    str_opt_dest_lin: db "--destino=linux-x64", 0
    str_opt_dest_win: db "--destino=windows-x64", 0

section .text
global _start

_start:
    ; En Linux, [rsp] = argc, [rsp+8] = argv[0], [rsp+16] = argv[1], ...
    mov rbx, [rsp]              ; rbx = argc
    lea r12, [rsp + 8]          ; r12 = argv
    xor r13, r13                ; r13 = ruta_entrada
    xor r14, r14                ; r14 = ruta_salida
    mov r15, DESTINO_POR_DEFECTO ; r15 = destino (0=linux, 1=windows)

    mov rbp, 1                  ; indice i = 1
.ciclo_args:
    cmp rbp, rbx
    jge .fin_args
    mov rax, [r12 + rbp*8]      ; argv[i]

    ; Verificar "-o"
    mov rdi, rax
    lea rsi, [rel str_opt_o]
    call util_cstr_igual
    test rax, rax
    jz .check_dest_lin
    inc rbp
    cmp rbp, rbx
    jge .error_uso
    mov r14, [r12 + rbp*8]
    inc rbp
    jmp .ciclo_args

.check_dest_lin:
    mov rdi, [r12 + rbp*8]
    lea rsi, [rel str_opt_dest_lin]
    call util_cstr_igual
    test rax, rax
    jz .check_dest_win
    xor r15, r15
    inc rbp
    jmp .ciclo_args

.check_dest_win:
    mov rdi, [r12 + rbp*8]
    lea rsi, [rel str_opt_dest_win]
    call util_cstr_igual
    test rax, rax
    jz .es_entrada
    mov r15, 1
    inc rbp
    jmp .ciclo_args

.es_entrada:
    mov r13, [r12 + rbp*8]
    inc rbp
    jmp .ciclo_args

.fin_args:
    test r13, r13
    jz .error_uso
    test r14, r14
    jz .error_uso

    mov rdi, r13
    mov rsi, r14
    mov rdx, r15
    call nucleo_compilar

    mov rdi, rax
    call so_salir

.error_uso:
    lea rdi, [rel msg_uso_linux]
    call so_escribir_err
    mov rdi, 1
    call so_salir

; so_salir(codigo: rdi)
so_salir:
    mov rax, 60                 ; sys_exit
    syscall

; so_escribir_err(cstr: rdi)
so_escribir_err:
    push rbx
    mov rbx, rdi
    call util_cstr_len
    mov rdx, rax                ; longitud
    mov rsi, rbx                ; buffer
    mov rdi, 2                  ; stderr
    mov rax, 1                  ; sys_write
    syscall
    pop rbx
    ret

; so_leer_archivo(ruta: rdi, buf: rsi, max_bytes: rdx) -> bytes leidos en rax (o -1)
so_leer_archivo:
    push rbx
    push r12
    push r13
    mov r12, rsi                ; buf
    mov r13, rdx                ; max_bytes

    ; sys_open(ruta, O_RDONLY=0, 0)
    mov rax, 2
    xor rsi, rsi
    xor rdx, rdx
    syscall
    test rax, rax
    js .err_abrir
    mov rbx, rax                ; fd

    ; sys_read(fd, buf, max_bytes - 1)
    mov rax, 0
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    dec rdx
    syscall
    mov r13, rax                ; bytes leidos

    ; sys_close(fd)
    mov rax, 3
    mov rdi, rbx
    syscall

    test r13, r13
    js .err_leer
    mov byte [r12 + r13], 0     ; asegurar terminacion nula
    mov rax, r13
    pop r13
    pop r12
    pop rbx
    ret

.err_abrir:
.err_leer:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret

; so_escribir_archivo(ruta: rdi, buf: rsi, len: rdx) -> 0 si ok, -1 si error
so_escribir_archivo:
    push rbx
    push r12
    push r13
    mov r12, rsi
    mov r13, rdx

    ; sys_open(ruta, O_WRONLY|O_CREAT|O_TRUNC = 0x241, 0644o = 420)
    mov rax, 2
    mov rsi, 0x241
    mov rdx, 420
    syscall
    test rax, rax
    js .err_esc
    mov rbx, rax                ; fd

    ; sys_write(fd, buf, len)
    mov rax, 1
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    syscall
    mov r12, rax

    ; sys_close(fd)
    mov rax, 3
    mov rdi, rbx
    syscall

    test r12, r12
    js .err_esc
    xor rax, rax
    pop r13
    pop r12
    pop rbx
    ret

.err_esc:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret
