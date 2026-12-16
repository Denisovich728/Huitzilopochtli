; Generado por Xochiquetzal v0.6 (optimizador en .hu)
bits 64
default rel

extern GetStdHandle
extern WriteFile
extern ReadFile
extern GetCommandLineA
extern CreateFileA
extern CloseHandle
extern ExitProcess

section .text
global hu_em_carac
hu_em_carac:
    push r12
    mov r12, rcx
    mov rax, [rel glob_pos_asm]
    cmp rax, 2097150
    jl .L3
    mov rax, 0
    push rax
    lea rax, [rel str_0]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L2
.L3:
.L2:
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    add qword [rel glob_pos_asm], 1
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    mov rax, 10
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add rsp, 8
    ret

global hu_em_texto
hu_em_texto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, 0
.L6:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L7
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add r13, 1
    jmp .L6
.L7:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_rango
hu_em_rango:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L9:
    cmp r14, r13
    jge .L10
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add r14, 1
    jmp .L9
.L10:
    pop r14
    pop r13
    pop r12
    ret

global hu_em_ent
hu_em_ent:
    push rbp
    push r12
    push r13
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    cmp r12, 0
    jge .L13
    mov rax, 45
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    mov rax, r12
    neg rax
    mov r12, rax
    cmp r12, 0
    jge .L15
    lea rax, [rel str_1]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_11
.L15:
    jmp .L12
.L13:
.L12:
    cmp r12, 0
    jne .L17
    mov rax, 48
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    jmp .Lret_11
.L17:
    mov r13, 0
.L18:
    cmp r12, 0
    jle .L19
    mov rax, r13
    push rax
    mov rax, r12
    mov r8, rax
    mov rcx, 7378697629483820647
    imul rcx
    sar rdx, 2
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 10
    sub r8, rdx
    mov rax, r8
    add rax, 48
    movzx eax, al
    pop rdx
    lea rcx, [rbp - 24]
    add rcx, rdx
    mov [rcx], al
    mov rax, 10
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    add r13, 1
    jmp .L18
.L19:
.L20:
    cmp r13, 0
    jle .L21
    sub r13, 1
    mov rax, r13
    lea rcx, [rbp - 24]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    jmp .L20
.L21:
.Lret_11:
    add rsp, 32
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_reg
hu_em_reg:
    push r12
    mov r12, rcx
    cmp r12, 12
    jne .L24
    lea rax, [rel str_2]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L24:
    cmp r12, 13
    jne .L25
    lea rax, [rel str_3]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L25:
    cmp r12, 14
    jne .L26
    lea rax, [rel str_4]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L26:
    lea rax, [rel str_5]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L23:
    pop r12
    ret

global hu_escribir_rango
hu_escribir_rango:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L28:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L30
    mov rax, r14
    cmp rax, 255
    setl al
    movzx rax, al
.L30:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L29
    mov rax, r14
    push rax
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    add r14, 1
    jmp .L28
.L29:
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    lea rax, [rel glob_msg_buf]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_linea_de
hu_linea_de:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, 0
    mov r14, 1
.L32:
    mov rax, r13
    cmp rax, r12
    setl al
    movzx rax, al
    test rax, rax
    jz .L34
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L34:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L33
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L36
    add r14, 1
    jmp .L35
.L36:
.L35:
    add r13, 1
    jmp .L32
.L33:
    mov rax, r14
    pop r14
    pop r13
    pop r12
    ret

global hu_error_en
hu_error_en:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_6]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_7]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    cmp r15, 0
    jle .L39
    lea rax, [rel str_8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_escribir_rango
    add rsp, 32
    lea rax, [rel str_9]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L38
.L39:
.L38:
    lea rax, [rel str_10]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L42
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L42:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L41
    mov rax, r12
    mov [rbp - 8], rax
.L43:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L45
    mov rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L45:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L44
    sub qword [rbp - 8], 1
    jmp .L43
.L44:
    mov rax, r12
    mov [rbp - 16], rax
.L46:
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L48
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L48:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L49
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L49:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L47
    add qword [rbp - 16], 1
    jmp .L46
.L47:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L51
    lea rax, [rel str_11]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    sub rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_escribir_rango
    add rsp, 32
    lea rax, [rel str_12]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
.L52:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L53
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L55
    lea rax, [rel str_13]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L54
.L55:
    mov rax, [rbp - 32]
    cmp rax, 128
    setl al
    movzx rax, al
    test rax, rax
    jnz .L57
    mov rax, [rbp - 32]
    cmp rax, 192
    setge al
    movzx rax, al
.L57:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L56
    lea rax, [rel str_14]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L54
.L56:
.L54:
    add qword [rbp - 24], 1
    jmp .L52
.L53:
    lea rax, [rel str_15]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L50
.L51:
.L50:
    jmp .L40
.L41:
.L40:
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_tok
hu_error_tok:
    push r12
    mov r12, rcx
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L60
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L59
.L60:
.L59:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    pop r12
    ret

global hu_error_prev
hu_error_prev:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    cmp r15, 0
    jge .L63
    mov rax, 0
    mov r15, rax
    jmp .L62
.L63:
.L62:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_longitud_texto
hu_longitud_texto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, 0
.L65:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L66
    add r13, 1
    jmp .L65
.L66:
    mov rax, r13
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_texto_igual
hu_texto_igual:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L68:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L70
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L70:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L69
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    je .L72
    xor rax, rax
    jmp .Lret_67
.L72:
    add r14, 1
    jmp .L68
.L69:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.Lret_67:
    pop r14
    pop r13
    pop r12
    ret

global hu_rango_igual_cstr
hu_rango_igual_cstr:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, 0
.L74:
    cmp r15, r13
    jge .L75
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L78
    mov rax, r12
    add rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L78:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L77
    xor rax, rax
    jmp .Lret_73
.L77:
    add r15, 1
    jmp .L74
.L75:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_73:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_rangos_iguales
hu_rangos_iguales:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    cmp r13, r15
    je .L81
    xor rax, rax
    jmp .Lret_79
.L81:
    mov rax, 0
    mov [rbp - 8], rax
.L82:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L83
    mov rax, r12
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r14
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    je .L85
    xor rax, rax
    jmp .Lret_79
.L85:
    add qword [rbp - 8], 1
    jmp .L82
.L83:
    mov rax, 1
.Lret_79:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_digito
hu_es_digito:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L87
    mov rax, r12
    cmp rax, 57
    setle al
    movzx rax, al
.L87:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_es_letra
hu_es_letra:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L89
    mov rax, r12
    cmp rax, 122
    setle al
    movzx rax, al
.L89:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L90
    mov rax, r12
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L91
    mov rax, r12
    cmp rax, 90
    setle al
    movzx rax, al
.L91:
    test rax, rax
    setne al
    movzx rax, al
.L90:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L92
    mov rax, r12
    cmp rax, 95
    sete al
    movzx rax, al
.L92:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_len_letra_utf8
hu_len_letra_utf8:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_letra
    add rsp, 32
    test rax, rax
    jz .L95
    mov rax, 1
    jmp .Lret_93
.L95:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    cmp rax, 195
    sete al
    movzx rax, al
    test rax, rax
    jz .L98
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L98:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L97
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L101
    mov rax, [rbp - 8]
    cmp rax, 191
    setle al
    movzx rax, al
.L101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L102
    mov rax, [rbp - 8]
    cmp rax, 151
    setne al
    movzx rax, al
.L102:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L103
    mov rax, [rbp - 8]
    cmp rax, 183
    setne al
    movzx rax, al
.L103:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L100
    mov rax, 2
    jmp .Lret_93
.L100:
    jmp .L96
.L97:
.L96:
    mov rax, r15
    cmp rax, 196
    sete al
    movzx rax, al
    test rax, rax
    jnz .L106
    mov rax, r15
    cmp rax, 197
    sete al
    movzx rax, al
.L106:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L107
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L107:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L105
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L110
    mov rax, [rbp - 16]
    cmp rax, 191
    setle al
    movzx rax, al
.L110:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L109
    mov rax, 2
    jmp .Lret_93
.L109:
    jmp .L104
.L105:
.L104:
    mov rax, 0
.Lret_93:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_len_utf8_car
hu_len_utf8_car:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    cmp rax, 240
    setge al
    movzx rax, al
    test rax, rax
    jz .L114
    mov rax, r13
    add rax, 3
    cmp rax, r14
    setl al
    movzx rax, al
.L114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L113
    mov rax, 4
    jmp .Lret_111
.L113:
    mov rax, r15
    cmp rax, 224
    setge al
    movzx rax, al
    test rax, rax
    jz .L117
    mov rax, r13
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
.L117:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L116
    mov rax, 3
    jmp .Lret_111
.L116:
    mov rax, r15
    cmp rax, 192
    setge al
    movzx rax, al
    test rax, rax
    jz .L120
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L119
    mov rax, 2
    jmp .Lret_111
.L119:
    mov rax, 1
.Lret_111:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_kw
hu_buscar_kw:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_16]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L124
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_17]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L123
    mov rax, 10
    jmp .Lret_121
.L123:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_18]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L127
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_19]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L127:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L126
    mov rax, 11
    jmp .Lret_121
.L126:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_20]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L129
    mov rax, 12
    jmp .Lret_121
.L129:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_21]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L131
    mov rax, 13
    jmp .Lret_121
.L131:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_22]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L133
    mov rax, 14
    jmp .Lret_121
.L133:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_23]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L136
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_24]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L135
    mov rax, 15
    jmp .Lret_121
.L135:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_25]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L138
    mov rax, 16
    jmp .Lret_121
.L138:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_26]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L140
    mov rax, 17
    jmp .Lret_121
.L140:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_27]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L142
    mov rax, 18
    jmp .Lret_121
.L142:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_28]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L144
    mov rax, 19
    jmp .Lret_121
.L144:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_29]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L146
    mov rax, 20
    jmp .Lret_121
.L146:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_30]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L148
    mov rax, 21
    jmp .Lret_121
.L148:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_31]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L150
    mov rax, 22
    jmp .Lret_121
.L150:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_32]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L152
    mov rax, 23
    jmp .Lret_121
.L152:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_33]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L154
    mov rax, 24
    jmp .Lret_121
.L154:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_34]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L156
    mov rax, 25
    jmp .Lret_121
.L156:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_35]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L158
    mov rax, 26
    jmp .Lret_121
.L158:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_36]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L160
    mov rax, 27
    jmp .Lret_121
.L160:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_37]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L162
    mov rax, 28
    jmp .Lret_121
.L162:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_38]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L164
    mov rax, 29
    jmp .Lret_121
.L164:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_39]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L166
    mov rax, 30
    jmp .Lret_121
.L166:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_40]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L169
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_41]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L168
    mov rax, 31
    jmp .Lret_121
.L168:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_42]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L171
    mov rax, 32
    jmp .Lret_121
.L171:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_43]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L173
    mov rax, 33
    jmp .Lret_121
.L173:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_44]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L175
    mov rax, 36
    jmp .Lret_121
.L175:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_45]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L177
    mov rax, 37
    jmp .Lret_121
.L177:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_46]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L179
    mov rax, 38
    jmp .Lret_121
.L179:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_47]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L181
    mov rax, 40
    jmp .Lret_121
.L181:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_48]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L183
    mov rax, 41
    jmp .Lret_121
.L183:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_49]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L185
    mov rax, 42
    jmp .Lret_121
.L185:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_50]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L187
    mov rax, 43
    jmp .Lret_121
.L187:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_51]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L189
    mov rax, 44
    jmp .Lret_121
.L189:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_52]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L191
    mov rax, 45
    jmp .Lret_121
.L191:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_53]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L193
    mov rax, 46
    jmp .Lret_121
.L193:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_54]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L195
    mov rax, 47
    jmp .Lret_121
.L195:
    mov rax, 3
.Lret_121:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_agregar_tok
hu_agregar_tok:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, [rel glob_num_tok]
    cmp rax, 131070
    jl .L198
    mov rax, r13
    push rax
    lea rax, [rel str_55]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L197
.L198:
.L197:
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_tok], 1
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_saltar_comentario
hu_saltar_comentario:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov r15, rax
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L201
    mov rax, r15
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L204
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L204:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L205
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L205:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L203
    add r15, 3
.L206:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L207
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
    test rax, rax
    jz .L210
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L210:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L211
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L209
    mov rax, r15
    add rax, 3
    jmp .Lret_199
.L209:
    add r15, 1
    jmp .L206
.L207:
    mov rax, r13
    push rax
    lea rax, [rel str_56]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L202
.L203:
.L202:
.L212:
    mov rax, r15
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L214
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L214:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L213
    add r15, 1
    jmp .L212
.L213:
    mov rax, r15
    jmp .Lret_199
.L201:
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L217
    mov rax, r15
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L217:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L218
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
.L218:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L216
    add r15, 2
.L219:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L220
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L223
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
.L223:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L222
    mov rax, r15
    add rax, 2
    jmp .Lret_199
.L222:
    add r15, 1
    jmp .L219
.L220:
    mov rax, r13
    push rax
    lea rax, [rel str_57]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L215
.L216:
.L215:
    mov rax, r13
.Lret_199:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_valor_digito
hu_valor_digito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    mov r13, rax
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L227
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L227:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L226
    mov rax, r13
    sub rax, 48
    jmp .Lret_224
.L226:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L230
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L230:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L229
    mov rax, r13
    sub rax, 55
    jmp .Lret_224
.L229:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L233
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L233:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L232
    mov rax, r13
    sub rax, 87
    jmp .Lret_224
.L232:
    mov rax, 1
    neg rax
.Lret_224:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_tokenizar
hu_tokenizar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 192
    mov r12, rcx
    mov rax, r12
    mov qword [rel glob_fuente_src], rax
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    mov r13, rax
    mov r14, 0
    mov r15, 1
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, 0
    mov [rbp - 16], rax
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    mov rax, r13
    cmp rax, 3
    setge al
    movzx rax, al
    test rax, rax
    jz .L237
    mov rax, 0
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 239
    sete al
    movzx rax, al
.L237:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L238
    mov rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 187
    sete al
    movzx rax, al
.L238:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L239
    mov rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 191
    sete al
    movzx rax, al
.L239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L236
    mov rax, 3
    mov r14, rax
    jmp .L235
.L236:
.L235:
.L240:
    cmp r14, r13
    jge .L241
    cmp r15, 1
    jne .L243
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L245
    mov rax, 0
    mov r15, rax
    jmp .L244
.L245:
    mov rax, 0
    mov [rbp - 24], rax
.L246:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L248
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
.L248:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L247
    add qword [rbp - 24], 1
    add r14, 1
    jmp .L246
.L247:
    cmp r14, r13
    jl .L250
    jmp .L241
.L250:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L253
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L253:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L252
    add r14, 1
    jmp .L240
.L252:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L255
    mov rax, r14
    push rax
    lea rax, [rel str_58]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L254
.L255:
.L254:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_saltar_comentario
    add rsp, 32
    mov [rbp - 32], rax
    mov rax, [rbp - 32]
    cmp rax, r14
    je .L257
    mov rax, [rbp - 32]
    mov r14, rax
    jmp .L240
.L257:
    mov rax, 0
    mov r15, rax
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    mov rax, [rbp - 24]
    cmp rax, [rbp - 40]
    jle .L259
    mov rax, [rbp - 8]
    cmp rax, 62
    jl .L261
    mov rax, r14
    push rax
    lea rax, [rel str_59]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L260
.L261:
.L260:
    add qword [rbp - 8], 1
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    push rax
    mov rax, r14
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L258
.L259:
.L262:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L264
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
.L264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L263
    sub qword [rbp - 8], 1
    mov rax, 2
    push rax
    mov rax, r14
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L262
.L263:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L266
    mov rax, r14
    push rax
    lea rax, [rel str_60]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L265
.L266:
.L265:
.L258:
.L244:
    jmp .L242
.L243:
.L242:
    cmp r14, r13
    jl .L268
    jmp .L241
.L268:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 48], rax
    movzx eax, byte [rbp - 48]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L271
    movzx eax, byte [rbp - 48]
    cmp rax, 9
    sete al
    movzx rax, al
.L271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L272
    movzx eax, byte [rbp - 48]
    cmp rax, 13
    sete al
    movzx rax, al
.L272:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L270
    add r14, 1
    jmp .L240
.L270:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L274
    add r14, 1
    mov rax, 1
    mov r15, rax
    jmp .L240
.L274:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_saltar_comentario
    add rsp, 32
    mov [rbp - 56], rax
    mov rax, [rbp - 56]
    cmp rax, r14
    je .L276
    mov rax, [rbp - 56]
    mov r14, rax
    jmp .L240
.L276:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L278
    add r14, 1
    mov rax, r14
    mov [rbp - 64], rax
.L279:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L281
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L281:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L282
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L280
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L285
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L284
    add r14, 2
    jmp .L279
.L284:
    add r14, 1
    jmp .L279
.L280:
    mov rax, r14
    sub rax, [rbp - 64]
    mov [rbp - 72], rax
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L288
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L288:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L287
    mov rax, [rbp - 64]
    push rax
    lea rax, [rel str_61]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L286
.L287:
.L286:
    add r14, 1
    mov rax, 5
    push rax
    mov rax, [rbp - 64]
    push rax
    mov rax, [rbp - 72]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L278:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L290
    add r14, 1
    mov rax, 0
    mov [rbp - 80], rax
    cmp r14, r13
    jge .L292
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L295
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L294
    add r14, 1
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L297
    mov rax, 10
    mov qword [rbp - 80], rax
    jmp .L296
.L297:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L298
    mov rax, 9
    mov qword [rbp - 80], rax
    jmp .L296
.L298:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L299
    mov rax, 0
    mov qword [rbp - 80], rax
    jmp .L296
.L299:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L296:
    jmp .L293
.L294:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L293:
    add r14, 1
    jmp .L291
.L292:
.L291:
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L302
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 39
    setne al
    movzx rax, al
.L302:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L301
    mov rax, r14
    sub rax, 1
    push rax
    lea rax, [rel str_62]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L300
.L301:
.L300:
    add r14, 1
    mov rax, 6
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 80]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L290:
    movzx eax, byte [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L304
    mov rax, 0
    mov [rbp - 88], rax
    mov rax, 10
    mov [rbp - 96], rax
    movzx eax, byte [rbp - 48]
    cmp rax, 48
    sete al
    movzx rax, al
    test rax, rax
    jz .L307
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L307:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L306
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
    test rax, rax
    jnz .L310
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 88
    sete al
    movzx rax, al
.L310:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L309
    mov rax, 16
    mov qword [rbp - 96], rax
    jmp .L308
.L309:
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 98
    sete al
    movzx rax, al
    test rax, rax
    jnz .L312
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 66
    sete al
    movzx rax, al
.L312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L311
    mov rax, 2
    mov qword [rbp - 96], rax
    jmp .L308
.L311:
.L308:
    jmp .L305
.L306:
.L305:
    mov rax, [rbp - 96]
    cmp rax, 10
    je .L314
    add r14, 2
    mov rax, 0
    mov [rbp - 104], rax
    mov rax, 0
    mov [rbp - 112], rax
.L315:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L317
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
    test rax, rax
    jnz .L318
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L319
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    cmp rax, [rbp - 96]
    setl al
    movzx rax, al
.L319:
    test rax, rax
    setne al
    movzx rax, al
.L318:
    test rax, rax
    setne al
    movzx rax, al
.L317:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L316
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L321
    mov rax, [rbp - 88]
    imul rax, [rbp - 96]
    push rax
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    pop rcx
    add rax, rcx
    mov qword [rbp - 88], rax
    add qword [rbp - 104], 1
    mov rax, [rbp - 88]
    cmp rax, 0
    je .L323
    add qword [rbp - 112], 1
    jmp .L322
.L323:
.L322:
    jmp .L320
.L321:
.L320:
    add r14, 1
    jmp .L315
.L316:
    mov rax, [rbp - 104]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L326
    mov rax, [rbp - 96]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L327
    mov rax, [rbp - 112]
    cmp rax, 16
    setg al
    movzx rax, al
.L327:
    test rax, rax
    setne al
    movzx rax, al
.L326:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L328
    mov rax, [rbp - 96]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L329
    mov rax, [rbp - 112]
    cmp rax, 64
    setg al
    movzx rax, al
.L329:
    test rax, rax
    setne al
    movzx rax, al
.L328:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L325
    mov rax, r14
    sub rax, 1
    push rax
    lea rax, [rel str_63]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L324
.L325:
.L324:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L332
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L333
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    cmp rax, 0
    setg al
    movzx rax, al
.L333:
    test rax, rax
    setne al
    movzx rax, al
.L332:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L331
    mov rax, r14
    push rax
    lea rax, [rel str_64]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L330
.L331:
.L330:
    mov rax, 4
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 88]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L314:
.L334:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L336
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L337
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L337:
    test rax, rax
    setne al
    movzx rax, al
.L336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L335
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L339
    mov rax, [rbp - 88]
    imul rax, 10
    push rax
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    sub rax, 48
    pop rcx
    add rax, rcx
    mov qword [rbp - 88], rax
    jmp .L338
.L339:
.L338:
    add r14, 1
    jmp .L334
.L335:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L342
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
.L342:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L343
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L343:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L341
    mov rax, r14
    mov [rbp - 120], rax
.L344:
    mov rax, [rbp - 120]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L346
    mov rax, [rbp - 120]
    sub rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L347
    mov rax, [rbp - 120]
    sub rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L347:
    test rax, rax
    setne al
    movzx rax, al
.L346:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L345
    sub qword [rbp - 120], 1
    jmp .L344
.L345:
    add r14, 1
.L348:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L350
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L351
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L351:
    test rax, rax
    setne al
    movzx rax, al
.L350:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L349
    add r14, 1
    jmp .L348
.L349:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L354
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
    test rax, rax
    jnz .L355
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 69
    sete al
    movzx rax, al
.L355:
    test rax, rax
    setne al
    movzx rax, al
.L354:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L353
    add r14, 1
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L358
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jnz .L359
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 45
    sete al
    movzx rax, al
.L359:
    test rax, rax
    setne al
    movzx rax, al
.L358:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L357
    add r14, 1
    jmp .L356
.L357:
.L356:
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L362
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
.L362:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L361
    mov rax, r14
    sub rax, 1
    push rax
    lea rax, [rel str_65]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L360
.L361:
.L360:
.L363:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L365
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L365:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L364
    add r14, 1
    jmp .L363
.L364:
    jmp .L352
.L353:
.L352:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L368
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L369
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    cmp rax, 0
    setg al
    movzx rax, al
.L369:
    test rax, rax
    setne al
    movzx rax, al
.L368:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L367
    mov rax, r14
    push rax
    lea rax, [rel str_66]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L366
.L367:
.L366:
    mov rax, 7
    push rax
    mov rax, [rbp - 120]
    push rax
    mov rax, r14
    sub rax, [rbp - 120]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L341:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L372
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    cmp rax, 0
    setg al
    movzx rax, al
.L372:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L371
    mov rax, r14
    push rax
    lea rax, [rel str_67]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L370
.L371:
.L370:
    mov rax, 4
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 88]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L304:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    mov [rbp - 128], rax
    mov rax, [rbp - 128]
    cmp rax, 0
    jle .L374
    mov rax, r14
    mov [rbp - 136], rax
    mov rax, [rbp - 128]
    add r14, rax
.L375:
    cmp r14, r13
    jge .L376
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L378
    add r14, 1
    jmp .L377
.L378:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    mov [rbp - 144], rax
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L380
    mov rax, [rbp - 144]
    add r14, rax
    jmp .L379
.L380:
    jmp .L376
.L379:
.L377:
    jmp .L375
.L376:
    mov rax, r14
    sub rax, [rbp - 136]
    mov [rbp - 152], rax
    mov rax, [rbp - 136]
    push rax
    mov rax, [rbp - 152]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_kw
    add rsp, 32
    mov [rbp - 160], rax
    mov rax, [rbp - 160]
    push rax
    mov rax, [rbp - 136]
    push rax
    mov rax, [rbp - 152]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L240
.L374:
    mov rax, 0
    mov [rbp - 168], rax
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L382
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 168], rax
    jmp .L381
.L382:
.L381:
    mov rax, 0
    mov [rbp - 176], rax
    mov rax, r14
    add rax, 2
    cmp rax, r13
    jge .L384
    mov rax, r14
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 176], rax
    jmp .L383
.L384:
.L383:
    movzx eax, byte [rbp - 48]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L387
    movzx eax, byte [rbp - 168]
    cmp rax, 60
    sete al
    movzx rax, al
.L387:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L386
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L389
    mov rax, 90
    push rax
    mov rax, r14
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 3
    jmp .L388
.L389:
    mov rax, 81
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
.L388:
    jmp .L240
