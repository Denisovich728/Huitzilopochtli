; ============================================================================
; Capa de Sistema Operativo: Windows x86-64 (kernel32.dll)
; Convencion interna hacia el nucleo: rdi, rsi, rdx, rcx -> rax
; ============================================================================

extern GetCommandLineA
extern GetStdHandle
extern WriteFile
extern CreateFileA
extern ReadFile
extern CloseHandle
extern ExitProcess

section .rodata
    msg_uso_win: db "Uso: semilla <entrada.hu> -o <salida.asm> [--destino=linux-x64|windows-x64]", 10, 0
    str_opt_o: db "-o", 0
    str_opt_dest_lin: db "--destino=linux-x64", 0
    str_opt_dest_win: db "--destino=windows-x64", 0

section .bss
    win_cmdline_buf: resb 4096
    win_argv: resq 64
    win_argc: resq 1
    win_bytes_io: resd 1

section .text
global mainCRTStartup

mainCRTStartup:
    sub rsp, 40                 ; 32 shadow + 8 alineacion (rsp % 16 == 0)
    call GetCommandLineA
    mov rdi, rax
    call win_parsear_cmdline

    mov rbx, [rel win_argc]
    lea r12, [rel win_argv]
    xor r13, r13                ; ruta_entrada
    xor r14, r14                ; ruta_salida
    mov r15, DESTINO_POR_DEFECTO

    mov rbp, 1
.ciclo_args:
    cmp rbp, rbx
    jge .fin_args
    mov rax, [r12 + rbp*8]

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
    lea rdi, [rel msg_uso_win]
    call so_escribir_err
    mov rdi, 1
    call so_salir

; win_parsear_cmdline(cmdline: rdi) -> llena win_argv y win_argc
win_parsear_cmdline:
    push rbx
    push r12
    lea rbx, [rel win_cmdline_buf]
    xor r12, r12                ; argc = 0
.saltar_espacios:
    mov al, [rdi]
    test al, al
    jz .fin
    cmp al, ' '
    je .avanzar_sp
    cmp al, 9
    je .avanzar_sp
    jmp .inicio_arg
.avanzar_sp:
    inc rdi
    jmp .saltar_espacios

.inicio_arg:
    cmp r12, 63
    jge .fin
    lea rcx, [rel win_argv]
    mov [rcx + r12*8], rbx
    inc r12
    cmp byte [rdi], '"'
    je .con_comillas

.sin_comillas:
    mov al, [rdi]
    test al, al
    jz .cerrar_arg
    cmp al, ' '
    je .cerrar_arg
    cmp al, 9
    je .cerrar_arg
    mov [rbx], al
    inc rbx
    inc rdi
    jmp .sin_comillas

.con_comillas:
    inc rdi
.ciclo_comillas:
    mov al, [rdi]
    test al, al
    jz .cerrar_arg
    cmp al, '"'
    je .fin_comillas
    mov [rbx], al
    inc rbx
    inc rdi
    jmp .ciclo_comillas
.fin_comillas:
    inc rdi

.cerrar_arg:
    mov byte [rbx], 0
    inc rbx
    jmp .saltar_espacios

.fin:
    mov [rel win_argc], r12
    pop r12
    pop rbx
    ret

; so_salir(codigo: rdi)
so_salir:
    mov ecx, edi
    sub rsp, 40
    call ExitProcess

; so_escribir_err(cstr: rdi)
so_escribir_err:
    push rbx
    push rsi
    push rdi
    sub rsp, 48                 ; 32 shadow + 16 (5o arg + alineacion)
    mov rbx, rdi
    call util_cstr_len
    mov r11, rax                ; longitud

    mov ecx, -12                ; STD_ERROR_HANDLE
    push r11
    sub rsp, 8
    call GetStdHandle
    add rsp, 8
    pop r11

    mov rcx, rax                ; handle
    mov rdx, rbx                ; buf
    mov r8d, r11d               ; len
    lea r9, [rel win_bytes_io]
    mov qword [rsp + 32], 0     ; overlapped = NULL
    call WriteFile

    add rsp, 48
    pop rdi
    pop rsi
    pop rbx
    ret

; so_leer_archivo(ruta: rdi, buf: rsi, max_bytes: rdx) -> bytes en rax o -1
so_leer_archivo:
    push rbx
    push r12
    push r13
    push rsi
    push rdi
    sub rsp, 64                 ; alineado (5 pushes + sub 64 + ret = 16*k)

    mov r12, rsi                ; buf
    mov r13, rdx                ; max_bytes

    ; CreateFileA(ruta, GENERIC_READ=0x80000000, FILE_SHARE_READ=1, NULL, OPEN_EXISTING=3, FILE_ATTRIBUTE_NORMAL=0x80, NULL)
    mov rcx, rdi
    mov edx, 0x80000000
    mov r8d, 1
    xor r9d, r9d
    mov qword [rsp + 32], 3
    mov qword [rsp + 40], 0x80
    mov qword [rsp + 48], 0
    call CreateFileA
    cmp rax, -1
    je .err
    mov rbx, rax                ; handle

    ; ReadFile(handle, buf, max_bytes - 1, &win_bytes_io, NULL)
    mov rcx, rbx
    mov rdx, r12
    mov r8d, r13d
    dec r8d
    lea r9, [rel win_bytes_io]
    mov qword [rsp + 32], 0
    call ReadFile
    test eax, eax
    jz .err_cerrar

    mov rcx, rbx
    call CloseHandle

    mov eax, [rel win_bytes_io]
    mov byte [r12 + rax], 0
    add rsp, 64
    pop rdi
    pop rsi
    pop r13
    pop r12
    pop rbx
    ret

.err_cerrar:
    mov rcx, rbx
    call CloseHandle
.err:
    mov rax, -1
    add rsp, 64
    pop rdi
    pop rsi
    pop r13
    pop r12
    pop rbx
    ret

; so_escribir_archivo(ruta: rdi, buf: rsi, len: rdx) -> 0 ok, -1 err
so_escribir_archivo:
    push rbx
    push r12
    push r13
    push rsi
    push rdi
    sub rsp, 64

    mov r12, rsi
    mov r13, rdx

    ; CreateFileA(ruta, GENERIC_WRITE=0x40000000, 0, NULL, CREATE_ALWAYS=2, FILE_ATTRIBUTE_NORMAL=0x80, NULL)
    mov rcx, rdi
    mov edx, 0x40000000
    xor r8d, r8d
    xor r9d, r9d
    mov qword [rsp + 32], 2
    mov qword [rsp + 40], 0x80
    mov qword [rsp + 48], 0
    call CreateFileA
    cmp rax, -1
    je .err
    mov rbx, rax

    ; WriteFile(handle, buf, len, &win_bytes_io, NULL)
    mov rcx, rbx
    mov rdx, r12
    mov r8d, r13d
    lea r9, [rel win_bytes_io]
    mov qword [rsp + 32], 0
    call WriteFile
    mov r12d, eax

    mov rcx, rbx
    call CloseHandle

    test r12d, r12d
    jz .err
    xor rax, rax
    add rsp, 64
    pop rdi
    pop rsi
    pop r13
    pop r12
    pop rbx
    ret

.err:
    mov rax, -1
    add rsp, 64
    pop rdi
    pop rsi
    pop r13
    pop r12
    pop rbx
    ret