.L386:
    movzx eax, byte [rbp - 48]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L392
    movzx eax, byte [rbp - 168]
    cmp rax, 62
    sete al
    movzx rax, al
.L392:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L391
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L394
    mov rax, 91
    push rax
    mov rax, r14
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 3
    jmp .L393
.L394:
    mov rax, 82
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
.L393:
    jmp .L240
.L391:
    movzx eax, byte [rbp - 48]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L397
    movzx eax, byte [rbp - 168]
    cmp rax, 46
    sete al
    movzx rax, al
.L397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L396
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L399
    mov rax, 95
    push rax
    mov rax, r14
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 3
    jmp .L398
.L399:
    mov rax, 94
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
.L398:
    jmp .L240
.L396:
    movzx eax, byte [rbp - 48]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L402
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L402:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L401
    mov rax, 87
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L401:
    movzx eax, byte [rbp - 48]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L405
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L405:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L404
    mov rax, 88
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L404:
    movzx eax, byte [rbp - 48]
    cmp rax, 94
    sete al
    movzx rax, al
    test rax, rax
    jz .L408
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L407
    mov rax, 89
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L407:
    movzx eax, byte [rbp - 48]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L411
    movzx eax, byte [rbp - 168]
    cmp rax, 62
    sete al
    movzx rax, al
.L411:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L410
    mov rax, 83
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L410:
    movzx eax, byte [rbp - 48]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L414
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L414:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L413
    mov rax, 62
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L413:
    movzx eax, byte [rbp - 48]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L417
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L417:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L416
    mov rax, 63
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L416:
    movzx eax, byte [rbp - 48]
    cmp rax, 61
    sete al
    movzx rax, al
    test rax, rax
    jz .L420
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L420:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L419
    mov rax, 64
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L419:
    movzx eax, byte [rbp - 48]
    cmp rax, 33
    sete al
    movzx rax, al
    test rax, rax
    jz .L423
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L423:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L422
    mov rax, 65
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L422:
    movzx eax, byte [rbp - 48]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jz .L426
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L426:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L425
    mov rax, 67
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L425:
    movzx eax, byte [rbp - 48]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L429
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L428
    mov rax, 68
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L428:
    movzx eax, byte [rbp - 48]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L432
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L432:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L431
    mov rax, 84
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L431:
    movzx eax, byte [rbp - 48]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L435
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L435:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L434
    mov rax, 85
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L434:
    movzx eax, byte [rbp - 48]
    cmp rax, 37
    sete al
    movzx rax, al
    test rax, rax
    jz .L438
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L438:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L437
    mov rax, 86
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L437:
    movzx eax, byte [rbp - 48]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L441
    movzx eax, byte [rbp - 168]
    cmp rax, 38
    sete al
    movzx rax, al
.L441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L440
    mov rax, 74
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L440:
    movzx eax, byte [rbp - 48]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L444
    movzx eax, byte [rbp - 168]
    cmp rax, 124
    sete al
    movzx rax, al
.L444:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L443
    mov rax, 75
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    add r14, 2
    jmp .L240
.L443:
    add r14, 1
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L446
    mov rax, 50
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L446:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 59
    pop rcx
    cmp rcx, rax
    jne .L447
    mov rax, 51
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L447:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 40
    pop rcx
    cmp rcx, rax
    jne .L448
    add qword [rbp - 16], 1
    mov rax, 52
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L448:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 41
    pop rcx
    cmp rcx, rax
    jne .L449
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L451
    sub qword [rbp - 16], 1
    jmp .L450
.L451:
.L450:
    mov rax, 53
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L449:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 91
    pop rcx
    cmp rcx, rax
    jne .L452
    add qword [rbp - 16], 1
    mov rax, 54
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L452:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 93
    pop rcx
    cmp rcx, rax
    jne .L453
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L455
    sub qword [rbp - 16], 1
    jmp .L454
.L455:
.L454:
    mov rax, 55
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L453:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 123
    pop rcx
    cmp rcx, rax
    jne .L456
    add qword [rbp - 16], 1
    mov rax, 56
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L456:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 125
    pop rcx
    cmp rcx, rax
    jne .L457
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L459
    sub qword [rbp - 16], 1
    jmp .L458
.L459:
.L458:
    mov rax, 57
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L457:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 44
    pop rcx
    cmp rcx, rax
    jne .L460
    mov rax, 58
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L460:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 46
    pop rcx
    cmp rcx, rax
    jne .L461
    mov rax, 59
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L461:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 60
    pop rcx
    cmp rcx, rax
    jne .L462
    mov rax, 60
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L462:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 62
    pop rcx
    cmp rcx, rax
    jne .L463
    mov rax, 61
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L463:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L464
    mov rax, 66
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L464:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 43
    pop rcx
    cmp rcx, rax
    jne .L465
    mov rax, 69
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L465:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 45
    pop rcx
    cmp rcx, rax
    jne .L466
    mov rax, 70
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L466:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 42
    pop rcx
    cmp rcx, rax
    jne .L467
    mov rax, 71
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L467:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 47
    pop rcx
    cmp rcx, rax
    jne .L468
    mov rax, 72
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L468:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 37
    pop rcx
    cmp rcx, rax
    jne .L469
    mov rax, 73
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L469:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 33
    pop rcx
    cmp rcx, rax
    jne .L470
    mov rax, 76
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L470:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 38
    pop rcx
    cmp rcx, rax
    jne .L471
    mov rax, 77
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L471:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 124
    pop rcx
    cmp rcx, rax
    jne .L472
    mov rax, 78
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L472:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 94
    pop rcx
    cmp rcx, rax
    jne .L473
    mov rax, 79
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L473:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 126
    pop rcx
    cmp rcx, rax
    jne .L474
    mov rax, 80
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L445
.L474:
    mov rax, r12
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_utf8_car
    add rsp, 32
    mov [rbp - 184], rax
    mov rax, r14
    sub rax, 1
    push rax
    lea rax, [rel str_68]
    push rax
    mov rax, r14
    sub rax, 1
    push rax
    mov rax, [rbp - 184]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
.L445:
    jmp .L240
.L241:
.L475:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L476
    sub qword [rbp - 8], 1
    mov rax, 2
    push rax
    mov rax, r14
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    jmp .L475
.L476:
    mov rax, 0
    push rax
    mov rax, r14
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    mov rax, [rel glob_num_tok]
    add rsp, 192
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_nueva_etq
hu_nueva_etq:
    push r12
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    add qword [rel glob_cont_etq], 1
    mov rax, r12
    pop r12
    ret

global hu_tiene_dir_tomado
hu_tiene_dir_tomado:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L479:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L480
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_dir_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_dir_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L482
    mov rax, 1
    jmp .Lret_478
.L482:
    add r14, 1
    jmp .L479
.L480:
    xor rax, rax
.Lret_478:
    pop r14
    pop r13
    pop r12
    ret

global hu_agregar_local_tam
hu_agregar_local_tam:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, [rel glob_num_loc]
    cmp rax, 512
    jl .L485
    lea rax, [rel str_69]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L484
.L485:
.L484:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L488
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L488:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L489
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setl al
    movzx rax, al
.L489:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L490
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L490:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L491
    mov rax, [rel glob_regs_usados]
    cmp rax, 4
    setl al
    movzx rax, al
.L491:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L492
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tiene_dir_tomado
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
.L492:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L487
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    add qword [rel glob_regs_usados], 1
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_loc], 1
    mov rax, 0
    jmp .Lret_483
.L487:
    mov rax, r14
    add rax, 7
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    sar rdx, 2
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    mov rax, rdx
    shl rax, 3
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L494
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L493
.L494:
.L493:
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_loc], 1
    mov rax, [rel glob_tam_pila]
.Lret_483:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_local_idx
hu_buscar_local_idx:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_num_loc]
    mov r14, rax
.L496:
    cmp r14, 0
    jle .L497
    sub r14, 1
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L499
    mov rax, r14
    jmp .Lret_495
.L499:
    jmp .L496
.L497:
    mov rax, 1
    neg rax
.Lret_495:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_global
hu_buscar_global:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L501:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L502
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L504
    mov rax, r14
    jmp .Lret_500
.L504:
    add r14, 1
    jmp .L501
.L502:
    mov rax, 1
    neg rax
.Lret_500:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_cglob
hu_buscar_cglob:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L506:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L507
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L509
    mov rax, r14
    jmp .Lret_505
.L509:
    add r14, 1
    jmp .L506
.L507:
    mov rax, 1
    neg rax
.Lret_505:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_func
hu_buscar_func:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L511:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L512
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L515
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
.L515:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L514
    mov rax, r14
    jmp .Lret_510
.L514:
    add r14, 1
    jmp .L511
.L512:
    mov rax, 1
    neg rax
.Lret_510:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_estructura
hu_buscar_estructura:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L517:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L518
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L520
    mov rax, r14
    jmp .Lret_516
.L520:
    add r14, 1
    jmp .L517
.L518:
    mov rax, 1
    neg rax
.Lret_516:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_campo
hu_buscar_campo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
.L522:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L523
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cam_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L525
    mov rax, r15
    jmp .Lret_521
.L525:
    add r15, 1
    jmp .L522
.L523:
    mov rax, 1
    neg rax
.Lret_521:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_metodo
hu_buscar_metodo:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, 0
.L527:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L528
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L531
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
.L531:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L530
    mov rax, r15
    jmp .Lret_526
.L530:
    add r15, 1
    jmp .L527
.L528:
    mov rax, 1
    neg rax
.Lret_526:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_registrar_cad
hu_registrar_cad:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_num_cad]
    mov r14, rax
    cmp r14, 1024
    jl .L534
    lea rax, [rel str_70]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L533
.L534:
.L533:
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_cad], 1
    mov rax, r14
    pop r14
    pop r13
    pop r12
    ret

global hu_tt
hu_tt:
    sub rsp, 8
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    add rsp, 8
    ret

global hu_tt_sig
hu_tt_sig:
    sub rsp, 8
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    add rsp, 8
    ret

global hu_avanzar
hu_avanzar:
    sub rsp, 8
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rcx
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, r12
    jne .L540
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_538
.L540:
    cmp r12, 51
    jne .L542
    lea rax, [rel str_71]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L541
.L542:
.L541:
    cmp r12, 50
    jne .L544
    lea rax, [rel str_72]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L543
.L544:
.L543:
    cmp r12, 53
    jne .L546
    lea rax, [rel str_73]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L545
.L546:
.L545:
    cmp r12, 55
    jne .L548
    lea rax, [rel str_74]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L547
.L548:
.L547:
    cmp r12, 56
    jne .L550
    lea rax, [rel str_75]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L549
.L550:
.L549:
    cmp r12, 57
    jne .L552
    lea rax, [rel str_76]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L551
.L552:
.L551:
    cmp r12, 1
    jne .L554
    lea rax, [rel str_77]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L553
.L554:
.L553:
    lea rax, [rel str_78]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_538:
    pop r12
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    je .L557
    lea rax, [rel str_79]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L556
.L557:
.L556:
    add rsp, 8
    ret

global hu_es_pendiente
hu_es_pendiente:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_80]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L559
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_81]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L559:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L560
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_82]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L560:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L561
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_83]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L561:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L562
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_84]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L562:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L563
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_85]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L563:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L564
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_86]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L564:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L565
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_87]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L565:
    test rax, rax
    setne al
    movzx rax, al
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_contar_args
hu_contar_args:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    mov r13, 0
    mov r14, 0
    mov r15, 0
.L567:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L569
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L569:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L568
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L572
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L572:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L571
    add r13, 1
    jmp .L570
.L571:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L573
    sub r13, 1
    jmp .L570
.L573:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L574
    cmp r13, 0
    jne .L576
    jmp .L568
.L576:
    sub r13, 1
    jmp .L570
.L574:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L578
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L578:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L577
    add r14, 1
    jmp .L570
.L577:
.L570:
    mov rax, 1
    mov r15, rax
    add r12, 1
    jmp .L567
.L568:
    cmp r15, 0
    jne .L580
    mov rax, 0
    jmp .Lret_566
.L580:
    mov rax, r14
    add rax, 1
.Lret_566:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_bit_modulo
hu_bit_modulo:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_88]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L583
    mov rax, 1
    jmp .Lret_581
.L583:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_89]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L585
    mov rax, 2
    jmp .Lret_581
.L585:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_90]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L587
    mov rax, 4
    jmp .Lret_581
.L587:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_91]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L589
    mov rax, 8
    jmp .Lret_581
.L589:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_92]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L591
    mov rax, 16
    jmp .Lret_581
.L591:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_93]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L593
    mov rax, 32
    jmp .Lret_581
.L593:
    mov rax, 0
.Lret_581:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_aridad_modulo
hu_aridad_modulo:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    cmp r12, 1
    jne .L596
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_94]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L599
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_95]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L599:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L598
    mov rax, 1
    jmp .Lret_594
.L598:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_96]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L602
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_97]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L602:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L603
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_98]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L603:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L604
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_99]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L604:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L605
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_100]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L605:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L601
    mov rax, 0
    jmp .Lret_594
.L601:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_101]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L607
    mov rax, 1
    jmp .Lret_594
.L607:
    jmp .L595
.L596:
.L595:
    cmp r12, 2
    jne .L609
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_102]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L611
    mov rax, 0
    jmp .Lret_594
.L611:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_103]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L614
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_104]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L614:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L615
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_105]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L615:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L616
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_106]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L616:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L613
    mov rax, 1
    jmp .Lret_594
.L613:
    jmp .L608
.L609:
.L608:
    cmp r12, 4
    jne .L618
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_107]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L620
    mov rax, 1
    jmp .Lret_594
.L620:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_108]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L622
    mov rax, 2
    jmp .Lret_594
.L622:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_109]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L625
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_110]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L625:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L624
    mov rax, 1
    neg rax
    jmp .Lret_594
.L624:
    jmp .L617
.L618:
.L617:
    cmp r12, 8
    jne .L627
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_111]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L630
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_112]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L630:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L631
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_113]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L631:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L632
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_114]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L629
    mov rax, 1
    jmp .Lret_594
.L629:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_115]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L634
    mov rax, 2
    jmp .Lret_594
.L634:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_116]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L637
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_117]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L637:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L636
    mov rax, 3
    jmp .Lret_594
.L636:
    jmp .L626
.L627:
.L626:
    cmp r12, 16
    jne .L639
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_118]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L642
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_119]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L642:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L641
    mov rax, 1
    jmp .Lret_594
.L641:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_120]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L645
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_121]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L645:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L644
    mov rax, 2
    jmp .Lret_594
.L644:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_122]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L647
    mov rax, 2
    jmp .Lret_594
.L647:
    jmp .L638
.L639:
.L638:
    cmp r12, 32
    jne .L649
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_123]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L652
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_124]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L652:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L653
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_125]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L653:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L654
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_126]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L654:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L655
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_127]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L655:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L651
    mov rax, 1
    neg rax
    jmp .Lret_594
.L651:
    jmp .L648
.L649:
.L648:
    mov rax, 2
    neg rax
.Lret_594:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_llamada_modulo
hu_parse_llamada_modulo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_bit_modulo
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L658
    lea rax, [rel str_128]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L657
.L658:
.L657:
    mov rax, [rbp - 16]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_aridad_modulo
    add rsp, 32
    mov [rbp - 24], rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L660
    lea rax, [rel str_129]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L659
.L660:
.L659:
    mov rax, [rel glob_cod_mods]
    mov rcx, [rbp - 16]
    cqo
    idiv rcx
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 2
    sub r8, rdx
    mov rax, r8
    cmp rax, 0
    jne .L662
    lea rax, [rel str_130]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L661
.L662:
.L661:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L664
    lea rax, [rel str_131]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L663
.L664:
.L663:
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    cmp rax, [rbp - 24]
    je .L666
    lea rax, [rel str_132]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L665
.L666:
.L665:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L668
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_mate
    add rsp, 32
    jmp .Lret_656
.L668:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L670
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_memoria
    add rsp, 32
    jmp .L669
.L670:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L671
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_sin_args
    add rsp, 32
    jmp .L669
.L671:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L672
    sub rsp, 32
    call hu_llamada_escribelo
    add rsp, 32
    jmp .L669
.L672:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_un_arg
    add rsp, 32
.L669:
.Lret_656:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_sin_args
hu_llamada_sin_args:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_133]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L675
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_134]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L675:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_135]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L676
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_136]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L676:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_137]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L677
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_138]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L677:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_139]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L678
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_140]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L678:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_141]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L679
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_142]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L679:
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_143]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L674:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_llamada_escribelo
hu_llamada_escribelo:
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_144]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L682
    lea rax, [rel str_145]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L681
.L682:
    lea rax, [rel str_146]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L681:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    lea rax, [rel str_147]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    add rsp, 8
    ret

global hu_llamada_un_arg
hu_llamada_un_arg:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_148]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L685
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_149]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .Lret_683
.L685:
    mov r14, 0
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_150]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L688
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_151]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L688:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L689
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_152]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L689:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L687
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    jmp .L686
.L687:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_153]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L691
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L691:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L690
    mov rax, 1
    mov r14, rax
    jmp .L686
.L690:
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L686:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_154]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L693
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_155]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L693:
    cmp r14, 1
    jne .L694
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_156]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L694:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_157]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L695
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    lea rax, [rel str_158]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L695:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_159]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L696
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_160]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L696:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_161]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L697
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    lea rax, [rel str_162]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L697:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_163]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L698
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    lea rax, [rel str_164]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L698:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_165]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L699
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    lea rax, [rel str_166]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L699:
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_167]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L692:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_683:
    pop r14
    pop r13
    pop r12
    ret

global hu_llamada_mate
hu_llamada_mate:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_168]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L702
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L704
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L703
.L704:
.L703:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L706
    lea rax, [rel str_169]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L705
.L706:
    lea rax, [rel str_170]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L705:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_700
.L702:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_171]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L708
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L710
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L712
    lea rax, [rel str_172]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L711
.L712:
    lea rax, [rel str_173]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L711:
    jmp .L709
.L710:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L714
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L713
.L714:
.L713:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L716
    lea rax, [rel str_174]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .L715
.L716:
.L715:
.L709:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_700
.L708:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_175]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L718
    sub rsp, 32
    call hu_llamada_potencia
    add rsp, 32
    jmp .Lret_700
.L718:
    mov r14, 0
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_176]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L720
    mov rax, 1
    mov r14, rax
    jmp .L719
.L720:
.L719:
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L722
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L721
.L722:
.L721:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L724
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L723
.L724:
.L723:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L726
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L725
.L726:
.L725:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L728
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    cmp r14, 1
    jne .L730
    lea rax, [rel str_177]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L729
.L730:
    lea rax, [rel str_178]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L729:
    lea rax, [rel str_179]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L727
.L728:
    lea rax, [rel str_180]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L732
    cmp r14, 1
    jne .L734
    lea rax, [rel str_181]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L733
.L734:
    lea rax, [rel str_182]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L733:
    jmp .L731
.L732:
    cmp r14, 1
    jne .L736
    lea rax, [rel str_183]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L735
.L736:
    lea rax, [rel str_184]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L735:
.L731:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L727:
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_700:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_potencia
hu_llamada_potencia:
    push r12
    push r13
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L740
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L740:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L739
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L743
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L743:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L742
    lea rax, [rel str_185]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L741
.L742:
.L741:
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    lea rax, [rel str_186]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r12, 9
    jne .L745
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L744
.L745:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L744:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_737
.L739:
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_exponente_a_xmm1
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_base_a_xmm0
    add rsp, 32
    lea rax, [rel str_187]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L748
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L748:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L749
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L750
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L750:
    test rax, rax
    setne al
    movzx rax, al
.L749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L747
    lea rax, [rel str_188]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L746
.L747:
.L746:
.Lret_737:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_es_simple32
hu_es_simple32:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L754
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L755
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L755:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L753
    mov rax, 1
    jmp .Lret_751
.L753:
    mov rax, 0
.Lret_751:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L759
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L759:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L758
    lea rax, [rel str_189]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L758:
    cmp r12, 10
    jne .L760
    lea rax, [rel str_190]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L760:
    cmp r12, 9
    jne .L761
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    lea rax, [rel str_191]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L761:
    lea rax, [rel str_192]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L757:
    pop r12
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L765
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L765:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L764
    lea rax, [rel str_193]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L763
.L764:
    cmp r12, 10
    jne .L766
    lea rax, [rel str_194]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L763
.L766:
    cmp r12, 9
    jne .L767
    lea rax, [rel str_195]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L763
.L767:
    lea rax, [rel str_196]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L763:
    pop r12
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_197]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L770
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_198]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L770:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_199]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L771
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_200]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_201]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L771:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_202]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L772
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_203]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L772:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_204]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L773
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_205]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L773:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_206]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L774
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_207]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L774:
    mov r14, 0
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_208]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L776
    mov rax, 1
    mov r14, rax
    jmp .L775
.L776:
.L775:
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_209]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 1
    jne .L778
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    jmp .L777
.L778:
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
.L777:
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_210]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_211]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 1
    jne .L780
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_212]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L779
.L780:
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_213]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L779:
.L769:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    add rsp, 8
    ret

global hu_saltar_tipo_rec
hu_saltar_tipo_rec:
    push r12
    push r13
    push r14
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    cmp r12, 33
    jne .L785
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    jmp .Lret_783
.L785:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L788
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L788:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L787
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_estructura
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L790
    mov rax, 100
    add rax, r14
    mov r13, rax
    jmp .L789
.L790:
.L789:
    jmp .L786
.L787:
.L786:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L792
    lea rax, [rel str_214]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L791
.L792:
.L791:
    mov rax, r13
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    cmp r12, 32
    jne .L794
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L793
.L794:
.L793:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L796
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    jne .L798
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L797
.L798:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L800
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L800:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L799
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L797
.L799:
    lea rax, [rel str_215]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L797:
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L795
.L796:
.L795:
.Lret_783:
    pop r14
    pop r13
    pop r12
    ret

global hu_saltar_tipo
hu_saltar_tipo:
    sub rsp, 8
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L804
    lea rax, [rel str_216]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L803
.L804:
.L803:
    add rsp, 8
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L807
    lea rax, [rel str_217]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L806
.L807:
.L806:
    add rsp, 8
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L810
    lea rax, [rel str_218]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L809
.L810:
    lea rax, [rel str_219]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L809:
    add rsp, 8
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L814
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L814:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L813
    mov rax, 0
    jmp .Lret_811
.L813:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L817
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L817:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L818
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L818:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L816
    mov rax, 6
    jmp .Lret_811
.L816:
    cmp r12, 37
    jne .L820
    mov rax, 1
    jmp .Lret_811
.L820:
    cmp r12, 40
    jne .L822
    mov rax, 3
    jmp .Lret_811
.L822:
    cmp r12, 41
    jne .L824
    mov rax, 4
    jmp .Lret_811
.L824:
    cmp r12, 42
    jne .L826
    mov rax, 5
    jmp .Lret_811
.L826:
    cmp r12, 43
    jne .L828
    mov rax, 7
    jmp .Lret_811
.L828:
    cmp r12, 44
    jne .L830
    mov rax, 8
    jmp .Lret_811
.L830:
    cmp r12, 45
    jne .L832
    mov rax, 9
    jmp .Lret_811
.L832:
    cmp r12, 46
    jne .L834
    mov rax, 10
    jmp .Lret_811
.L834:
    mov rax, 1
    neg rax
.Lret_811:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rcx
    cmp r12, 12
    jne .L837
    lea rax, [rel str_220]
    jmp .Lret_835
.L837:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L840
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L840:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L839
    lea rax, [rel str_221]
    jmp .Lret_835
.L839:
    cmp r12, 3
    jne .L842
    lea rax, [rel str_222]
    jmp .Lret_835
.L842:
    cmp r12, 4
    jne .L844
    lea rax, [rel str_223]
    jmp .Lret_835
.L844:
    cmp r12, 5
    jne .L846
    lea rax, [rel str_224]
    jmp .Lret_835
.L846:
    cmp r12, 6
    jne .L848
    lea rax, [rel str_225]
    jmp .Lret_835
.L848:
    cmp r12, 7
    jne .L850
    lea rax, [rel str_226]
    jmp .Lret_835
.L850:
    cmp r12, 8
    jne .L852
    lea rax, [rel str_227]
    jmp .Lret_835
.L852:
    cmp r12, 9
    jne .L854
    lea rax, [rel str_228]
    jmp .Lret_835
.L854:
    cmp r12, 10
    jne .L856
    lea rax, [rel str_229]
    jmp .Lret_835
.L856:
    lea rax, [rel str_230]
.Lret_835:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L860
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L860:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L861
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L861:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L859
    mov rax, 1
    jmp .Lret_857
.L859:
    mov rax, 0
.Lret_857:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L865
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L865:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L864
    mov rax, 1
    jmp .Lret_862
.L864:
    mov rax, 0
.Lret_862:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rcx
    cmp r12, 100
    jl .L868
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_866
.L868:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L871
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L871:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L870
    mov rax, 1
    jmp .Lret_866
.L870:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L874
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L874:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L873
    mov rax, 2
    jmp .Lret_866
.L873:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L877
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L877:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L878
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L878:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L876
    mov rax, 4
    jmp .Lret_866
.L876:
    mov rax, 8
.Lret_866:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rcx
    cmp r12, 100
    jl .L881
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_879
.L881:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
.Lret_879:
    pop r12
    ret

global hu_cabe_literal
hu_cabe_literal:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L885
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L886
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L886:
    test rax, rax
    setne al
    movzx rax, al
.L885:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L884
    mov rax, 0
    jmp .Lret_882
.L884:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L889
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L890
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L890:
    test rax, rax
    setne al
    movzx rax, al
.L889:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L888
    mov rax, 0
    jmp .Lret_882
.L888:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L893
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L894
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L894:
    test rax, rax
    setne al
    movzx rax, al
.L893:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L892
    mov rax, 0
    jmp .Lret_882
.L892:
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L897
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L898
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L898:
    test rax, rax
    setne al
    movzx rax, al
.L897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L896
    mov rax, 0
    jmp .Lret_882
.L896:
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L901
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L902
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L902:
    test rax, rax
    setne al
    movzx rax, al
.L901:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L900
    mov rax, 0
    jmp .Lret_882
.L900:
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L905
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L906
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L906:
    test rax, rax
    setne al
    movzx rax, al
.L905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L904
    mov rax, 0
    jmp .Lret_882
.L904:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L909
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L909:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L908
    mov rax, 0
    jmp .Lret_882
.L908:
    mov rax, 1
.Lret_882:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_amplia
hu_amplia:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r12, r13
    jne .L912
    mov rax, 1
    jmp .Lret_910
.L912:
    cmp r12, 12
    jne .L914
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L916
    mov rax, 0
    jmp .Lret_910
.L916:
    mov rax, 1
    jmp .Lret_910
.L914:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L919
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L919:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L918
    mov rax, 1
    jmp .Lret_910
.L918:
    cmp r13, 12
    jne .L921
    mov rax, 0
    jmp .Lret_910
.L921:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L924
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L924:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L923
    mov rax, 0
    jmp .Lret_910
.L923:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    push rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    jne .L926
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    push rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    jg .L928
    mov rax, 1
    jmp .Lret_910
.L928:
    mov rax, 0
    jmp .Lret_910
.L926:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L931
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    push rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L931:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L930
    mov rax, 1
    jmp .Lret_910
.L930:
    mov rax, 0
.Lret_910:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_error_conversion
hu_error_conversion:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_231]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    cmp r14, 0
    jle .L934
    sub r14, 1
    jmp .L933
.L934:
.L933:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_232]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_233]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_234]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_235]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_error_no_cabe
hu_error_no_cabe:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_236]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    cmp r14, 0
    jle .L937
    sub r14, 1
    jmp .L936
.L937:
.L936:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_237]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_238]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_239]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_unir
hu_unir:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L941
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L941:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L940
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L944
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L944:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L943
    mov rax, 12
    jmp .Lret_938
.L943:
    mov rax, 0
    jmp .Lret_938
.L940:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L947
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L947:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L946
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L950
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L950:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L949
    mov rax, 12
    jmp .Lret_938
.L949:
    mov rax, 0
    jmp .Lret_938
.L946:
    cmp r12, 2
    jne .L952
    cmp r14, 2
    jne .L954
    mov rax, 2
    jmp .Lret_938
.L954:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L957
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L957:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L958
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L958:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L956
    mov rax, 0
    jmp .Lret_938
.L956:
    mov rax, r14
    jmp .Lret_938
.L952:
    cmp r14, 2
    jne .L960
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L963
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L964
    mov rax, r12
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L964:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L962
    mov rax, 0
    jmp .Lret_938
.L962:
    mov rax, r12
    jmp .Lret_938
.L960:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L967
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L967:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L966
    mov rax, r14
    jmp .Lret_938
.L966:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L970
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L970:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L969
    mov rax, r12
    jmp .Lret_938
.L969:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_amplia
    add rsp, 32
    cmp rax, 1
    jne .L972
    mov rax, r14
    jmp .Lret_938
.L972:
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_amplia
    add rsp, 32
    cmp rax, 1
    jne .L974
    mov rax, r12
    jmp .Lret_938
.L974:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L977
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L977:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L978
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L978:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L979
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L976
    mov rax, 0
    jmp .Lret_938
.L976:
    lea rax, [rel str_240]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    mov rax, 0
.Lret_938:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_exigir_entero
hu_exigir_entero:
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L982
    lea rax, [rel str_241]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L981
.L982:
.L981:
    add rsp, 8
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L986
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L986:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L985
    lea rax, [rel str_242]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L984
.L985:
.L984:
    add rsp, 8
    ret

global hu_normalizar
hu_normalizar:
    push r12
    mov r12, rcx
    cmp r12, 3
    jne .L989
    lea rax, [rel str_243]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L989:
    cmp r12, 4
    jne .L990
    lea rax, [rel str_244]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L990:
    cmp r12, 5
    jne .L991
    lea rax, [rel str_245]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L991:
    cmp r12, 6
    jne .L992
    lea rax, [rel str_246]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L992:
    cmp r12, 7
    jne .L993
    lea rax, [rel str_247]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L993:
    cmp r12, 8
    jne .L994
    lea rax, [rel str_248]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L994:
.L988:
    pop r12
    ret

global hu_em_carga
hu_em_carga:
    push r12
    mov r12, rcx
    cmp r12, 1
    jne .L997
    lea rax, [rel str_249]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L997:
    cmp r12, 10
    jne .L998
    lea rax, [rel str_250]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L998:
    cmp r12, 3
    jne .L999
    lea rax, [rel str_251]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L999:
    cmp r12, 4
    jne .L1000
    lea rax, [rel str_252]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1000:
    cmp r12, 5
    jne .L1001
    lea rax, [rel str_253]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1001:
    cmp r12, 6
    jne .L1002
    lea rax, [rel str_254]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1002:
    cmp r12, 7
    jne .L1003
    lea rax, [rel str_255]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1003:
    cmp r12, 8
    jne .L1004
    lea rax, [rel str_256]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1004:
    lea rax, [rel str_257]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L996:
    pop r12
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push r12
    mov r12, rcx
    cmp r12, 1
    jne .L1007
    lea rax, [rel str_258]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1007:
    cmp r12, 10
    jne .L1008
    lea rax, [rel str_259]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1008:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 1
    jne .L1009
    lea rax, [rel str_260]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1009:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 2
    jne .L1010
    lea rax, [rel str_261]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1010:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 4
    jne .L1011
    lea rax, [rel str_262]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1011:
    lea rax, [rel str_263]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1006:
    pop r12
    ret

global hu_em_escala
hu_em_escala:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    mov r14, rax
    cmp r14, 1
    jne .L1014
    jmp .Lret_1012
.L1014:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1017
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L1017:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1018
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L1018:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1016
    lea rax, [rel str_264]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 2
    jne .L1020
    lea rax, [rel str_265]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1020:
    cmp r14, 4
    jne .L1021
    lea rax, [rel str_266]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1021:
    lea rax, [rel str_267]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1019:
    jmp .L1015
.L1016:
    lea rax, [rel str_268]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_269]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_270]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.L1015:
.Lret_1012:
    pop r14
    pop r13
    pop r12
    ret

global hu_em_con_sufijo
hu_em_con_sufijo:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r13, 10
    jne .L1024
    lea rax, [rel str_271]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1023
.L1024:
    lea rax, [rel str_272]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1023:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_push
hu_em_push:
    push r12
    mov r12, rcx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1027
    lea rax, [rel str_273]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1027:
    cmp r12, 10
    jne .L1028
    lea rax, [rel str_274]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1028:
    lea rax, [rel str_275]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1026:
    pop r12
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r13, 10
    jne .L1031
    cmp r12, 2
    jne .L1033
    lea rax, [rel str_276]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1032
.L1033:
    cmp r12, 11
    jne .L1034
    lea rax, [rel str_277]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1032
.L1034:
    lea rax, [rel str_278]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1032:
    jmp .L1030
.L1031:
    cmp r12, 2
    jne .L1036
    lea rax, [rel str_279]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1035
.L1036:
    cmp r12, 10
    jne .L1037
    lea rax, [rel str_280]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1035
.L1037:
    lea rax, [rel str_281]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1035:
.L1030:
    lea rax, [rel str_282]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_convertir_a
hu_convertir_a:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    cmp r13, r12
    jne .L1040
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
    jmp .Lret_1038
.L1040:
    cmp r13, 2
    jne .L1042
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1044
    cmp r12, 10
    jne .L1046
    lea rax, [rel str_283]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1045
.L1046:
    lea rax, [rel str_284]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1045:
    jmp .L1043
.L1044:
    mov rax, r12
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    jne .L1047
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L1043
.L1047:
.L1043:
    jmp .L1041
.L1042:
    cmp r13, 11
    jne .L1048
    cmp r12, 10
    jne .L1050
    lea rax, [rel str_285]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1049
.L1050:
    cmp r12, 1
    je .L1051
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1049
.L1051:
.L1049:
    jmp .L1041
.L1048:
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_amplia
    add rsp, 32
    cmp rax, 0
    jne .L1052
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1041
.L1052:
    cmp r13, 10
    jne .L1053
    lea rax, [rel str_286]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1041
.L1053:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
.L1041:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1038:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push r12
    mov r12, rcx
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1057
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1057:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1058
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1058:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1056
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1055
.L1056:
.L1055:
    pop r12
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push r12
    mov r12, rcx
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1062
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1062:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1061
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1060
.L1061:
.L1060:
    pop r12
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1065
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1067
    cmp r13, 9
    jne .L1069
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L1068
.L1069:
    cmp r12, 10
    jne .L1070
    lea rax, [rel str_287]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1068
.L1070:
    lea rax, [rel str_288]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1068:
    jmp .L1066
.L1067:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1072
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1072:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1071
    lea rax, [rel str_289]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1066
.L1071:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1074
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1074:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1073
    lea rax, [rel str_290]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1066
.L1073:
.L1066:
    jmp .L1064
.L1065:
    cmp r13, 10
    jne .L1076
    lea rax, [rel str_291]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1075
.L1076:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1077
    lea rax, [rel str_292]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1075
.L1077:
.L1075:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
.L1064:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_nat64_a_real
hu_em_nat64_a_real:
    push r12
    push r13
    push r14
    mov r12, rcx
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    lea rax, [rel str_293]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    lea rax, [rel str_294]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_295]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_296]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_297]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_298]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_299]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_300]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_301]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_302]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_registrar_cte
hu_registrar_cte:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_num_cte]
    cmp rax, 512
    jl .L1081
    lea rax, [rel str_303]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1080
.L1081:
.L1080:
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_cte], 1
    mov rax, [rel glob_num_cte]
    sub rax, 1
    pop r14
    pop r13
    pop r12
    ret

global hu_precedencia
hu_precedencia:
    push r12
    mov r12, rcx
    cmp r12, 75
    jne .L1084
    mov rax, 1
    jmp .Lret_1082
.L1084:
    cmp r12, 74
    jne .L1086
    mov rax, 2
    jmp .Lret_1082
.L1086:
    cmp r12, 78
    jne .L1088
    mov rax, 3
    jmp .Lret_1082
.L1088:
    cmp r12, 79
    jne .L1090
    mov rax, 4
    jmp .Lret_1082
.L1090:
    cmp r12, 77
    jne .L1092
    mov rax, 5
    jmp .Lret_1082
.L1092:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1095
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1095:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1094
    mov rax, 6
    jmp .Lret_1082
.L1094:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1098
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1097
    mov rax, 7
    jmp .Lret_1082
.L1097:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1101
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1100
    mov rax, 8
    jmp .Lret_1082
.L1100:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1104
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1104:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1103
    mov rax, 9
    jmp .Lret_1082
.L1103:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1107
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1107:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1106
    mov rax, 10
    jmp .Lret_1082
.L1106:
    mov rax, 0
.Lret_1082:
    pop r12
    ret

global hu_operando_simple
hu_operando_simple:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1110
    mov rax, 0
    jmp .Lret_1108
.L1110:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jle .L1112
    mov rax, 0
    jmp .Lret_1108
.L1112:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1115
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1115:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1116
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1116:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1114
    mov rax, 1
    jmp .Lret_1108
.L1114:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1119
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1119:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1120
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1121
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1118
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1123
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1125
    mov rax, 0
    jmp .Lret_1108
.L1125:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1128
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    sete al
    movzx rax, al
.L1128:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1129
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1127
    mov rax, 2
    jmp .Lret_1108
.L1127:
    mov rax, 0
    jmp .Lret_1108
.L1123:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1132
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1132:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1133
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1133:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1131
    mov rax, 3
    jmp .Lret_1108
.L1131:
    jmp .L1117
.L1118:
.L1117:
    mov rax, 0
.Lret_1108:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_destino
hu_em_destino:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1136
    lea rax, [rel str_304]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_305]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1135
.L1136:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1137
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1135
.L1137:
    lea rax, [rel str_306]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_307]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1135:
    pop r14
    pop r13
    pop r12
    ret

global hu_em_con_operando
hu_em_con_operando:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1141
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1140
    mov r15, 0
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1143
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_registrar_cte
    add rsp, 32
    mov r15, rax
    jmp .L1142
.L1143:
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_registrar_cte
    add rsp, 32
    mov r15, rax
.L1142:
    cmp r14, 10
    jne .L1145
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1144
.L1145:
.L1144:
    lea rax, [rel str_308]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_309]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1139
.L1140:
    cmp r13, 1
    jne .L1146
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1139
.L1146:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
.L1139:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_cc
hu_em_cc:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r12, 64
    jne .L1149
    lea rax, [rel str_310]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1148
.L1149:
    cmp r12, 65
    jne .L1150
    lea rax, [rel str_311]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1148
.L1150:
    cmp r13, 1
    jne .L1151
    cmp r12, 60
    jne .L1153
    lea rax, [rel str_312]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1153:
    cmp r12, 62
    jne .L1154
    lea rax, [rel str_313]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1154:
    cmp r12, 61
    jne .L1155
    lea rax, [rel str_314]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1155:
    lea rax, [rel str_315]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1152:
    jmp .L1148
.L1151:
    cmp r12, 60
    jne .L1157
    lea rax, [rel str_316]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1157:
    cmp r12, 62
    jne .L1158
    lea rax, [rel str_317]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1158:
    cmp r12, 61
    jne .L1159
    lea rax, [rel str_318]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1159:
    lea rax, [rel str_319]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1156:
.L1148:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push r12
    mov r12, rcx
    cmp r12, 60
    jne .L1162
    mov rax, 63
    jmp .Lret_1160
.L1162:
    cmp r12, 63
    jne .L1164
    mov rax, 60
    jmp .Lret_1160
.L1164:
    cmp r12, 61
    jne .L1166
    mov rax, 62
    jmp .Lret_1160
.L1166:
    cmp r12, 62
    jne .L1168
    mov rax, 61
    jmp .Lret_1160
.L1168:
    cmp r12, 64
    jne .L1170
    mov rax, 65
    jmp .Lret_1160
.L1170:
    mov rax, 64
.Lret_1160:
    pop r12
    ret

global hu_em_set_entero
hu_em_set_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    lea rax, [rel str_320]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r13, 9
    jne .L1173
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
    jmp .L1172
.L1173:
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
.L1172:
    lea rax, [rel str_321]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_ucomi
hu_em_ucomi:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r13, 10
    jne .L1176
    lea rax, [rel str_322]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1175
.L1176:
    lea rax, [rel str_323]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1175:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1179
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1179:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1178
    lea rax, [rel str_324]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1177
.L1178:
    lea rax, [rel str_325]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1177:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_set_flotante
hu_em_set_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1183
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1183:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1182
    lea rax, [rel str_326]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1182:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1185
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1185:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1184
    lea rax, [rel str_327]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1184:
    cmp r12, 64
    jne .L1186
    lea rax, [rel str_328]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1186:
    lea rax, [rel str_329]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1181:
    lea rax, [rel str_330]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_salto_flotante
hu_em_salto_flotante:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1190
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1190:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1189
    lea rax, [rel str_331]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1189:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1192
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1192:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1191
    lea rax, [rel str_332]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1191:
    cmp r12, 64
    jne .L1193
    lea rax, [rel str_333]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_334]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1193:
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r15, rax
    lea rax, [rel str_335]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_336]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_337]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_338]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1187
.L1188:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1187:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_mnemonico
hu_em_mnemonico:
    push r12
    mov r12, rcx
    cmp r12, 69
    jne .L1196
    lea rax, [rel str_339]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1196:
    cmp r12, 70
    jne .L1197
    lea rax, [rel str_340]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1197:
    cmp r12, 71
    jne .L1198
    lea rax, [rel str_341]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1198:
    cmp r12, 77
    jne .L1199
    lea rax, [rel str_342]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1199:
    cmp r12, 78
    jne .L1200
    lea rax, [rel str_343]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1200:
    cmp r12, 79
    jne .L1201
    lea rax, [rel str_344]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1201:
    lea rax, [rel str_345]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1195:
    pop r12
    ret

global hu_em_desplaza
hu_em_desplaza:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r12, 81
    jne .L1204
    lea rax, [rel str_346]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1203
.L1204:
    cmp r13, 9
    jne .L1205
    lea rax, [rel str_347]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1203
.L1205:
    lea rax, [rel str_348]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1203:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_division
hu_em_division:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    cmp r13, 9
    jne .L1208
    lea rax, [rel str_349]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1207
.L1208:
    lea rax, [rel str_350]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1207:
    cmp r12, 73
    jne .L1210
    lea rax, [rel str_351]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1209
.L1210:
.L1209:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_cerrar_entero
hu_cerrar_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1214
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1214:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1213
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_entero
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1211
.L1213:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    mov rax, r13
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1217
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1217:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1218
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1218:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1219
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1216
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1215
.L1216:
.L1215:
.Lret_1211:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_plegar_literal
hu_plegar_literal:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    cmp r12, 69
    jne .L1222
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1222:
    cmp r12, 70
    jne .L1223
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1223:
    cmp r12, 71
    jne .L1224
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1224:
    cmp r12, 77
    jne .L1225
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1225:
    cmp r12, 78
    jne .L1226
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1226:
    cmp r12, 79
    jne .L1227
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1227:
    cmp r12, 81
    jne .L1228
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1228:
    cmp r12, 82
    jne .L1229
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1229:
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1221:
    pop r14
    pop r13
    pop r12
    ret

global hu_calc_magico_sig
hu_calc_magico_sig:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    mov r12, rcx
    mov rax, 1
    shl rax, 63
    mov r13, rax
    mov rax, r12
    mov r14, rax
    mov rax, r13
    push rax
    mov rax, 1
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    push rax
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov r15, rax
    mov rax, 63
    mov [rbp - 8], rax
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov [rbp - 16], rax
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 24], rax
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov [rbp - 32], rax
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 40], rax
    mov rax, 0
    mov [rbp - 48], rax
.L1231:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L1232
    add qword [rbp - 8], 1
    mov rax, [rbp - 16]
    add rax, [rbp - 16]
    mov qword [rbp - 16], rax
    mov rax, [rbp - 24]
    add rax, [rbp - 24]
    mov qword [rbp - 24], rax
    mov rax, [rbp - 24]
    cmp rax, r15
    jb .L1234
    mov rax, 1
    add qword [rbp - 16], rax
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L1233
.L1234:
.L1233:
    mov rax, [rbp - 32]
    add rax, [rbp - 32]
    mov qword [rbp - 32], rax
    mov rax, [rbp - 40]
    add rax, [rbp - 40]
    mov qword [rbp - 40], rax
    mov rax, [rbp - 40]
    cmp rax, r14
    jb .L1236
    mov rax, 1
    add qword [rbp - 32], rax
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L1235
.L1236:
.L1235:
    mov rax, r14
    sub rax, [rbp - 40]
    mov [rbp - 56], rax
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    setb al
    movzx rax, al
    test rax, rax
    jnz .L1239
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    sete al
    movzx rax, al
    test rax, rax
    jz .L1240
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1240:
    test rax, rax
    setne al
    movzx rax, al
.L1239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1238
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L1237
.L1238:
.L1237:
    jmp .L1231
.L1232:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rcx
    add rax, rcx
    mov [rbp - 64], rax
    mov rax, [rbp - 64]
    mov qword [rel glob_mag_M], rax
    mov rax, [rbp - 8]
    sub rax, 64
    mov qword [rel glob_mag_s], rax
    mov rax, [rbp - 64]
    cmp rax, r13
    jb .L1242
    mov rax, 1
    mov qword [rel glob_mag_add], rax
    jmp .L1241
.L1242:
    mov rax, 0
    mov qword [rel glob_mag_add], rax
.L1241:
    add rsp, 64
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_binario_rapido
hu_binario_rapido:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1246
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1245
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1249
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L1249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1248
    mov rax, 0
    jmp .Lret_1243
.L1248:
    jmp .L1244
.L1245:
.L1244:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1252
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1252:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1251
    mov rax, 0
    jmp .Lret_1243
.L1251:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1255
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1255:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1254
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rapido_flotante
    add rsp, 32
    jmp .Lret_1243
.L1254:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1258
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1258:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1257
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1260
    mov rax, 0
    jmp .Lret_1243
.L1260:
    jmp .L1256
.L1257:
.L1256:
    mov rax, 2
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1262
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1264
    mov rax, 0
    jmp .Lret_1243
.L1264:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1266
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1265
.L1266:
.L1265:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    mov rax, [rbp - 24]
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1269
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1268
    mov rax, 0
    jmp .Lret_1243
.L1268:
    jmp .L1261
.L1262:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1270
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1261
.L1270:
    mov rax, 0
    jmp .Lret_1243
.L1261:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1272
    mov rax, 0
    jmp .Lret_1243
.L1272:
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1275
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1275:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1274
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1273
.L1274:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov qword [rbp - 32], rax
.L1273:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1278
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1278:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1277
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1281
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1281:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1282
    mov rax, [rbp - 24]
    cmp rax, 1
    setge al
    movzx rax, al
.L1282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1283
    mov rax, [rbp - 32]
    cmp rax, 9
    setne al
    movzx rax, al
.L1283:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1280
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1285
    cmp r12, 73
    jne .L1287
    lea rax, [rel str_352]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1286
.L1287:
.L1286:
    jmp .L1284
.L1285:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_calc_magico_sig
    add rsp, 32
    lea rax, [rel str_353]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_mag_M]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_354]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_mag_add]
    cmp rax, 1
    jne .L1289
    lea rax, [rel str_355]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1288
.L1289:
.L1288:
    mov rax, [rel glob_mag_s]
    cmp rax, 0
    jle .L1291
    lea rax, [rel str_356]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_mag_s]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1290
.L1291:
.L1290:
    lea rax, [rel str_357]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r12, 72
    jne .L1293
    lea rax, [rel str_358]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1292
.L1293:
    lea rax, [rel str_359]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_360]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1292:
.L1284:
    jmp .L1279
.L1280:
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1295
    mov rax, [rbp - 24]
    cmp rax, 0
    setne al
    movzx rax, al
.L1295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1294
    lea rax, [rel str_361]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1279
.L1294:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1296
    lea rax, [rel str_362]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1279
.L1296:
    mov rax, 0
    jmp .Lret_1243
.L1279:
    jmp .L1276
.L1277:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1298
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1297
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1300
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    mov rax, [rbp - 24]
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    sar rdx, 5
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 64
    sub r8, rdx
    mov rax, r8
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1299
.L1300:
    lea rax, [rel str_363]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_364]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1299:
    jmp .L1276
.L1297:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1302
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1302:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1303
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1304
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L1304:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1305
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1305:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1306
    mov rax, [rbp - 24]
    cmp rax, 3
    sete al
    movzx rax, al
.L1306:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1307
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1307:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1308
    mov rax, [rbp - 24]
    cmp rax, 5
    sete al
    movzx rax, al
.L1308:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1309
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1309:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1310
    mov rax, [rbp - 24]
    cmp rax, 9
    sete al
    movzx rax, al
.L1310:
    test rax, rax
    setne al
    movzx rax, al
.L1303:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1301
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1312
    lea rax, [rel str_365]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1312:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1313
    lea rax, [rel str_366]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1313:
    mov rax, [rbp - 24]
    cmp rax, 3
    jne .L1314
    lea rax, [rel str_367]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1314:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1315
    lea rax, [rel str_368]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1315:
    mov rax, [rbp - 24]
    cmp rax, 5
    jne .L1316
    lea rax, [rel str_369]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1316:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1317
    lea rax, [rel str_370]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1317:
    mov rax, [rbp - 24]
    cmp rax, 9
    jne .L1318
    lea rax, [rel str_371]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1318:
.L1311:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1276
.L1301:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1320
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1320:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1321
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1321:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1322
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1319
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1276
.L1319:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_372]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
.L1276:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 24]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_plegar_literal
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    mov rax, 1
.Lret_1243:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_rapido_flotante
hu_rapido_flotante:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    cmp r14, 1
    jne .L1325
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1328
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1329
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1329:
    test rax, rax
    setne al
    movzx rax, al
.L1328:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1327
    mov rax, 0
    jmp .Lret_1323
.L1327:
    jmp .L1324
.L1325:
    cmp r14, 2
    jne .L1330
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r13
    je .L1332
    mov rax, 0
    jmp .Lret_1323
.L1332:
    jmp .L1324
.L1330:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r13
    je .L1333
    mov rax, 0
    jmp .Lret_1323
.L1333:
.L1324:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1336
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1335
    cmp r13, 10
    jne .L1338
    lea rax, [rel str_373]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_374]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    jmp .L1337
.L1338:
    lea rax, [rel str_375]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_376]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
.L1337:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    mov rax, 1
    jmp .Lret_1323
.L1335:
    cmp r12, 69
    jne .L1340
    lea rax, [rel str_377]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1339
.L1340:
    cmp r12, 70
    jne .L1341
    lea rax, [rel str_378]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1339
.L1341:
    cmp r12, 71
    jne .L1342
    lea rax, [rel str_379]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1339
.L1342:
    cmp r12, 72
    jne .L1343
    lea rax, [rel str_380]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1339
.L1343:
    lea rax, [rel str_381]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
.L1339:
    lea rax, [rel str_382]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    mov rax, 1
.Lret_1323:
    pop r14
    pop r13
    pop r12
    ret

global hu_combinar
hu_combinar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1347
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1346
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_383]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_384]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    jmp .Lret_1344
.L1346:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1349
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1351
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1350
.L1351:
.L1350:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_combinar_flotante
    add rsp, 32
    jmp .Lret_1344
.L1349:
    lea rax, [rel str_385]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r12, 70
    jne .L1353
    lea rax, [rel str_386]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1352
.L1353:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1355
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1355:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1354
    lea rax, [rel str_387]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1352
.L1354:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1357
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1357:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1356
    lea rax, [rel str_388]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1352
.L1356:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_389]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1352:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_plegar_literal
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1360
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1361
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1361:
    test rax, rax
    setne al
    movzx rax, al
.L1360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1359
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1358
.L1359:
.L1358:
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
.Lret_1344:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_combinar_flotante
hu_combinar_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1365
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1365:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1364
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    jmp .Lret_1362
.L1364:
    cmp r12, 69
    jne .L1367
    lea rax, [rel str_390]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_391]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1366
.L1367:
    cmp r12, 71
    jne .L1368
    lea rax, [rel str_392]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_393]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1366
.L1368:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1370
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1369
    cmp r12, 70
    jne .L1372
    lea rax, [rel str_394]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1371
.L1372:
    lea rax, [rel str_395]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1371:
    lea rax, [rel str_396]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1366
.L1369:
    lea rax, [rel str_397]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
.L1366:
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1362:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_expr
hu_parse_expr:
    sub rsp, 8
    sub rsp, 32
    call hu_parse_or
    add rsp, 32
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
.L1375:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 75
    jne .L1376
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    lea rax, [rel str_398]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_399]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_400]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1375
.L1376:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1378:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 74
    jne .L1379
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    lea rax, [rel str_401]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_402]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_403]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1378
.L1379:
    pop r12
    ret

global hu_parse_operando
hu_parse_operando:
    push r12
    mov r12, rcx
    cmp r12, 10
    jl .L1382
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    jmp .L1381
.L1382:
    mov rax, r12
    add rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1381:
    pop r12
    ret

global hu_parse_binario
hu_parse_binario:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
.L1384:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jne .L1385
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r13, rax
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    mov rax, [rel glob_lit_val]
    mov r15, rax
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1388
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1388:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1389
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1389:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1390
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1390:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1387
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1386
.L1387:
.L1386:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_binario_rapido
    add rsp, 32
    cmp rax, 0
    jne .L1392
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1395
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1395:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1396
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1396:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1394
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1393
.L1394:
.L1393:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_combinar
    add rsp, 32
    jmp .L1391
.L1392:
.L1391:
    jmp .L1384
.L1385:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_unario
hu_parse_unario:
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L1399
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1401
    lea rax, [rel str_404]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1400
.L1401:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1402
    lea rax, [rel str_405]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1400
.L1402:
    lea rax, [rel str_406]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1404
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1403
.L1404:
.L1403:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1406
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1405
.L1406:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L1405:
.L1400:
    jmp .Lret_1397
.L1399:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 80
    jne .L1408
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_407]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1411
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1411:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1410
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1409
.L1410:
.L1409:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .Lret_1397
.L1408:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 76
    jne .L1413
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_408]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1397
.L1413:
    sub rsp, 32
    call hu_parse_primario
    add rsp, 32
.Lret_1397:
    add rsp, 8
    ret

global hu_parse_primario
hu_parse_primario:
    push r12
    push r13
    push r14
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    cmp r12, 4
    jne .L1416
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    lea rax, [rel str_409]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_lit_val]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1416:
    cmp r12, 6
    jne .L1418
    lea rax, [rel str_410]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1418:
    cmp r12, 7
    jne .L1420
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_registrar_cte
    add rsp, 32
    mov r13, rax
    lea rax, [rel str_411]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_412]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1420:
    cmp r12, 25
    jne .L1422
    lea rax, [rel str_413]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1422:
    cmp r12, 26
    jne .L1424
    lea rax, [rel str_414]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1424:
    cmp r12, 27
    jne .L1426
    lea rax, [rel str_415]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1426:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1429
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1428
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    cmp r12, 31
    jne .L1431
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_416]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1430
.L1431:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_explicito
    add rsp, 32
.L1430:
    jmp .Lret_1414
.L1428:
    cmp r12, 36
    jne .L1433
    sub rsp, 32
    call hu_parse_dir
    add rsp, 32
    jmp .Lret_1414
.L1433:
    cmp r12, 5
    jne .L1435
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_registrar_cad
    add rsp, 32
    mov r14, rax
    lea rax, [rel str_417]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_418]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1414
.L1435:
    cmp r12, 52
    jne .L1437
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1414
.L1437:
    cmp r12, 3
    jne .L1439
    sub rsp, 32
    call hu_parse_nombre
    add rsp, 32
    jmp .Lret_1414
.L1439:
    lea rax, [rel str_419]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_1414:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_dir
hu_parse_dir:
    push r12
    push r13
    push r14
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1443
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1443:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1442
    lea rax, [rel str_420]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1441
.L1442:
.L1441:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1445
    lea rax, [rel str_421]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_422]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1444
.L1445:
    lea rax, [rel str_423]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_424]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1444:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_nombre
hu_parse_nombre:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 80
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L1448
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    mov rax, 1
    neg rax
    mov r15, rax
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1450
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1452
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1451
.L1452:
.L1451:
    jmp .L1449
.L1450:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1455
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1454
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1453
.L1454:
.L1453:
.L1449:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1457
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1459
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1461
    lea rax, [rel str_425]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_426]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1460
.L1461:
    lea rax, [rel str_427]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_428]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1460:
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_metodo
    add rsp, 32
    jmp .Lret_1446
.L1459:
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_campo
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1463
    lea rax, [rel str_429]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1462
.L1463:
.L1462:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1465
    lea rax, [rel str_430]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_431]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1464
.L1465:
    lea rax, [rel str_432]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_433]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1464:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1467
    lea rax, [rel str_434]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1466
.L1467:
.L1466:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_435]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1446
.L1457:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_modulo
    add rsp, 32
    jmp .Lret_1446
.L1448:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1469
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_funcion
    add rsp, 32
    jmp .Lret_1446
.L1469:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L1471
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_elemento
    add rsp, 32
    jmp .Lret_1446
.L1471:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov [rbp - 48], rax
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1473
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1475
    lea rax, [rel str_436]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1474
.L1475:
.L1474:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1477
    lea rax, [rel str_437]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1476
.L1477:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_438]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_439]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1476:
    jmp .Lret_1446
.L1473:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov [rbp - 56], rax
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1479
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1481
    lea rax, [rel str_440]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1480
.L1481:
.L1480:
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_441]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_442]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    mov qword [rel glob_tipo_expr], rax
    jmp .Lret_1446
.L1479:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    mov [rbp - 72], rax
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1483
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1485
    lea rax, [rel str_443]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1484
.L1485:
    lea rax, [rel str_444]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.L1484:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1487
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1486
.L1487:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1486:
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1446
.L1483:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_es_pendiente
    add rsp, 32
    test rax, rax
    jz .L1489
    lea rax, [rel str_445]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1488
.L1489:
.L1488:
    lea rax, [rel str_446]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
.Lret_1446:
    add rsp, 80
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_pop_arg
hu_em_pop_arg:
    push r12
    mov r12, rcx
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1492
    cmp r12, 0
    jne .L1494
    lea rax, [rel str_447]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1494:
    cmp r12, 1
    jne .L1495
    lea rax, [rel str_448]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1495:
    cmp r12, 2
    jne .L1496
    lea rax, [rel str_449]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1496:
    lea rax, [rel str_450]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1493:
    jmp .L1491
.L1492:
    cmp r12, 0
    jne .L1498
    lea rax, [rel str_451]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1498:
    cmp r12, 1
    jne .L1499
    lea rax, [rel str_452]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1499:
    cmp r12, 2
    jne .L1500
    lea rax, [rel str_453]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1500:
    lea rax, [rel str_454]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1497:
.L1491:
    pop r12
    ret

global hu_parse_llamada_funcion
hu_parse_llamada_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_func
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1503
    lea rax, [rel str_455]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1502
.L1503:
.L1502:
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1505
    lea rax, [rel str_456]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1504
.L1505:
.L1504:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1508
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L1508:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1507
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r14
    shl rax, 2
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1510
    lea rax, [rel str_457]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1509
.L1510:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1511
    lea rax, [rel str_458]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1509
.L1511:
.L1509:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_459]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1501
.L1507:
    mov r15, 0
.L1512:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1514
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1514:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1513
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r14
    shl rax, 2
    add rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1516
    lea rax, [rel str_460]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1515
.L1516:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1517
    lea rax, [rel str_461]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1515
.L1517:
.L1515:
    lea rax, [rel str_462]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add r15, 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1519
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1518
.L1519:
.L1518:
    jmp .L1512
.L1513:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    mov [rbp - 8], rax
.L1520:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1521
    sub qword [rbp - 8], 1
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1520
.L1521:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_463]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1501:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_llamada_metodo
hu_parse_llamada_metodo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_metodo
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1524
    lea rax, [rel str_464]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1523
.L1524:
.L1523:
    mov rax, 1
    push rax
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    pop rcx
    add rax, rcx
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1526
    lea rax, [rel str_465]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1525
.L1526:
.L1525:
    lea rax, [rel str_466]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov [rbp - 8], rax
.L1527:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1529
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1529:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1528
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r15
    shl rax, 2
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1531
    lea rax, [rel str_467]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1530
.L1531:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1532
    lea rax, [rel str_468]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1530
.L1532:
.L1530:
    lea rax, [rel str_469]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add qword [rbp - 8], 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1534
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1533
.L1534:
.L1533:
    jmp .L1527
.L1528:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 8]
    mov [rbp - 16], rax
.L1535:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1536
    sub qword [rbp - 16], 1
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1535
.L1536:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_470]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_471]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_base
hu_em_base:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1539
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1541
    lea rax, [rel str_472]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_473]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1541:
    lea rax, [rel str_474]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1539:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1543
    lea rax, [rel str_475]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1542
.L1543:
.L1542:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1545
    lea rax, [rel str_476]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1544
.L1545:
    lea rax, [rel str_477]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1544:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_478]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1547
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1547:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1537:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_tipo_elemento
hu_tipo_elemento:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1550
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1552
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1552:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1550:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1554
    lea rax, [rel str_479]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1553
.L1554:
.L1553:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1556
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1556:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1548:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_elemento
hu_parse_elemento:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tipo_elemento
    add rsp, 32
    mov r14, rax
    lea rax, [rel str_480]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_481]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 100
    jl .L1559
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1561
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_482]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_483]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, 2
    neg rax
    push rax
    mov rax, 1
    neg rax
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_init_estructura
    add rsp, 32
    lea rax, [rel str_484]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1557
.L1561:
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1563
    lea rax, [rel str_485]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_metodo
    add rsp, 32
    jmp .Lret_1557
.L1563:
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_campo
    add rsp, 32
    mov [rbp - 24], rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1565
    lea rax, [rel str_486]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1564
.L1565:
.L1564:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1567
    lea rax, [rel str_487]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1566
.L1567:
.L1566:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_488]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1557
.L1559:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_489]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1557:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_cond_y_salto
hu_parse_cond_y_salto:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 48
    mov r12, rcx
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1570
    sub rsp, 32
    call hu_comparacion_unica
    add rsp, 32
    mov r13, rax
    cmp r13, 0
    je .L1572
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1575
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, r13
    sete al
    movzx rax, al
.L1575:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1574
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1578
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1578:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1579
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1579:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1580
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1580:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1581
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1581:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1577
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, r15
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1584
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1584:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1585
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1585:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1586
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1586:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1583
    lea rax, [rel str_490]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_491]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add qword [rel glob_idx_tok], 3
    mov rax, r13
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
    jmp .Lret_1568
.L1583:
    mov rax, r15
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1589
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1589:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1588
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1592
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1592:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1593
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1593:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1591
    lea rax, [rel str_492]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_493]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add qword [rel glob_idx_tok], 3
    mov rax, r13
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
    jmp .Lret_1568
.L1591:
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov [rbp - 24], rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1596
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1596:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1597
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1597:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1598
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1598:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1599
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1599:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1600
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1600:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1595
    lea rax, [rel str_494]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_495]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add qword [rel glob_idx_tok], 3
    mov rax, r13
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
    jmp .Lret_1568
.L1595:
    jmp .L1587
.L1588:
.L1587:
    jmp .L1576
.L1577:
.L1576:
    jmp .L1573
.L1574:
.L1573:
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r12
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_salto_comparando
    add rsp, 32
    jmp .Lret_1568
.L1572:
    jmp .L1569
.L1570:
.L1569:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_496]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1568:
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_comparacion_unica
hu_comparacion_unica:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    mov r13, 0
    mov r14, 0
.L1602:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1604
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1604:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1603
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1607
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1607:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1606
    add r13, 1
    jmp .L1605
.L1606:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1609
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1608
    sub r13, 1
    jmp .L1605
.L1608:
    cmp r13, 0
    jne .L1610
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1613
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1613:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1612
    mov rax, 0
    jmp .Lret_1601
.L1612:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1616
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1616:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1615
    cmp r14, 0
    je .L1618
    mov rax, 0
    jmp .Lret_1601
.L1618:
    mov rax, r15
    mov r14, rax
    jmp .L1614
.L1615:
.L1614:
    jmp .L1605
.L1610:
.L1605:
    add r12, 1
    jmp .L1602
.L1603:
    mov rax, r14
.Lret_1601:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_salto_si_falso
hu_em_salto_si_falso:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    lea rax, [rel str_497]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r13, 9
    jne .L1621
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_negar_comparacion
    add rsp, 32
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
    jmp .L1620
.L1621:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_negar_comparacion
    add rsp, 32
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
.L1620:
    lea rax, [rel str_498]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_salto_comparando
hu_salto_comparando:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 48
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, 7
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1625
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1625:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1626
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1626:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1627
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1627:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1628
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1628:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1624
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 16], rax
    lea rax, [rel str_499]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
    jmp .Lret_1622
.L1624:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1631
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1631:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1630
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1633
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 32], rax
    lea rax, [rel str_500]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_operando
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
    jmp .Lret_1622
.L1633:
    jmp .L1629
.L1630:
.L1629:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1635
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1637
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1636
.L1637:
.L1636:
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_flotante
    add rsp, 32
    jmp .Lret_1622
.L1635:
    lea rax, [rel str_501]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto_si_falso
    add rsp, 32
.Lret_1622:
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_bloque
hu_parse_bloque:
    push r12
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_dif]
    mov r12, rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
.L1639:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1641
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1641:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1640
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
    jmp .L1639
.L1640:
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1643
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    jmp .L1642
.L1643:
.L1642:
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    pop r12
    ret

global hu_emitir_diferidos
hu_emitir_diferidos:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_num_dif]
    mov r13, rax
.L1645:
    cmp r13, r12
    jle .L1646
    sub r13, 1
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    mov rax, [rel glob_num_loc]
    mov r15, rax
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1648
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1647
.L1648:
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
.L1647:
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1645
.L1646:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_al_salir
hu_parse_al_salir:
    push r12
    push r13
    push r14
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1651
    lea rax, [rel str_502]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1650
.L1651:
.L1650:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov r12, 0
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L1653
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    je .L1655
    lea rax, [rel str_503]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1654
.L1655:
.L1654:
    jmp .L1652
.L1653:
.L1652:
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_dif], 1
    mov r13, 0
    mov r14, 1
.L1656:
    cmp r14, 1
    jne .L1657
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    jne .L1659
    lea rax, [rel str_504]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1658
.L1659:
.L1658:
    sub rsp, 32
    call hu_validar_diferido
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1661
    add r13, 1
    jmp .L1660
.L1661:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L1662
    sub r13, 1
    cmp r13, 0
    jne .L1664
    mov rax, 0
    mov r14, rax
    jmp .L1663
.L1664:
.L1663:
    jmp .L1660
.L1662:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1666
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1666:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1665
    mov rax, 0
    mov r14, rax
    jmp .L1660
.L1665:
.L1660:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1656
.L1657:
    pop r14
    pop r13
    pop r12
    ret

global hu_validar_diferido
hu_validar_diferido:
    push r12
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1670
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1670:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1671
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1671:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1669
    lea rax, [rel str_505]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1668
.L1669:
.L1668:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1674
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1674:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1675
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1675:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1673
    lea rax, [rel str_506]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1672
.L1673:
.L1672:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1678
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_507]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1678:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1677
    lea rax, [rel str_508]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1676
.L1677:
.L1676:
    pop r12
    ret

global hu_parse_si
hu_parse_si:
    push r12
    push r13
    push r14
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    mov r13, 1
.L1680:
    cmp r13, 1
    jne .L1681
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1683
    lea rax, [rel str_509]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1682
.L1683:
.L1682:
    lea rax, [rel str_510]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_511]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 19
    jne .L1685
    mov rax, 1
    mov r13, rax
    jmp .L1684
.L1685:
    mov rax, 0
    mov r13, rax
.L1684:
    jmp .L1680
.L1681:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 20
    jne .L1687
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1686
.L1687:
.L1686:
    lea rax, [rel str_512]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_513]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_em_etiqueta
hu_em_etiqueta:
    push r12
    mov r12, rcx
    lea rax, [rel str_514]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_515]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    pop r12
    ret

global hu_em_salto
hu_em_salto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_516]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_mientras
hu_parse_mientras:
    push r12
    push r13
    sub rsp, 8
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1692
    lea rax, [rel str_517]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1691
.L1692:
.L1691:
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_prof_bucle], 1
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_518]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    sub qword [rel glob_prof_bucle], 1
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_cmp_limite
hu_em_cmp_limite:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1695
    lea rax, [rel str_519]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_520]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1694
.L1695:
    lea rax, [rel str_521]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_522]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1694:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1697
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1696
.L1697:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1698
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1696
.L1698:
    lea rax, [rel str_523]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_524]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1696:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    pop r14
    pop r13
    pop r12
    ret

global hu_em_guarda_local
hu_em_guarda_local:
    push r12
    mov r12, rcx
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1701
    lea rax, [rel str_525]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_526]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1700
.L1701:
    lea rax, [rel str_527]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_528]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1700:
    pop r12
    ret

global hu_parse_para
hu_parse_para:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1705
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_529]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
.L1705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1704
    lea rax, [rel str_530]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1703
.L1704:
.L1703:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    mov rax, [rel glob_lit_val]
    mov r15, rax
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    mov rax, 0
    mov [rbp - 16], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 95
    jne .L1707
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1706
.L1707:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 94
    je .L1708
    lea rax, [rel str_531]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1706
.L1708:
.L1706:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_532]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1711
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1711:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1712
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1712:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1713
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1714
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1714:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1710
    mov rax, 1
    mov qword [rbp - 24], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1709
.L1710:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1716
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
.L1716:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1717
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1715
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1720
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1720:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1721
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1719
    mov rax, 1
    mov qword [rbp - 24], rax
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1718
.L1719:
.L1718:
    jmp .L1709
.L1715:
.L1709:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_unir
    add rsp, 32
    mov [rbp - 48], rax
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1724
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1724:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1725
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1725:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1723
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1722
.L1723:
.L1722:
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_local_tam
    add rsp, 32
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1727
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_local_tam
    add rsp, 32
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    jmp .L1726
.L1727:
.L1726:
    lea rax, [rel str_533]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cuerpo_para
    add rsp, 32
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add rsp, 64
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_cuerpo_para
hu_cuerpo_para:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 8], rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 16], rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 24], rax
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1730
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1729
.L1730:
.L1729:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cmp_limite
    add rsp, 32
    cmp r15, 1
    jne .L1732
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1734
    lea rax, [rel str_534]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1733
.L1734:
    lea rax, [rel str_535]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1733:
    jmp .L1731
.L1732:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1736
    lea rax, [rel str_536]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1735
.L1736:
    lea rax, [rel str_537]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1735:
.L1731:
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1738
    lea rax, [rel str_538]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1737
.L1738:
.L1737:
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_prof_bucle], 1
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    sub qword [rel glob_prof_bucle], 1
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    cmp r15, 1
    jne .L1740
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cmp_limite
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1742
    lea rax, [rel str_539]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1741
.L1742:
    lea rax, [rel str_540]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1741:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    lea rax, [rel str_541]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1739
.L1740:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cmp_limite
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1744
    lea rax, [rel str_542]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1743
.L1744:
    lea rax, [rel str_543]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1743:
.L1739:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_inc_local
hu_em_inc_local:
    push r12
    mov r12, rcx
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1747
    lea rax, [rel str_544]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1746
.L1747:
    lea rax, [rel str_545]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_546]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1746:
    pop r12
    ret

global hu_parse_declaracion
hu_parse_declaracion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, 0
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L1750
    mov rax, 1
    mov r12, rax
    jmp .L1749
.L1750:
.L1749:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rel glob_tp_count]
    push rax
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    imul rax, rcx
    push rax
    mov rax, r15
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_local_tam
    add rsp, 32
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1753
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1754
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    setne al
    movzx rax, al
.L1754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1752
    lea rax, [rel str_547]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1751
.L1752:
.L1751:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1756
    cmp r15, 1
    jne .L1758
    lea rax, [rel str_548]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1757
.L1758:
.L1757:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1760
    mov rax, [rbp - 8]
    sub rax, 100
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_init_estructura
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1748
.L1760:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1763
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1764
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1764:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1765
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1765:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1766
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1766:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1767
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
.L1767:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1768
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1768:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1769
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1769:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1770
    mov rax, [rbp - 8]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1770:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1762
    lea rax, [rel str_549]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_550]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1748
.L1762:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1772
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1774
    lea rax, [rel str_551]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1773
.L1774:
    lea rax, [rel str_552]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1773:
    lea rax, [rel str_553]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_554]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1771
.L1772:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
.L1771:
    jmp .L1755
.L1756:
.L1755:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1748:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_init_estructura
hu_parse_init_estructura:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_estructura
    add rsp, 32
    cmp rax, r12
    je .L1777
    lea rax, [rel str_555]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1776
.L1777:
.L1776:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 56
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L1778:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1779
    cmp r13, 0
    jl .L1781
    lea rax, [rel str_556]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    sub rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_557]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1780
.L1781:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1782
    lea rax, [rel str_558]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_559]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1780
.L1782:
    lea rax, [rel str_560]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1784
    lea rax, [rel str_561]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1783
.L1784:
.L1783:
    lea rax, [rel str_562]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1780:
    add qword [rbp - 24], 8
    jmp .L1778
.L1779:
    mov rax, 0
    mov [rbp - 32], rax
.L1785:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L1787
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1787:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1786
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1790
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1790:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1789
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_campo
    add rsp, 32
    mov qword [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1792
    lea rax, [rel str_563]
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1791
.L1792:
.L1791:
    jmp .L1788
.L1789:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L1794
    lea rax, [rel str_564]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1793
.L1794:
.L1793:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1788:
    add qword [rbp - 32], 1
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    cmp r13, 0
    jl .L1796
    lea rax, [rel str_565]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_566]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1795
.L1796:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1797
    lea rax, [rel str_567]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1795
.L1797:
    lea rax, [rel str_568]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_569]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1795:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1799
    lea rax, [rel str_570]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1798
.L1799:
.L1798:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    je .L1801
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1800
.L1801:
.L1800:
    jmp .L1785
.L1786:
    mov rax, 57
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    add rsp, 64
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_asigna_campo
hu_parse_asigna_campo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 48
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 8], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    mov rax, 1
    neg rax
    mov [rbp - 32], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1804
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1806
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1805
.L1806:
.L1805:
    jmp .L1803
.L1804:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov qword [rbp - 24], rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1809
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1809:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1808
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1807
.L1808:
.L1807:
.L1803:
    mov rax, [rbp - 32]
    cmp rax, 100
    jge .L1811
    lea rax, [rel str_571]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1810
.L1811:
.L1810:
    mov rax, [rbp - 32]
    sub rax, 100
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_campo
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1813
    lea rax, [rel str_572]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1812
.L1813:
.L1812:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1816
    mov rax, [rbp - 8]
    cmp rax, 66
    setne al
    movzx rax, al
.L1816:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1817
    mov rax, [rbp - 8]
    cmp rax, 67
    setne al
    movzx rax, al
.L1817:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1818
    mov rax, [rbp - 8]
    cmp rax, 68
    setne al
    movzx rax, al
.L1818:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1819
    mov rax, [rbp - 8]
    cmp rax, 84
    setne al
    movzx rax, al
.L1819:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1820
    mov rax, [rbp - 8]
    cmp rax, 85
    setne al
    movzx rax, al
.L1820:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1815
    lea rax, [rel str_573]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1814
.L1815:
.L1814:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 8]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1823
    mov rax, [rbp - 8]
    cmp rax, 91
    sete al
    movzx rax, al
.L1823:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1822
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1821
.L1822:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1821:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1825
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1827
    lea rax, [rel str_574]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1826
.L1827:
    lea rax, [rel str_575]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1826:
    jmp .L1824
.L1825:
.L1824:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1829
    lea rax, [rel str_576]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_577]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1828
.L1829:
    lea rax, [rel str_578]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_579]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1828:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1831
    lea rax, [rel str_580]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1830
.L1831:
.L1830:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1833
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 48]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1832
.L1833:
.L1832:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_asigna_elemento
hu_parse_asigna_elemento:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 48
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tipo_elemento
    add rsp, 32
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    cmp r14, 100
    jl .L1836
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1838
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_581]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_582]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, 2
    neg rax
    push rax
    mov rax, 1
    neg rax
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_init_estructura
    add rsp, 32
    lea rax, [rel str_583]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1834
.L1838:
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1840
    lea rax, [rel str_584]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_585]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_metodo
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1834
.L1840:
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_campo
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1842
    lea rax, [rel str_586]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1841
.L1842:
.L1841:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 32], rax
    mov rax, [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1844
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1843
.L1844:
.L1843:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1847
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L1847:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1848
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L1848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1849
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L1849:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1850
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L1850:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1851
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L1851:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1846
    lea rax, [rel str_587]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1845
.L1846:
.L1845:
    lea rax, [rel str_588]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1854
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L1854:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1853
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1852
.L1853:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1852:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1856
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1858
    lea rax, [rel str_589]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1857
.L1858:
    lea rax, [rel str_590]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1857:
    jmp .L1855
.L1856:
.L1855:
    lea rax, [rel str_591]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_592]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    lea rax, [rel str_593]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1860
    lea rax, [rel str_594]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1859
.L1860:
.L1859:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1862
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1861
.L1862:
.L1861:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    jmp .Lret_1834
.L1836:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1864
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1863
.L1864:
.L1863:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1867
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L1867:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1868
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L1868:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1869
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L1869:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1870
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L1870:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1871
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L1871:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1866
    lea rax, [rel str_595]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1865
.L1866:
.L1865:
    lea rax, [rel str_596]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1874
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L1874:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1873
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1872
.L1873:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1872:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1876
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1878
    lea rax, [rel str_597]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1877
.L1878:
    lea rax, [rel str_598]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1877:
    jmp .L1875
.L1876:
.L1875:
    lea rax, [rel str_599]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    lea rax, [rel str_600]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    lea rax, [rel str_601]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1880
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1879
.L1880:
.L1879:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
.Lret_1834:
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_operar_elemento
hu_operar_elemento:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov r14, rax
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_602]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1883
    cmp r14, 69
    jne .L1885
    lea rax, [rel str_603]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1884
.L1885:
    cmp r14, 70
    jne .L1886
    lea rax, [rel str_604]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1884
.L1886:
    cmp r14, 71
    jne .L1887
    lea rax, [rel str_605]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1884
.L1887:
    lea rax, [rel str_606]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1884:
    lea rax, [rel str_607]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1881
.L1883:
    lea rax, [rel str_608]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1890
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L1890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1889
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1888
.L1889:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1892
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L1892:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1891
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_609]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1888
.L1891:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_610]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1888:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    lea rax, [rel str_611]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1881:
    pop r14
    pop r13
    pop r12
    ret

global hu_es_asignacion
hu_es_asignacion:
    push r12
    mov r12, rcx
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1896
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L1896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1897
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L1897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1895
    mov rax, 1
    jmp .Lret_1893
.L1895:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1900
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L1900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1899
    mov rax, 1
    jmp .Lret_1893
.L1899:
    mov rax, 0
.Lret_1893:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rcx
    cmp r12, 67
    jne .L1903
    mov rax, 69
    jmp .Lret_1901
.L1903:
    cmp r12, 68
    jne .L1905
    mov rax, 70
    jmp .Lret_1901
.L1905:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1908
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L1908:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1907
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_1901
.L1907:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1911
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L1911:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1910
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_1901
.L1910:
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
.Lret_1901:
    pop r12
    ret

global hu_parse_asignacion
hu_parse_asignacion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r14, rax
    mov r15, 0
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1914
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1916
    lea rax, [rel str_612]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1915
.L1916:
.L1915:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1913
.L1914:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov qword [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1918
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1920
    lea rax, [rel str_613]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1919
.L1920:
.L1919:
    lea rax, [rel str_614]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1917
.L1918:
.L1917:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L1913:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1922
    lea rax, [rel str_615]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1921
.L1922:
.L1921:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 24], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    cmp r15, 100
    jl .L1924
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L1926
    lea rax, [rel str_616]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1925
.L1926:
.L1925:
    mov rax, r15
    sub rax, 100
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 16]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_init_estructura
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1912
.L1924:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1928
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, r15
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_asignar_flotante
    add rsp, 32
    jmp .L1927
.L1928:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, r15
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_asignar_entero
    add rsp, 32
.L1927:
.Lret_1912:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_sobre_destino
hu_em_sobre_destino:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    cmp r14, 66
    jne .L1931
    lea rax, [rel str_617]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1931:
    cmp r14, 67
    jne .L1932
    lea rax, [rel str_618]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1932:
    cmp r14, 68
    jne .L1933
    lea rax, [rel str_619]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1933:
    cmp r14, 87
    jne .L1934
    lea rax, [rel str_620]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1934:
    cmp r14, 88
    jne .L1935
    lea rax, [rel str_621]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1935:
    lea rax, [rel str_622]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1930:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r15, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1937
    lea rax, [rel str_623]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1936
.L1937:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1938
    lea rax, [rel str_624]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1936
.L1938:
.L1936:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    lea rax, [rel str_625]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_lee_destino
hu_em_lee_destino:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    mov r15, rax
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1941
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1943
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1942
.L1943:
.L1942:
    jmp .L1940
.L1941:
.L1940:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1945
    lea rax, [rel str_626]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1944
.L1945:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
.L1944:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_asignar_entero
hu_asignar_entero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1949
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L1949:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1950
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1951
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L1951:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1952
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1953
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L1953:
    test rax, rax
    setne al
    movzx rax, al
.L1952:
    test rax, rax
    setne al
    movzx rax, al
.L1950:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1948
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1947
.L1948:
.L1947:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1956
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1956:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1957
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1957:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1958
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L1958:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1959
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1959:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1960
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1960:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1955
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_sobre_destino
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1946
.L1955:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    cmp r14, 66
    je .L1962
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1961
.L1962:
.L1961:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1965
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L1965:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1964
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1963
.L1964:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1963:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1968
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1968:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1967
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_sobre_destino
    add rsp, 32
    lea rax, [rel str_627]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1946
.L1967:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov [rbp - 16], rax
    lea rax, [rel str_628]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_lee_destino
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1971
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L1971:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1970
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1969
.L1970:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1973
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L1973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1972
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_629]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1969
.L1972:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_630]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1969:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, 66
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_sobre_destino
    add rsp, 32
    lea rax, [rel str_631]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1946:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_asignar_flotante
hu_asignar_flotante:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, r14
    cmp rax, 66
    setne al
    movzx rax, al
    test rax, rax
    jz .L1977
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L1977:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1978
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L1978:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1979
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L1979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1980
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L1980:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1976
    lea rax, [rel str_632]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L1975
.L1976:
.L1975:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1983
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L1983:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1982
    cmp r14, 67
    jne .L1985
    lea rax, [rel str_633]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1984
.L1985:
    lea rax, [rel str_634]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1984:
    lea rax, [rel str_635]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1981
.L1982:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1987
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L1987:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1986
    lea rax, [rel str_636]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_637]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    cmp r14, 68
    jne .L1989
    lea rax, [rel str_638]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1988
.L1989:
    lea rax, [rel str_639]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1988:
    lea rax, [rel str_640]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1981
.L1986:
.L1981:
    lea rax, [rel str_641]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    lea rax, [rel str_642]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_retorno
hu_parse_retorno:
    sub rsp, 8
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    je .L1992
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L1991
.L1992:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1993
    lea rax, [rel str_643]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1991
.L1993:
.L1991:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L1995
    sub rsp, 32
    call hu_diferidos_al_retornar
    add rsp, 32
    jmp .L1994
.L1995:
.L1994:
    lea rax, [rel str_644]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1998
    lea rax, [rel str_645]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1997
.L1998:
    lea rax, [rel str_646]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1997:
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2000
    lea rax, [rel str_647]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1999
.L2000:
    lea rax, [rel str_648]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1999:
    add rsp, 8
    ret

global hu_parse_sentencia
hu_parse_sentencia:
    push r12
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2004
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_649]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2004:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2003
    sub rsp, 32
    call hu_parse_al_salir
    add rsp, 32
    jmp .Lret_2001
.L2003:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2007
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_es_pendiente
    add rsp, 32
.L2007:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2006
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_local_idx
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2010
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2010:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2009
    lea rax, [rel str_650]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2008
.L2009:
.L2008:
    jmp .L2005
.L2006:
.L2005:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2013
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2013:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2012
    sub rsp, 32
    call hu_parse_declaracion
    add rsp, 32
    jmp .Lret_2001
.L2012:
    cmp r12, 18
    jne .L2015
    sub rsp, 32
    call hu_parse_si
    add rsp, 32
    jmp .Lret_2001
.L2015:
    cmp r12, 21
    jne .L2017
    sub rsp, 32
    call hu_parse_mientras
    add rsp, 32
    jmp .Lret_2001
.L2017:
    cmp r12, 38
    jne .L2019
    sub rsp, 32
    call hu_parse_para
    add rsp, 32
    jmp .Lret_2001
.L2019:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2022
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2022:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2021
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2024
    cmp r12, 22
    jne .L2026
    lea rax, [rel str_651]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2025
.L2026:
.L2025:
    lea rax, [rel str_652]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2023
.L2024:
.L2023:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_dif]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    cmp r12, 22
    jne .L2028
    lea rax, [rel str_653]
    push rax
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_fin]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L2027
.L2028:
    lea rax, [rel str_654]
    push rax
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L2027:
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_2001
.L2021:
    cmp r12, 24
    jne .L2030
    sub rsp, 32
    call hu_parse_retorno
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_2001
.L2030:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2033
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 54
    sete al
    movzx rax, al
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    sub rsp, 32
    call hu_parse_asigna_elemento
    add rsp, 32
    jmp .Lret_2001
.L2032:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2036
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 59
    sete al
    movzx rax, al
.L2036:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2037
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2037:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2038
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2038:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2035
    sub rsp, 32
    call hu_parse_asigna_campo
    add rsp, 32
    jmp .Lret_2001
.L2035:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2041
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2041:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2040
    sub rsp, 32
    call hu_parse_asignacion
    add rsp, 32
    jmp .Lret_2001
.L2040:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_2001:
    pop r12
    ret

global hu_preescanear_funcion
hu_preescanear_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    mov r14, 0
    mov r15, 0
    mov rax, r12
    mov [rbp - 8], rax
.L2043:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2044
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2047
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2047:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2048
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2048:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2046
    mov rax, [rel glob_num_dir]
    cmp rax, 128
    jge .L2050
    mov rax, [rel glob_num_dir]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    pop rdx
    lea rcx, [rel glob_dir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_dir]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    pop rdx
    lea rcx, [rel glob_dir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_dir], 1
    jmp .L2049
.L2050:
.L2049:
    jmp .L2045
.L2046:
.L2045:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2053
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2053:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2052
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2051
.L2052:
.L2051:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2056
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2056:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2055
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2054
.L2055:
.L2054:
    add qword [rbp - 8], 1
    jmp .L2043
.L2044:
    mov rax, r12
    mov qword [rbp - 8], rax
.L2057:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2059
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2059:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2058
    add qword [rbp - 8], 1
    jmp .L2057
.L2058:
.L2060:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2062
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2062:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2061
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2065
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2065:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2064
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_en_registro
    add rsp, 32
    cmp rax, 1
    jne .L2067
    add r15, 1
    jmp .L2066
.L2067:
    add r14, 8
.L2066:
    jmp .L2063
.L2064:
.L2063:
    add qword [rbp - 8], 1
    jmp .L2060
.L2061:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2069
.L2070:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2072
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2072:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2071
    add qword [rbp - 8], 1
    jmp .L2070
.L2071:
.L2073:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2075
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2074
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2078
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2078:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2077
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_en_registro
    add rsp, 32
    cmp rax, 1
    jne .L2080
    add r15, 1
    jmp .L2079
.L2080:
    add r14, 8
.L2079:
    jmp .L2076
.L2077:
.L2076:
    add qword [rbp - 8], 1
    jmp .L2073
.L2074:
    jmp .L2068
.L2069:
.L2068:
.L2081:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2082
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2085
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2085:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2084
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L2086:
    mov rax, [rbp - 16]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2088
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2088:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2087
    mov rax, 1
    mov qword [rbp - 24], rax
    add qword [rbp - 16], 1
    jmp .L2086
.L2087:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov [rbp - 32], rax
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2091
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2091:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2090
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_estructura
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2093
    mov rax, 100
    add rax, [rbp - 40]
    mov qword [rbp - 32], rax
    jmp .L2092
.L2093:
.L2092:
    jmp .L2089
.L2090:
.L2089:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L2095
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2094
.L2095:
.L2094:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2098
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2097
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2100
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    mov [rbp - 56], rax
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2102
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2101
.L2102:
.L2101:
    jmp .L2099
.L2100:
.L2099:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    imul rax, rcx
    mov rcx, rax
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    add r14, rax
    jmp .L2096
.L2097:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2104
    mov rax, [rbp - 32]
    cmp rax, 100
    setge al
    movzx rax, al
.L2104:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2103
    mov rax, [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    add r14, rax
    jmp .L2096
.L2103:
    mov rax, [rbp - 8]
    add rax, 1
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_en_registro
    add rsp, 32
    cmp rax, 1
    jne .L2105
    add r15, 1
    jmp .L2096
.L2105:
    add r14, 8
.L2096:
    jmp .L2083
.L2084:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2106
    mov rax, [rbp - 8]
    add rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_en_registro
    add rsp, 32
    cmp rax, 1
    jne .L2108
    add r15, 1
    jmp .L2107
.L2108:
    add r14, 8
.L2107:
    mov rax, [rbp - 8]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_limite_es_constante
    add rsp, 32
    cmp rax, 0
    jne .L2110
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2113
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2113:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2112
    add r15, 1
    jmp .L2111
.L2112:
    add r14, 8
.L2111:
    jmp .L2109
.L2110:
.L2109:
    jmp .L2083
.L2106:
.L2083:
    add qword [rbp - 8], 1
    jmp .L2081
.L2082:
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    mov rax, r14
    add rsp, 64
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_redondear8
hu_redondear8:
    push r12
    mov r12, rcx
    cmp r12, 8
    jge .L2116
    mov rax, 8
    jmp .Lret_2114
.L2116:
    mov rax, r12
    add rax, 7
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    sar rdx, 2
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    mov rax, rdx
    shl rax, 3
.Lret_2114:
    pop r12
    ret

global hu_cabe_en_registro
hu_cabe_en_registro:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2120
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2121
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2122
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2122:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2119
    mov rax, 0
    jmp .Lret_2117
.L2119:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tiene_dir_tomado
    add rsp, 32
    test rax, rax
    jz .L2124
    mov rax, 0
    jmp .Lret_2117
.L2124:
    mov rax, 1
.Lret_2117:
    pop r14
    pop r13
    pop r12
    ret

global hu_limite_es_constante
hu_limite_es_constante:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2127
    mov rax, 0
    jmp .Lret_2125
.L2127:
.L2128:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2130
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2131
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2131:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2129
    add r12, 1
    jmp .L2128
.L2129:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L2134
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2134:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2135
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2135:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2136
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2133
    mov rax, 1
    jmp .Lret_2125
.L2133:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2139
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2139:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2138
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    mov r14, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2142
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2142:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2143
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2143:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2141
    mov rax, 1
    jmp .Lret_2125
.L2141:
    jmp .L2137
.L2138:
.L2137:
    mov rax, 0
.Lret_2125:
    pop r14
    pop r13
    pop r12
    ret

global hu_ir_es_prefijo
hu_ir_es_prefijo:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, 0
.L2145:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2146
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2149
    mov rax, r12
    add rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2148
    xor rax, rax
    jmp .Lret_2144
.L2148:
    add r15, 1
    jmp .L2145
.L2146:
    mov rax, 1
.Lret_2144:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_ir_igual
hu_ir_igual:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, 0
.L2151:
    cmp r15, r13
    jge .L2152
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2155
    mov rax, r12
    add rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2155:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2154
    xor rax, rax
    jmp .Lret_2150
.L2154:
    add r15, 1
    jmp .L2151
.L2152:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2150:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_ir_parse_num
hu_ir_parse_num:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, 0
    mov rax, r14
    mov [rbp - 8], rax
.L2157:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2159
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2159:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2160
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2160:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2158
    mov rax, r15
    imul rax, 10
    push rax
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    sub rax, 48
    pop rcx
    add rax, rcx
    mov r15, rax
    add qword [rbp - 8], 1
    jmp .L2157
.L2158:
    mov rax, r15
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_ir_etq_de_linea
hu_ir_etq_de_linea:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    mov r14, 0
.L2162:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2163
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2166
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2166:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2165
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2169
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2170
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2170:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2171
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2171:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2172
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2172:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2168
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    add rax, 6
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_parse_num
    add rsp, 32
    neg rax
    jmp .Lret_2161
.L2168:
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L2175
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2175:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2174
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    add rax, 2
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_parse_num
    add rsp, 32
    jmp .Lret_2161
.L2174:
    jmp .L2164
.L2165:
.L2164:
    add r14, 1
    jmp .L2162
.L2163:
    mov rax, 0
.Lret_2161:
    pop r14
    pop r13
    pop r12
    ret

global hu_optimizar_funcion_ir
hu_optimizar_funcion_ir:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 176
    mov r12, rcx
    mov rax, [rel glob_pos_asm]
    sub rax, r12
    mov r13, rax
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2179
    mov rax, r13
    cmp rax, 524280
    setge al
    movzx rax, al
.L2179:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2180
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2181
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2181:
    test rax, rax
    setne al
    movzx rax, al
.L2180:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2178
    jmp .Lret_2176
.L2178:
    mov r14, 0
.L2182:
    cmp r14, r13
    jge .L2183
    mov rax, r14
    push rax
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_asm]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    add r14, 1
    jmp .L2182
.L2183:
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    mov r15, 0
.L2184:
    cmp r15, r13
    jge .L2185
    mov rax, r15
    mov [rbp - 8], rax
.L2186:
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2188
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2188:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2187
    add r15, 1
    jmp .L2186
.L2187:
    mov rax, r15
    sub rax, [rbp - 8]
    mov [rbp - 16], rax
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2191
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2191:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2190
    add r15, 1
    jmp .L2189
.L2190:
.L2189:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2193
    mov rax, [rel glob_num_ir]
    cmp rax, 8190
    jl .L2195
    jmp .Lret_2176
.L2195:
    mov rax, 5
    mov [rbp - 24], rax
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_655]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2198
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2198:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2197
    mov rax, 1
    mov qword [rbp - 24], rax
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_etq_de_linea
    add rsp, 32
    mov qword [rbp - 32], rax
    jmp .L2196
.L2197:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_656]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2199
    mov rax, 2
    mov qword [rbp - 24], rax
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_etq_de_linea
    add rsp, 32
    mov qword [rbp - 32], rax
    jmp .L2196
.L2199:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_657]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2200
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_etq_de_linea
    add rsp, 32
    mov qword [rbp - 32], rax
    mov rax, [rbp - 32]
    cmp rax, 0
    je .L2202
    mov rax, 3
    mov qword [rbp - 24], rax
    jmp .L2201
.L2202:
.L2201:
    jmp .L2196
.L2200:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_658]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jz .L2203
    mov rax, 4
    mov qword [rbp - 24], rax
    jmp .L2196
.L2203:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_659]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2205
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2205:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2204
    mov rax, 6
    mov qword [rbp - 24], rax
    jmp .L2196
.L2204:
.L2196:
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_ir], 1
    jmp .L2192
.L2193:
.L2192:
    jmp .L2184
.L2185:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2207
    mov rax, 1
    mov [rbp - 40], rax
.L2208:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2209
    mov rax, 0
    mov qword [rbp - 40], rax
    mov rax, 0
    mov [rbp - 48], rax
.L2210:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2211
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2214
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2214:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2213
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 56], rax
.L2215:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2217
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2217:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2216
    add qword [rbp - 56], 1
    jmp .L2215
.L2216:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2220
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2220:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2221
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2221:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2219
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2218
.L2219:
.L2218:
    jmp .L2212
.L2213:
.L2212:
    add qword [rbp - 48], 1
    jmp .L2210
.L2211:
    mov rax, 0
    mov qword [rbp - 48], rax
.L2222:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2223
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2226
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2227
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2227:
    test rax, rax
    setne al
    movzx rax, al
.L2226:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2225
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 64], rax
.L2228:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2229
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2231
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2234
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2234:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2233
    jmp .L2229
.L2233:
    mov rax, [rbp - 64]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2230
.L2231:
.L2230:
    add qword [rbp - 64], 1
    jmp .L2228
.L2229:
    jmp .L2224
.L2225:
.L2224:
    add qword [rbp - 48], 1
    jmp .L2222
.L2223:
    mov rax, 0
    mov qword [rbp - 48], rax
.L2235:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2236
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2239
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2238
    mov rax, 0
    mov [rbp - 72], rax
    mov rax, 0
    mov [rbp - 80], rax
.L2240:
    mov rax, [rbp - 80]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2241
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2244
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2245
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2245:
    test rax, rax
    setne al
    movzx rax, al
.L2244:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2246
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2243
    mov rax, 1
    mov qword [rbp - 72], rax
    jmp .L2241
.L2243:
    add qword [rbp - 80], 1
    jmp .L2240
.L2241:
    mov rax, [rbp - 72]
    cmp rax, 0
    jne .L2248
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2247
.L2248:
.L2247:
    jmp .L2237
.L2238:
.L2237:
    add qword [rbp - 48], 1
    jmp .L2235
.L2236:
    mov rax, 0
    mov qword [rbp - 48], rax
.L2249:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2250
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2253
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2253:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2252
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 88], rax
.L2254:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2256
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2256:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2255
    add qword [rbp - 88], 1
    jmp .L2254
.L2255:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2259
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2259:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2258
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2262
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2262:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2263
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_660]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2264
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_661]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2261
    mov rax, [rbp - 96]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, [rbp - 112]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2267
    mov rax, [rbp - 112]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2267:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2268
    mov rax, [rbp - 112]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2269
    mov rax, [rbp - 112]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2270
    mov rax, [rbp - 112]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2270:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2266
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    add qword [rbp - 48], 1
    jmp .L2249
.L2266:
    jmp .L2260
.L2261:
.L2260:
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2273
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2273:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2274
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_662]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2274:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2275
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_663]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2275:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2272
    mov rax, [rbp - 96]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, [rbp - 112]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2278
    mov rax, [rbp - 96]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2278:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2279
    mov rax, [rbp - 96]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2280
    mov rax, [rbp - 96]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2280:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2281
    mov rax, [rbp - 96]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2281:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2277
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    add qword [rbp - 48], 1
    jmp .L2249
.L2277:
    jmp .L2271
.L2272:
.L2271:
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_664]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jnz .L2284
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_665]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
.L2284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2285
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_666]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2286
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_667]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2286:
    test rax, rax
    setne al
    movzx rax, al
.L2285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2283
    mov rax, [rbp - 88]
    add rax, 1
    mov [rbp - 128], rax
.L2287:
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2289
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2289:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2288
    add qword [rbp - 128], 1
    jmp .L2287
.L2288:
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2292
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2293
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_668]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2293:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2291
    mov rax, [rbp - 96]
    add rax, 8
    push rax
    mov rax, [rbp - 112]
    add rax, 8
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    mov rax, [rbp - 96]
    add rax, 9
    push rax
    mov rax, [rbp - 112]
    add rax, 9
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    mov rax, [rbp - 96]
    add rax, 10
    push rax
    mov rax, [rbp - 112]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2290
.L2291:
.L2290:
    jmp .L2282
.L2283:
.L2282:
    jmp .L2257
.L2258:
.L2257:
    jmp .L2251
.L2252:
.L2251:
    add qword [rbp - 48], 1
    jmp .L2249
.L2250:
    jmp .L2208
.L2209:
    jmp .L2206
.L2207:
.L2206:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2295
    lea rax, [rel str_669]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 0
    mov [rbp - 136], rax
.L2296:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2297
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2299
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    mov rax, [rbp - 144]
    cmp rax, 6
    jne .L2301
    lea rax, [rel str_670]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2300
.L2301:
    mov rax, [rbp - 144]
    cmp rax, 1
    jne .L2302
    lea rax, [rel str_671]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2300
.L2302:
    mov rax, [rbp - 144]
    cmp rax, 2
    jne .L2303
    lea rax, [rel str_672]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2300
.L2303:
    mov rax, [rbp - 144]
    cmp rax, 3
    jne .L2304
    lea rax, [rel str_673]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2300
.L2304:
    mov rax, [rbp - 144]
    cmp rax, 4
    jne .L2305
    lea rax, [rel str_674]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2300
.L2305:
    lea rax, [rel str_675]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
.L2300:
    mov rax, 0
    mov [rbp - 152], rax
.L2306:
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2308
    mov rax, [rbp - 152]
    cmp rax, 254
    setl al
    movzx rax, al
.L2308:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2307
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 152]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    add qword [rbp - 152], 1
    jmp .L2306
.L2307:
    mov rax, [rbp - 152]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    lea rax, [rel glob_msg_buf]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_676]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2298
.L2299:
.L2298:
    add qword [rbp - 136], 1
    jmp .L2296
.L2297:
    jmp .L2294
.L2295:
.L2294:
    mov rax, r12
    mov qword [rel glob_pos_asm], rax
    mov rax, 0
    mov [rbp - 160], rax
.L2309:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2310
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2312
    mov rax, 0
    mov [rbp - 168], rax
.L2313:
    mov rax, [rbp - 168]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2314
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 168]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add qword [rbp - 168], 1
    jmp .L2313
.L2314:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2311
.L2312:
.L2311:
    add qword [rbp - 160], 1
    jmp .L2309
.L2310:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_2176:
    add rsp, 176
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_funcion
hu_parse_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 128
    mov r12, rcx
    mov rax, [rel glob_pos_asm]
    mov r13, rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2317
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2316
.L2317:
.L2316:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov qword [rel glob_func_etq], rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_preescanear_funcion
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, 1
    mov [rbp - 32], rax
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2319
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L2321
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2320
.L2321:
.L2320:
    jmp .L2318
.L2319:
.L2318:
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 40], rax
    mov rax, 0
    mov [rbp - 48], rax
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2323
    mov rax, [rbp - 16]
    add rax, 15
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    sar rdx, 3
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    mov rax, rdx
    imul rax, 16
    mov qword [rbp - 48], rax
    mov rax, [rbp - 40]
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 2
    sub r8, rdx
    mov rax, r8
    cmp rax, 0
    jne .L2325
    add qword [rbp - 48], 8
    jmp .L2324
.L2325:
.L2324:
    jmp .L2322
.L2323:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2327
    mov rax, [rbp - 40]
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 2
    sub r8, rdx
    mov rax, r8
    cmp rax, 0
    sete al
    movzx rax, al
.L2327:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2326
    mov rax, 8
    mov qword [rbp - 48], rax
    jmp .L2322
.L2326:
.L2322:
    lea rax, [rel str_677]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 0
    jl .L2329
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_678]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2328
.L2329:
.L2328:
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    lea rax, [rel str_679]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r14, 0
    jl .L2331
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_est_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_680]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2330
.L2331:
.L2330:
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_681]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2333
    lea rax, [rel str_682]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2332
.L2333:
.L2332:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2335
    lea rax, [rel str_683]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2334
.L2335:
.L2334:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2337
    lea rax, [rel str_684]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2336
.L2337:
.L2336:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2339
    lea rax, [rel str_685]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2338
.L2339:
.L2338:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2341
    lea rax, [rel str_686]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2340
.L2341:
.L2340:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2343
    lea rax, [rel str_687]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2342
.L2343:
.L2342:
    mov rax, [rbp - 48]
    cmp rax, 0
    jle .L2345
    lea rax, [rel str_688]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2344
.L2345:
.L2344:
    mov rax, 0
    mov [rbp - 56], rax
    cmp r14, 0
    jl .L2347
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rbp - 64]
    push rax
    mov rax, [rbp - 72]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_local_tam
    add rsp, 32
    mov [rbp - 80], rax
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 88], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2349
    lea rax, [rel str_689]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_690]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2348
.L2349:
    lea rax, [rel str_691]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_692]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2348:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2351
    lea rax, [rel str_693]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2350
.L2351:
    lea rax, [rel str_694]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2350:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2346
.L2347:
.L2346:
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.L2352:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2354
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2354:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2353
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_local_tam
    add rsp, 32
    mov [rbp - 112], rax
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 120], rax
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2356
    lea rax, [rel str_695]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_696]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2355
.L2356:
    lea rax, [rel str_697]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 112]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_698]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2355:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2358
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2360
    lea rax, [rel str_699]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2359
.L2360:
    mov rax, [rbp - 56]
    cmp rax, 1
    jne .L2361
    lea rax, [rel str_700]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2359
.L2361:
    mov rax, [rbp - 56]
    cmp rax, 2
    jne .L2362
    lea rax, [rel str_701]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2359
.L2362:
    lea rax, [rel str_702]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2359:
    jmp .L2357
.L2358:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2364
    lea rax, [rel str_703]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2363
.L2364:
    mov rax, [rbp - 56]
    cmp rax, 1
    jne .L2365
    lea rax, [rel str_704]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2363
.L2365:
    mov rax, [rbp - 56]
    cmp rax, 2
    jne .L2366
    lea rax, [rel str_705]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2363
.L2366:
    lea rax, [rel str_706]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2363:
.L2357:
    add qword [rbp - 56], 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L2368
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2367
.L2368:
.L2367:
    jmp .L2352
.L2353:
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 83
    jne .L2370
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    jmp .L2369
.L2370:
.L2369:
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_707]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_708]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    cmp rax, 0
    jle .L2372
    lea rax, [rel str_709]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2371
.L2372:
.L2371:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2374
    lea rax, [rel str_710]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2373
.L2374:
.L2373:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2376
    lea rax, [rel str_711]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2375
.L2376:
.L2375:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2378
    lea rax, [rel str_712]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2377
.L2378:
.L2377:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2380
    lea rax, [rel str_713]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2379
.L2380:
.L2379:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2382
    lea rax, [rel str_714]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2381
.L2382:
.L2381:
    lea rax, [rel str_715]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_optimizar_funcion_ir
    add rsp, 32
    add rsp, 128
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_runtime_mate
hu_emitir_runtime_mate:
    sub rsp, 8
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2385
    lea rax, [rel str_716]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2384
.L2385:
.L2384:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2387
    lea rax, [rel str_717]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2386
.L2387:
.L2386:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2390
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2392
    lea rax, [rel str_718]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2391
.L2392:
    lea rax, [rel str_719]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2391:
    jmp .L2389
.L2390:
.L2389:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2394
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2396
    lea rax, [rel str_720]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2395
.L2396:
    lea rax, [rel str_721]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2395:
    jmp .L2393
.L2394:
.L2393:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2398
    lea rax, [rel str_722]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2397
.L2398:
.L2397:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2400
    lea rax, [rel str_723]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2399
.L2400:
.L2399:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2402
    lea rax, [rel str_724]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2401
.L2402:
.L2401:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2404
    lea rax, [rel str_725]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2403
.L2404:
.L2403:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2406
    lea rax, [rel str_726]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2405
.L2406:
.L2405:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2408
    lea rax, [rel str_727]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2407
.L2408:
.L2407:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2410
    lea rax, [rel str_728]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2409
.L2410:
.L2409:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2412
    lea rax, [rel str_729]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2411
.L2412:
.L2411:
    add rsp, 8
    ret

global hu_emitir_runtime_y_datos
hu_emitir_runtime_y_datos:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 80
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2415
    mov r12, 0
    mov r13, 0
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2418
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2418:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2419
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2419:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2420
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2420:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2417
    mov rax, 1
    mov r12, rax
    lea rax, [rel str_730]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2416
.L2417:
.L2416:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2423
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2423:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2424
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2424:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2425
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2425:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2426
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2426:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2422
    mov rax, 1
    mov r13, rax
    lea rax, [rel str_731]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2421
.L2422:
.L2421:
    lea rax, [rel str_732]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    cmp r12, 1
    jne .L2428
    lea rax, [rel str_733]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2427
.L2428:
.L2427:
    cmp r13, 1
    jne .L2430
    lea rax, [rel str_734]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2429
.L2430:
.L2429:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2432
    lea rax, [rel str_735]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2431
.L2432:
.L2431:
    lea rax, [rel str_736]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2414
.L2415:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2434
    lea rax, [rel str_737]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2436
    lea rax, [rel str_738]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2435
.L2436:
.L2435:
    lea rax, [rel str_739]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2433
.L2434:
    lea rax, [rel str_740]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2438
    lea rax, [rel str_741]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2437
.L2438:
.L2437:
    lea rax, [rel str_742]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2433:
.L2414:
    sub rsp, 32
    call hu_emitir_runtime_mate
    add rsp, 32
    sub rsp, 32
    call hu_emitir_runtime_memoria
    add rsp, 32
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2441
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2440
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2443
    lea rax, [rel str_743]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2442
.L2443:
    lea rax, [rel str_744]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2442:
    jmp .L2439
.L2440:
.L2439:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2445
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2447
    lea rax, [rel str_745]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2446
.L2447:
    lea rax, [rel str_746]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2446:
    jmp .L2444
.L2445:
.L2444:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2449
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2451
    lea rax, [rel str_747]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2450
.L2451:
    lea rax, [rel str_748]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2450:
    jmp .L2448
.L2449:
.L2448:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2453
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2455
    lea rax, [rel str_749]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_750]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2454
.L2455:
    lea rax, [rel str_751]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2454:
    jmp .L2452
.L2453:
.L2452:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2457
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2459
    lea rax, [rel str_752]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2458
.L2459:
    lea rax, [rel str_753]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2458:
    jmp .L2456
.L2457:
.L2456:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2461
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2463
    lea rax, [rel str_754]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2462
.L2463:
    lea rax, [rel str_755]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2462:
    jmp .L2460
.L2461:
.L2460:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2465
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2467
    lea rax, [rel str_756]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2466
.L2467:
    lea rax, [rel str_757]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2466:
    jmp .L2464
.L2465:
.L2464:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2469
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2471
    lea rax, [rel str_758]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2470
.L2471:
    lea rax, [rel str_759]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2470:
    jmp .L2468
.L2469:
.L2468:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2473
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2475
    lea rax, [rel str_760]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2474
.L2475:
    lea rax, [rel str_761]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2474:
    jmp .L2472
.L2473:
.L2472:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2477
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2479
    lea rax, [rel str_762]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2478
.L2479:
    lea rax, [rel str_763]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2481
    lea rax, [rel str_764]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2480
.L2481:
.L2480:
    lea rax, [rel str_765]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2478:
    jmp .L2476
.L2477:
.L2476:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2483
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2485
    lea rax, [rel str_766]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2484
.L2485:
    lea rax, [rel str_767]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2484:
    jmp .L2482
.L2483:
.L2482:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2487
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2489
    lea rax, [rel str_768]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2488
.L2489:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2491
    lea rax, [rel str_769]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2490
.L2491:
    lea rax, [rel str_770]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2490:
    lea rax, [rel str_771]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2488:
    jmp .L2486
.L2487:
.L2486:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2493
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2495
    lea rax, [rel str_772]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2494
.L2495:
    lea rax, [rel str_773]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2497
    lea rax, [rel str_774]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2496
.L2497:
.L2496:
    lea rax, [rel str_775]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2494:
    jmp .L2492
.L2493:
.L2492:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2499
    lea rax, [rel str_776]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2498
.L2499:
.L2498:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2501
    lea rax, [rel str_777]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2500
.L2501:
.L2500:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2504
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2504:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2503
    lea rax, [rel str_778]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2502
.L2503:
.L2502:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2506
    lea rax, [rel str_779]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov r14, 0
.L2507:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2508
    lea rax, [rel str_780]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2510
    lea rax, [rel str_781]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2509
.L2510:
    lea rax, [rel str_782]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2509:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2512
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L2511
.L2512:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_783]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2511:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2514
    lea rax, [rel str_784]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2513
.L2514:
.L2513:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add r14, 1
    jmp .L2507
.L2508:
    jmp .L2505
.L2506:
.L2505:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2516
    lea rax, [rel str_785]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov r15, 0
.L2517:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2518
    lea rax, [rel str_786]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_787]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
.L2519:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2520
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2523
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2523:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2522
    add qword [rbp - 8], 1
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2525
    mov rax, 10
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2524
.L2525:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2526
    mov rax, 9
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2524
.L2526:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2527
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2524
.L2527:
    movzx eax, byte [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2524:
    jmp .L2521
.L2522:
    movzx eax, byte [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2521:
    lea rax, [rel str_788]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add qword [rbp - 8], 1
    jmp .L2519
.L2520:
    lea rax, [rel str_789]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add r15, 1
    jmp .L2517
.L2518:
    jmp .L2515
.L2516:
.L2515:
    mov rax, 0
    mov [rbp - 48], rax
    mov rax, [rel glob_usa_sis_args]
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rcx
    add rax, rcx
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rcx
    add rax, rcx
    push rax
    mov rax, [rel glob_usa_llin]
    pop rcx
    add rax, rcx
    mov [rbp - 56], rax
    mov rax, 0
    mov [rbp - 64], rax
.L2528:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2529
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2531
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2534
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2534:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2533
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2532
.L2533:
    add qword [rbp - 56], 1
.L2532:
    jmp .L2530
.L2531:
.L2530:
    add qword [rbp - 64], 1
    jmp .L2528
.L2529:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2536
    lea rax, [rel str_790]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov qword [rbp - 64], rax
.L2537:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2538
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2541
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2541:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2542
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2542:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2540
    lea rax, [rel str_791]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2544
    lea rax, [rel str_792]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2543
.L2544:
    lea rax, [rel str_793]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2543:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L2546
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2545
.L2546:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2548
    lea rax, [rel str_794]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2547
.L2548:
.L2547:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2550
    lea rax, [rel str_795]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2549
.L2550:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2551
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L2549
.L2551:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_796]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2549:
.L2545:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2553
    lea rax, [rel str_797]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2552
.L2553:
.L2552:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2539
.L2540:
.L2539:
    add qword [rbp - 64], 1
    jmp .L2537
.L2538:
    jmp .L2535
.L2536:
.L2535:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2555
    lea rax, [rel str_798]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2557
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2559
    lea rax, [rel str_799]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2558
.L2559:
    lea rax, [rel str_800]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2558:
    jmp .L2556
.L2557:
.L2556:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2561
    lea rax, [rel str_801]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2560
.L2561:
.L2560:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2564
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2564:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2563
    lea rax, [rel str_802]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2562
.L2563:
.L2562:
    mov rax, 0
    mov qword [rbp - 64], rax
.L2565:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2566
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2569
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2570
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2570:
    test rax, rax
    setne al
    movzx rax, al
.L2569:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2568
    lea rax, [rel str_803]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_804]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2567
.L2568:
.L2567:
    add qword [rbp - 64], 1
    jmp .L2565
.L2566:
    jmp .L2554
.L2555:
.L2554:
    add rsp, 80
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_ejecutar_purga
hu_ejecutar_purga:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 32
    mov r12, 0
.L2572:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2573
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2576
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_805]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2576:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2577
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2577:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2575
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2574
.L2575:
.L2574:
    add r12, 1
    jmp .L2572
.L2573:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2579
    mov rax, 0
    mov r12, rax
.L2580:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2581
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add r12, 1
    jmp .L2580
.L2581:
    jmp .Lret_2571
.L2579:
    mov r13, 1
.L2582:
    cmp r13, 1
    jne .L2583
    mov rax, 0
    mov r13, rax
    mov r14, 0
.L2584:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2585
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2587
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
.L2588:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2589
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2591
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_func
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2594
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2594:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2593
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov r13, rax
    jmp .L2592
.L2593:
.L2592:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2597
    mov rax, r15
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2597:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2598
    mov rax, r15
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2598:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2596
    mov rax, 0
    mov [rbp - 24], rax
.L2599:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2600
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2603
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2603:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2604
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
.L2604:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2602
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov r13, rax
    jmp .L2601
.L2602:
.L2601:
    add qword [rbp - 24], 1
    jmp .L2599
.L2600:
    jmp .L2595
.L2596:
.L2595:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov [rbp - 32], rax
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2607
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2607:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2606
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov r13, rax
    jmp .L2605
.L2606:
.L2605:
    jmp .L2590
.L2591:
.L2590:
    add r15, 1
    jmp .L2588
.L2589:
    jmp .L2586
.L2587:
.L2586:
    add r14, 1
    jmp .L2584
.L2585:
    jmp .L2582
.L2583:
.Lret_2571:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_revisar_funcion
hu_revisar_funcion:
    push r12
    mov r12, rcx
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_asm]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_pos_asm], rax
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    mov rax, 21
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_mem], rax
    pop r12
    ret

global hu_tipo_de_firma
hu_tipo_de_firma:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2612
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2612:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2611
    mov rax, 0
    jmp .Lret_2609
.L2611:
    mov rax, r13
.Lret_2609:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_compilar_programa
hu_compilar_programa:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 272
    mov rax, 0
    mov qword [rel glob_pos_asm], rax
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    mov rax, 0
    mov qword [rel glob_num_func], rax
    mov rax, 0
    mov qword [rel glob_num_est], rax
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    lea rax, [rel str_806]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2615
    lea rax, [rel str_807]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2614
.L2615:
.L2614:
    lea rax, [rel str_808]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov r12, 0
.L2616:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    je .L2617
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 10
    jne .L2619
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 60
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_809]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2621
    lea rax, [rel str_810]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2620
.L2621:
.L2620:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L2623
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_bit_modulo
    add rsp, 32
    mov r13, rax
    cmp r13, 0
    jne .L2625
    lea rax, [rel str_811]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2624
.L2625:
.L2624:
    mov rax, [rel glob_cod_mods]
    mov rcx, r13
    cqo
    idiv rcx
    mov r8, rax
    mov rcx, -9223372036854775807
    imul rcx
    add rdx, r8
    mov rcx, r8
    sar rcx, 63
    sub rdx, rcx
    imul rdx, rdx, 2
    sub r8, rdx
    mov rax, r8
    cmp rax, 0
    jne .L2627
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2626
.L2627:
.L2626:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2622
.L2623:
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2622:
    mov rax, 61
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2618
.L2619:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 15
    jne .L2628
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2618
.L2628:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 16
    jne .L2629
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2618
.L2629:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 47
    jne .L2630
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov r14, 0
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2633
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_812]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2633:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2632
    mov rax, 1
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2631
.L2632:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2635
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_813]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2635:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2634
    mov rax, 2
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2631
.L2634:
.L2631:
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_estructura
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2637
    lea rax, [rel str_814]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2636
.L2637:
.L2636:
    mov rax, [rel glob_num_est]
    cmp rax, 128
    jl .L2639
    lea rax, [rel str_815]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2638
.L2639:
.L2638:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_cam]
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L2640:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2642
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2642:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2641
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2644
    lea rax, [rel str_816]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2643
.L2644:
.L2643:
    mov rax, [rel glob_num_cam]
    cmp rax, 1024
    jl .L2646
    lea rax, [rel str_817]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2645
.L2646:
.L2645:
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_cam], 1
    add qword [rbp - 24], 1
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2640
.L2641:
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    mov [rbp - 48], rax
    mov rax, 0
    mov [rbp - 56], rax
    cmp r14, 2
    jne .L2648
    mov rax, 0
    mov [rbp - 64], rax
.L2649:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 24]
    jge .L2650
    mov rax, [rbp - 16]
    add rax, [rbp - 64]
    mov [rbp - 72], rax
    mov rax, [rbp - 72]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    add qword [rbp - 64], 1
    jmp .L2649
.L2650:
    jmp .L2647
.L2648:
    cmp r14, 1
    jne .L2651
    mov rax, 0
    mov [rbp - 80], rax
.L2652:
    mov rax, [rbp - 80]
    cmp rax, [rbp - 24]
    jge .L2653
    mov rax, [rbp - 16]
    add rax, [rbp - 80]
    mov [rbp - 88], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_alin_tipo
    add rsp, 32
    mov [rbp - 96], rax
    mov rax, [rbp - 96]
    cmp rax, [rbp - 48]
    jle .L2655
    mov rax, [rbp - 96]
    mov qword [rbp - 48], rax
    jmp .L2654
.L2655:
.L2654:
    mov rax, [rbp - 56]
    add rax, [rbp - 96]
    sub rax, 1
    mov rcx, [rbp - 96]
    cqo
    idiv rcx
    imul rax, [rbp - 96]
    mov qword [rbp - 56], rax
    mov rax, [rbp - 88]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    add qword [rbp - 80], 1
    jmp .L2652
.L2653:
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
    jmp .L2647
.L2651:
    mov rax, 8
    mov [rbp - 104], rax
.L2656:
    mov rax, [rbp - 104]
    cmp rax, 1
    jl .L2657
    mov rax, 0
    mov [rbp - 112], rax
.L2658:
    mov rax, [rbp - 112]
    cmp rax, [rbp - 24]
    jge .L2659
    mov rax, [rbp - 16]
    add rax, [rbp - 112]
    mov [rbp - 120], rax
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_alin_tipo
    add rsp, 32
    mov [rbp - 128], rax
    mov rax, [rbp - 104]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2662
    mov rax, [rbp - 128]
    cmp rax, 8
    setge al
    movzx rax, al
.L2662:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2663
    mov rax, [rbp - 128]
    cmp rax, [rbp - 104]
    sete al
    movzx rax, al
.L2663:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2661
    mov rax, [rbp - 128]
    cmp rax, [rbp - 48]
    jle .L2665
    mov rax, [rbp - 128]
    mov qword [rbp - 48], rax
    jmp .L2664
.L2665:
.L2664:
    mov rax, [rbp - 56]
    add rax, [rbp - 128]
    sub rax, 1
    mov rcx, [rbp - 128]
    cqo
    idiv rcx
    imul rax, [rbp - 128]
    mov qword [rbp - 56], rax
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    jmp .L2660
.L2661:
.L2660:
    add qword [rbp - 112], 1
    jmp .L2658
.L2659:
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 104]
    cqo
    idiv rcx
    mov qword [rbp - 104], rax
    jmp .L2656
.L2657:
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
.L2647:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2667
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2666
.L2667:
.L2666:
    mov rax, [rel glob_num_est]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_est], 1
    mov rax, 0
    mov r12, rax
    jmp .L2618
.L2630:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 14
    jne .L2668
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 136], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    mov rax, [rbp - 136]
    push rax
    mov rax, [rbp - 144]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2670
    lea rax, [rel str_818]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2669
.L2670:
.L2669:
    mov rax, [rel glob_num_glob]
    cmp rax, 512
    jl .L2672
    lea rax, [rel str_819]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2671
.L2672:
.L2671:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 136]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 144]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_count]
    push rax
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    imul rax, rcx
    pop rdx
    lea rcx, [rel glob_glob_bytes]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 0
    mov [rbp - 152], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L2674
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2676
    lea rax, [rel str_820]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2675
.L2676:
.L2675:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov [rbp - 160], rax
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2678
    mov rax, 1
    neg rax
    mov qword [rbp - 160], rax
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2677
.L2678:
.L2677:
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2680
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2683
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 7
    setne al
    movzx rax, al
.L2683:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2682
    lea rax, [rel str_821]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2681
.L2682:
.L2681:
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2679
.L2680:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2685
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2685:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2684
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 160]
    mov qword [rbp - 152], rax
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 152]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    jne .L2687
    mov rax, [rbp - 152]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2686
.L2687:
.L2686:
    jmp .L2679
.L2684:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2688
    mov rax, 1
    mov qword [rbp - 152], rax
    jmp .L2679
.L2688:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2690
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 27
    setne al
    movzx rax, al
.L2690:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2689
    lea rax, [rel str_822]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2679
.L2689:
.L2679:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2673
.L2674:
.L2673:
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 152]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_glob], 1
    mov rax, 0
    mov r12, rax
    jmp .L2618
.L2668:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    jne .L2691
    mov rax, [rel glob_idx_tok]
    mov [rbp - 168], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    neg rax
    mov [rbp - 176], rax
    mov rax, 0
    mov [rbp - 184], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L2693
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2696
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2696:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2695
    lea rax, [rel str_823]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2694
.L2695:
.L2694:
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 176], rax
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_func]
    shl rax, 2
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov qword [rbp - 184], rax
    jmp .L2692
.L2693:
.L2692:
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 192], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 200], rax
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2699
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_func
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2699:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2698
    lea rax, [rel str_824]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2697
.L2698:
.L2697:
    mov rax, [rbp - 176]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2702
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_metodo
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2702:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2701
    lea rax, [rel str_825]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2700
.L2701:
.L2700:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2704
    lea rax, [rel str_826]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2703
.L2704:
.L2703:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    je .L2706
    lea rax, [rel str_827]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2705
.L2706:
.L2705:
.L2707:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2709
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2709:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2710
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
.L2710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2708
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L2712
    mov rax, [rbp - 184]
    cmp rax, 4
    jge .L2714
    mov rax, [rel glob_num_func]
    shl rax, 2
    add rax, [rbp - 184]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_firma
    add rsp, 32
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2713
.L2714:
.L2713:
    add qword [rbp - 184], 1
    jmp .L2711
.L2712:
.L2711:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2707
.L2708:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L2717
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2716
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_firma
    add rsp, 32
    mov [rbp - 208], rax
    mov rax, [rbp - 208]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2720
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2720:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2721
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    lea rax, [rel str_828]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2719
    lea rax, [rel str_829]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2718
.L2719:
.L2718:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 208]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2715
.L2716:
.L2715:
    mov rax, [rbp - 184]
    cmp rax, 4
    jle .L2723
    lea rax, [rel str_830]
    push rax
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L2722
.L2723:
.L2722:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 184]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 176]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
.L2724:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2726
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2725
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2724
.L2725:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2728
    mov rax, 1
    mov [rbp - 216], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
.L2729:
    mov rax, [rbp - 216]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2731
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2730
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2733
    add qword [rbp - 216], 1
    jmp .L2732
.L2733:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L2734
    sub qword [rbp - 216], 1
    jmp .L2732
.L2734:
.L2732:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2729
.L2730:
    jmp .L2727
.L2728:
.L2727:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 192]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 200]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_func], 1
    mov rax, 0
    mov r12, rax
    jmp .L2618
.L2691:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 17
    jne .L2735
    lea rax, [rel str_831]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2618
.L2735:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L2736
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 224], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 232], rax
    mov rax, [rbp - 224]
    push rax
    mov rax, [rbp - 232]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2739
    mov rax, [rbp - 224]
    push rax
    mov rax, [rbp - 232]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2739:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2738
    lea rax, [rel str_832]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2737
.L2738:
.L2737:
    mov rax, [rel glob_num_cglob]
    cmp rax, 256
    jl .L2741
    lea rax, [rel str_833]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2740
.L2741:
.L2740:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2744
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L2744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2745
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2745:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2743
    lea rax, [rel str_834]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2742
.L2743:
.L2742:
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    mov [rbp - 240], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2747
    mov rax, 1
    neg rax
    mov qword [rbp - 240], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2746
.L2747:
.L2746:
    mov rax, 0
    mov [rbp - 248], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2750
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2750:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2749
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 240]
    mov qword [rbp - 248], rax
    jmp .L2748
.L2749:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2751
    mov rax, 1
    mov qword [rbp - 248], rax
    jmp .L2748
.L2751:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    jne .L2752
    mov rax, 0
    mov qword [rbp - 248], rax
    jmp .L2748
.L2752:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2754
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2753
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_cglob
    add rsp, 32
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 240]
    mov qword [rbp - 248], rax
    jmp .L2748
.L2753:
    lea rax, [rel str_835]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2748:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 248]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    jne .L2756
    mov rax, [rbp - 248]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2755
.L2756:
.L2755:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 224]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 232]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 248]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_cglob], 1
    mov rax, 0
    mov r12, rax
    jmp .L2618
.L2736:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2759
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_es_pendiente
    add rsp, 32
.L2759:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2758
    lea rax, [rel str_836]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2757
.L2758:
.L2757:
    lea rax, [rel str_837]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2618:
    jmp .L2616
.L2617:
    mov rax, 0
    mov [rbp - 256], rax
    mov rax, 0
    mov [rbp - 264], rax
.L2760:
    mov rax, [rbp - 264]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2761
    mov rax, [rbp - 264]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 264]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_838]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2763
    mov rax, 1
    mov qword [rbp - 256], rax
    jmp .L2762
.L2763:
.L2762:
    add qword [rbp - 264], 1
    jmp .L2760
.L2761:
    mov rax, [rbp - 256]
    cmp rax, 0
    jne .L2765
    lea rax, [rel str_839]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L2764
.L2765:
.L2764:
    sub rsp, 32
    call hu_ejecutar_purga
    add rsp, 32
    mov rax, 0
    mov [rbp - 272], rax
.L2766:
    mov rax, [rbp - 272]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2767
    mov rax, [rbp - 272]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2769
    mov rax, [rbp - 272]
    mov rcx, rax
    sub rsp, 32
    call hu_revisar_funcion
    add rsp, 32
    jmp .L2768
.L2769:
.L2768:
    add qword [rbp - 272], 1
    jmp .L2766
.L2767:
    mov rax, 0
    mov qword [rbp - 272], rax
.L2770:
    mov rax, [rbp - 272]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2771
    mov rax, [rbp - 272]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2773
    mov rax, [rbp - 272]
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    jmp .L2772
.L2773:
.L2772:
    add qword [rbp - 272], 1
    jmp .L2770
.L2771:
    sub rsp, 32
    call hu_emitir_runtime_y_datos
    add rsp, 32
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    add rsp, 272
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_principal
hu_principal:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    sub rsp, 32
    call rt_sis_queargumentos
    add rsp, 32
    mov r12, rax
    cmp r12, 3
    jge .L2776
    lea rax, [rel str_840]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2774
.L2776:
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r13, rax
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r14, rax
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    mov r15, 3
.L2777:
    cmp r15, r12
    jge .L2778
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_841]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2780
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L2779
.L2780:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_842]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2781
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L2779
.L2781:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_843]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2782
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L2779
.L2782:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_844]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2783
    lea rax, [rel str_845]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_846]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2774
.L2783:
.L2779:
    add r15, 1
    jmp .L2777
.L2778:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call rt_arch_leelo
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L2785
    lea rax, [rel str_847]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2774
.L2785:
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    mov rax, [rbp - 16]
    mov qword [rel glob_fuente_src], rax
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    cmp rax, 524287
    jl .L2787
    mov rax, 0
    push rax
    lea rax, [rel str_848]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L2786
.L2787:
.L2786:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_tokenizar
    add rsp, 32
    sub rsp, 32
    call hu_compilar_programa
    add rsp, 32
    mov rax, r14
    push rax
    lea rax, [rel glob_buf_asm]
    mov rdx, rax
    pop rcx
    sub rsp, 32
    call rt_arch_escribelo
    add rsp, 32
    cmp rax, 0
    je .L2789
    lea rax, [rel str_849]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2774
.L2789:
    mov rax, 0
.Lret_2774:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

extern SetConsoleOutputCP
global mainCRTStartup
mainCRTStartup:
    sub rsp, 40
    mov ecx, 65001
    call SetConsoleOutputCP
    call rt_init_args_win
    call hu_principal
    mov ecx, eax
    call ExitProcess

rt_consola_escribir:
    push rbp
    mov rbp, rsp
    and rsp, -16
    sub rsp, 32
    call rt_consola_escribir_i
    mov rsp, rbp
    pop rbp
    ret

rt_consola_escribir_i:
    push rbx
    push r12
    sub rsp, 56
    mov rbx, rcx
    xor r12, r12
.lw:
    cmp byte [rbx + r12], 0
    je .ew
    inc r12
    jmp .lw
.ew:
    mov ecx, -11
    call GetStdHandle
    mov rcx, rax
    mov rdx, rbx
    mov r8d, r12d
    lea r9, [rsp + 40]
    mov qword [rsp + 32], 0
    call WriteFile
    add rsp, 56
    pop r12
    pop rbx
    ret

rt_consola_escribir_ent:
    push rbx
    sub rsp, 64
    mov rax, rcx
    lea rbx, [rsp + 63]
    mov byte [rbx], 0
    xor r8, r8
    test rax, rax
    jns .pw
    mov r8, 1
    neg rax
.pw:
    mov rcx, 10
.cw:
    xor rdx, rdx
    div rcx
    add dl, 48
    dec rbx
    mov [rbx], dl
    test rax, rax
    jnz .cw
    test r8, r8
    jz .fw
    dec rbx
    mov byte [rbx], 45
.fw:
    mov rcx, rbx
    call rt_consola_escribir
    add rsp, 64
    pop rbx
    ret

rt_init_args_win:
    push rbx
    push r12
    sub rsp, 40
    call GetCommandLineA
    mov rdi, rax
    lea rbx, [rel rt_cmd_buf]
    xor r12, r12
.sp_aw:
    mov al, [rdi]
    test al, al
    jz .fin_aw
    cmp al, 32
    je .av_aw
    cmp al, 9
    je .av_aw
    jmp .ini_aw
.av_aw:
    inc rdi
    jmp .sp_aw
.ini_aw:
    cmp r12, 63
    jge .fin_aw
    lea rcx, [rel rt_argv]
    mov [rcx + r12*8], rbx
    inc r12
    cmp byte [rdi], 34
    je .com_aw
.sin_aw:
    mov al, [rdi]
    test al, al
    jz .cer_aw
    cmp al, 32
    je .cer_aw
    cmp al, 9
    je .cer_aw
    mov [rbx], al
    inc rbx
    inc rdi
    jmp .sin_aw
.com_aw:
    inc rdi
.cl_aw:
    mov al, [rdi]
    test al, al
    jz .cer_aw
    cmp al, 34
    je .fc_aw
    mov [rbx], al
    inc rbx
    inc rdi
    jmp .cl_aw
.fc_aw:
    inc rdi
.cer_aw:
    mov byte [rbx], 0
    inc rbx
    jmp .sp_aw
.fin_aw:
    mov [rel rt_argc], r12
    add rsp, 40
    pop r12
    pop rbx
    ret

rt_sis_queargumentos:
    mov rax, [rel rt_argc]
    ret

rt_sis_cualargumento:
    cmp rcx, 0
    jl .vacio_aw
    cmp rcx, [rel rt_argc]
    jge .vacio_aw
    lea rax, [rel rt_argv]
    mov rax, [rax + rcx*8]
    ret
.vacio_aw:
    lea rax, [rel rt_arg_vacio]
    ret

rt_arch_leelo:
    push rbp
    mov rbp, rsp
    and rsp, -16
    sub rsp, 32
    call rt_arch_leelo_i
    mov rsp, rbp
    pop rbp
    ret

rt_arch_leelo_i:
    push rbx
    sub rsp, 64
    mov edx, 0x80000000
    mov r8d, 1
    xor r9d, r9d
    mov qword [rsp + 32], 3
    mov qword [rsp + 40], 0x80
    mov qword [rsp + 48], 0
    call CreateFileA
    cmp rax, -1
    je .err_aw
    mov rbx, rax
    mov rcx, rbx
    lea rdx, [rel rt_buf_arch]
    mov r8d, 524287
    lea r9, [rel rt_arch_io]
    mov qword [rsp + 32], 0
    call ReadFile
    mov [rsp + 56], rax
    mov rcx, rbx
    call CloseHandle
    mov rax, [rsp + 56]
    test eax, eax
    jz .err_aw
    mov eax, [rel rt_arch_io]
    lea rcx, [rel rt_buf_arch]
    mov byte [rcx + rax], 0
    mov rax, rcx
    add rsp, 64
    pop rbx
    ret
.err_aw:
    xor rax, rax
    add rsp, 64
    pop rbx
    ret

rt_arch_escribelo:
    push rbp
    mov rbp, rsp
    and rsp, -16
    sub rsp, 32
    call rt_arch_escribelo_i
    mov rsp, rbp
    pop rbp
    ret

rt_arch_escribelo_i:
    push rbx
    push r12
    sub rsp, 72
    mov r12, rdx
    mov edx, 0x40000000
    xor r8d, r8d
    xor r9d, r9d
    mov qword [rsp + 32], 2
    mov qword [rsp + 40], 0x80
    mov qword [rsp + 48], 0
    call CreateFileA
    cmp rax, -1
    je .err_eww
    mov rbx, rax
    xor r8d, r8d
.len_eww:
    cmp byte [r12 + r8], 0
    je .wr_eww
    inc r8
    jmp .len_eww
.wr_eww:
    mov rcx, rbx
    mov rdx, r12
    lea r9, [rel rt_arch_io]
    mov qword [rsp + 32], 0
    call WriteFile
    mov [rsp + 56], rax
    mov rcx, rbx
    call CloseHandle
    mov rax, [rsp + 56]
    test eax, eax
    jz .err_eww
    xor rax, rax
    add rsp, 72
    pop r12
    pop rbx
    ret
.err_eww:
    mov rax, -1
    add rsp, 72
    pop r12
    pop rbx
    ret

rt_sis_terminalo:
    and rsp, -16
    sub rsp, 32
    call ExitProcess


section .rodata
    str_0: db 101, 108, 32, 101, 110, 115, 97, 109, 98, 108, 97, 100, 111, 114, 32, 103, 101, 110, 101, 114, 97, 100, 111, 32, 101, 115, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 32, 103, 114, 97, 110, 100, 101, 0
    str_1: db 57, 50, 50, 51, 51, 55, 50, 48, 51, 54, 56, 53, 52, 55, 55, 53, 56, 48, 56, 0
    str_2: db 114, 49, 50, 0
    str_3: db 114, 49, 51, 0
    str_4: db 114, 49, 52, 0
    str_5: db 114, 49, 53, 0
    str_6: db 58, 0
    str_7: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 0
    str_8: db 32, 39, 0
    str_9: db 39, 0
    str_10: db 10, 0
    str_11: db 32, 32, 0
    str_12: db 10, 32, 32, 0
    str_13: db 9, 0
    str_14: db 32, 0
    str_15: db 94, 10, 0
    str_16: db 99, 111, 100, 105, 99, 101, 0
    str_17: db 99, 195, 179, 100, 105, 99, 101, 0
    str_18: db 102, 117, 110, 99, 105, 111, 110, 0
    str_19: db 102, 117, 110, 99, 105, 195, 179, 110, 0
    str_20: db 118, 97, 114, 105, 97, 98, 108, 101, 0
    str_21: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 0
    str_22: db 103, 108, 111, 98, 97, 108, 0
    str_23: db 112, 117, 98, 108, 105, 99, 111, 0
    str_24: db 112, 195, 186, 98, 108, 105, 99, 111, 0
    str_25: db 101, 120, 112, 111, 114, 116, 97, 114, 0
    str_26: db 101, 120, 116, 101, 114, 110, 97, 0
    str_27: db 115, 105, 0
    str_28: db 115, 105, 110, 111, 95, 115, 105, 0
    str_29: db 115, 105, 110, 111, 0
    str_30: db 109, 105, 101, 110, 116, 114, 97, 115, 0
    str_31: db 114, 111, 109, 112, 101, 114, 0
    str_32: db 99, 111, 110, 116, 105, 110, 117, 97, 114, 0
    str_33: db 114, 101, 116, 111, 114, 110, 97, 114, 0
    str_34: db 118, 101, 114, 100, 97, 100, 101, 114, 111, 0
    str_35: db 102, 97, 108, 115, 111, 0
    str_36: db 110, 117, 108, 111, 0
    str_37: db 101, 110, 116, 54, 52, 0
    str_38: db 110, 97, 116, 56, 0
    str_39: db 99, 97, 114, 97, 99, 0
    str_40: db 108, 111, 103, 105, 99, 111, 0
    str_41: db 108, 195, 179, 103, 105, 99, 111, 0
    str_42: db 116, 101, 120, 116, 111, 0
    str_43: db 112, 117, 110, 116, 101, 114, 111, 0
    str_44: db 100, 105, 114, 0
    str_45: db 114, 101, 97, 108, 54, 52, 0
    str_46: db 112, 97, 114, 97, 0
    str_47: db 101, 110, 116, 56, 0
    str_48: db 101, 110, 116, 49, 54, 0
    str_49: db 101, 110, 116, 51, 50, 0
    str_50: db 110, 97, 116, 49, 54, 0
    str_51: db 110, 97, 116, 51, 50, 0
    str_52: db 110, 97, 116, 54, 52, 0
    str_53: db 114, 101, 97, 108, 51, 50, 0
    str_54: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_55: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 116, 105, 101, 110, 101, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 115, 195, 173, 109, 98, 111, 108, 111, 115, 0
    str_56: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 35, 35, 35, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_57: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 47, 42, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_58: db 116, 97, 98, 117, 108, 97, 100, 111, 114, 32, 112, 114, 111, 104, 105, 98, 105, 100, 111, 32, 101, 110, 32, 108, 97, 32, 115, 97, 110, 103, 114, 195, 173, 97, 59, 32, 117, 115, 97, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 52, 32, 101, 115, 112, 97, 99, 105, 111, 115, 41, 0
    str_59: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 110, 105, 118, 101, 108, 101, 115, 32, 100, 101, 32, 115, 97, 110, 103, 114, 195, 173, 97, 0
    str_60: db 115, 97, 110, 103, 114, 195, 173, 97, 32, 105, 110, 99, 111, 110, 115, 105, 115, 116, 101, 110, 116, 101, 59, 32, 97, 108, 105, 110, 101, 97, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 101, 108, 32, 109, 105, 115, 109, 111, 32, 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 0
    str_61: db 99, 97, 100, 101, 110, 97, 32, 100, 101, 32, 116, 101, 120, 116, 111, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_62: db 108, 105, 116, 101, 114, 97, 108, 32, 100, 101, 32, 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 39, 97, 39, 32, 111, 32, 39, 92, 110, 39, 41, 0
    str_63: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_64: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_65: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_66: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_67: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_68: db 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 0
    str_69: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 101, 110, 32, 117, 110, 97, 32, 102, 117, 110, 99, 105, 111, 110, 0
    str_70: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 97, 100, 101, 110, 97, 115, 32, 100, 101, 32, 116, 101, 120, 116, 111, 0
    str_71: db 102, 97, 108, 116, 97, 32, 39, 59, 39, 32, 97, 108, 32, 102, 105, 110, 97, 108, 32, 100, 101, 32, 108, 97, 32, 115, 101, 110, 116, 101, 110, 99, 105, 97, 0
    str_72: db 102, 97, 108, 116, 97, 32, 39, 58, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 115, 105, 32, 120, 32, 62, 32, 48, 58, 41, 0
    str_73: db 102, 97, 108, 116, 97, 32, 39, 41, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 108, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 111, 32, 108, 108, 97, 109, 97, 100, 97, 0
    str_74: db 102, 97, 108, 116, 97, 32, 39, 93, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 195, 173, 110, 100, 105, 99, 101, 32, 111, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 32, 97, 114, 114, 101, 103, 108, 111, 0
    str_75: db 102, 97, 108, 116, 97, 32, 39, 123, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_76: db 102, 97, 108, 116, 97, 32, 39, 125, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_77: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 58, 39, 0
    str_78: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_79: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 110, 111, 109, 98, 114, 101, 32, 100, 101, 32, 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 0
    str_80: db 115, 101, 103, 117, 110, 0
    str_81: db 115, 101, 103, 195, 186, 110, 0
    str_82: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_83: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_84: db 117, 110, 105, 111, 110, 0
    str_85: db 117, 110, 105, 195, 179, 110, 0
    str_86: db 97, 114, 101, 110, 97, 0
    str_87: db 97, 115, 109, 0
    str_88: db 99, 111, 110, 115, 111, 108, 97, 0
    str_89: db 115, 105, 115, 116, 101, 109, 97, 0
    str_90: db 97, 114, 99, 104, 105, 118, 111, 0
    str_91: db 109, 101, 109, 111, 114, 105, 97, 0
    str_92: db 109, 97, 116, 101, 0
    str_93: db 116, 101, 120, 116, 111, 0
    str_94: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_95: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_96: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_97: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_98: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_99: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_100: db 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 0
    str_101: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_102: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_103: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_104: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_105: db 113, 117, 101, 101, 115, 0
    str_106: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_107: db 108, 101, 101, 108, 111, 0
    str_108: db 101, 115, 99, 114, 105, 98, 101, 108, 111, 0
    str_109: db 118, 101, 114, 105, 102, 105, 99, 97, 108, 111, 0
    str_110: db 98, 111, 114, 114, 97, 108, 111, 0
    str_111: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_112: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_113: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_114: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_115: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_116: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_117: db 108, 108, 101, 110, 97, 108, 111, 121, 97, 0
    str_118: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_119: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_120: db 109, 105, 110, 105, 109, 111, 0
    str_121: db 109, 97, 120, 105, 109, 111, 0
    str_122: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_123: db 99, 117, 101, 110, 116, 97, 108, 101, 116, 114, 97, 0
    str_124: db 99, 111, 109, 112, 97, 114, 97, 108, 101, 116, 114, 97, 0
    str_125: db 98, 117, 115, 99, 97, 108, 101, 116, 114, 97, 0
    str_126: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 108, 101, 116, 114, 97, 0
    str_127: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 101, 110, 116, 0
    str_128: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_129: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_130: db 102, 97, 108, 116, 97, 32, 105, 109, 112, 111, 114, 116, 97, 114, 32, 101, 108, 32, 99, 195, 179, 100, 105, 99, 101, 32, 97, 114, 114, 105, 98, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 99, 111, 100, 105, 99, 101, 60, 116, 101, 110, 111, 99, 104, 46, 99, 111, 110, 115, 111, 108, 97, 62, 59, 41, 32, 112, 97, 114, 97, 32, 117, 115, 97, 114, 0
    str_131: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 0
    str_132: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_133: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_134: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 10, 0
    str_135: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_136: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 10, 0
    str_137: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_138: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 10, 0
    str_139: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_140: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 10, 0
    str_141: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_142: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 0
    str_143: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 10, 0
    str_144: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_145: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_146: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_147: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 10, 0
    str_148: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_149: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 10, 0
    str_150: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_151: db 108, 101, 101, 108, 111, 0
    str_152: db 113, 117, 101, 101, 115, 0
    str_153: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_154: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_155: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 0
    str_156: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 10, 0
    str_157: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_158: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 0
    str_159: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_160: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 10, 0
    str_161: db 108, 101, 101, 108, 111, 0
    str_162: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 10, 0
    str_163: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_164: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 10, 0
    str_165: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_166: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 10, 0
    str_167: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 10, 0
    str_168: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_169: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_170: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_171: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_172: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_173: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_174: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 115, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_175: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_176: db 109, 105, 110, 105, 109, 111, 0
    str_177: db 32, 32, 32, 32, 109, 105, 110, 0
    str_178: db 32, 32, 32, 32, 109, 97, 120, 0
    str_179: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_180: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_181: db 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_182: db 32, 32, 32, 32, 99, 109, 111, 118, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_183: db 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_184: db 32, 32, 32, 32, 99, 109, 111, 118, 108, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_185: db 99, 111, 110, 32, 101, 120, 112, 111, 110, 101, 110, 116, 101, 32, 110, 101, 103, 97, 116, 105, 118, 111, 32, 117, 115, 97, 32, 114, 101, 97, 108, 101, 115, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 112, 111, 116, 101, 110, 99, 105, 97, 40, 50, 46, 48, 44, 32, 45, 49, 41, 0
    str_186: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 10, 0
    str_187: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 10, 0
    str_188: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_189: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_190: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_191: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_192: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 97, 120, 10, 0
    str_193: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_194: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_195: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_196: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_197: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_198: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 10, 0
    str_199: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_200: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_201: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 10, 0
    str_202: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_203: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 10, 0
    str_204: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_205: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 10, 0
    str_206: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_207: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 10, 0
    str_208: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_209: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_210: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_211: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_212: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 10, 0
    str_213: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 10, 0
    str_214: db 116, 105, 112, 111, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 115, 58, 32, 101, 110, 116, 54, 52, 44, 32, 114, 101, 97, 108, 54, 52, 44, 32, 116, 101, 120, 116, 111, 44, 32, 108, 111, 103, 105, 99, 111, 44, 32, 112, 117, 110, 116, 101, 114, 111, 32, 101, 110, 116, 54, 52, 41, 0
    str_215: db 101, 108, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 108, 32, 97, 114, 114, 101, 103, 108, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 101, 110, 116, 54, 52, 91, 49, 48, 93, 41, 0
    str_216: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_217: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_218: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_219: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 0
    str_220: db 108, 111, 103, 105, 99, 111, 0
    str_221: db 114, 101, 97, 108, 54, 52, 0
    str_222: db 101, 110, 116, 56, 0
    str_223: db 101, 110, 116, 49, 54, 0
    str_224: db 101, 110, 116, 51, 50, 0
    str_225: db 110, 97, 116, 56, 0
    str_226: db 110, 97, 116, 49, 54, 0
    str_227: db 110, 97, 116, 51, 50, 0
    str_228: db 110, 97, 116, 54, 52, 0
    str_229: db 114, 101, 97, 108, 51, 50, 0
    str_230: db 101, 110, 116, 54, 52, 0
    str_231: db 58, 0
    str_232: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 115, 111, 108, 111, 32, 100, 101, 32, 0
    str_233: db 32, 97, 32, 0
    str_234: db 59, 32, 117, 115, 97, 32, 0
    str_235: db 40, 120, 41, 10, 0
    str_236: db 58, 0
    str_237: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 101, 108, 32, 110, 117, 109, 101, 114, 111, 32, 0
    str_238: db 32, 110, 111, 32, 99, 97, 98, 101, 32, 101, 110, 32, 0
    str_239: db 10, 0
    str_240: db 116, 105, 112, 111, 115, 32, 105, 110, 99, 111, 109, 112, 97, 116, 105, 98, 108, 101, 115, 59, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 117, 110, 111, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 99, 111, 110, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 111, 32, 114, 101, 97, 108, 54, 52, 40, 120, 41, 0
    str_241: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 59, 32, 117, 115, 97, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 112, 97, 114, 97, 32, 99, 111, 110, 118, 101, 114, 116, 105, 114, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_242: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 116, 101, 120, 116, 111, 0
    str_243: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_244: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 120, 10, 0
    str_245: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_246: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 108, 10, 0
    str_247: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 120, 10, 0
    str_248: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_249: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_250: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_251: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_252: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_253: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_254: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_255: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_256: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_257: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_258: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_259: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_260: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 108, 10, 0
    str_261: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 120, 10, 0
    str_262: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 101, 97, 120, 10, 0
    str_263: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 114, 97, 120, 10, 0
    str_264: db 32, 32, 32, 32, 115, 104, 108, 32, 0
    str_265: db 44, 32, 49, 10, 0
    str_266: db 44, 32, 50, 10, 0
    str_267: db 44, 32, 51, 10, 0
    str_268: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 0
    str_269: db 44, 32, 0
    str_270: db 44, 32, 0
    str_271: db 115, 115, 32, 0
    str_272: db 115, 100, 32, 0
    str_273: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_274: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_275: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_276: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_277: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_278: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_279: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_280: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_281: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_282: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_283: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_284: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_285: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_286: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_287: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_288: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_289: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_290: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_291: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 115, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_292: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_293: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 76, 0
    str_294: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_295: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_296: db 10, 46, 76, 0
    str_297: db 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_298: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_299: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_300: db 32, 32, 32, 32, 97, 100, 100, 0
    str_301: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 46, 76, 0
    str_302: db 58, 10, 0
    str_303: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 114, 101, 97, 108, 101, 115, 0
    str_304: db 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_305: db 93, 0
    str_306: db 91, 114, 98, 112, 32, 45, 32, 0
    str_307: db 93, 0
    str_308: db 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_309: db 93, 0
    str_310: db 101, 0
    str_311: db 110, 101, 0
    str_312: db 98, 0
    str_313: db 98, 101, 0
    str_314: db 97, 0
    str_315: db 97, 101, 0
    str_316: db 108, 0
    str_317: db 108, 101, 0
    str_318: db 103, 0
    str_319: db 103, 101, 0
    str_320: db 32, 32, 32, 32, 115, 101, 116, 0
    str_321: db 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_322: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 115, 32, 0
    str_323: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 0
    str_324: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_325: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_326: db 32, 32, 32, 32, 115, 101, 116, 97, 32, 97, 108, 10, 0
    str_327: db 32, 32, 32, 32, 115, 101, 116, 97, 101, 32, 97, 108, 10, 0
    str_328: db 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 110, 112, 32, 99, 108, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_329: db 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 112, 32, 99, 108, 10, 32, 32, 32, 32, 111, 114, 32, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_330: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_331: db 32, 32, 32, 32, 106, 98, 101, 32, 46, 76, 0
    str_332: db 32, 32, 32, 32, 106, 98, 32, 46, 76, 0
    str_333: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_334: db 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 76, 0
    str_335: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_336: db 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_337: db 10, 46, 76, 0
    str_338: db 58, 10, 0
    str_339: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 0
    str_340: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 0
    str_341: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 0
    str_342: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_343: db 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 0
    str_344: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 0
    str_345: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_346: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_347: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_348: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 97, 120, 44, 32, 0
    str_349: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_350: db 32, 32, 32, 32, 99, 113, 111, 10, 32, 32, 32, 32, 105, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_351: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_352: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_353: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_354: db 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 99, 120, 10, 0
    str_355: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 56, 10, 0
    str_356: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 100, 120, 44, 32, 0
    str_357: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 115, 97, 114, 32, 114, 99, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 100, 120, 44, 32, 114, 99, 120, 10, 0
    str_358: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_359: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 0
    str_360: db 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_361: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_362: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_363: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_364: db 99, 108, 10, 0
    str_365: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_366: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_367: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 50, 93, 10, 0
    str_368: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_369: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 52, 93, 10, 0
    str_370: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_371: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 56, 93, 10, 0
    str_372: db 0
    str_373: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_374: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_375: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_376: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_377: db 32, 32, 32, 32, 97, 100, 100, 0
    str_378: db 32, 32, 32, 32, 115, 117, 98, 0
    str_379: db 32, 32, 32, 32, 109, 117, 108, 0
    str_380: db 32, 32, 32, 32, 100, 105, 118, 0
    str_381: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_382: db 120, 109, 109, 48, 44, 32, 0
    str_383: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_384: db 99, 108, 10, 0
    str_385: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_386: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_387: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_388: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_389: db 114, 99, 120, 10, 0
    str_390: db 32, 32, 32, 32, 97, 100, 100, 0
    str_391: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_392: db 32, 32, 32, 32, 109, 117, 108, 0
    str_393: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_394: db 32, 32, 32, 32, 115, 117, 98, 0
    str_395: db 32, 32, 32, 32, 100, 105, 118, 0
    str_396: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_397: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_398: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_399: db 46, 76, 0
    str_400: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_401: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_402: db 46, 76, 0
    str_403: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_404: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_405: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_406: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_407: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_408: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_409: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_410: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_411: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_412: db 93, 10, 0
    str_413: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_414: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_415: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_416: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_417: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_418: db 93, 10, 0
    str_419: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_420: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_421: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_422: db 93, 10, 0
    str_423: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_424: db 93, 10, 0
    str_425: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_426: db 93, 10, 0
    str_427: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_428: db 93, 10, 0
    str_429: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_430: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_431: db 93, 10, 0
    str_432: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_433: db 93, 10, 0
    str_434: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_435: db 91, 114, 99, 120, 93, 10, 0
    str_436: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_437: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_438: db 91, 114, 98, 112, 32, 45, 32, 0
    str_439: db 93, 10, 0
    str_440: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_441: db 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_442: db 93, 10, 0
    str_443: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_444: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_445: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_446: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_447: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_448: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_449: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_450: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_451: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_452: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_453: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_454: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_455: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_456: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_457: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_458: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_459: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_460: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_461: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_462: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_463: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_464: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_465: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_466: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_467: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_468: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_469: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_470: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_471: db 95, 95, 0
    str_472: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_473: db 93, 10, 0
    str_474: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_475: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_476: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_477: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_478: db 93, 10, 0
    str_479: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_480: db 114, 97, 120, 0
    str_481: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_482: db 114, 97, 120, 0
    str_483: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_484: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_485: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_486: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_487: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_488: db 91, 114, 99, 120, 93, 10, 0
    str_489: db 91, 114, 99, 120, 93, 10, 0
    str_490: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_491: db 44, 32, 0
    str_492: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_493: db 44, 32, 0
    str_494: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_495: db 44, 32, 0
    str_496: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_497: db 32, 32, 32, 32, 106, 0
    str_498: db 32, 46, 76, 0
    str_499: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_500: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_501: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_502: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_503: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_504: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_505: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_506: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_507: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_508: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_509: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_510: db 46, 76, 0
    str_511: db 58, 10, 0
    str_512: db 46, 76, 0
    str_513: db 58, 10, 0
    str_514: db 46, 76, 0
    str_515: db 58, 10, 0
    str_516: db 32, 46, 76, 0
    str_517: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_518: db 32, 32, 32, 32, 106, 109, 112, 0
    str_519: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_520: db 44, 32, 0
    str_521: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_522: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_523: db 91, 114, 98, 112, 32, 45, 32, 0
    str_524: db 93, 0
    str_525: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_526: db 44, 32, 114, 97, 120, 10, 0
    str_527: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_528: db 93, 44, 32, 114, 97, 120, 10, 0
    str_529: db 101, 110, 0
    str_530: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_531: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_532: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_533: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_534: db 32, 32, 32, 32, 106, 97, 0
    str_535: db 32, 32, 32, 32, 106, 103, 0
    str_536: db 32, 32, 32, 32, 106, 97, 101, 0
    str_537: db 32, 32, 32, 32, 106, 103, 101, 0
    str_538: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_539: db 32, 32, 32, 32, 106, 97, 101, 0
    str_540: db 32, 32, 32, 32, 106, 103, 101, 0
    str_541: db 32, 32, 32, 32, 106, 109, 112, 0
    str_542: db 32, 32, 32, 32, 106, 98, 0
    str_543: db 32, 32, 32, 32, 106, 108, 0
    str_544: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_545: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_546: db 93, 10, 0
    str_547: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_548: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_549: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_550: db 44, 32, 0
    str_551: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_552: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_553: db 91, 114, 98, 112, 32, 45, 32, 0
    str_554: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_555: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_556: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_557: db 93, 44, 32, 48, 10, 0
    str_558: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_559: db 93, 44, 32, 48, 10, 0
    str_560: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_561: db 32, 43, 32, 0
    str_562: db 93, 44, 32, 48, 10, 0
    str_563: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_564: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_565: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_566: db 93, 10, 0
    str_567: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_568: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_569: db 93, 10, 0
    str_570: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_571: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_572: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_573: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_574: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_575: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_576: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_577: db 93, 10, 0
    str_578: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_579: db 93, 10, 0
    str_580: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_581: db 114, 97, 120, 0
    str_582: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_583: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_584: db 114, 97, 120, 0
    str_585: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_586: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_587: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_588: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_589: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_590: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_591: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_592: db 114, 100, 120, 0
    str_593: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_594: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_595: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_596: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_597: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_598: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_599: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_600: db 114, 100, 120, 0
    str_601: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_602: db 91, 114, 99, 120, 93, 10, 0
    str_603: db 32, 32, 32, 32, 97, 100, 100, 0
    str_604: db 32, 32, 32, 32, 115, 117, 98, 0
    str_605: db 32, 32, 32, 32, 109, 117, 108, 0
    str_606: db 32, 32, 32, 32, 100, 105, 118, 0
    str_607: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_608: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_609: db 99, 108, 10, 0
    str_610: db 114, 99, 120, 10, 0
    str_611: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_612: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_613: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_614: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_615: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_616: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_617: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_618: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_619: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_620: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_621: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_622: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_623: db 113, 119, 111, 114, 100, 32, 0
    str_624: db 113, 119, 111, 114, 100, 32, 0
    str_625: db 44, 32, 0
    str_626: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_627: db 114, 97, 120, 10, 0
    str_628: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_629: db 99, 108, 10, 0
    str_630: db 114, 99, 120, 10, 0
    str_631: db 114, 97, 120, 10, 0
    str_632: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_633: db 32, 32, 32, 32, 97, 100, 100, 0
    str_634: db 32, 32, 32, 32, 109, 117, 108, 0
    str_635: db 120, 109, 109, 48, 44, 32, 0
    str_636: db 32, 32, 32, 32, 109, 111, 118, 0
    str_637: db 120, 109, 109, 49, 44, 32, 0
    str_638: db 32, 32, 32, 32, 115, 117, 98, 0
    str_639: db 32, 32, 32, 32, 100, 105, 118, 0
    str_640: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_641: db 32, 32, 32, 32, 109, 111, 118, 0
    str_642: db 44, 32, 120, 109, 109, 48, 10, 0
    str_643: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_644: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_645: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_646: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_647: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_648: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_649: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_650: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_651: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_652: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_653: db 32, 32, 32, 32, 106, 109, 112, 0
    str_654: db 32, 32, 32, 32, 106, 109, 112, 0
    str_655: db 46, 76, 0
    str_656: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_657: db 32, 32, 32, 32, 106, 0
    str_658: db 32, 32, 32, 32, 114, 101, 116, 0
    str_659: db 103, 108, 111, 98, 97, 108, 32, 0
    str_660: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_661: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_662: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_663: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_664: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_665: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_666: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_667: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_668: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_669: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_670: db 91, 72, 68, 82, 93, 32, 0
    str_671: db 91, 76, 65, 66, 93, 32, 0
    str_672: db 91, 74, 77, 80, 93, 32, 0
    str_673: db 91, 74, 67, 67, 93, 32, 0
    str_674: db 91, 82, 69, 84, 93, 32, 0
    str_675: db 91, 73, 78, 83, 93, 32, 0
    str_676: db 10, 0
    str_677: db 103, 108, 111, 98, 97, 108, 32, 104, 117, 95, 0
    str_678: db 95, 95, 0
    str_679: db 104, 117, 95, 0
    str_680: db 95, 95, 0
    str_681: db 58, 10, 0
    str_682: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_683: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_684: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_685: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_686: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_687: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_688: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_689: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_690: db 44, 32, 0
    str_691: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_692: db 93, 44, 32, 0
    str_693: db 114, 99, 120, 10, 0
    str_694: db 114, 100, 105, 10, 0
    str_695: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_696: db 44, 32, 0
    str_697: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_698: db 93, 44, 32, 0
    str_699: db 114, 99, 120, 10, 0
    str_700: db 114, 100, 120, 10, 0
    str_701: db 114, 56, 10, 0
    str_702: db 114, 57, 10, 0
    str_703: db 114, 100, 105, 10, 0
    str_704: db 114, 115, 105, 10, 0
    str_705: db 114, 100, 120, 10, 0
    str_706: db 114, 99, 120, 10, 0
    str_707: db 46, 76, 114, 101, 116, 95, 0
    str_708: db 58, 10, 0
    str_709: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_710: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_711: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_712: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_713: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_714: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_715: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_716: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_717: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_718: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_719: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_720: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_721: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_722: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_723: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_724: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_725: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_726: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_727: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_728: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_729: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_730: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_731: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_732: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_733: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_734: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_735: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_736: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_737: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_738: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_739: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_740: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_741: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_742: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_743: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_744: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_745: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_746: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_747: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_748: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_749: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_750: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_751: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_752: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_753: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_754: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_755: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_756: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_757: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_758: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_759: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_760: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_761: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_762: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_763: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_764: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_765: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_766: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_767: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_768: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_769: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_770: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_771: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_772: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_773: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_774: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_775: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_776: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_777: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_778: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_779: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_780: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_781: db 58, 32, 100, 100, 32, 0
    str_782: db 58, 32, 100, 113, 32, 0
    str_783: db 46, 48, 0
    str_784: db 44, 32, 48, 0
    str_785: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_786: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_787: db 58, 32, 100, 98, 32, 0
    str_788: db 44, 32, 0
    str_789: db 48, 10, 0
    str_790: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_791: db 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_792: db 58, 32, 100, 100, 32, 0
    str_793: db 58, 32, 100, 113, 32, 0
    str_794: db 45, 0
    str_795: db 48, 46, 48, 0
    str_796: db 46, 48, 0
    str_797: db 44, 32, 48, 0
    str_798: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_799: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_800: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_801: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_802: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_803: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_804: db 58, 32, 114, 101, 115, 98, 32, 0
    str_805: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_806: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_807: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_808: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_809: db 116, 101, 110, 111, 99, 104, 0
    str_810: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_811: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_812: db 102, 105, 106, 97, 0
    str_813: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_814: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_815: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_816: db 97, 114, 114, 101, 103, 108, 111, 115, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 115, 111, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_817: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_818: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_819: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_820: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_821: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_822: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_823: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_824: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_825: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_826: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_827: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_828: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_829: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_830: db 109, 195, 161, 120, 105, 109, 111, 32, 52, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_831: db 108, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 32, 101, 120, 116, 101, 114, 110, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 0
    str_832: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_833: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_834: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_835: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_836: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_837: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_838: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_839: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_840: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_841: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_842: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_843: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_844: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_845: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_846: db 10, 0
    str_847: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_848: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 102, 117, 101, 110, 116, 101, 32, 101, 115, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 32, 103, 114, 97, 110, 100, 101, 0
    str_849: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

section .data
    glob_pos_asm: dq 0
    glob_num_tok: dq 0
    glob_idx_tok: dq 0
    glob_num_cad: dq 0
    glob_num_loc: dq 0
    glob_tam_pila: dq 0
    glob_regs_usados: dq 0
    glob_func_hace_call: dq 0
    glob_num_dir: dq 0
    glob_num_glob: dq 0
    glob_num_cglob: dq 0
    glob_est_regs_usados: dq 0
    glob_num_func: dq 0
    glob_num_est: dq 0
    glob_num_cam: dq 0
    glob_prof_bucle: dq 0
    glob_tp_es_arr: dq 0
    glob_tp_count: dq 1
    glob_tp_tipo: dq 0
    glob_tp_apunta: dq 0
    glob_tipo_expr: dq 0
    glob_lit_val: dq 0
    glob_lit_neg: dq 0
    glob_sucio: dq 0
    glob_fun_tipo: dq 0
    glob_num_cte: dq 0
    glob_usa_esc_nat: dq 0
    glob_usa_pot: dq 0
    glob_usa_pot_ent: dq 0
    glob_usa_mem: dq 0
    glob_num_dif: dq 0
    glob_en_diferido: dq 0
    glob_ult_salta: dq 0
    glob_usa_esc_real: dq 0
    glob_usa_lent: dq 0
    glob_usa_lreal: dq 0
    glob_usa_llin: dq 0
    glob_usa_lcar: dq 0
    glob_fuente_src: dq 0
    glob_destino_win: dq 0
    glob_opt_activo: dq 1
    glob_ver_ir: dq 0
    glob_mag_M: dq 0
    glob_mag_s: dq 0
    glob_mag_add: dq 0
    glob_num_ir: dq 0
    glob_cont_etq: dq 1
    glob_func_etq: dq 0
    glob_usa_esc: dq 0
    glob_usa_esc_ent: dq 0
    glob_usa_sis_args: dq 0
    glob_usa_arch_leelo: dq 0
    glob_usa_arch_esc: dq 0
    glob_usa_tecla: dq 0
    glob_usa_dormir: dq 0
    glob_usa_quees: dq 0
    glob_usa_term: dq 0
    glob_ruta_fuente: dq 0
    glob_cod_mods: dq 0

section .bss
    rt_argc: resq 1
    rt_argv: resq 64
    rt_cmd_buf: resb 4096
    rt_arg_vacio: resb 1
    rt_buf_arch: resb 524288
    rt_arch_io: resd 1
    alignb 8
    glob_buf_asm: resb 2097152
    alignb 8
    glob_tok_tipo: resb 1048576
    alignb 8
    glob_tok_ini: resb 1048576
    alignb 8
    glob_tok_len: resb 1048576
    alignb 8
    glob_tok_val: resb 1048576
    alignb 8
    glob_pila_sangria: resb 512
    alignb 8
    glob_cad_ini: resb 8192
    alignb 8
    glob_cad_len: resb 8192
    alignb 8
    glob_loc_ini: resb 4096
    alignb 8
    glob_loc_len: resb 4096
    alignb 8
    glob_loc_off: resb 4096
    alignb 8
    glob_loc_reg: resb 4096
    alignb 8
    glob_loc_es_arr: resb 4096
    alignb 8
    glob_loc_tipo: resb 4096
    alignb 8
    glob_loc_apunta: resb 4096
    alignb 8
    glob_loc_fija: resb 4096
    alignb 8
    glob_dir_ini: resb 1024
    alignb 8
    glob_dir_len: resb 1024
    alignb 8
    glob_glob_ini: resb 4096
    alignb 8
    glob_glob_len: resb 4096
    alignb 8
    glob_glob_val: resb 4096
    alignb 8
    glob_glob_es_arr: resb 4096
    alignb 8
    glob_glob_bytes: resb 4096
    alignb 8
    glob_glob_tipo: resb 4096
    alignb 8
    glob_glob_apunta: resb 4096
    alignb 8
    glob_glob_usada: resb 4096
    alignb 8
    glob_cglob_ini: resb 2048
    alignb 8
    glob_cglob_len: resb 2048
    alignb 8
    glob_cglob_val: resb 2048
    alignb 8
    glob_cglob_tipo: resb 2048
    alignb 8
    glob_func_ini: resb 4096
    alignb 8
    glob_func_len: resb 4096
    alignb 8
    glob_func_tok_ini: resb 4096
    alignb 8
    glob_func_tok_fin: resb 4096
    alignb 8
    glob_func_exp: resb 4096
    alignb 8
    glob_func_usada: resb 4096
    alignb 8
    glob_func_rec_est: resb 4096
    alignb 8
    glob_est_ini: resb 1024
    alignb 8
    glob_est_len: resb 1024
    alignb 8
    glob_est_tam: resb 1024
    alignb 8
    glob_est_alin: resb 1024
    alignb 8
    glob_est_cam_ini: resb 1024
    alignb 8
    glob_est_cam_num: resb 1024
    alignb 8
    glob_cam_ini: resb 8192
    alignb 8
    glob_cam_len: resb 8192
    alignb 8
    glob_cam_tipo: resb 8192
    alignb 8
    glob_cam_apunta: resb 8192
    alignb 8
    glob_cam_off: resb 8192
    alignb 8
    glob_bucle_ini: resb 256
    alignb 8
    glob_bucle_fin: resb 256
    alignb 8
    glob_glob_ftok: resb 4096
    alignb 8
    glob_glob_fneg: resb 4096
    alignb 8
    glob_func_ptipo: resb 16384
    alignb 8
    glob_func_rtipo: resb 4096
    alignb 8
    glob_cte_ini: resb 4096
    alignb 8
    glob_cte_len: resb 4096
    alignb 8
    glob_cte_val: resb 4096
    alignb 8
    glob_cte_32: resb 4096
    alignb 8
    glob_dif_tok: resb 512
    alignb 8
    glob_dif_nloc: resb 512
    alignb 8
    glob_bucle_dif: resb 256
    alignb 8
    glob_buf_ir: resb 524288
    alignb 8
    glob_ir_op: resb 65536
    alignb 8
    glob_ir_ini: resb 65536
    alignb 8
    glob_ir_len: resb 65536
    alignb 8
    glob_ir_etq: resb 65536
    alignb 8
    glob_ir_vivo: resb 65536
    alignb 8
    glob_func_npar: resb 4096
    alignb 8
    glob_msg_buf: resb 256
    alignb 8
    glob_copia: resb 192
