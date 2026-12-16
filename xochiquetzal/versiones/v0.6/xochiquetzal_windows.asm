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
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
.Lret_1:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_nl
hu_em_nl:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, 10
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
.Lret_4:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_texto
hu_em_texto:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, 0
    mov r13, rax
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add r13, 1
    jmp .L6
.L7:
.Lret_5:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_rango
hu_em_rango:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
.L9:
    mov rax, r14
    cmp rax, r13
    jge .L10
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    add r14, 1
    jmp .L9
.L10:
.Lret_8:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_ent
hu_em_ent:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 40
    mov r12, rcx
    mov rax, r12
    cmp rax, 0
    jge .L13
    mov rax, 45
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    mov rax, r12
    neg rax
    mov r12, rax
    mov rax, r12
    cmp rax, 0
    jge .L15
    lea rax, [rel str_1]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_11
    jmp .L14
.L15:
.L14:
    jmp .L12
.L13:
.L12:
    mov rax, r12
    cmp rax, 0
    jne .L17
    mov rax, 48
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    jmp .Lret_11
    jmp .L16
.L17:
.L16:
    mov rax, 0
    mov r13, rax
.L18:
    mov rax, r12
    cmp rax, 0
    jle .L19
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    mov rax, 10
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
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
    mov rax, r13
    cmp rax, 0
    jle .L21
    sub r13, 1
    mov rax, r13
    lea rcx, [rbp - 24]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    jmp .L20
.L21:
.Lret_11:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_reg
hu_em_reg:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 12
    jne .L24
    lea rax, [rel str_2]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L24:
    mov rax, r12
    cmp rax, 13
    jne .L25
    lea rax, [rel str_3]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L25:
    mov rax, r12
    cmp rax, 14
    jne .L26
    lea rax, [rel str_4]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L26:
    lea rax, [rel str_5]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L23:
.Lret_22:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_escribir_rango
hu_escribir_rango:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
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
.Lret_27:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_linea_de
hu_linea_de:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, 0
    mov r13, rax
    mov rax, 1
    mov r14, rax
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
    jmp .Lret_31
.Lret_31:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_en
hu_error_en:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 40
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
    push rax
    pop rcx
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
    mov rax, r15
    cmp rax, 0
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
.Lret_37:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_tok
hu_error_tok:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
.Lret_58:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_prev
hu_error_prev:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    mov rax, r15
    cmp rax, 0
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
.Lret_61:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_longitud_texto
hu_longitud_texto:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, 0
    mov r13, rax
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
    jmp .Lret_64
.Lret_64:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_texto_igual
hu_texto_igual:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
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
    jmp .L71
.L72:
.L71:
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
    jmp .Lret_67
.Lret_67:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_rango_igual_cstr
hu_rango_igual_cstr:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, 0
    mov r15, rax
.L74:
    mov rax, r15
    cmp rax, r13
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
    jmp .L76
.L77:
.L76:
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
    jmp .Lret_73
.Lret_73:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_rangos_iguales
hu_rangos_iguales:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, r13
    cmp rax, r15
    je .L81
    xor rax, rax
    jmp .Lret_79
    jmp .L80
.L81:
.L80:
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
    jmp .L84
.L85:
.L84:
    add qword [rbp - 8], 1
    jmp .L82
.L83:
    mov rax, 1
    jmp .Lret_79
.Lret_79:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_digito
hu_es_digito:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    jmp .Lret_86
.Lret_86:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_letra
hu_es_letra:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    jmp .Lret_88
.Lret_88:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_len_letra_utf8
hu_len_letra_utf8:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_letra
    add rsp, 32
    test rax, rax
    jz .L95
    mov rax, 1
    jmp .Lret_93
    jmp .L94
.L95:
.L94:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    mov rax, r15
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
    jmp .L99
.L100:
.L99:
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
    jmp .L108
.L109:
.L108:
    jmp .L104
.L105:
.L104:
    mov rax, 0
    jmp .Lret_93
.Lret_93:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_len_utf8_car
hu_len_utf8_car:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    mov rax, r15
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
    jmp .L112
.L113:
.L112:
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
    jmp .L115
.L116:
.L115:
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
    jmp .L118
.L119:
.L118:
    mov rax, 1
    jmp .Lret_111
.Lret_111:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_kw
hu_buscar_kw:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jmp .L122
.L123:
.L122:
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
    jmp .L125
.L126:
.L125:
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
    jmp .L128
.L129:
.L128:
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
    jmp .L130
.L131:
.L130:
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
    jmp .L132
.L133:
.L132:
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
    jmp .L134
.L135:
.L134:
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
    jmp .L137
.L138:
.L137:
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
    jmp .L139
.L140:
.L139:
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
    jmp .L141
.L142:
.L141:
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
    jmp .L143
.L144:
.L143:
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
    jmp .L145
.L146:
.L145:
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
    jmp .L147
.L148:
.L147:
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
    jmp .L149
.L150:
.L149:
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
    jmp .L151
.L152:
.L151:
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
    jmp .L153
.L154:
.L153:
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
    jmp .L155
.L156:
.L155:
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
    jmp .L157
.L158:
.L157:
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
    jmp .L159
.L160:
.L159:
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
    jmp .L161
.L162:
.L161:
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
    jmp .L163
.L164:
.L163:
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
    jmp .L165
.L166:
.L165:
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
    jmp .L167
.L168:
.L167:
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
    jmp .L170
.L171:
.L170:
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
    jmp .L172
.L173:
.L172:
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
    jmp .L174
.L175:
.L174:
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
    jmp .L176
.L177:
.L176:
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
    jmp .L178
.L179:
.L178:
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
    jmp .L180
.L181:
.L180:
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
    jmp .L182
.L183:
.L182:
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
    jmp .L184
.L185:
.L184:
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
    jmp .L186
.L187:
.L186:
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
    jmp .L188
.L189:
.L188:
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
    jmp .L190
.L191:
.L190:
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
    jmp .L192
.L193:
.L192:
    mov rax, 3
    jmp .Lret_121
.Lret_121:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_agregar_tok
hu_agregar_tok:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, [rel glob_num_tok]
    cmp rax, 131070
    jl .L196
    mov rax, r13
    push rax
    lea rax, [rel str_54]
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
    jmp .L195
.L196:
.L195:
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
.Lret_194:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_saltar_comentario
hu_saltar_comentario:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r13
    mov r15, rax
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L199
    mov rax, r15
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L202
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L202:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L203
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L203:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L201
    add r15, 3
.L204:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L205
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
    test rax, rax
    jz .L208
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L208:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L209
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L207
    mov rax, r15
    add rax, 3
    jmp .Lret_197
    jmp .L206
.L207:
.L206:
    add r15, 1
    jmp .L204
.L205:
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
    jmp .L200
.L201:
.L200:
.L210:
    mov rax, r15
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L212
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L212:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L211
    add r15, 1
    jmp .L210
.L211:
    mov rax, r15
    jmp .Lret_197
    jmp .L198
.L199:
.L198:
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L215
    mov rax, r15
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L215:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L216
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
.L216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L214
    add r15, 2
.L217:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L218
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L221
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
.L221:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L220
    mov rax, r15
    add rax, 2
    jmp .Lret_197
    jmp .L219
.L220:
.L219:
    add r15, 1
    jmp .L217
.L218:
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
    jmp .L213
.L214:
.L213:
    mov rax, r13
    jmp .Lret_197
.Lret_197:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_valor_digito
hu_valor_digito:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    mov r13, rax
    mov rax, r13
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L225
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L225:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L224
    mov rax, r13
    sub rax, 48
    jmp .Lret_222
    jmp .L223
.L224:
.L223:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L228
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L228:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L227
    mov rax, r13
    sub rax, 55
    jmp .Lret_222
    jmp .L226
.L227:
.L226:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L231
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L231:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L230
    mov rax, r13
    sub rax, 87
    jmp .Lret_222
    jmp .L229
.L230:
.L229:
    mov rax, 1
    neg rax
    jmp .Lret_222
.Lret_222:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tokenizar
hu_tokenizar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 200
    mov r12, rcx
    mov rax, r12
    mov qword [rel glob_fuente_src], rax
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    mov r13, rax
    mov rax, 0
    mov r14, rax
    mov rax, 1
    mov r15, rax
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
    jz .L235
    mov rax, 0
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 239
    sete al
    movzx rax, al
.L235:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L236
    mov rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 187
    sete al
    movzx rax, al
.L236:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L237
    mov rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 191
    sete al
    movzx rax, al
.L237:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L234
    mov rax, 3
    mov r14, rax
    jmp .L233
.L234:
.L233:
.L238:
    mov rax, r14
    cmp rax, r13
    jge .L239
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L242
    mov rax, [rbp - 16]
    cmp rax, 0
    sete al
    movzx rax, al
.L242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L241
    mov rax, 0
    mov [rbp - 24], rax
.L243:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L245
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
.L245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L244
    add qword [rbp - 24], 1
    add r14, 1
    jmp .L243
.L244:
    mov rax, r14
    cmp rax, r13
    jl .L247
    jmp .L239
    jmp .L246
.L247:
.L246:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L250
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L250:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L249
    add r14, 1
    jmp .L238
    jmp .L248
.L249:
.L248:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L252
    mov rax, r14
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
    jmp .L251
.L252:
.L251:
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
    je .L254
    mov rax, [rbp - 32]
    mov r14, rax
    jmp .L238
    jmp .L253
.L254:
.L253:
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
    jle .L256
    mov rax, [rbp - 8]
    cmp rax, 62
    jl .L258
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
    jmp .L257
.L258:
.L257:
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
    jmp .L255
.L256:
.L259:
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
    jz .L261
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
.L261:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L260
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
    jmp .L259
.L260:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L263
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
    jmp .L262
.L263:
.L262:
.L255:
    jmp .L240
.L241:
.L240:
    mov rax, r14
    cmp rax, r13
    jl .L265
    jmp .L239
    jmp .L264
.L265:
.L264:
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
    jnz .L268
    movzx eax, byte [rbp - 48]
    cmp rax, 9
    sete al
    movzx rax, al
.L268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L269
    movzx eax, byte [rbp - 48]
    cmp rax, 13
    sete al
    movzx rax, al
.L269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L267
    add r14, 1
    jmp .L238
    jmp .L266
.L267:
.L266:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L271
    add r14, 1
    mov rax, 1
    mov r15, rax
    jmp .L238
    jmp .L270
.L271:
.L270:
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
    je .L273
    mov rax, [rbp - 56]
    mov r14, rax
    jmp .L238
    jmp .L272
.L273:
.L272:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L275
    add r14, 1
    mov rax, r14
    mov [rbp - 64], rax
.L276:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L278
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L278:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L279
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L277
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L282
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L281
    add r14, 2
    jmp .L276
    jmp .L280
.L281:
.L280:
    add r14, 1
    jmp .L276
.L277:
    mov rax, r14
    sub rax, [rbp - 64]
    mov [rbp - 72], rax
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L285
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L284
    mov rax, [rbp - 64]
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
    jmp .L283
.L284:
.L283:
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
    jmp .L238
    jmp .L274
.L275:
.L274:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L287
    add r14, 1
    mov rax, 0
    mov [rbp - 80], rax
    mov rax, r14
    cmp rax, r13
    jge .L289
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L292
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L291
    add r14, 1
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L294
    mov rax, 10
    mov qword [rbp - 80], rax
    jmp .L293
.L294:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L295
    mov rax, 9
    mov qword [rbp - 80], rax
    jmp .L293
.L295:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L296
    mov rax, 0
    mov qword [rbp - 80], rax
    jmp .L293
.L296:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L293:
    jmp .L290
.L291:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L290:
    add r14, 1
    jmp .L288
.L289:
.L288:
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L299
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 39
    setne al
    movzx rax, al
.L299:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L298
    mov rax, r14
    sub rax, 1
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
    jmp .L297
.L298:
.L297:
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
    jmp .L238
    jmp .L286
.L287:
.L286:
    movzx eax, byte [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L301
    mov rax, 0
    mov [rbp - 88], rax
    mov rax, 10
    mov [rbp - 96], rax
    movzx eax, byte [rbp - 48]
    cmp rax, 48
    sete al
    movzx rax, al
    test rax, rax
    jz .L304
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
.L304:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L303
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
    test rax, rax
    jnz .L307
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 88
    sete al
    movzx rax, al
.L307:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L306
    mov rax, 16
    mov qword [rbp - 96], rax
    jmp .L305
.L306:
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 98
    sete al
    movzx rax, al
    test rax, rax
    jnz .L309
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 66
    sete al
    movzx rax, al
.L309:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L308
    mov rax, 2
    mov qword [rbp - 96], rax
    jmp .L305
.L308:
.L305:
    jmp .L302
.L303:
.L302:
    mov rax, [rbp - 96]
    cmp rax, 10
    je .L311
    add r14, 2
    mov rax, 0
    mov [rbp - 104], rax
    mov rax, 0
    mov [rbp - 112], rax
.L312:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L314
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
    test rax, rax
    jnz .L315
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L316
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    cmp rax, [rbp - 96]
    setl al
    movzx rax, al
.L316:
    test rax, rax
    setne al
    movzx rax, al
.L315:
    test rax, rax
    setne al
    movzx rax, al
.L314:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L313
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L318
    mov rax, [rbp - 88]
    imul rax, [rbp - 96]
    push rax
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    pop rcx
    add rax, rcx
    mov qword [rbp - 88], rax
    add qword [rbp - 104], 1
    mov rax, [rbp - 88]
    cmp rax, 0
    je .L320
    add qword [rbp - 112], 1
    jmp .L319
.L320:
.L319:
    jmp .L317
.L318:
.L317:
    add r14, 1
    jmp .L312
.L313:
    mov rax, [rbp - 104]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L323
    mov rax, [rbp - 96]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L324
    mov rax, [rbp - 112]
    cmp rax, 16
    setg al
    movzx rax, al
.L324:
    test rax, rax
    setne al
    movzx rax, al
.L323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L325
    mov rax, [rbp - 96]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L326
    mov rax, [rbp - 112]
    cmp rax, 64
    setg al
    movzx rax, al
.L326:
    test rax, rax
    setne al
    movzx rax, al
.L325:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L322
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
    jmp .L321
.L322:
.L321:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L329
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L330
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
.L330:
    test rax, rax
    setne al
    movzx rax, al
.L329:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L328
    mov rax, r14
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
    jmp .L327
.L328:
.L327:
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
    jmp .L238
    jmp .L310
.L311:
.L310:
.L331:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L333
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L334
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L334:
    test rax, rax
    setne al
    movzx rax, al
.L333:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L332
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L336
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
    jmp .L335
.L336:
.L335:
    add r14, 1
    jmp .L331
.L332:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L339
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
.L339:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L340
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L340:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L338
    mov rax, r14
    mov [rbp - 120], rax
.L341:
    mov rax, [rbp - 120]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L343
    mov rax, [rbp - 120]
    sub rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L344
    mov rax, [rbp - 120]
    sub rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L344:
    test rax, rax
    setne al
    movzx rax, al
.L343:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L342
    sub qword [rbp - 120], 1
    jmp .L341
.L342:
    add r14, 1
.L345:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L347
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L348
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L348:
    test rax, rax
    setne al
    movzx rax, al
.L347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L346
    add r14, 1
    jmp .L345
.L346:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L351
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
    test rax, rax
    jnz .L352
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 69
    sete al
    movzx rax, al
.L352:
    test rax, rax
    setne al
    movzx rax, al
.L351:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L350
    add r14, 1
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L355
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jnz .L356
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 45
    sete al
    movzx rax, al
.L356:
    test rax, rax
    setne al
    movzx rax, al
.L355:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L354
    add r14, 1
    jmp .L353
.L354:
.L353:
    mov rax, r14
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L359
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
.L359:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L358
    mov rax, r14
    sub rax, 1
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
    jmp .L357
.L358:
.L357:
.L360:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L362
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L362:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L361
    add r14, 1
    jmp .L360
.L361:
    jmp .L349
.L350:
.L349:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L366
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
.L366:
    test rax, rax
    setne al
    movzx rax, al
.L365:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L364
    mov rax, r14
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
    jmp .L363
.L364:
.L363:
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
    jmp .L238
    jmp .L337
.L338:
.L337:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L369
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
    test rax, rax
    jz .L368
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
    jmp .L367
.L368:
.L367:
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
    jmp .L238
    jmp .L300
.L301:
.L300:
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
    jle .L371
    mov rax, r14
    mov [rbp - 136], rax
    mov rax, [rbp - 128]
    add r14, rax
.L372:
    mov rax, r14
    cmp rax, r13
    jge .L373
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L375
    add r14, 1
    jmp .L374
.L375:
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
    jle .L377
    mov rax, [rbp - 144]
    add r14, rax
    jmp .L376
.L377:
    jmp .L373
.L376:
.L374:
    jmp .L372
.L373:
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
    jmp .L238
    jmp .L370
.L371:
.L370:
    mov rax, 0
    mov [rbp - 168], rax
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L379
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 168], rax
    jmp .L378
.L379:
.L378:
    mov rax, 0
    mov [rbp - 176], rax
    mov rax, r14
    add rax, 2
    cmp rax, r13
    jge .L381
    mov rax, r14
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 176], rax
    jmp .L380
.L381:
.L380:
    movzx eax, byte [rbp - 48]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L384
    movzx eax, byte [rbp - 168]
    cmp rax, 60
    sete al
    movzx rax, al
.L384:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L383
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L386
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
    jmp .L385
.L386:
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
.L385:
    jmp .L238
    jmp .L382
.L383:
.L382:
    movzx eax, byte [rbp - 48]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L389
    movzx eax, byte [rbp - 168]
    cmp rax, 62
    sete al
    movzx rax, al
.L389:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L388
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L391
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
    jmp .L390
.L391:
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
.L390:
    jmp .L238
    jmp .L387
.L388:
.L387:
    movzx eax, byte [rbp - 48]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L394
    movzx eax, byte [rbp - 168]
    cmp rax, 46
    sete al
    movzx rax, al
.L394:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L393
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L396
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
    jmp .L395
.L396:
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
.L395:
    jmp .L238
    jmp .L392
.L393:
.L392:
    movzx eax, byte [rbp - 48]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L399
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L399:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L398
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
    jmp .L238
    jmp .L397
.L398:
.L397:
    movzx eax, byte [rbp - 48]
    cmp rax, 124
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
    jmp .L238
    jmp .L400
.L401:
.L400:
    movzx eax, byte [rbp - 48]
    cmp rax, 94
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
    jmp .L238
    jmp .L403
.L404:
.L403:
    movzx eax, byte [rbp - 48]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L408
    movzx eax, byte [rbp - 168]
    cmp rax, 62
    sete al
    movzx rax, al
.L408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L407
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
    jmp .L238
    jmp .L406
.L407:
.L406:
    movzx eax, byte [rbp - 48]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L411
    movzx eax, byte [rbp - 168]
    cmp rax, 61
    sete al
    movzx rax, al
.L411:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L410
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
    jmp .L238
    jmp .L409
.L410:
.L409:
    movzx eax, byte [rbp - 48]
    cmp rax, 62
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
    jmp .L238
    jmp .L412
.L413:
.L412:
    movzx eax, byte [rbp - 48]
    cmp rax, 61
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
    jmp .L238
    jmp .L415
.L416:
.L415:
    movzx eax, byte [rbp - 48]
    cmp rax, 33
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
    jmp .L238
    jmp .L418
.L419:
.L418:
    movzx eax, byte [rbp - 48]
    cmp rax, 43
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
    jmp .L238
    jmp .L421
.L422:
.L421:
    movzx eax, byte [rbp - 48]
    cmp rax, 45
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
    jmp .L238
    jmp .L424
.L425:
.L424:
    movzx eax, byte [rbp - 48]
    cmp rax, 42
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
    jmp .L238
    jmp .L427
.L428:
.L427:
    movzx eax, byte [rbp - 48]
    cmp rax, 47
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
    jmp .L238
    jmp .L430
.L431:
.L430:
    movzx eax, byte [rbp - 48]
    cmp rax, 37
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
    jmp .L238
    jmp .L433
.L434:
.L433:
    movzx eax, byte [rbp - 48]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L438
    movzx eax, byte [rbp - 168]
    cmp rax, 38
    sete al
    movzx rax, al
.L438:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L437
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
    jmp .L238
    jmp .L436
.L437:
.L436:
    movzx eax, byte [rbp - 48]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L441
    movzx eax, byte [rbp - 168]
    cmp rax, 124
    sete al
    movzx rax, al
.L441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L440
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
    jmp .L238
    jmp .L439
.L440:
.L439:
    add r14, 1
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L443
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
    jmp .L442
.L443:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 59
    pop rcx
    cmp rcx, rax
    jne .L444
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
    jmp .L442
.L444:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 40
    pop rcx
    cmp rcx, rax
    jne .L445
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
    jmp .L442
.L445:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 41
    pop rcx
    cmp rcx, rax
    jne .L446
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L448
    sub qword [rbp - 16], 1
    jmp .L447
.L448:
.L447:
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
    jmp .L442
.L446:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 91
    pop rcx
    cmp rcx, rax
    jne .L449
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
    jmp .L442
.L449:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 93
    pop rcx
    cmp rcx, rax
    jne .L450
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L452
    sub qword [rbp - 16], 1
    jmp .L451
.L452:
.L451:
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
    jmp .L442
.L450:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 44
    pop rcx
    cmp rcx, rax
    jne .L453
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
    jmp .L442
.L453:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 46
    pop rcx
    cmp rcx, rax
    jne .L454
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
    jmp .L442
.L454:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 60
    pop rcx
    cmp rcx, rax
    jne .L455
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
    jmp .L442
.L455:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 62
    pop rcx
    cmp rcx, rax
    jne .L456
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
    jmp .L442
.L456:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L457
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
    jmp .L442
.L457:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 43
    pop rcx
    cmp rcx, rax
    jne .L458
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
    jmp .L442
.L458:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 45
    pop rcx
    cmp rcx, rax
    jne .L459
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
    jmp .L442
.L459:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 42
    pop rcx
    cmp rcx, rax
    jne .L460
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
    jmp .L442
.L460:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 47
    pop rcx
    cmp rcx, rax
    jne .L461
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
    jmp .L442
.L461:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 37
    pop rcx
    cmp rcx, rax
    jne .L462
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
    jmp .L442
.L462:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 33
    pop rcx
    cmp rcx, rax
    jne .L463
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
    jmp .L442
.L463:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 38
    pop rcx
    cmp rcx, rax
    jne .L464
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
    jmp .L442
.L464:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 124
    pop rcx
    cmp rcx, rax
    jne .L465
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
    jmp .L442
.L465:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 94
    pop rcx
    cmp rcx, rax
    jne .L466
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
    jmp .L442
.L466:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 126
    pop rcx
    cmp rcx, rax
    jne .L467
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
    jmp .L442
.L467:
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
    lea rax, [rel str_67]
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
.L442:
    jmp .L238
.L239:
.L468:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L469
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
    jmp .L468
.L469:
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
    jmp .Lret_232
.Lret_232:
    add rsp, 200
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_nueva_etq
hu_nueva_etq:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    add qword [rel glob_cont_etq], 1
    mov rax, r12
    jmp .Lret_470
.Lret_470:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tiene_dir_tomado
hu_tiene_dir_tomado:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
.L472:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L473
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
    jz .L475
    mov rax, 1
    jmp .Lret_471
    jmp .L474
.L475:
.L474:
    add r14, 1
    jmp .L472
.L473:
    xor rax, rax
    jmp .Lret_471
.Lret_471:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_agregar_local_tam
hu_agregar_local_tam:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, [rel glob_num_loc]
    cmp rax, 512
    jl .L478
    lea rax, [rel str_68]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L477
.L478:
.L477:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L481
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L481:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L482
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L482:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L483
    mov rax, [rel glob_regs_usados]
    cmp rax, 4
    setl al
    movzx rax, al
.L483:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L484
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
.L484:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L480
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
    jmp .Lret_476
    jmp .L479
.L480:
.L479:
    mov rax, r14
    add rax, 7
    push rax
    mov rax, 8
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    shl rax, 3
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L486
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L485
.L486:
.L485:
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
    jmp .Lret_476
.Lret_476:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_local_idx
hu_buscar_local_idx:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_num_loc]
    mov r14, rax
.L488:
    mov rax, r14
    cmp rax, 0
    jle .L489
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
    jz .L491
    mov rax, r14
    jmp .Lret_487
    jmp .L490
.L491:
.L490:
    jmp .L488
.L489:
    mov rax, 1
    neg rax
    jmp .Lret_487
.Lret_487:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_global
hu_buscar_global:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
.L493:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L494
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
    jz .L496
    mov rax, r14
    jmp .Lret_492
    jmp .L495
.L496:
.L495:
    add r14, 1
    jmp .L493
.L494:
    mov rax, 1
    neg rax
    jmp .Lret_492
.Lret_492:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_func
hu_buscar_func:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov r14, rax
.L498:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L499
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
    test rax, rax
    jz .L501
    mov rax, r14
    jmp .Lret_497
    jmp .L500
.L501:
.L500:
    add r14, 1
    jmp .L498
.L499:
    mov rax, 1
    neg rax
    jmp .Lret_497
.Lret_497:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_registrar_cad
hu_registrar_cad:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_num_cad]
    mov r14, rax
    mov rax, r14
    cmp rax, 1024
    jl .L504
    lea rax, [rel str_69]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L503
.L504:
.L503:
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
    jmp .Lret_502
.Lret_502:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tt
hu_tt:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_505
.Lret_505:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tt_sig
hu_tt_sig:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_506
.Lret_506:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_avanzar
hu_avanzar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    add qword [rel glob_idx_tok], 1
.Lret_507:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_esperar
hu_esperar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, r12
    jne .L510
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_508
    jmp .L509
.L510:
.L509:
    mov rax, r12
    cmp rax, 51
    jne .L512
    lea rax, [rel str_70]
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
    jmp .L511
.L512:
.L511:
    mov rax, r12
    cmp rax, 50
    jne .L514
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
    jmp .L513
.L514:
.L513:
    mov rax, r12
    cmp rax, 53
    jne .L516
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
    jmp .L515
.L516:
.L515:
    mov rax, r12
    cmp rax, 55
    jne .L518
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
    jmp .L517
.L518:
.L517:
    mov rax, r12
    cmp rax, 1
    jne .L520
    lea rax, [rel str_74]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L519
.L520:
.L519:
    lea rax, [rel str_75]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_508:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    je .L523
    lea rax, [rel str_76]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L522
.L523:
.L522:
.Lret_521:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_pendiente
hu_es_pendiente:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_77]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L525
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_78]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L525:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L526
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_79]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L526:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L527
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
.L527:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L528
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
.L528:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L529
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
.L529:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L530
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
.L530:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L531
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
.L531:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L532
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
.L532:
    test rax, rax
    setne al
    movzx rax, al
    jmp .Lret_524
.Lret_524:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_contar_args
hu_contar_args:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    mov rax, 0
    mov r13, rax
    mov rax, 0
    mov r14, rax
    mov rax, 0
    mov r15, rax
.L534:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L536
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L535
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
    jnz .L539
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L539:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L538
    add r13, 1
    jmp .L537
.L538:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L540
    sub r13, 1
    jmp .L537
.L540:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L541
    mov rax, r13
    cmp rax, 0
    jne .L543
    jmp .L535
    jmp .L542
.L543:
.L542:
    sub r13, 1
    jmp .L537
.L541:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L545
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L545:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L544
    add r14, 1
    jmp .L537
.L544:
.L537:
    mov rax, 1
    mov r15, rax
    add r12, 1
    jmp .L534
.L535:
    mov rax, r15
    cmp rax, 0
    jne .L547
    mov rax, 0
    jmp .Lret_533
    jmp .L546
.L547:
.L546:
    mov rax, r14
    add rax, 1
    jmp .Lret_533
.Lret_533:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_bit_modulo
hu_bit_modulo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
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
    test rax, rax
    jz .L550
    mov rax, 1
    jmp .Lret_548
    jmp .L549
.L550:
.L549:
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
    test rax, rax
    jz .L552
    mov rax, 2
    jmp .Lret_548
    jmp .L551
.L552:
.L551:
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
    jz .L554
    mov rax, 4
    jmp .Lret_548
    jmp .L553
.L554:
.L553:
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
    jz .L556
    mov rax, 8
    jmp .Lret_548
    jmp .L555
.L556:
.L555:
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
    jz .L558
    mov rax, 16
    jmp .Lret_548
    jmp .L557
.L558:
.L557:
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
    jz .L560
    mov rax, 32
    jmp .Lret_548
    jmp .L559
.L560:
.L559:
    mov rax, 0
    jmp .Lret_548
.Lret_548:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_aridad_modulo
hu_aridad_modulo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    cmp rax, 1
    jne .L563
    mov rax, r13
    push rax
    mov rax, r14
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
    jnz .L566
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_93]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L566:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L565
    mov rax, 1
    jmp .Lret_561
    jmp .L564
.L565:
.L564:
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
    jnz .L569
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
.L569:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L570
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
.L570:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L571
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
.L571:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L572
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
.L572:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L568
    mov rax, 0
    jmp .Lret_561
    jmp .L567
.L568:
.L567:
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
    test rax, rax
    jz .L574
    mov rax, 1
    jmp .Lret_561
    jmp .L573
.L574:
.L573:
    jmp .L562
.L563:
.L562:
    mov rax, r12
    cmp rax, 2
    jne .L576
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
    test rax, rax
    jz .L578
    mov rax, 0
    jmp .Lret_561
    jmp .L577
.L578:
.L577:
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
    jnz .L581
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
.L581:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L582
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
.L582:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L583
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
.L583:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L580
    mov rax, 1
    jmp .Lret_561
    jmp .L579
.L580:
.L579:
    jmp .L575
.L576:
.L575:
    mov rax, r12
    cmp rax, 4
    jne .L585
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
    test rax, rax
    jz .L587
    mov rax, 1
    jmp .Lret_561
    jmp .L586
.L587:
.L586:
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
    test rax, rax
    jz .L589
    mov rax, 2
    jmp .Lret_561
    jmp .L588
.L589:
.L588:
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
    jnz .L592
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
.L592:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L591
    mov rax, 1
    neg rax
    jmp .Lret_561
    jmp .L590
.L591:
.L590:
    jmp .L584
.L585:
.L584:
    mov rax, r12
    cmp rax, 8
    jne .L594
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
    jnz .L597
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
.L597:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L598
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
.L598:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L599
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
.L599:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L596
    mov rax, 1
    jmp .Lret_561
    jmp .L595
.L596:
.L595:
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
    test rax, rax
    jz .L601
    mov rax, 2
    jmp .Lret_561
    jmp .L600
.L601:
.L600:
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
    test rax, rax
    jnz .L604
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
.L604:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L603
    mov rax, 3
    jmp .Lret_561
    jmp .L602
.L603:
.L602:
    jmp .L593
.L594:
.L593:
    mov rax, r12
    cmp rax, 16
    jne .L606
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
    jnz .L609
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
.L609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L608
    mov rax, 1
    jmp .Lret_561
    jmp .L607
.L608:
.L607:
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
    jnz .L612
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
.L612:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L611
    mov rax, 2
    jmp .Lret_561
    jmp .L610
.L611:
.L610:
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
    jz .L614
    mov rax, 2
    jmp .Lret_561
    jmp .L613
.L614:
.L613:
    jmp .L605
.L606:
.L605:
    mov rax, r12
    cmp rax, 32
    jne .L616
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
    test rax, rax
    jnz .L619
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
.L619:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L620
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
.L620:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L621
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
.L621:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L622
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
.L622:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L618
    mov rax, 1
    neg rax
    jmp .Lret_561
    jmp .L617
.L618:
.L617:
    jmp .L615
.L616:
.L615:
    mov rax, 2
    neg rax
    jmp .Lret_561
.Lret_561:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_llamada_modulo
hu_parse_llamada_modulo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 40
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
    jne .L625
    lea rax, [rel str_126]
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
    jmp .L624
.L625:
.L624:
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
    jne .L627
    lea rax, [rel str_127]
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
    jmp .L626
.L627:
.L626:
    mov rax, [rel glob_cod_mods]
    push rax
    mov rax, [rbp - 16]
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    push rax
    mov rax, 2
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
    cmp rax, 0
    jne .L629
    lea rax, [rel str_128]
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
    jmp .L628
.L629:
.L628:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L631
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
    jmp .L630
.L631:
.L630:
    mov rax, 52
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    cmp rax, [rbp - 24]
    je .L633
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
    jmp .L632
.L633:
.L632:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L635
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_mate
    add rsp, 32
    jmp .Lret_623
    jmp .L634
.L635:
.L634:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L637
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_memoria
    add rsp, 32
    jmp .L636
.L637:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L638
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_sin_args
    add rsp, 32
    jmp .L636
.L638:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L639
    sub rsp, 32
    call hu_llamada_escribelo
    add rsp, 32
    jmp .L636
.L639:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_un_arg
    add rsp, 32
.L636:
.Lret_623:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_sin_args
hu_llamada_sin_args:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, 53
    push rax
    pop rcx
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
    lea rax, [rel str_131]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L642
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_132]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L641
.L642:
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
    jz .L643
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_134]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L641
.L643:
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
    jz .L644
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_136]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L641
.L644:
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
    jz .L645
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_138]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L641
.L645:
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
    jz .L646
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_140]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L641
.L646:
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_141]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L641:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_640:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_escribelo
hu_llamada_escribelo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_142]
    push rax
    pop rcx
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L649
    lea rax, [rel str_143]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L648
.L649:
    lea rax, [rel str_144]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L648:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    lea rax, [rel str_145]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.Lret_647:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_un_arg
hu_llamada_un_arg:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_146]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L652
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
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
    lea rax, [rel str_147]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .Lret_650
    jmp .L651
.L652:
.L651:
    mov rax, 0
    mov r14, rax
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
    jnz .L655
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_149]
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
    jnz .L656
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
.L656:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L654
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    jmp .L653
.L654:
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
    test rax, rax
    jz .L658
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L658:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L657
    mov rax, 1
    mov r14, rax
    jmp .L653
.L657:
    mov rax, 0
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L653:
    mov rax, 53
    push rax
    pop rcx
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
    lea rax, [rel str_152]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L660
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_153]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L660:
    mov rax, r14
    cmp rax, 1
    jne .L661
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_154]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L661:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_155]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L662
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    lea rax, [rel str_156]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L662:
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
    jz .L663
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_158]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L663:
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
    jz .L664
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    lea rax, [rel str_160]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L664:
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
    jz .L665
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    lea rax, [rel str_162]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L665:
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
    jz .L666
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    lea rax, [rel str_164]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L659
.L666:
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_165]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L659:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_650:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_mate
hu_llamada_mate:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov r12, rcx
    mov r13, rdx
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_166]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L669
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L671
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L670
.L671:
.L670:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L673
    lea rax, [rel str_167]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L672
.L673:
    lea rax, [rel str_168]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L672:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_667
    jmp .L668
.L669:
.L668:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_169]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L675
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L677
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L679
    lea rax, [rel str_170]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L678
.L679:
    lea rax, [rel str_171]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L678:
    jmp .L676
.L677:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L681
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L680
.L681:
.L680:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L683
    lea rax, [rel str_172]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .L682
.L683:
.L682:
.L676:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_667
    jmp .L674
.L675:
.L674:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_173]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L685
    sub rsp, 32
    call hu_llamada_potencia
    add rsp, 32
    jmp .Lret_667
    jmp .L684
.L685:
.L684:
    mov rax, 0
    mov r14, rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_174]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L687
    mov rax, 1
    mov r14, rax
    jmp .L686
.L687:
.L686:
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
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
    jne .L689
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L688
.L689:
.L688:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L691
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L690
.L691:
.L690:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L693
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L692
.L693:
.L692:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L695
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    mov rax, r14
    cmp rax, 1
    jne .L697
    lea rax, [rel str_175]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L696
.L697:
    lea rax, [rel str_176]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L696:
    lea rax, [rel str_177]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L694
.L695:
    lea rax, [rel str_178]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L699
    mov rax, r14
    cmp rax, 1
    jne .L701
    lea rax, [rel str_179]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L700
.L701:
    lea rax, [rel str_180]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L700:
    jmp .L698
.L699:
    mov rax, r14
    cmp rax, 1
    jne .L703
    lea rax, [rel str_181]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L702
.L703:
    lea rax, [rel str_182]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L702:
.L698:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L694:
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_667:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_potencia
hu_llamada_potencia:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L707
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L707:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L706
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L710
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L709
    lea rax, [rel str_183]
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
    jmp .L708
.L709:
.L708:
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    lea rax, [rel str_184]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 9
    jne .L712
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L711
.L712:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L711:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_704
    jmp .L705
.L706:
.L705:
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_exponente_a_xmm1
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_base_a_xmm0
    add rsp, 32
    lea rax, [rel str_185]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L715
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L716
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L717
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L717:
    test rax, rax
    setne al
    movzx rax, al
.L716:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L714
    lea rax, [rel str_186]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L713
.L714:
.L713:
.Lret_704:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_simple32
hu_es_simple32:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L721
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L722
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L722:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L720
    mov rax, 1
    jmp .Lret_718
    jmp .L719
.L720:
.L719:
    mov rax, 0
    jmp .Lret_718
.Lret_718:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L726
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L725
    lea rax, [rel str_187]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L724
.L725:
    mov rax, r12
    cmp rax, 10
    jne .L727
    lea rax, [rel str_188]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L724
.L727:
    mov rax, r12
    cmp rax, 9
    jne .L728
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    lea rax, [rel str_189]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L724
.L728:
    lea rax, [rel str_190]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L724:
.Lret_723:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L732
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L732:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L731
    lea rax, [rel str_191]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L730
.L731:
    mov rax, r12
    cmp rax, 10
    jne .L733
    lea rax, [rel str_192]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L730
.L733:
    mov rax, r12
    cmp rax, 9
    jne .L734
    lea rax, [rel str_193]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L730
.L734:
    lea rax, [rel str_194]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L730:
.Lret_729:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_195]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L737
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_196]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L736
.L737:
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
    jz .L738
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_198]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_199]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L736
.L738:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_200]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L739
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_201]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L736
.L739:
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
    jz .L740
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_203]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L736
.L740:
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
    jz .L741
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_205]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L736
.L741:
    mov rax, 0
    mov r14, rax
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
    jz .L743
    mov rax, 1
    mov r14, rax
    jmp .L742
.L743:
.L742:
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_207]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 1
    jne .L745
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    jmp .L744
.L745:
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
.L744:
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_208]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_209]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 1
    jne .L747
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_210]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L746
.L747:
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_211]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L746:
.L736:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_735:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_arg_entero
hu_arg_entero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_748:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_arg_puntero
hu_arg_puntero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
.Lret_749:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_saltar_tipo_rec
hu_saltar_tipo_rec:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    mov rax, r12
    cmp rax, 33
    jne .L752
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
    jmp .Lret_750
    jmp .L751
.L752:
.L751:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L754
    lea rax, [rel str_212]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L753
.L754:
.L753:
    mov rax, r13
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    mov rax, r12
    cmp rax, 32
    jne .L756
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L755
.L756:
.L755:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L758
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    je .L760
    lea rax, [rel str_213]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L759
.L760:
.L759:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 55
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L757
.L758:
.L757:
.Lret_750:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_saltar_tipo
hu_saltar_tipo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
.Lret_761:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L764
    lea rax, [rel str_214]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L763
.L764:
.L763:
.Lret_762:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L767
    lea rax, [rel str_215]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L766
.L767:
.L766:
.Lret_765:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L770
    lea rax, [rel str_216]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L770:
    lea rax, [rel str_217]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L769:
.Lret_768:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L774
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L774:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L773
    mov rax, 0
    jmp .Lret_771
    jmp .L772
.L773:
.L772:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L777
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L778
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L778:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L776
    mov rax, 6
    jmp .Lret_771
    jmp .L775
.L776:
.L775:
    mov rax, r12
    cmp rax, 37
    jne .L780
    mov rax, 1
    jmp .Lret_771
    jmp .L779
.L780:
.L779:
    mov rax, r12
    cmp rax, 40
    jne .L782
    mov rax, 3
    jmp .Lret_771
    jmp .L781
.L782:
.L781:
    mov rax, r12
    cmp rax, 41
    jne .L784
    mov rax, 4
    jmp .Lret_771
    jmp .L783
.L784:
.L783:
    mov rax, r12
    cmp rax, 42
    jne .L786
    mov rax, 5
    jmp .Lret_771
    jmp .L785
.L786:
.L785:
    mov rax, r12
    cmp rax, 43
    jne .L788
    mov rax, 7
    jmp .Lret_771
    jmp .L787
.L788:
.L787:
    mov rax, r12
    cmp rax, 44
    jne .L790
    mov rax, 8
    jmp .Lret_771
    jmp .L789
.L790:
.L789:
    mov rax, r12
    cmp rax, 45
    jne .L792
    mov rax, 9
    jmp .Lret_771
    jmp .L791
.L792:
.L791:
    mov rax, r12
    cmp rax, 46
    jne .L794
    mov rax, 10
    jmp .Lret_771
    jmp .L793
.L794:
.L793:
    mov rax, 1
    neg rax
    jmp .Lret_771
.Lret_771:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 12
    jne .L797
    lea rax, [rel str_218]
    jmp .Lret_795
    jmp .L796
.L797:
.L796:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L800
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L800:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L799
    lea rax, [rel str_219]
    jmp .Lret_795
    jmp .L798
.L799:
.L798:
    mov rax, r12
    cmp rax, 3
    jne .L802
    lea rax, [rel str_220]
    jmp .Lret_795
    jmp .L801
.L802:
.L801:
    mov rax, r12
    cmp rax, 4
    jne .L804
    lea rax, [rel str_221]
    jmp .Lret_795
    jmp .L803
.L804:
.L803:
    mov rax, r12
    cmp rax, 5
    jne .L806
    lea rax, [rel str_222]
    jmp .Lret_795
    jmp .L805
.L806:
.L805:
    mov rax, r12
    cmp rax, 6
    jne .L808
    lea rax, [rel str_223]
    jmp .Lret_795
    jmp .L807
.L808:
.L807:
    mov rax, r12
    cmp rax, 7
    jne .L810
    lea rax, [rel str_224]
    jmp .Lret_795
    jmp .L809
.L810:
.L809:
    mov rax, r12
    cmp rax, 8
    jne .L812
    lea rax, [rel str_225]
    jmp .Lret_795
    jmp .L811
.L812:
.L811:
    mov rax, r12
    cmp rax, 9
    jne .L814
    lea rax, [rel str_226]
    jmp .Lret_795
    jmp .L813
.L814:
.L813:
    mov rax, r12
    cmp rax, 10
    jne .L816
    lea rax, [rel str_227]
    jmp .Lret_795
    jmp .L815
.L816:
.L815:
    lea rax, [rel str_228]
    jmp .Lret_795
.Lret_795:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_flotante
hu_es_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L820
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L820:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L821
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L821:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L819
    mov rax, 1
    jmp .Lret_817
    jmp .L818
.L819:
.L818:
    mov rax, 0
    jmp .Lret_817
.Lret_817:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_sin_signo
hu_sin_signo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L825
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L825:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L824
    mov rax, 1
    jmp .Lret_822
    jmp .L823
.L824:
.L823:
    mov rax, 0
    jmp .Lret_822
.Lret_822:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tam_tipo
hu_tam_tipo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L829
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L829:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L828
    mov rax, 1
    jmp .Lret_826
    jmp .L827
.L828:
.L827:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L832
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L832:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L831
    mov rax, 2
    jmp .Lret_826
    jmp .L830
.L831:
.L830:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L835
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L835:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L836
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L836:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L834
    mov rax, 4
    jmp .Lret_826
    jmp .L833
.L834:
.L833:
    mov rax, 8
    jmp .Lret_826
.Lret_826:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_cabe_literal
hu_cabe_literal:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L840
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L841
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L841:
    test rax, rax
    setne al
    movzx rax, al
.L840:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L839
    mov rax, 0
    jmp .Lret_837
    jmp .L838
.L839:
.L838:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L844
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L845
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L845:
    test rax, rax
    setne al
    movzx rax, al
.L844:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L843
    mov rax, 0
    jmp .Lret_837
    jmp .L842
.L843:
.L842:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L848
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L849
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L849:
    test rax, rax
    setne al
    movzx rax, al
.L848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L847
    mov rax, 0
    jmp .Lret_837
    jmp .L846
.L847:
.L846:
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L852
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L853
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L853:
    test rax, rax
    setne al
    movzx rax, al
.L852:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L851
    mov rax, 0
    jmp .Lret_837
    jmp .L850
.L851:
.L850:
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L856
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L857
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L857:
    test rax, rax
    setne al
    movzx rax, al
.L856:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L855
    mov rax, 0
    jmp .Lret_837
    jmp .L854
.L855:
.L854:
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L860
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L861
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L861:
    test rax, rax
    setne al
    movzx rax, al
.L860:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L859
    mov rax, 0
    jmp .Lret_837
    jmp .L858
.L859:
.L858:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L864
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L864:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L863
    mov rax, 0
    jmp .Lret_837
    jmp .L862
.L863:
.L862:
    mov rax, 1
    jmp .Lret_837
.Lret_837:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_amplia
hu_amplia:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    cmp rax, r13
    jne .L867
    mov rax, 1
    jmp .Lret_865
    jmp .L866
.L867:
.L866:
    mov rax, r12
    cmp rax, 12
    jne .L869
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L871
    mov rax, 0
    jmp .Lret_865
    jmp .L870
.L871:
.L870:
    mov rax, 1
    jmp .Lret_865
    jmp .L868
.L869:
.L868:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L874
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L874:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L873
    mov rax, 1
    jmp .Lret_865
    jmp .L872
.L873:
.L872:
    mov rax, r13
    cmp rax, 12
    jne .L876
    mov rax, 0
    jmp .Lret_865
    jmp .L875
.L876:
.L875:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L879
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L879:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L878
    mov rax, 0
    jmp .Lret_865
    jmp .L877
.L878:
.L877:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    push rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    jne .L881
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    push rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    jg .L883
    mov rax, 1
    jmp .Lret_865
    jmp .L882
.L883:
.L882:
    mov rax, 0
    jmp .Lret_865
    jmp .L880
.L881:
.L880:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L886
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    push rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L885
    mov rax, 1
    jmp .Lret_865
    jmp .L884
.L885:
.L884:
    mov rax, 0
    jmp .Lret_865
.Lret_865:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_conversion
hu_error_conversion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_229]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    mov rax, r14
    cmp rax, 0
    jle .L889
    sub r14, 1
    jmp .L888
.L889:
.L888:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_230]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_231]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_232]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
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
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
.Lret_887:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_error_no_cabe
hu_error_no_cabe:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_234]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    mov rax, r14
    cmp rax, 0
    jle .L892
    sub r14, 1
    jmp .L891
.L892:
.L891:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_235]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    lea rax, [rel str_236]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_237]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
.Lret_890:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_unir
hu_unir:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jz .L896
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L895
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L899
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L899:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L898
    mov rax, 12
    jmp .Lret_893
    jmp .L897
.L898:
.L897:
    mov rax, 0
    jmp .Lret_893
    jmp .L894
.L895:
.L894:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L902
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L902:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L901
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L905
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L904
    mov rax, 12
    jmp .Lret_893
    jmp .L903
.L904:
.L903:
    mov rax, 0
    jmp .Lret_893
    jmp .L900
.L901:
.L900:
    mov rax, r12
    cmp rax, 2
    jne .L907
    mov rax, r14
    cmp rax, 2
    jne .L909
    mov rax, 2
    jmp .Lret_893
    jmp .L908
.L909:
.L908:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L912
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L913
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
.L913:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L911
    mov rax, 0
    jmp .Lret_893
    jmp .L910
.L911:
.L910:
    mov rax, r14
    jmp .Lret_893
    jmp .L906
.L907:
.L906:
    mov rax, r14
    cmp rax, 2
    jne .L915
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L918
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L918:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L919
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
.L919:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L917
    mov rax, 0
    jmp .Lret_893
    jmp .L916
.L917:
.L916:
    mov rax, r12
    jmp .Lret_893
    jmp .L914
.L915:
.L914:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L922
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L922:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L921
    mov rax, r14
    jmp .Lret_893
    jmp .L920
.L921:
.L920:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L925
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L925:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L924
    mov rax, r12
    jmp .Lret_893
    jmp .L923
.L924:
.L923:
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
    jne .L927
    mov rax, r14
    jmp .Lret_893
    jmp .L926
.L927:
.L926:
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
    jne .L929
    mov rax, r12
    jmp .Lret_893
    jmp .L928
.L929:
.L928:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L932
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L932:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L933
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L933:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L934
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L934:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L931
    mov rax, 0
    jmp .Lret_893
    jmp .L930
.L931:
.L930:
    lea rax, [rel str_238]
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
    jmp .Lret_893
.Lret_893:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_exigir_entero
hu_exigir_entero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L937
    lea rax, [rel str_239]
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
    jmp .L936
.L937:
.L936:
.Lret_935:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L941
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L941:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L940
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
    jmp .L939
.L940:
.L939:
.Lret_938:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_normalizar
hu_normalizar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 3
    jne .L944
    lea rax, [rel str_241]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L944:
    mov rax, r12
    cmp rax, 4
    jne .L945
    lea rax, [rel str_242]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L945:
    mov rax, r12
    cmp rax, 5
    jne .L946
    lea rax, [rel str_243]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L946:
    mov rax, r12
    cmp rax, 6
    jne .L947
    lea rax, [rel str_244]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L947:
    mov rax, r12
    cmp rax, 7
    jne .L948
    lea rax, [rel str_245]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L948:
    mov rax, r12
    cmp rax, 8
    jne .L949
    lea rax, [rel str_246]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L943
.L949:
.L943:
.Lret_942:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_carga
hu_em_carga:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    jne .L952
    lea rax, [rel str_247]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L952:
    mov rax, r12
    cmp rax, 10
    jne .L953
    lea rax, [rel str_248]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L953:
    mov rax, r12
    cmp rax, 3
    jne .L954
    lea rax, [rel str_249]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L954:
    mov rax, r12
    cmp rax, 4
    jne .L955
    lea rax, [rel str_250]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L955:
    mov rax, r12
    cmp rax, 5
    jne .L956
    lea rax, [rel str_251]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L956:
    mov rax, r12
    cmp rax, 6
    jne .L957
    lea rax, [rel str_252]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L957:
    mov rax, r12
    cmp rax, 7
    jne .L958
    lea rax, [rel str_253]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L958:
    mov rax, r12
    cmp rax, 8
    jne .L959
    lea rax, [rel str_254]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L951
.L959:
    lea rax, [rel str_255]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L951:
.Lret_950:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 1
    jne .L962
    lea rax, [rel str_256]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L961
.L962:
    mov rax, r12
    cmp rax, 10
    jne .L963
    lea rax, [rel str_257]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L961
.L963:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 1
    jne .L964
    lea rax, [rel str_258]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L961
.L964:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 2
    jne .L965
    lea rax, [rel str_259]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L961
.L965:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 4
    jne .L966
    lea rax, [rel str_260]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L961
.L966:
    lea rax, [rel str_261]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L961:
.Lret_960:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_escala
hu_em_escala:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    mov r14, rax
    mov rax, r14
    cmp rax, 1
    jne .L969
    jmp .Lret_967
    jmp .L968
.L969:
.L968:
    lea rax, [rel str_262]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 2
    jne .L971
    lea rax, [rel str_263]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L970
.L971:
    mov rax, r14
    cmp rax, 4
    jne .L972
    lea rax, [rel str_264]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L970
.L972:
    lea rax, [rel str_265]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L970:
.Lret_967:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_con_sufijo
hu_em_con_sufijo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 10
    jne .L975
    lea rax, [rel str_266]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L974
.L975:
    lea rax, [rel str_267]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L974:
.Lret_973:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_push
hu_em_push:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L978
    lea rax, [rel str_268]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L977
.L978:
    mov rax, r12
    cmp rax, 10
    jne .L979
    lea rax, [rel str_269]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L977
.L979:
    lea rax, [rel str_270]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L977:
.Lret_976:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r13
    cmp rax, 10
    jne .L982
    mov rax, r12
    cmp rax, 2
    jne .L984
    lea rax, [rel str_271]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L983
.L984:
    mov rax, r12
    cmp rax, 11
    jne .L985
    lea rax, [rel str_272]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L983
.L985:
    lea rax, [rel str_273]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L983:
    jmp .L981
.L982:
    mov rax, r12
    cmp rax, 2
    jne .L987
    lea rax, [rel str_274]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L986
.L987:
    mov rax, r12
    cmp rax, 10
    jne .L988
    lea rax, [rel str_275]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L986
.L988:
    lea rax, [rel str_276]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L986:
.L981:
    lea rax, [rel str_277]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_980:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_convertir_a
hu_convertir_a:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    mov rax, r13
    cmp rax, r12
    jne .L991
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
    jmp .Lret_989
    jmp .L990
.L991:
.L990:
    mov rax, r13
    cmp rax, 2
    jne .L993
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L995
    mov rax, r12
    cmp rax, 10
    jne .L997
    lea rax, [rel str_278]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L997:
    lea rax, [rel str_279]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L996:
    jmp .L994
.L995:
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
    jne .L998
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L994
.L998:
.L994:
    jmp .L992
.L993:
    mov rax, r13
    cmp rax, 11
    jne .L999
    mov rax, r12
    cmp rax, 10
    jne .L1001
    lea rax, [rel str_280]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1000
.L1001:
    mov rax, r12
    cmp rax, 1
    je .L1002
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1000
.L1002:
.L1000:
    jmp .L992
.L999:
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
    jne .L1003
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L992
.L1003:
    mov rax, r13
    cmp rax, 10
    jne .L1004
    lea rax, [rel str_281]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L992
.L1004:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
.L992:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_989:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1008
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1008:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1009
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1009:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1007
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1006
.L1007:
.L1006:
.Lret_1005:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1013
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1013:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1012
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1011
.L1012:
.L1011:
.Lret_1010:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1016
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1018
    mov rax, r13
    cmp rax, 9
    jne .L1020
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L1019
.L1020:
    mov rax, r12
    cmp rax, 10
    jne .L1021
    lea rax, [rel str_282]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1021:
    lea rax, [rel str_283]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1019:
    jmp .L1017
.L1018:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1023
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1023:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1022
    lea rax, [rel str_284]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1017
.L1022:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1025
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1025:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1024
    lea rax, [rel str_285]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1017
.L1024:
.L1017:
    jmp .L1015
.L1016:
    mov rax, r13
    cmp rax, 10
    jne .L1027
    lea rax, [rel str_286]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1027:
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1028
    lea rax, [rel str_287]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1028:
.L1026:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
.L1015:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1014:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_nat64_a_real
hu_em_nat64_a_real:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    lea rax, [rel str_288]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    lea rax, [rel str_289]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_290]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_291]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_292]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_293]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_294]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_295]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_296]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_297]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1029:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_registrar_cte
hu_registrar_cte:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_num_cte]
    cmp rax, 512
    jl .L1032
    lea rax, [rel str_298]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1031
.L1032:
.L1031:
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
    jmp .Lret_1030
.Lret_1030:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_precedencia
hu_precedencia:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 75
    jne .L1035
    mov rax, 1
    jmp .Lret_1033
    jmp .L1034
.L1035:
.L1034:
    mov rax, r12
    cmp rax, 74
    jne .L1037
    mov rax, 2
    jmp .Lret_1033
    jmp .L1036
.L1037:
.L1036:
    mov rax, r12
    cmp rax, 78
    jne .L1039
    mov rax, 3
    jmp .Lret_1033
    jmp .L1038
.L1039:
.L1038:
    mov rax, r12
    cmp rax, 79
    jne .L1041
    mov rax, 4
    jmp .Lret_1033
    jmp .L1040
.L1041:
.L1040:
    mov rax, r12
    cmp rax, 77
    jne .L1043
    mov rax, 5
    jmp .Lret_1033
    jmp .L1042
.L1043:
.L1042:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1046
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1046:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1045
    mov rax, 6
    jmp .Lret_1033
    jmp .L1044
.L1045:
.L1044:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1049
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1049:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1048
    mov rax, 7
    jmp .Lret_1033
    jmp .L1047
.L1048:
.L1047:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1052
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1052:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1051
    mov rax, 8
    jmp .Lret_1033
    jmp .L1050
.L1051:
.L1050:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1055
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1055:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1054
    mov rax, 9
    jmp .Lret_1033
    jmp .L1053
.L1054:
.L1053:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1058
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1058:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1057
    mov rax, 10
    jmp .Lret_1033
    jmp .L1056
.L1057:
.L1056:
    mov rax, 0
    jmp .Lret_1033
.Lret_1033:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_operando_simple
hu_operando_simple:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov r12, rcx
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1061
    mov rax, 0
    jmp .Lret_1059
    jmp .L1060
.L1061:
.L1060:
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
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jle .L1063
    mov rax, 0
    jmp .Lret_1059
    jmp .L1062
.L1063:
.L1062:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1066
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1066:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1067
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1067:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1065
    mov rax, 1
    jmp .Lret_1059
    jmp .L1064
.L1065:
.L1064:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1070
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1070:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1071
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1071:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1072
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1072:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1069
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1074
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1076
    mov rax, 0
    jmp .Lret_1059
    jmp .L1075
.L1076:
.L1075:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1079
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    sete al
    movzx rax, al
.L1079:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1080
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1080:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1078
    mov rax, 2
    jmp .Lret_1059
    jmp .L1077
.L1078:
.L1077:
    mov rax, 0
    jmp .Lret_1059
    jmp .L1073
.L1074:
.L1073:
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
    jz .L1083
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1083:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1084
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1082
    mov rax, 3
    jmp .Lret_1059
    jmp .L1081
.L1082:
.L1081:
    jmp .L1068
.L1069:
.L1068:
    mov rax, 0
    jmp .Lret_1059
.Lret_1059:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_destino
hu_em_destino:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1087
    lea rax, [rel str_299]
    push rax
    pop rcx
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
    lea rax, [rel str_300]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1086
.L1087:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1088
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1086
.L1088:
    lea rax, [rel str_301]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_302]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1086:
.Lret_1085:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_con_operando
hu_em_con_operando:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1092
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1092:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1091
    mov rax, 0
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1094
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
    jmp .L1093
.L1094:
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
.L1093:
    mov rax, r14
    cmp rax, 10
    jne .L1096
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1095
.L1096:
.L1095:
    lea rax, [rel str_303]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_304]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1090
.L1091:
    mov rax, r13
    cmp rax, 1
    jne .L1097
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1090
.L1097:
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
.L1090:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
.Lret_1089:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_cc
hu_em_cc:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    cmp rax, 64
    jne .L1100
    lea rax, [rel str_305]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1099
.L1100:
    mov rax, r12
    cmp rax, 65
    jne .L1101
    lea rax, [rel str_306]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1099
.L1101:
    mov rax, r13
    cmp rax, 1
    jne .L1102
    mov rax, r12
    cmp rax, 60
    jne .L1104
    lea rax, [rel str_307]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1103
.L1104:
    mov rax, r12
    cmp rax, 62
    jne .L1105
    lea rax, [rel str_308]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1103
.L1105:
    mov rax, r12
    cmp rax, 61
    jne .L1106
    lea rax, [rel str_309]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1103
.L1106:
    lea rax, [rel str_310]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1103:
    jmp .L1099
.L1102:
    mov rax, r12
    cmp rax, 60
    jne .L1108
    lea rax, [rel str_311]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1107
.L1108:
    mov rax, r12
    cmp rax, 62
    jne .L1109
    lea rax, [rel str_312]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1107
.L1109:
    mov rax, r12
    cmp rax, 61
    jne .L1110
    lea rax, [rel str_313]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1107
.L1110:
    lea rax, [rel str_314]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1107:
.L1099:
.Lret_1098:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 60
    jne .L1113
    mov rax, 63
    jmp .Lret_1111
    jmp .L1112
.L1113:
.L1112:
    mov rax, r12
    cmp rax, 63
    jne .L1115
    mov rax, 60
    jmp .Lret_1111
    jmp .L1114
.L1115:
.L1114:
    mov rax, r12
    cmp rax, 61
    jne .L1117
    mov rax, 62
    jmp .Lret_1111
    jmp .L1116
.L1117:
.L1116:
    mov rax, r12
    cmp rax, 62
    jne .L1119
    mov rax, 61
    jmp .Lret_1111
    jmp .L1118
.L1119:
.L1118:
    mov rax, r12
    cmp rax, 64
    jne .L1121
    mov rax, 65
    jmp .Lret_1111
    jmp .L1120
.L1121:
.L1120:
    mov rax, 64
    jmp .Lret_1111
.Lret_1111:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_set_entero
hu_em_set_entero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    lea rax, [rel str_315]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 9
    jne .L1124
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
    jmp .L1123
.L1124:
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
.L1123:
    lea rax, [rel str_316]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
.Lret_1122:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_ucomi
hu_em_ucomi:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r13
    cmp rax, 10
    jne .L1127
    lea rax, [rel str_317]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1126
.L1127:
    lea rax, [rel str_318]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1126:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1130
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1129
    lea rax, [rel str_319]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1128
.L1129:
    lea rax, [rel str_320]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1128:
.Lret_1125:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_set_flotante
hu_em_set_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jnz .L1134
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1134:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1133
    lea rax, [rel str_321]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1132
.L1133:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1136
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1135
    lea rax, [rel str_322]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1132
.L1135:
    mov rax, r12
    cmp rax, 64
    jne .L1137
    lea rax, [rel str_323]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1132
.L1137:
    lea rax, [rel str_324]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1132:
    lea rax, [rel str_325]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
.Lret_1131:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_salto_flotante
hu_em_salto_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jnz .L1141
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1140
    lea rax, [rel str_326]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1139
.L1140:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1143
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1143:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1142
    lea rax, [rel str_327]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1139
.L1142:
    mov rax, r12
    cmp rax, 64
    jne .L1144
    lea rax, [rel str_328]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_329]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1139
.L1144:
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r15, rax
    lea rax, [rel str_330]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_331]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_332]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_333]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1138
.L1139:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1138:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_mnemonico
hu_em_mnemonico:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 69
    jne .L1147
    lea rax, [rel str_334]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1147:
    mov rax, r12
    cmp rax, 70
    jne .L1148
    lea rax, [rel str_335]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1148:
    mov rax, r12
    cmp rax, 71
    jne .L1149
    lea rax, [rel str_336]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1149:
    mov rax, r12
    cmp rax, 77
    jne .L1150
    lea rax, [rel str_337]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1150:
    mov rax, r12
    cmp rax, 78
    jne .L1151
    lea rax, [rel str_338]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1151:
    mov rax, r12
    cmp rax, 79
    jne .L1152
    lea rax, [rel str_339]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1146
.L1152:
    lea rax, [rel str_340]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1146:
.Lret_1145:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_desplaza
hu_em_desplaza:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    cmp rax, 81
    jne .L1155
    lea rax, [rel str_341]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1154
.L1155:
    mov rax, r13
    cmp rax, 9
    jne .L1156
    lea rax, [rel str_342]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1154
.L1156:
    lea rax, [rel str_343]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1154:
.Lret_1153:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_division
hu_em_division:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r13
    cmp rax, 9
    jne .L1159
    lea rax, [rel str_344]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1158
.L1159:
    lea rax, [rel str_345]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1158:
    mov rax, r12
    cmp rax, 73
    jne .L1161
    lea rax, [rel str_346]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1160
.L1161:
.L1160:
.Lret_1157:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_cerrar_entero
hu_cerrar_entero:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1165
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1165:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1164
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
    jmp .Lret_1162
    jmp .L1163
.L1164:
.L1163:
    mov rax, r13
    push rax
    pop rcx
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
    jz .L1168
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1168:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1169
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1170
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1170:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1167
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1166
.L1167:
.L1166:
.Lret_1162:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_plegar_literal
hu_plegar_literal:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    cmp rax, 69
    jne .L1173
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1173:
    mov rax, r12
    cmp rax, 70
    jne .L1174
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1174:
    mov rax, r12
    cmp rax, 71
    jne .L1175
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1175:
    mov rax, r12
    cmp rax, 77
    jne .L1176
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1176:
    mov rax, r12
    cmp rax, 78
    jne .L1177
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1177:
    mov rax, r12
    cmp rax, 79
    jne .L1178
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1178:
    mov rax, r12
    cmp rax, 81
    jne .L1179
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1179:
    mov rax, r12
    cmp rax, 82
    jne .L1180
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1172
.L1180:
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1172:
.Lret_1171:
    add rsp, 8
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
    sub rsp, 40
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1184
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1184:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1183
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1186
    mov rax, 0
    jmp .Lret_1181
    jmp .L1185
.L1186:
.L1185:
    jmp .L1182
.L1183:
.L1182:
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1189
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1189:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1188
    mov rax, 0
    jmp .Lret_1181
    jmp .L1187
.L1188:
.L1187:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1192
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1192:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1191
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
    jmp .Lret_1181
    jmp .L1190
.L1191:
.L1190:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1195
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1195:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1194
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1197
    mov rax, 0
    jmp .Lret_1181
    jmp .L1196
.L1197:
.L1196:
    jmp .L1193
.L1194:
.L1193:
    mov rax, 2
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1199
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1201
    mov rax, 0
    jmp .Lret_1181
    jmp .L1200
.L1201:
.L1200:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1203
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1202
.L1203:
.L1202:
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
    jnz .L1206
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1206:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1205
    mov rax, 0
    jmp .Lret_1181
    jmp .L1204
.L1205:
.L1204:
    jmp .L1198
.L1199:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1207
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
    jmp .L1198
.L1207:
    mov rax, 0
    jmp .Lret_1181
.L1198:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1209
    mov rax, 0
    jmp .Lret_1181
    jmp .L1208
.L1209:
.L1208:
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1212
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1212:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1211
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1210
.L1211:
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
.L1210:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1215
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1215:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1214
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1217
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
    push rax
    mov rax, 64
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1216
.L1217:
    lea rax, [rel str_347]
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
    lea rax, [rel str_348]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1216:
    jmp .L1213
.L1214:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1219
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1220
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1221
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1221:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1222
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1223
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1223:
    test rax, rax
    setne al
    movzx rax, al
.L1220:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1218
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1225
    lea rax, [rel str_349]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1224
.L1225:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1226
    lea rax, [rel str_350]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1224
.L1226:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1227
    lea rax, [rel str_351]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1224
.L1227:
.L1224:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1213
.L1218:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1229
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1229:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1230
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1230:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1231
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1231:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1228
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1213
.L1228:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_352]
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
.L1213:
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
    jmp .Lret_1181
.Lret_1181:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_rapido_flotante
hu_rapido_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r14
    cmp rax, 1
    jne .L1234
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1237
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1238
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1238:
    test rax, rax
    setne al
    movzx rax, al
.L1237:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1236
    mov rax, 0
    jmp .Lret_1232
    jmp .L1235
.L1236:
.L1235:
    jmp .L1233
.L1234:
    mov rax, r14
    cmp rax, 2
    jne .L1239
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
    je .L1241
    mov rax, 0
    jmp .Lret_1232
    jmp .L1240
.L1241:
.L1240:
    jmp .L1233
.L1239:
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
    je .L1242
    mov rax, 0
    jmp .Lret_1232
    jmp .L1233
.L1242:
.L1233:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1245
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1244
    mov rax, r13
    cmp rax, 10
    jne .L1247
    lea rax, [rel str_353]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_354]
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
    jmp .L1246
.L1247:
    lea rax, [rel str_355]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_356]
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
.L1246:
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
    jmp .Lret_1232
    jmp .L1243
.L1244:
.L1243:
    mov rax, r12
    cmp rax, 69
    jne .L1249
    lea rax, [rel str_357]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1248
.L1249:
    mov rax, r12
    cmp rax, 70
    jne .L1250
    lea rax, [rel str_358]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1248
.L1250:
    mov rax, r12
    cmp rax, 71
    jne .L1251
    lea rax, [rel str_359]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1248
.L1251:
    mov rax, r12
    cmp rax, 72
    jne .L1252
    lea rax, [rel str_360]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1248
.L1252:
    lea rax, [rel str_361]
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
.L1248:
    lea rax, [rel str_362]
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
    jmp .Lret_1232
.Lret_1232:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_combinar
hu_combinar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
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
    jnz .L1256
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1256:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1255
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_363]
    push rax
    pop rcx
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
    lea rax, [rel str_364]
    push rax
    pop rcx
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
    jmp .Lret_1253
    jmp .L1254
.L1255:
.L1254:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1258
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1260
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1259
.L1260:
.L1259:
    mov rax, [rbp - 16]
    push rax
    pop rcx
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
    jmp .Lret_1253
    jmp .L1257
.L1258:
.L1257:
    lea rax, [rel str_365]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 70
    jne .L1262
    lea rax, [rel str_366]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1261
.L1262:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1264
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1263
    lea rax, [rel str_367]
    push rax
    pop rcx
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
    jmp .L1261
.L1263:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1266
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1266:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1265
    lea rax, [rel str_368]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1261
.L1265:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_369]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1261:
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
    jz .L1269
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1270
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1270:
    test rax, rax
    setne al
    movzx rax, al
.L1269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1268
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1267
.L1268:
.L1267:
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
.Lret_1253:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_combinar_flotante
hu_combinar_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1274
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1274:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1273
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    jmp .Lret_1271
    jmp .L1272
.L1273:
.L1272:
    mov rax, r12
    cmp rax, 69
    jne .L1276
    lea rax, [rel str_370]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_371]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1275
.L1276:
    mov rax, r12
    cmp rax, 71
    jne .L1277
    lea rax, [rel str_372]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_373]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1275
.L1277:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1279
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1278
    mov rax, r12
    cmp rax, 70
    jne .L1281
    lea rax, [rel str_374]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1280
.L1281:
    lea rax, [rel str_375]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1280:
    lea rax, [rel str_376]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1275
.L1278:
    lea rax, [rel str_377]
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
.L1275:
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1271:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_expr
hu_parse_expr:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_parse_or
    add rsp, 32
.Lret_1282:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_or
hu_parse_or:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
.L1284:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 75
    jne .L1285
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
    lea rax, [rel str_378]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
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
    lea rax, [rel str_379]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_380]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1284
.L1285:
.Lret_1283:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_and
hu_parse_and:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, 3
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1287:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 74
    jne .L1288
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
    lea rax, [rel str_381]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, 3
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_382]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_383]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1287
.L1288:
.Lret_1286:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_operando
hu_parse_operando:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 10
    jl .L1291
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    jmp .L1290
.L1291:
    mov rax, r12
    add rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1290:
.Lret_1289:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_binario
hu_parse_binario:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
.L1293:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jne .L1294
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
    jnz .L1297
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1297:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1298
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1299
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1299:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1296
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1295
.L1296:
.L1295:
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
    jne .L1301
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1304
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1304:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1305
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1305:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1303
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1302
.L1303:
.L1302:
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
    jmp .L1300
.L1301:
.L1300:
    jmp .L1293
.L1294:
.Lret_1292:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_unario
hu_parse_unario:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L1308
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1310
    lea rax, [rel str_384]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1309
.L1310:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1311
    lea rax, [rel str_385]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1309
.L1311:
    lea rax, [rel str_386]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1313
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1312
.L1313:
.L1312:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1315
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1314
.L1315:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L1314:
.L1309:
    jmp .Lret_1306
    jmp .L1307
.L1308:
.L1307:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 80
    jne .L1317
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_387]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1320
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1320:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1319
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1318
.L1319:
.L1318:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .Lret_1306
    jmp .L1316
.L1317:
.L1316:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 76
    jne .L1322
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_388]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1306
    jmp .L1321
.L1322:
.L1321:
    sub rsp, 32
    call hu_parse_primario
    add rsp, 32
.Lret_1306:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_primario
hu_parse_primario:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    mov rax, r12
    cmp rax, 4
    jne .L1325
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    lea rax, [rel str_389]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_lit_val]
    push rax
    pop rcx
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
    jmp .Lret_1323
    jmp .L1324
.L1325:
.L1324:
    mov rax, r12
    cmp rax, 6
    jne .L1327
    lea rax, [rel str_390]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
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
    jmp .Lret_1323
    jmp .L1326
.L1327:
.L1326:
    mov rax, r12
    cmp rax, 7
    jne .L1329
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
    lea rax, [rel str_391]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_392]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1328
.L1329:
.L1328:
    mov rax, r12
    cmp rax, 25
    jne .L1331
    lea rax, [rel str_393]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1330
.L1331:
.L1330:
    mov rax, r12
    cmp rax, 26
    jne .L1333
    lea rax, [rel str_394]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1332
.L1333:
.L1332:
    mov rax, r12
    cmp rax, 27
    jne .L1335
    lea rax, [rel str_395]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1334
.L1335:
.L1334:
    mov rax, r12
    push rax
    pop rcx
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
    jz .L1338
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1338:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1337
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 52
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    cmp rax, 31
    jne .L1340
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_396]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1339
.L1340:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_explicito
    add rsp, 32
.L1339:
    jmp .Lret_1323
    jmp .L1336
.L1337:
.L1336:
    mov rax, r12
    cmp rax, 36
    jne .L1342
    sub rsp, 32
    call hu_parse_dir
    add rsp, 32
    jmp .Lret_1323
    jmp .L1341
.L1342:
.L1341:
    mov rax, r12
    cmp rax, 5
    jne .L1344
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
    lea rax, [rel str_397]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_398]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1343
.L1344:
.L1343:
    mov rax, r12
    cmp rax, 52
    jne .L1346
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1323
    jmp .L1345
.L1346:
.L1345:
    mov rax, r12
    cmp rax, 3
    jne .L1348
    sub rsp, 32
    call hu_parse_nombre
    add rsp, 32
    jmp .Lret_1323
    jmp .L1347
.L1348:
.L1347:
    lea rax, [rel str_399]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_1323:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_dir
hu_parse_dir:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 52
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1352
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
.L1352:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1351
    lea rax, [rel str_400]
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
    jmp .L1350
.L1351:
.L1350:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1354
    lea rax, [rel str_401]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_402]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1353
.L1354:
    lea rax, [rel str_403]
    push rax
    pop rcx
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
    lea rax, [rel str_404]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1353:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.Lret_1349:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_nombre
hu_parse_nombre:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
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
    jne .L1357
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_modulo
    add rsp, 32
    jmp .Lret_1355
    jmp .L1356
.L1357:
.L1356:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1359
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_funcion
    add rsp, 32
    jmp .Lret_1355
    jmp .L1358
.L1359:
.L1358:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L1361
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_elemento
    add rsp, 32
    jmp .Lret_1355
    jmp .L1360
.L1361:
.L1360:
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1363
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1365
    lea rax, [rel str_405]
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
    jmp .L1364
.L1365:
.L1364:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1367
    lea rax, [rel str_406]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1366
.L1367:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_407]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_408]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1366:
    jmp .Lret_1355
    jmp .L1362
.L1363:
.L1362:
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1369
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1371
    lea rax, [rel str_409]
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
    jmp .L1370
.L1371:
.L1370:
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_410]
    push rax
    pop rcx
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
    lea rax, [rel str_411]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 8]
    mov qword [rel glob_tipo_expr], rax
    jmp .Lret_1355
    jmp .L1368
.L1369:
.L1368:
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
    jz .L1373
    lea rax, [rel str_412]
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
    jmp .L1372
.L1373:
.L1372:
    lea rax, [rel str_413]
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
.Lret_1355:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_pop_arg
hu_em_pop_arg:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1376
    mov rax, r12
    cmp rax, 0
    jne .L1378
    lea rax, [rel str_414]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1377
.L1378:
    mov rax, r12
    cmp rax, 1
    jne .L1379
    lea rax, [rel str_415]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1377
.L1379:
    mov rax, r12
    cmp rax, 2
    jne .L1380
    lea rax, [rel str_416]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1377
.L1380:
    lea rax, [rel str_417]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1377:
    jmp .L1375
.L1376:
    mov rax, r12
    cmp rax, 0
    jne .L1382
    lea rax, [rel str_418]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1381
.L1382:
    mov rax, r12
    cmp rax, 1
    jne .L1383
    lea rax, [rel str_419]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1381
.L1383:
    mov rax, r12
    cmp rax, 2
    jne .L1384
    lea rax, [rel str_420]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1381
.L1384:
    lea rax, [rel str_421]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1381:
.L1375:
.Lret_1374:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_llamada_funcion
hu_parse_llamada_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1387
    lea rax, [rel str_422]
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
    jmp .L1386
.L1387:
.L1386:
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
    je .L1389
    lea rax, [rel str_423]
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
    jmp .L1388
.L1389:
.L1388:
    mov rax, 0
    mov r15, rax
.L1390:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1392
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1392:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1391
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1394
    lea rax, [rel str_424]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1393
.L1394:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1395
    lea rax, [rel str_425]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1393
.L1395:
.L1393:
    lea rax, [rel str_426]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add r15, 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1397
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1396
.L1397:
.L1396:
    jmp .L1390
.L1391:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    mov [rbp - 8], rax
.L1398:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1399
    sub qword [rbp - 8], 1
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1398
.L1399:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_427]
    push rax
    pop rcx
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
.Lret_1385:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_base
hu_em_base:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1402
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1404
    lea rax, [rel str_428]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_429]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1400
    jmp .L1403
.L1404:
.L1403:
    lea rax, [rel str_430]
    push rax
    pop rcx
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
    jmp .Lret_1400
    jmp .L1401
.L1402:
.L1401:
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1406
    lea rax, [rel str_431]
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
    jmp .L1405
.L1406:
.L1405:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1408
    lea rax, [rel str_432]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1407
.L1408:
    lea rax, [rel str_433]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1407:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_434]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1410
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1400
    jmp .L1409
.L1410:
.L1409:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1400
.Lret_1400:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tipo_elemento
hu_tipo_elemento:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1413
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1415
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1411
    jmp .L1414
.L1415:
.L1414:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1411
    jmp .L1412
.L1413:
.L1412:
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1417
    lea rax, [rel str_435]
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
    jmp .L1416
.L1417:
.L1416:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1419
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1411
    jmp .L1418
.L1419:
.L1418:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1411
.Lret_1411:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_elemento
hu_parse_elemento:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    push rax
    pop rcx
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
    lea rax, [rel str_436]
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
    lea rax, [rel str_437]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_438]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1420:
    add rsp, 8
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
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1423
    sub rsp, 32
    call hu_comparacion_unica
    add rsp, 32
    mov r13, rax
    mov rax, r13
    cmp rax, 0
    je .L1425
    mov rax, 8
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    mov rax, [rel glob_lit_val]
    mov r15, rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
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
    call hu_salto_comparando
    add rsp, 32
    jmp .Lret_1421
    jmp .L1424
.L1425:
.L1424:
    jmp .L1422
.L1423:
.L1422:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_439]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1421:
    add rsp, 8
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
    sub rsp, 24
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    mov rax, 0
    mov r13, rax
    mov rax, 0
    mov r14, rax
.L1427:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1429
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1428
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r15
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1432
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1432:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1431
    add r13, 1
    jmp .L1430
.L1431:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1434
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1434:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1433
    sub r13, 1
    jmp .L1430
.L1433:
    mov rax, r13
    cmp rax, 0
    jne .L1435
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1438
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1438:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1437
    mov rax, 0
    jmp .Lret_1426
    jmp .L1436
.L1437:
.L1436:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1441
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1440
    mov rax, r14
    cmp rax, 0
    je .L1443
    mov rax, 0
    jmp .Lret_1426
    jmp .L1442
.L1443:
.L1442:
    mov rax, r15
    mov r14, rax
    jmp .L1439
.L1440:
.L1439:
    jmp .L1430
.L1435:
.L1430:
    add r12, 1
    jmp .L1427
.L1428:
    mov rax, r14
    jmp .Lret_1426
.Lret_1426:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_salto_si_falso
hu_em_salto_si_falso:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    lea rax, [rel str_440]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 9
    jne .L1446
    mov rax, r12
    push rax
    pop rcx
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
    jmp .L1445
.L1446:
    mov rax, r12
    push rax
    pop rcx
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
.L1445:
    lea rax, [rel str_441]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1444:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_salto_comparando
hu_salto_comparando:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 56
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    mov rax, 7
    push rax
    pop rcx
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1450
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1450:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1451
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1451:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1452
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1452:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1453
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1453:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1449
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
    lea rax, [rel str_442]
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
    jmp .Lret_1447
    jmp .L1448
.L1449:
.L1448:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1456
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1455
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1458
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
    lea rax, [rel str_443]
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
    jmp .Lret_1447
    jmp .L1457
.L1458:
.L1457:
    jmp .L1454
.L1455:
.L1454:
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    mov rax, 8
    push rax
    pop rcx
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1460
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1462
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1461
.L1462:
.L1461:
    mov rax, [rbp - 40]
    push rax
    pop rcx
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
    jmp .Lret_1447
    jmp .L1459
.L1460:
.L1459:
    lea rax, [rel str_444]
    push rax
    pop rcx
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
.Lret_1447:
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_bloque
hu_parse_bloque:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_dif]
    mov r12, rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
.L1464:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1466
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1466:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1465
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
    jmp .L1464
.L1465:
    mov rax, 2
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1468
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    jmp .L1467
.L1468:
.L1467:
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
.Lret_1463:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_diferidos
hu_emitir_diferidos:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, [rel glob_num_dif]
    mov r13, rax
.L1470:
    mov rax, r13
    cmp rax, r12
    jle .L1471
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
    jne .L1473
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1472
.L1473:
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
.L1472:
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1470
.L1471:
.Lret_1469:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_al_salir
hu_parse_al_salir:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1476
    lea rax, [rel str_445]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1475
.L1476:
.L1475:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 0
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L1478
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    je .L1480
    lea rax, [rel str_446]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1479
.L1480:
.L1479:
    jmp .L1477
.L1478:
.L1477:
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
    mov rax, 0
    mov r13, rax
    mov rax, 1
    mov r14, rax
.L1481:
    mov rax, r14
    cmp rax, 1
    jne .L1482
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    jne .L1484
    lea rax, [rel str_447]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1483
.L1484:
.L1483:
    sub rsp, 32
    call hu_validar_diferido
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1486
    add r13, 1
    jmp .L1485
.L1486:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L1487
    sub r13, 1
    mov rax, r13
    cmp rax, 0
    jne .L1489
    mov rax, 0
    mov r14, rax
    jmp .L1488
.L1489:
.L1488:
    jmp .L1485
.L1487:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1491
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1491:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1490
    mov rax, 0
    mov r14, rax
    jmp .L1485
.L1490:
.L1485:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1481
.L1482:
.Lret_1474:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_validar_diferido
hu_validar_diferido:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1495
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1495:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1496
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1496:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1494
    lea rax, [rel str_448]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1493
.L1494:
.L1493:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1499
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1499:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1500
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1500:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1498
    lea rax, [rel str_449]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1497
.L1498:
.L1497:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1503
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
    lea rax, [rel str_450]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1503:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1502
    lea rax, [rel str_451]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1501
.L1502:
.L1501:
.Lret_1492:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_si
hu_parse_si:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    mov rax, 1
    mov r13, rax
.L1505:
    mov rax, r13
    cmp rax, 1
    jne .L1506
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_452]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    lea rax, [rel str_453]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_454]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 19
    jne .L1508
    mov rax, 1
    mov r13, rax
    jmp .L1507
.L1508:
    mov rax, 0
    mov r13, rax
.L1507:
    jmp .L1505
.L1506:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 20
    jne .L1510
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1509
.L1510:
.L1509:
    lea rax, [rel str_455]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_456]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1504:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_etiqueta
hu_em_etiqueta:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    lea rax, [rel str_457]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_458]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1511:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_salto
hu_em_salto:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_459]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1512:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_mientras
hu_parse_mientras:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jl .L1515
    lea rax, [rel str_460]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1514
.L1515:
.L1514:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_461]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    sub qword [rel glob_prof_bucle], 1
.Lret_1513:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_cmp_limite
hu_em_cmp_limite:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1518
    lea rax, [rel str_462]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_463]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1517
.L1518:
    lea rax, [rel str_464]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_465]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1517:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1520
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1519
.L1520:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1521
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1519
.L1521:
    lea rax, [rel str_466]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_467]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1519:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1516:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_guarda_local
hu_em_guarda_local:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1524
    lea rax, [rel str_468]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_469]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1523
.L1524:
    lea rax, [rel str_470]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_471]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1523:
.Lret_1522:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_para
hu_parse_para:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 72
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
    jnz .L1528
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
    lea rax, [rel str_472]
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
.L1528:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1527
    lea rax, [rel str_473]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1526
.L1527:
.L1526:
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
    jne .L1530
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1529
.L1530:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 94
    je .L1531
    lea rax, [rel str_474]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1529
.L1531:
.L1529:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_475]
    push rax
    pop rcx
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
    jz .L1534
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1534:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1535
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1535:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1536
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1537
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1537:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1533
    mov rax, 1
    mov qword [rbp - 24], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1532
.L1533:
.L1532:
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
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1540
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1540:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1541
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1541:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1539
    mov rax, 0
    mov qword [rbp - 40], rax
    jmp .L1538
.L1539:
.L1538:
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 40]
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
    mov [rbp - 48], rax
    mov rax, 1
    neg rax
    mov [rbp - 56], rax
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1543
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
    mov qword [rbp - 56], rax
    mov rax, [rbp - 56]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    jmp .L1542
.L1543:
.L1542:
    lea rax, [rel str_476]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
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
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
.Lret_1525:
    add rsp, 72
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
    sub rsp, 40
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
    jne .L1546
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1545
.L1546:
.L1545:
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
    mov rax, r15
    cmp rax, 1
    jne .L1548
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1550
    lea rax, [rel str_477]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1549
.L1550:
    lea rax, [rel str_478]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1549:
    jmp .L1547
.L1548:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1552
    lea rax, [rel str_479]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1551
.L1552:
    lea rax, [rel str_480]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1551:
.L1547:
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1554
    lea rax, [rel str_481]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1553
.L1554:
.L1553:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, r15
    cmp rax, 1
    jne .L1556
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
    jne .L1558
    lea rax, [rel str_482]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1557
.L1558:
    lea rax, [rel str_483]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1557:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    lea rax, [rel str_484]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1555
.L1556:
    mov rax, r12
    push rax
    pop rcx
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
    jne .L1560
    lea rax, [rel str_485]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1559
.L1560:
    lea rax, [rel str_486]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1559:
.L1555:
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
.Lret_1544:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_inc_local
hu_em_inc_local:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1563
    lea rax, [rel str_487]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1562
.L1563:
    lea rax, [rel str_488]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_489]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1562:
.Lret_1561:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_declaracion
hu_parse_declaracion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
    mov rax, 0
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L1566
    mov rax, 1
    mov r12, rax
    jmp .L1565
.L1566:
.L1565:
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    jz .L1569
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1569:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1570
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    setne al
    movzx rax, al
.L1570:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1568
    lea rax, [rel str_490]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1567
.L1568:
.L1567:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1572
    mov rax, r15
    cmp rax, 1
    jne .L1574
    lea rax, [rel str_491]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1573
.L1574:
.L1573:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1576
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1578
    lea rax, [rel str_492]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1577
.L1578:
    lea rax, [rel str_493]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1577:
    lea rax, [rel str_494]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_495]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1575
.L1576:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
.L1575:
    jmp .L1571
.L1572:
.L1571:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1564:
    add rsp, 24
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
    sub rsp, 8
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r15, rax
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1581
    mov rax, 66
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1580
.L1581:
.L1580:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1584
    mov rax, r15
    cmp rax, 66
    setne al
    movzx rax, al
.L1584:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1585
    mov rax, r15
    cmp rax, 67
    setne al
    movzx rax, al
.L1585:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1586
    mov rax, r15
    cmp rax, 68
    setne al
    movzx rax, al
.L1586:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1587
    mov rax, r15
    cmp rax, 84
    setne al
    movzx rax, al
.L1587:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1588
    mov rax, r15
    cmp rax, 85
    setne al
    movzx rax, al
.L1588:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1583
    lea rax, [rel str_496]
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
    jmp .L1582
.L1583:
.L1582:
    lea rax, [rel str_497]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, r15
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1591
    mov rax, r15
    cmp rax, 91
    sete al
    movzx rax, al
.L1591:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1590
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1589
.L1590:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1589:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    cmp rax, 66
    je .L1593
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1595
    lea rax, [rel str_498]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1594
.L1595:
    lea rax, [rel str_499]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1594:
    jmp .L1592
.L1593:
.L1592:
    lea rax, [rel str_500]
    push rax
    pop rcx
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
    lea rax, [rel str_501]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    lea rax, [rel str_502]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    cmp rax, 66
    je .L1597
    mov rax, r15
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1596
.L1597:
.L1596:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
.Lret_1579:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_operar_elemento
hu_operar_elemento:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov r14, rax
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_503]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1600
    mov rax, r14
    cmp rax, 69
    jne .L1602
    lea rax, [rel str_504]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1601
.L1602:
    mov rax, r14
    cmp rax, 70
    jne .L1603
    lea rax, [rel str_505]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1601
.L1603:
    mov rax, r14
    cmp rax, 71
    jne .L1604
    lea rax, [rel str_506]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1601
.L1604:
    lea rax, [rel str_507]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1601:
    lea rax, [rel str_508]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1598
    jmp .L1599
.L1600:
.L1599:
    lea rax, [rel str_509]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1607
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L1607:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1606
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1605
.L1606:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1609
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L1609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1608
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_510]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1608:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_511]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1605:
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    lea rax, [rel str_512]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1598:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_es_asignacion
hu_es_asignacion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1613
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L1613:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1614
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L1614:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1612
    mov rax, 1
    jmp .Lret_1610
    jmp .L1611
.L1612:
.L1611:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1617
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L1617:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1616
    mov rax, 1
    jmp .Lret_1610
    jmp .L1615
.L1616:
.L1615:
    mov rax, 0
    jmp .Lret_1610
.Lret_1610:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_operador_de
hu_operador_de:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 67
    jne .L1620
    mov rax, 69
    jmp .Lret_1618
    jmp .L1619
.L1620:
.L1619:
    mov rax, r12
    cmp rax, 68
    jne .L1622
    mov rax, 70
    jmp .Lret_1618
    jmp .L1621
.L1622:
.L1621:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1625
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L1625:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1624
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_1618
    jmp .L1623
.L1624:
.L1623:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1628
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L1628:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1627
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_1618
    jmp .L1626
.L1627:
.L1626:
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
    jmp .Lret_1618
.Lret_1618:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_asignacion
hu_parse_asignacion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 40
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
    mov rax, 0
    mov r15, rax
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1631
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1633
    lea rax, [rel str_513]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1632
.L1633:
.L1632:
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
    jmp .L1630
.L1631:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1635
    lea rax, [rel str_514]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1634
.L1635:
.L1634:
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
.L1630:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1637
    lea rax, [rel str_515]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1636
.L1637:
.L1636:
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
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1639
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
    jmp .L1638
.L1639:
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
.L1638:
.Lret_1629:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_sobre_destino
hu_em_sobre_destino:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, r14
    cmp rax, 66
    jne .L1642
    lea rax, [rel str_516]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1641
.L1642:
    mov rax, r14
    cmp rax, 67
    jne .L1643
    lea rax, [rel str_517]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1641
.L1643:
    mov rax, r14
    cmp rax, 68
    jne .L1644
    lea rax, [rel str_518]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1641
.L1644:
    mov rax, r14
    cmp rax, 87
    jne .L1645
    lea rax, [rel str_519]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1641
.L1645:
    mov rax, r14
    cmp rax, 88
    jne .L1646
    lea rax, [rel str_520]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1641
.L1646:
    lea rax, [rel str_521]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1641:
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1648
    lea rax, [rel str_522]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1647
.L1648:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1649
    lea rax, [rel str_523]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1647
.L1649:
.L1647:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    lea rax, [rel str_524]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1640:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_lee_destino
hu_em_lee_destino:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 24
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
    je .L1652
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1654
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1653
.L1654:
.L1653:
    jmp .L1651
.L1652:
.L1651:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1656
    lea rax, [rel str_525]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1655
.L1656:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
.L1655:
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
.Lret_1650:
    add rsp, 24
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
    sub rsp, 24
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
    jnz .L1660
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L1660:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1661
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1662
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L1662:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1663
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1664
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L1664:
    test rax, rax
    setne al
    movzx rax, al
.L1663:
    test rax, rax
    setne al
    movzx rax, al
.L1661:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1659
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1658
.L1659:
.L1658:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1667
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1667:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1668
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1668:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1669
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L1669:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1670
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1670:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1671
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1671:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1666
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
    push rax
    pop rcx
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
    jmp .Lret_1657
    jmp .L1665
.L1666:
.L1665:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r14
    cmp rax, 66
    je .L1673
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1672
.L1673:
.L1672:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1676
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L1676:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1675
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1674
.L1675:
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1674:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1679
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1679:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1678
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
    lea rax, [rel str_526]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1657
    jmp .L1677
.L1678:
.L1677:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov [rbp - 16], rax
    lea rax, [rel str_527]
    push rax
    pop rcx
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
    jnz .L1682
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L1682:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1681
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1680
.L1681:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1684
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L1684:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1683
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_528]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1680
.L1683:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_529]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1680:
    mov rax, r15
    push rax
    pop rcx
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
    lea rax, [rel str_530]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1657:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_asignar_flotante
hu_asignar_flotante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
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
    jz .L1688
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L1688:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1689
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L1689:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1690
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L1690:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1691
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L1691:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1687
    lea rax, [rel str_531]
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
    jmp .L1686
.L1687:
.L1686:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1694
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L1694:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1693
    mov rax, r14
    cmp rax, 67
    jne .L1696
    lea rax, [rel str_532]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1695
.L1696:
    lea rax, [rel str_533]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1695:
    lea rax, [rel str_534]
    push rax
    pop rcx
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
    jmp .L1692
.L1693:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1698
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L1698:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1697
    lea rax, [rel str_535]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_536]
    push rax
    pop rcx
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
    cmp rax, 68
    jne .L1700
    lea rax, [rel str_537]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1699
.L1700:
    lea rax, [rel str_538]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1699:
    lea rax, [rel str_539]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1692
.L1697:
.L1692:
    lea rax, [rel str_540]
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
    lea rax, [rel str_541]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1685:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_retorno
hu_parse_retorno:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    je .L1703
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L1702
.L1703:
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1704
    lea rax, [rel str_542]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1702
.L1704:
.L1702:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L1706
    sub rsp, 32
    call hu_diferidos_al_retornar
    add rsp, 32
    jmp .L1705
.L1706:
.L1705:
    lea rax, [rel str_543]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_func_etq]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1701:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1709
    lea rax, [rel str_544]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1708
.L1709:
    lea rax, [rel str_545]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1708:
    mov rax, 0
    push rax
    pop rcx
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1711
    lea rax, [rel str_546]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1710
.L1711:
    lea rax, [rel str_547]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1710:
.Lret_1707:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_sentencia
hu_parse_sentencia:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    lea rax, [rel str_548]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1714
    sub rsp, 32
    call hu_parse_al_salir
    add rsp, 32
    jmp .Lret_1712
    jmp .L1713
.L1714:
.L1713:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1718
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
.L1718:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1717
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
    jz .L1721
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
.L1721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1720
    lea rax, [rel str_549]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1719
.L1720:
.L1719:
    jmp .L1716
.L1717:
.L1716:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1724
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1724:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1723
    sub rsp, 32
    call hu_parse_declaracion
    add rsp, 32
    jmp .Lret_1712
    jmp .L1722
.L1723:
.L1722:
    mov rax, r12
    cmp rax, 18
    jne .L1726
    sub rsp, 32
    call hu_parse_si
    add rsp, 32
    jmp .Lret_1712
    jmp .L1725
.L1726:
.L1725:
    mov rax, r12
    cmp rax, 21
    jne .L1728
    sub rsp, 32
    call hu_parse_mientras
    add rsp, 32
    jmp .Lret_1712
    jmp .L1727
.L1728:
.L1727:
    mov rax, r12
    cmp rax, 38
    jne .L1730
    sub rsp, 32
    call hu_parse_para
    add rsp, 32
    jmp .Lret_1712
    jmp .L1729
.L1730:
.L1729:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1733
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1733:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1732
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L1735
    mov rax, r12
    cmp rax, 22
    jne .L1737
    lea rax, [rel str_550]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1736
.L1737:
.L1736:
    lea rax, [rel str_551]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1734
.L1735:
.L1734:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_dif]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    mov rax, r12
    cmp rax, 22
    jne .L1739
    lea rax, [rel str_552]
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
    jmp .L1738
.L1739:
    lea rax, [rel str_553]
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
.L1738:
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_1712
    jmp .L1731
.L1732:
.L1731:
    mov rax, r12
    cmp rax, 24
    jne .L1741
    sub rsp, 32
    call hu_parse_retorno
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_1712
    jmp .L1740
.L1741:
.L1740:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1744
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 54
    sete al
    movzx rax, al
.L1744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1743
    sub rsp, 32
    call hu_parse_asigna_elemento
    add rsp, 32
    jmp .Lret_1712
    jmp .L1742
.L1743:
.L1742:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1747
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1747:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1746
    sub rsp, 32
    call hu_parse_asignacion
    add rsp, 32
    jmp .Lret_1712
    jmp .L1745
.L1746:
.L1745:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1712:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_preescanear_funcion
hu_preescanear_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 40
    mov r12, rcx
    mov r13, rdx
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    mov rax, 0
    mov r14, rax
    mov rax, 0
    mov r15, rax
    mov rax, r12
    mov [rbp - 8], rax
.L1749:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L1750
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L1753
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L1753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1754
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L1754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1752
    mov rax, [rel glob_num_dir]
    cmp rax, 128
    jge .L1756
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
    jmp .L1755
.L1756:
.L1755:
    jmp .L1751
.L1752:
.L1751:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1759
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L1759:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1758
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L1757
.L1758:
.L1757:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1762
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L1762:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1761
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L1760
.L1761:
.L1760:
    add qword [rbp - 8], 1
    jmp .L1749
.L1750:
    mov rax, r12
    mov qword [rbp - 8], rax
.L1763:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1765
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L1765:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1764
    add qword [rbp - 8], 1
    jmp .L1763
.L1764:
.L1766:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1768
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L1768:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1767
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1771
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L1771:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1770
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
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
    jne .L1773
    add r15, 1
    jmp .L1772
.L1773:
    add r14, 8
.L1772:
    jmp .L1769
.L1770:
.L1769:
    add qword [rbp - 8], 1
    jmp .L1766
.L1767:
.L1774:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L1775
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1778
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L1778:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1777
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L1779:
    mov rax, [rbp - 16]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1781
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L1781:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1780
    mov rax, 1
    mov qword [rbp - 24], rax
    add qword [rbp - 16], 1
    jmp .L1779
.L1780:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov [rbp - 32], rax
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1783
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L1782
.L1783:
.L1782:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1786
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L1786:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1785
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    pop rcx
    imul rax, rcx
    push rax
    pop rcx
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    add r14, rax
    jmp .L1784
.L1785:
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
    jne .L1787
    add r15, 1
    jmp .L1784
.L1787:
    add r14, 8
.L1784:
    jmp .L1776
.L1777:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L1788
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
    jne .L1790
    add r15, 1
    jmp .L1789
.L1790:
    add r14, 8
.L1789:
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
    jne .L1792
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1795
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L1795:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1794
    add r15, 1
    jmp .L1793
.L1794:
    add r14, 8
.L1793:
    jmp .L1791
.L1792:
.L1791:
    jmp .L1776
.L1788:
.L1776:
    add qword [rbp - 8], 1
    jmp .L1774
.L1775:
    mov rax, r14
    jmp .Lret_1748
.Lret_1748:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_redondear8
hu_redondear8:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 8
    jge .L1798
    mov rax, 8
    jmp .Lret_1796
    jmp .L1797
.L1798:
.L1797:
    mov rax, r12
    add rax, 7
    push rax
    mov rax, 8
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    shl rax, 3
    jmp .Lret_1796
.Lret_1796:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_cabe_en_registro
hu_cabe_en_registro:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1802
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L1802:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1803
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1801
    mov rax, 0
    jmp .Lret_1799
    jmp .L1800
.L1801:
.L1800:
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
    jz .L1805
    mov rax, 0
    jmp .Lret_1799
    jmp .L1804
.L1805:
.L1804:
    mov rax, 1
    jmp .Lret_1799
.Lret_1799:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_limite_es_constante
hu_limite_es_constante:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1808
    mov rax, 0
    jmp .Lret_1806
    jmp .L1807
.L1808:
.L1807:
.L1809:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1811
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L1811:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1812
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L1812:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1810
    add r12, 1
    jmp .L1809
.L1810:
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
    jz .L1815
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L1815:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1816
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1816:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1817
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1817:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1814
    mov rax, 1
    jmp .Lret_1806
    jmp .L1813
.L1814:
.L1813:
    mov rax, 0
    jmp .Lret_1806
.Lret_1806:
    add rsp, 8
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
    sub rsp, 72
    mov r12, rcx
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    sub rsp, 32
    call hu_avanzar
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
    mov r15, rax
    mov rax, 0
    mov [rbp - 8], rax
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1820
    mov rax, 4
    mov qword [rbp - 8], rax
    jmp .L1819
.L1820:
.L1819:
    mov rax, 1
    add rax, [rbp - 8]
    push rax
    mov rax, 2
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, r15
    cmp rax, 0
    jle .L1822
    mov rax, r15
    add rax, 15
    push rax
    mov rax, 16
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    imul rax, 16
    mov qword [rbp - 24], rax
    mov rax, [rbp - 16]
    cmp rax, 1
    jne .L1824
    add qword [rbp - 24], 8
    jmp .L1823
.L1824:
.L1823:
    jmp .L1821
.L1822:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1826
    mov rax, [rbp - 16]
    cmp rax, 1
    sete al
    movzx rax, al
.L1826:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1825
    mov rax, 8
    mov qword [rbp - 24], rax
    jmp .L1821
.L1825:
.L1821:
    lea rax, [rel str_554]
    push rax
    pop rcx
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
    lea rax, [rel str_555]
    push rax
    pop rcx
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
    lea rax, [rel str_556]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 8]
    cmp rax, 4
    jne .L1828
    lea rax, [rel str_557]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1827
.L1828:
.L1827:
    lea rax, [rel str_558]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1830
    lea rax, [rel str_559]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1829
.L1830:
.L1829:
    mov rax, 52
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 0
    mov [rbp - 32], rax
.L1831:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1833
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1833:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1832
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rbp - 40]
    push rax
    mov rax, [rbp - 48]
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
    mov [rbp - 56], rax
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 64], rax
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1835
    lea rax, [rel str_560]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_561]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1834
.L1835:
    lea rax, [rel str_562]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 56]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_563]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1834:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1837
    mov rax, [rbp - 32]
    cmp rax, 0
    jne .L1839
    lea rax, [rel str_564]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1838
.L1839:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1840
    lea rax, [rel str_565]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1838
.L1840:
    mov rax, [rbp - 32]
    cmp rax, 2
    jne .L1841
    lea rax, [rel str_566]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1838
.L1841:
    lea rax, [rel str_567]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1838:
    jmp .L1836
.L1837:
    mov rax, [rbp - 32]
    cmp rax, 0
    jne .L1843
    lea rax, [rel str_568]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1842
.L1843:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1844
    lea rax, [rel str_569]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1842
.L1844:
    mov rax, [rbp - 32]
    cmp rax, 2
    jne .L1845
    lea rax, [rel str_570]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1842
.L1845:
    lea rax, [rel str_571]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1842:
.L1836:
    add qword [rbp - 32], 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1847
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1846
.L1847:
.L1846:
    jmp .L1831
.L1832:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 83
    jne .L1849
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    jmp .L1848
.L1849:
.L1848:
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_572]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_func_etq]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_573]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1851
    lea rax, [rel str_574]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1850
.L1851:
.L1850:
    mov rax, [rbp - 8]
    cmp rax, 4
    jne .L1853
    lea rax, [rel str_575]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1852
.L1853:
.L1852:
    lea rax, [rel str_576]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1818:
    add rsp, 72
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_runtime_mate
hu_emitir_runtime_mate:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L1856
    lea rax, [rel str_577]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1855
.L1856:
.L1855:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L1858
    lea rax, [rel str_578]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1857
.L1858:
.L1857:
.Lret_1854:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L1861
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1863
    lea rax, [rel str_579]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1862
.L1863:
    lea rax, [rel str_580]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1862:
    jmp .L1860
.L1861:
.L1860:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L1865
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1867
    lea rax, [rel str_581]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1866
.L1867:
    lea rax, [rel str_582]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1866:
    jmp .L1864
.L1865:
.L1864:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L1869
    lea rax, [rel str_583]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1868
.L1869:
.L1868:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L1871
    lea rax, [rel str_584]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1870
.L1871:
.L1870:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L1873
    lea rax, [rel str_585]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1872
.L1873:
.L1872:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L1875
    lea rax, [rel str_586]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1874
.L1875:
.L1874:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L1877
    lea rax, [rel str_587]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1876
.L1877:
.L1876:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L1879
    lea rax, [rel str_588]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1878
.L1879:
.L1878:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L1881
    lea rax, [rel str_589]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1880
.L1881:
.L1880:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L1883
    lea rax, [rel str_590]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1882
.L1883:
.L1882:
.Lret_1859:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_runtime_y_datos
hu_emitir_runtime_y_datos:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 88
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1886
    mov rax, 0
    mov r12, rax
    mov rax, 0
    mov r13, rax
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1889
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L1889:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1890
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L1890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1891
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L1891:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1888
    mov rax, 1
    mov r12, rax
    lea rax, [rel str_591]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1887
.L1888:
.L1887:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1894
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L1894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1895
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L1895:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1896
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L1896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1897
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L1897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1893
    mov rax, 1
    mov r13, rax
    lea rax, [rel str_592]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1892
.L1893:
.L1892:
    lea rax, [rel str_593]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 1
    jne .L1899
    lea rax, [rel str_594]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1898
.L1899:
.L1898:
    mov rax, r13
    cmp rax, 1
    jne .L1901
    lea rax, [rel str_595]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1900
.L1901:
.L1900:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L1903
    lea rax, [rel str_596]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1902
.L1903:
.L1902:
    lea rax, [rel str_597]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1885
.L1886:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L1905
    lea rax, [rel str_598]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1907
    lea rax, [rel str_599]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1906
.L1907:
.L1906:
    lea rax, [rel str_600]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1904
.L1905:
    lea rax, [rel str_601]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1909
    lea rax, [rel str_602]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1908
.L1909:
.L1908:
    lea rax, [rel str_603]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1904:
.L1885:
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
    jnz .L1912
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L1912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1911
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1914
    lea rax, [rel str_604]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1913
.L1914:
    lea rax, [rel str_605]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1913:
    jmp .L1910
.L1911:
.L1910:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L1916
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1918
    lea rax, [rel str_606]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1917
.L1918:
    lea rax, [rel str_607]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1917:
    jmp .L1915
.L1916:
.L1915:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L1920
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1922
    lea rax, [rel str_608]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1921
.L1922:
    lea rax, [rel str_609]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1921:
    jmp .L1919
.L1920:
.L1919:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L1924
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1926
    lea rax, [rel str_610]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_611]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1925
.L1926:
    lea rax, [rel str_612]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1925:
    jmp .L1923
.L1924:
.L1923:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L1928
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1930
    lea rax, [rel str_613]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1929
.L1930:
    lea rax, [rel str_614]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1929:
    jmp .L1927
.L1928:
.L1927:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L1932
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1934
    lea rax, [rel str_615]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1933
.L1934:
    lea rax, [rel str_616]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1933:
    jmp .L1931
.L1932:
.L1931:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1936
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1938
    lea rax, [rel str_617]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1937
.L1938:
    lea rax, [rel str_618]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1937:
    jmp .L1935
.L1936:
.L1935:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L1940
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1942
    lea rax, [rel str_619]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1941
.L1942:
    lea rax, [rel str_620]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1941:
    jmp .L1939
.L1940:
.L1939:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L1944
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1946
    lea rax, [rel str_621]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1945
.L1946:
    lea rax, [rel str_622]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1945:
    jmp .L1943
.L1944:
.L1943:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L1948
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1950
    lea rax, [rel str_623]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1949
.L1950:
    lea rax, [rel str_624]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1952
    lea rax, [rel str_625]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1951
.L1952:
.L1951:
    lea rax, [rel str_626]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1949:
    jmp .L1947
.L1948:
.L1947:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L1954
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1956
    lea rax, [rel str_627]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1955
.L1956:
    lea rax, [rel str_628]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1955:
    jmp .L1953
.L1954:
.L1953:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L1958
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1960
    lea rax, [rel str_629]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1959
.L1960:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1962
    lea rax, [rel str_630]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1961
.L1962:
    lea rax, [rel str_631]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1961:
    lea rax, [rel str_632]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1959:
    jmp .L1957
.L1958:
.L1957:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L1964
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1966
    lea rax, [rel str_633]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1965
.L1966:
    lea rax, [rel str_634]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L1968
    lea rax, [rel str_635]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1967
.L1968:
.L1967:
    lea rax, [rel str_636]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1965:
    jmp .L1963
.L1964:
.L1963:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L1970
    lea rax, [rel str_637]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1969
.L1970:
.L1969:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L1972
    lea rax, [rel str_638]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1971
.L1972:
.L1971:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1975
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L1975:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1974
    lea rax, [rel str_639]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1973
.L1974:
.L1973:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L1977
    lea rax, [rel str_640]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r14, rax
.L1978:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L1979
    lea rax, [rel str_641]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1981
    lea rax, [rel str_642]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1980
.L1981:
    lea rax, [rel str_643]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1980:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1983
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
    jmp .L1982
.L1983:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_644]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1982:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1985
    lea rax, [rel str_645]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1984
.L1985:
.L1984:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add r14, 1
    jmp .L1978
.L1979:
    jmp .L1976
.L1977:
.L1976:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L1987
    lea rax, [rel str_646]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r15, rax
.L1988:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L1989
    lea rax, [rel str_647]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_648]
    push rax
    pop rcx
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
.L1990:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L1991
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
    jz .L1994
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L1994:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1993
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
    jne .L1996
    mov rax, 10
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1995
.L1996:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L1997
    mov rax, 9
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1995
.L1997:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L1998
    mov rax, 0
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1995
.L1998:
    movzx eax, byte [rbp - 40]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L1995:
    jmp .L1992
.L1993:
    movzx eax, byte [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L1992:
    lea rax, [rel str_649]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add qword [rbp - 8], 1
    jmp .L1990
.L1991:
    lea rax, [rel str_650]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add r15, 1
    jmp .L1988
.L1989:
    jmp .L1986
.L1987:
.L1986:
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
.L1999:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2000
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2002
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2004
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2003
.L2004:
    add qword [rbp - 56], 1
.L2003:
    jmp .L2001
.L2002:
.L2001:
    add qword [rbp - 64], 1
    jmp .L1999
.L2000:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2006
    lea rax, [rel str_651]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov qword [rbp - 64], rax
.L2007:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2008
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2011
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2010
    lea rax, [rel str_652]
    push rax
    pop rcx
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
    jne .L2013
    lea rax, [rel str_653]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2012
.L2013:
    lea rax, [rel str_654]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2012:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L2015
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2014
.L2015:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2017
    lea rax, [rel str_655]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2016
.L2017:
.L2016:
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
    jne .L2019
    lea rax, [rel str_656]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2018
.L2019:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2020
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
    jmp .L2018
.L2020:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_657]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2018:
.L2014:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2022
    lea rax, [rel str_658]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2021
.L2022:
.L2021:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2009
.L2010:
.L2009:
    add qword [rbp - 64], 1
    jmp .L2007
.L2008:
    jmp .L2005
.L2006:
.L2005:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2024
    lea rax, [rel str_659]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2026
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2028
    lea rax, [rel str_660]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2027
.L2028:
    lea rax, [rel str_661]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2027:
    jmp .L2025
.L2026:
.L2025:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2030
    lea rax, [rel str_662]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2029
.L2030:
.L2029:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2033
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    lea rax, [rel str_663]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2031
.L2032:
.L2031:
    mov rax, 0
    mov qword [rbp - 64], rax
.L2034:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2035
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2038
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2038:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2037
    lea rax, [rel str_664]
    push rax
    pop rcx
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
    lea rax, [rel str_665]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2036
.L2037:
.L2036:
    add qword [rbp - 64], 1
    jmp .L2034
.L2035:
    jmp .L2023
.L2024:
.L2023:
.Lret_1884:
    add rsp, 88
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
    sub rsp, 40
    mov rax, 0
    mov r12, rax
.L2040:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2041
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2044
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
    lea rax, [rel str_666]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2044:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2045
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2045:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2043
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2042
.L2043:
.L2042:
    add r12, 1
    jmp .L2040
.L2041:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2047
    mov rax, 0
    mov r12, rax
.L2048:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2049
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add r12, 1
    jmp .L2048
.L2049:
    jmp .Lret_2039
    jmp .L2046
.L2047:
.L2046:
    mov rax, 1
    mov r13, rax
.L2050:
    mov rax, r13
    cmp rax, 1
    jne .L2051
    mov rax, 0
    mov r13, rax
    mov rax, 0
    mov r14, rax
.L2052:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2053
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2055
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
.L2056:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2057
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2059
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
    jz .L2062
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2062:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2061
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
    jmp .L2060
.L2061:
.L2060:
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
    jz .L2065
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2065:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2064
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, 1
    mov r13, rax
    jmp .L2063
.L2064:
.L2063:
    jmp .L2058
.L2059:
.L2058:
    add r15, 1
    jmp .L2056
.L2057:
    jmp .L2054
.L2055:
.L2054:
    add r14, 1
    jmp .L2052
.L2053:
    jmp .L2050
.L2051:
.Lret_2039:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_revisar_funcion
hu_revisar_funcion:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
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
    push rax
    pop rcx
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
.Lret_2066:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_tipo_de_firma
hu_tipo_de_firma:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2070
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2070:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2069
    mov rax, 0
    jmp .Lret_2067
    jmp .L2068
.L2069:
.L2068:
    mov rax, r13
    jmp .Lret_2067
.Lret_2067:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_compilar_programa
hu_compilar_programa:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 104
    mov rax, 0
    mov qword [rel glob_pos_asm], rax
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    mov rax, 0
    mov qword [rel glob_num_func], rax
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
    lea rax, [rel str_667]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2073
    lea rax, [rel str_668]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2072
.L2073:
.L2072:
    lea rax, [rel str_669]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r12, rax
.L2074:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    je .L2075
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 10
    jne .L2077
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 60
    push rax
    pop rcx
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
    lea rax, [rel str_670]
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
    jz .L2079
    lea rax, [rel str_671]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2078
.L2079:
.L2078:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L2081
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
    mov rax, r13
    cmp rax, 0
    jne .L2083
    lea rax, [rel str_672]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2082
.L2083:
.L2082:
    mov rax, [rel glob_cod_mods]
    push rax
    mov rax, r13
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    push rax
    mov rax, 2
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
    cmp rax, 0
    jne .L2085
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2084
.L2085:
.L2084:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2080
.L2081:
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2080:
    mov rax, 61
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2076
.L2077:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 15
    jne .L2086
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2076
.L2086:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 16
    jne .L2087
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2076
.L2087:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 14
    jne .L2088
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
    mov rax, r14
    push rax
    mov rax, r15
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
    je .L2090
    lea rax, [rel str_673]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2089
.L2090:
.L2089:
    mov rax, [rel glob_num_glob]
    cmp rax, 512
    jl .L2092
    lea rax, [rel str_674]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2091
.L2092:
.L2091:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, r15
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
    push rax
    pop rcx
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
    mov [rbp - 8], rax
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
    jne .L2094
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2096
    lea rax, [rel str_675]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2095
.L2096:
.L2095:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov [rbp - 16], rax
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2098
    mov rax, 1
    neg rax
    mov qword [rbp - 16], rax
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
    jmp .L2097
.L2098:
.L2097:
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2100
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2103
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 7
    setne al
    movzx rax, al
.L2103:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2102
    lea rax, [rel str_676]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2101
.L2102:
.L2101:
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2099
.L2100:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2105
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2104
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 16]
    mov qword [rbp - 8], rax
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    jne .L2107
    mov rax, [rbp - 8]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2106
.L2107:
.L2106:
    jmp .L2099
.L2104:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2108
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2099
.L2108:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2110
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 27
    setne al
    movzx rax, al
.L2110:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2109
    lea rax, [rel str_677]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2099
.L2109:
.L2099:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2093
.L2094:
.L2093:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add qword [rel glob_num_glob], 1
    mov rax, 0
    mov r12, rax
    jmp .L2076
.L2088:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    jne .L2111
    mov rax, [rel glob_idx_tok]
    mov [rbp - 24], rax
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
    mov [rbp - 32], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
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
    je .L2113
    lea rax, [rel str_678]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2112
.L2113:
.L2112:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2115
    lea rax, [rel str_679]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2114
.L2115:
.L2114:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    je .L2117
    lea rax, [rel str_680]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2116
.L2117:
.L2116:
    mov rax, 0
    mov [rbp - 48], rax
.L2118:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2120
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2121
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
.L2121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2119
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L2123
    mov rax, [rbp - 48]
    cmp rax, 4
    jge .L2125
    mov rax, [rel glob_num_func]
    shl rax, 2
    add rax, [rbp - 48]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_firma
    add rsp, 32
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2124
.L2125:
.L2124:
    add qword [rbp - 48], 1
    jmp .L2122
.L2123:
.L2122:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2118
.L2119:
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
    jz .L2128
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2128:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2127
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tipo_de_firma
    add rsp, 32
    mov [rbp - 56], rax
    mov rax, [rbp - 56]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2131
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    lea rax, [rel str_681]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2131:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2130
    lea rax, [rel str_682]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2129
.L2130:
.L2129:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2126
.L2127:
.L2126:
    mov rax, [rbp - 48]
    cmp rax, 4
    jle .L2133
    lea rax, [rel str_683]
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L2132
.L2133:
.L2132:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
.L2134:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2136
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2135
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2134
.L2135:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2138
    mov rax, 1
    mov [rbp - 64], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
.L2139:
    mov rax, [rbp - 64]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2141
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2140
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2143
    add qword [rbp - 64], 1
    jmp .L2142
.L2143:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L2144
    sub qword [rbp - 64], 1
    jmp .L2142
.L2144:
.L2142:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2139
.L2140:
    jmp .L2137
.L2138:
.L2137:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 24]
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
    jmp .L2076
.L2111:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 17
    jne .L2145
    lea rax, [rel str_684]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2076
.L2145:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L2146
    lea rax, [rel str_685]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2076
.L2146:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2149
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
.L2149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2148
    lea rax, [rel str_686]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2147
.L2148:
.L2147:
    lea rax, [rel str_687]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2076:
    jmp .L2074
.L2075:
    mov rax, 0
    mov [rbp - 72], rax
    mov rax, 0
    mov [rbp - 80], rax
.L2150:
    mov rax, [rbp - 80]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2151
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_688]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2153
    mov rax, 1
    mov qword [rbp - 72], rax
    jmp .L2152
.L2153:
.L2152:
    add qword [rbp - 80], 1
    jmp .L2150
.L2151:
    mov rax, [rbp - 72]
    cmp rax, 0
    jne .L2155
    lea rax, [rel str_689]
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
    jmp .L2154
.L2155:
.L2154:
    sub rsp, 32
    call hu_ejecutar_purga
    add rsp, 32
    mov rax, 0
    mov [rbp - 88], rax
.L2156:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2157
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2159
    mov rax, [rbp - 88]
    push rax
    pop rcx
    sub rsp, 32
    call hu_revisar_funcion
    add rsp, 32
    jmp .L2158
.L2159:
.L2158:
    add qword [rbp - 88], 1
    jmp .L2156
.L2157:
    mov rax, 0
    mov qword [rbp - 88], rax
.L2160:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2161
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2163
    mov rax, [rbp - 88]
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    jmp .L2162
.L2163:
.L2162:
    add qword [rbp - 88], 1
    jmp .L2160
.L2161:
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
.Lret_2071:
    add rsp, 104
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
    sub rsp, 24
    sub rsp, 32
    call rt_sis_queargumentos
    add rsp, 32
    mov r12, rax
    mov rax, r12
    cmp rax, 3
    jge .L2166
    lea rax, [rel str_690]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2164
    jmp .L2165
.L2166:
.L2165:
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
    mov rax, 3
    mov r15, rax
.L2167:
    mov rax, r15
    cmp rax, r12
    jge .L2168
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_691]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2170
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L2169
.L2170:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_692]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2171
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L2169
.L2171:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_693]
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
    jz .L2172
    lea rax, [rel str_694]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_695]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2164
    jmp .L2169
.L2172:
.L2169:
    add r15, 1
    jmp .L2167
.L2168:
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
    jne .L2174
    lea rax, [rel str_696]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2164
    jmp .L2173
.L2174:
.L2173:
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    mov rax, [rbp - 16]
    mov qword [rel glob_fuente_src], rax
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    cmp rax, 524287
    jl .L2176
    mov rax, 0
    push rax
    lea rax, [rel str_697]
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
    jmp .L2175
.L2176:
.L2175:
    mov rax, [rbp - 16]
    push rax
    pop rcx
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
    je .L2178
    lea rax, [rel str_698]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2164
    jmp .L2177
.L2178:
.L2177:
    mov rax, 0
    jmp .Lret_2164
.Lret_2164:
    add rsp, 24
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
    str_54: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 116, 105, 101, 110, 101, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 115, 195, 173, 109, 98, 111, 108, 111, 115, 0
    str_55: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 35, 35, 35, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_56: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 47, 42, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_57: db 116, 97, 98, 117, 108, 97, 100, 111, 114, 32, 112, 114, 111, 104, 105, 98, 105, 100, 111, 32, 101, 110, 32, 108, 97, 32, 115, 97, 110, 103, 114, 195, 173, 97, 59, 32, 117, 115, 97, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 52, 32, 101, 115, 112, 97, 99, 105, 111, 115, 41, 0
    str_58: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 110, 105, 118, 101, 108, 101, 115, 32, 100, 101, 32, 115, 97, 110, 103, 114, 195, 173, 97, 0
    str_59: db 115, 97, 110, 103, 114, 195, 173, 97, 32, 105, 110, 99, 111, 110, 115, 105, 115, 116, 101, 110, 116, 101, 59, 32, 97, 108, 105, 110, 101, 97, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 101, 108, 32, 109, 105, 115, 109, 111, 32, 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 0
    str_60: db 99, 97, 100, 101, 110, 97, 32, 100, 101, 32, 116, 101, 120, 116, 111, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_61: db 108, 105, 116, 101, 114, 97, 108, 32, 100, 101, 32, 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 39, 97, 39, 32, 111, 32, 39, 92, 110, 39, 41, 0
    str_62: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_63: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_64: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_65: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_66: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_67: db 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 0
    str_68: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 101, 110, 32, 117, 110, 97, 32, 102, 117, 110, 99, 105, 111, 110, 0
    str_69: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 97, 100, 101, 110, 97, 115, 32, 100, 101, 32, 116, 101, 120, 116, 111, 0
    str_70: db 102, 97, 108, 116, 97, 32, 39, 59, 39, 32, 97, 108, 32, 102, 105, 110, 97, 108, 32, 100, 101, 32, 108, 97, 32, 115, 101, 110, 116, 101, 110, 99, 105, 97, 0
    str_71: db 102, 97, 108, 116, 97, 32, 39, 58, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 115, 105, 32, 120, 32, 62, 32, 48, 58, 41, 0
    str_72: db 102, 97, 108, 116, 97, 32, 39, 41, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 108, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 111, 32, 108, 108, 97, 109, 97, 100, 97, 0
    str_73: db 102, 97, 108, 116, 97, 32, 39, 93, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 195, 173, 110, 100, 105, 99, 101, 32, 111, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 32, 97, 114, 114, 101, 103, 108, 111, 0
    str_74: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 58, 39, 0
    str_75: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_76: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 110, 111, 109, 98, 114, 101, 32, 100, 101, 32, 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 0
    str_77: db 115, 101, 103, 117, 110, 0
    str_78: db 115, 101, 103, 195, 186, 110, 0
    str_79: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_80: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_81: db 117, 110, 105, 111, 110, 0
    str_82: db 117, 110, 105, 195, 179, 110, 0
    str_83: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_84: db 97, 114, 101, 110, 97, 0
    str_85: db 97, 115, 109, 0
    str_86: db 99, 111, 110, 115, 111, 108, 97, 0
    str_87: db 115, 105, 115, 116, 101, 109, 97, 0
    str_88: db 97, 114, 99, 104, 105, 118, 111, 0
    str_89: db 109, 101, 109, 111, 114, 105, 97, 0
    str_90: db 109, 97, 116, 101, 0
    str_91: db 116, 101, 120, 116, 111, 0
    str_92: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_93: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_94: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_95: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_96: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_97: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_98: db 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 0
    str_99: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_100: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_101: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_102: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_103: db 113, 117, 101, 101, 115, 0
    str_104: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_105: db 108, 101, 101, 108, 111, 0
    str_106: db 101, 115, 99, 114, 105, 98, 101, 108, 111, 0
    str_107: db 118, 101, 114, 105, 102, 105, 99, 97, 108, 111, 0
    str_108: db 98, 111, 114, 114, 97, 108, 111, 0
    str_109: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_110: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_111: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_112: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_113: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_114: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_115: db 108, 108, 101, 110, 97, 108, 111, 121, 97, 0
    str_116: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_117: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_118: db 109, 105, 110, 105, 109, 111, 0
    str_119: db 109, 97, 120, 105, 109, 111, 0
    str_120: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_121: db 99, 117, 101, 110, 116, 97, 108, 101, 116, 114, 97, 0
    str_122: db 99, 111, 109, 112, 97, 114, 97, 108, 101, 116, 114, 97, 0
    str_123: db 98, 117, 115, 99, 97, 108, 101, 116, 114, 97, 0
    str_124: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 108, 101, 116, 114, 97, 0
    str_125: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 101, 110, 116, 0
    str_126: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_127: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_128: db 102, 97, 108, 116, 97, 32, 105, 109, 112, 111, 114, 116, 97, 114, 32, 101, 108, 32, 99, 195, 179, 100, 105, 99, 101, 32, 97, 114, 114, 105, 98, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 99, 111, 100, 105, 99, 101, 60, 116, 101, 110, 111, 99, 104, 46, 99, 111, 110, 115, 111, 108, 97, 62, 59, 41, 32, 112, 97, 114, 97, 32, 117, 115, 97, 114, 0
    str_129: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 0
    str_130: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_131: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_132: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 10, 0
    str_133: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_134: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 10, 0
    str_135: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_136: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 10, 0
    str_137: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_138: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 10, 0
    str_139: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_140: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 0
    str_141: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 10, 0
    str_142: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_143: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_144: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_145: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 10, 0
    str_146: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_147: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 10, 0
    str_148: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_149: db 108, 101, 101, 108, 111, 0
    str_150: db 113, 117, 101, 101, 115, 0
    str_151: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_152: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_153: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 0
    str_154: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 10, 0
    str_155: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_156: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 0
    str_157: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_158: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 10, 0
    str_159: db 108, 101, 101, 108, 111, 0
    str_160: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 10, 0
    str_161: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_162: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 10, 0
    str_163: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_164: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 10, 0
    str_165: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 10, 0
    str_166: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_167: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_168: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_169: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_170: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_171: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_172: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 115, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_173: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_174: db 109, 105, 110, 105, 109, 111, 0
    str_175: db 32, 32, 32, 32, 109, 105, 110, 0
    str_176: db 32, 32, 32, 32, 109, 97, 120, 0
    str_177: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_178: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_179: db 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_180: db 32, 32, 32, 32, 99, 109, 111, 118, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_181: db 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_182: db 32, 32, 32, 32, 99, 109, 111, 118, 108, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_183: db 99, 111, 110, 32, 101, 120, 112, 111, 110, 101, 110, 116, 101, 32, 110, 101, 103, 97, 116, 105, 118, 111, 32, 117, 115, 97, 32, 114, 101, 97, 108, 101, 115, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 112, 111, 116, 101, 110, 99, 105, 97, 40, 50, 46, 48, 44, 32, 45, 49, 41, 0
    str_184: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 10, 0
    str_185: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 10, 0
    str_186: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_187: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_188: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_189: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_190: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 97, 120, 10, 0
    str_191: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_192: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_193: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_194: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_195: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_196: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 10, 0
    str_197: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_198: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_199: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 10, 0
    str_200: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_201: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 10, 0
    str_202: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_203: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 10, 0
    str_204: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_205: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 10, 0
    str_206: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_207: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_208: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_209: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_210: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 10, 0
    str_211: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 10, 0
    str_212: db 116, 105, 112, 111, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 115, 58, 32, 101, 110, 116, 54, 52, 44, 32, 114, 101, 97, 108, 54, 52, 44, 32, 116, 101, 120, 116, 111, 44, 32, 108, 111, 103, 105, 99, 111, 44, 32, 112, 117, 110, 116, 101, 114, 111, 32, 101, 110, 116, 54, 52, 41, 0
    str_213: db 101, 108, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 108, 32, 97, 114, 114, 101, 103, 108, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 101, 110, 116, 54, 52, 91, 49, 48, 93, 41, 0
    str_214: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_215: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_216: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_217: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 0
    str_218: db 108, 111, 103, 105, 99, 111, 0
    str_219: db 114, 101, 97, 108, 54, 52, 0
    str_220: db 101, 110, 116, 56, 0
    str_221: db 101, 110, 116, 49, 54, 0
    str_222: db 101, 110, 116, 51, 50, 0
    str_223: db 110, 97, 116, 56, 0
    str_224: db 110, 97, 116, 49, 54, 0
    str_225: db 110, 97, 116, 51, 50, 0
    str_226: db 110, 97, 116, 54, 52, 0
    str_227: db 114, 101, 97, 108, 51, 50, 0
    str_228: db 101, 110, 116, 54, 52, 0
    str_229: db 58, 0
    str_230: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 115, 111, 108, 111, 32, 100, 101, 32, 0
    str_231: db 32, 97, 32, 0
    str_232: db 59, 32, 117, 115, 97, 32, 0
    str_233: db 40, 120, 41, 10, 0
    str_234: db 58, 0
    str_235: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 101, 108, 32, 110, 117, 109, 101, 114, 111, 32, 0
    str_236: db 32, 110, 111, 32, 99, 97, 98, 101, 32, 101, 110, 32, 0
    str_237: db 10, 0
    str_238: db 116, 105, 112, 111, 115, 32, 105, 110, 99, 111, 109, 112, 97, 116, 105, 98, 108, 101, 115, 59, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 117, 110, 111, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 99, 111, 110, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 111, 32, 114, 101, 97, 108, 54, 52, 40, 120, 41, 0
    str_239: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 59, 32, 117, 115, 97, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 112, 97, 114, 97, 32, 99, 111, 110, 118, 101, 114, 116, 105, 114, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_240: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 116, 101, 120, 116, 111, 0
    str_241: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_242: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 120, 10, 0
    str_243: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_244: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 108, 10, 0
    str_245: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 120, 10, 0
    str_246: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_247: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_248: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_249: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_250: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_251: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_252: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_253: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_254: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_255: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_256: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_257: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_258: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 108, 10, 0
    str_259: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 120, 10, 0
    str_260: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 101, 97, 120, 10, 0
    str_261: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 114, 97, 120, 10, 0
    str_262: db 32, 32, 32, 32, 115, 104, 108, 32, 0
    str_263: db 44, 32, 49, 10, 0
    str_264: db 44, 32, 50, 10, 0
    str_265: db 44, 32, 51, 10, 0
    str_266: db 115, 115, 32, 0
    str_267: db 115, 100, 32, 0
    str_268: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_269: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_270: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_271: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_272: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_273: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_274: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_275: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_276: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_277: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_278: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_279: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_280: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_281: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_282: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_283: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_284: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_285: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_286: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 115, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_287: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_288: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 76, 0
    str_289: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_290: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_291: db 10, 46, 76, 0
    str_292: db 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_293: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_294: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_295: db 32, 32, 32, 32, 97, 100, 100, 0
    str_296: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 46, 76, 0
    str_297: db 58, 10, 0
    str_298: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 114, 101, 97, 108, 101, 115, 0
    str_299: db 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_300: db 93, 0
    str_301: db 91, 114, 98, 112, 32, 45, 32, 0
    str_302: db 93, 0
    str_303: db 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_304: db 93, 0
    str_305: db 101, 0
    str_306: db 110, 101, 0
    str_307: db 98, 0
    str_308: db 98, 101, 0
    str_309: db 97, 0
    str_310: db 97, 101, 0
    str_311: db 108, 0
    str_312: db 108, 101, 0
    str_313: db 103, 0
    str_314: db 103, 101, 0
    str_315: db 32, 32, 32, 32, 115, 101, 116, 0
    str_316: db 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_317: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 115, 32, 0
    str_318: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 0
    str_319: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_320: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_321: db 32, 32, 32, 32, 115, 101, 116, 97, 32, 97, 108, 10, 0
    str_322: db 32, 32, 32, 32, 115, 101, 116, 97, 101, 32, 97, 108, 10, 0
    str_323: db 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 110, 112, 32, 99, 108, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_324: db 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 112, 32, 99, 108, 10, 32, 32, 32, 32, 111, 114, 32, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_325: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_326: db 32, 32, 32, 32, 106, 98, 101, 32, 46, 76, 0
    str_327: db 32, 32, 32, 32, 106, 98, 32, 46, 76, 0
    str_328: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_329: db 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 76, 0
    str_330: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_331: db 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_332: db 10, 46, 76, 0
    str_333: db 58, 10, 0
    str_334: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 0
    str_335: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 0
    str_336: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 0
    str_337: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_338: db 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 0
    str_339: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 0
    str_340: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_341: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_342: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_343: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 97, 120, 44, 32, 0
    str_344: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_345: db 32, 32, 32, 32, 99, 113, 111, 10, 32, 32, 32, 32, 105, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_346: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_347: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_348: db 99, 108, 10, 0
    str_349: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_350: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_351: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_352: db 0
    str_353: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_354: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_355: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_356: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_357: db 32, 32, 32, 32, 97, 100, 100, 0
    str_358: db 32, 32, 32, 32, 115, 117, 98, 0
    str_359: db 32, 32, 32, 32, 109, 117, 108, 0
    str_360: db 32, 32, 32, 32, 100, 105, 118, 0
    str_361: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_362: db 120, 109, 109, 48, 44, 32, 0
    str_363: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_364: db 99, 108, 10, 0
    str_365: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_366: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_367: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_368: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_369: db 114, 99, 120, 10, 0
    str_370: db 32, 32, 32, 32, 97, 100, 100, 0
    str_371: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_372: db 32, 32, 32, 32, 109, 117, 108, 0
    str_373: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_374: db 32, 32, 32, 32, 115, 117, 98, 0
    str_375: db 32, 32, 32, 32, 100, 105, 118, 0
    str_376: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_377: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_378: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_379: db 46, 76, 0
    str_380: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_381: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_382: db 46, 76, 0
    str_383: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_384: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_385: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_386: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_387: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_388: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_389: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_390: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_391: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_392: db 93, 10, 0
    str_393: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_394: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_395: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_396: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_397: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_398: db 93, 10, 0
    str_399: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_400: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_401: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_402: db 93, 10, 0
    str_403: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_404: db 93, 10, 0
    str_405: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_406: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_407: db 91, 114, 98, 112, 32, 45, 32, 0
    str_408: db 93, 10, 0
    str_409: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_410: db 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_411: db 93, 10, 0
    str_412: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_413: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_414: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_415: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_416: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_417: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_418: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_419: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_420: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_421: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_422: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_423: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_424: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_425: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_426: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_427: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_428: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_429: db 93, 10, 0
    str_430: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_431: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_432: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_433: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_434: db 93, 10, 0
    str_435: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_436: db 114, 97, 120, 0
    str_437: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_438: db 91, 114, 99, 120, 93, 10, 0
    str_439: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_440: db 32, 32, 32, 32, 106, 0
    str_441: db 32, 46, 76, 0
    str_442: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_443: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_444: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_445: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_446: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_447: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_448: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_449: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_450: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_451: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_452: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_453: db 46, 76, 0
    str_454: db 58, 10, 0
    str_455: db 46, 76, 0
    str_456: db 58, 10, 0
    str_457: db 46, 76, 0
    str_458: db 58, 10, 0
    str_459: db 32, 46, 76, 0
    str_460: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_461: db 32, 32, 32, 32, 106, 109, 112, 0
    str_462: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_463: db 44, 32, 0
    str_464: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_465: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_466: db 91, 114, 98, 112, 32, 45, 32, 0
    str_467: db 93, 0
    str_468: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_469: db 44, 32, 114, 97, 120, 10, 0
    str_470: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_471: db 93, 44, 32, 114, 97, 120, 10, 0
    str_472: db 101, 110, 0
    str_473: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_474: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_475: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_476: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_477: db 32, 32, 32, 32, 106, 97, 0
    str_478: db 32, 32, 32, 32, 106, 103, 0
    str_479: db 32, 32, 32, 32, 106, 97, 101, 0
    str_480: db 32, 32, 32, 32, 106, 103, 101, 0
    str_481: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_482: db 32, 32, 32, 32, 106, 97, 101, 0
    str_483: db 32, 32, 32, 32, 106, 103, 101, 0
    str_484: db 32, 32, 32, 32, 106, 109, 112, 0
    str_485: db 32, 32, 32, 32, 106, 98, 0
    str_486: db 32, 32, 32, 32, 106, 108, 0
    str_487: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_488: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_489: db 93, 10, 0
    str_490: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_491: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_492: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_493: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_494: db 91, 114, 98, 112, 32, 45, 32, 0
    str_495: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_496: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_497: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_498: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_499: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_500: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_501: db 114, 100, 120, 0
    str_502: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_503: db 91, 114, 99, 120, 93, 10, 0
    str_504: db 32, 32, 32, 32, 97, 100, 100, 0
    str_505: db 32, 32, 32, 32, 115, 117, 98, 0
    str_506: db 32, 32, 32, 32, 109, 117, 108, 0
    str_507: db 32, 32, 32, 32, 100, 105, 118, 0
    str_508: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_509: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_510: db 99, 108, 10, 0
    str_511: db 114, 99, 120, 10, 0
    str_512: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_513: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_514: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_515: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_516: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_517: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_518: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_519: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_520: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_521: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_522: db 113, 119, 111, 114, 100, 32, 0
    str_523: db 113, 119, 111, 114, 100, 32, 0
    str_524: db 44, 32, 0
    str_525: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_526: db 114, 97, 120, 10, 0
    str_527: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_528: db 99, 108, 10, 0
    str_529: db 114, 99, 120, 10, 0
    str_530: db 114, 97, 120, 10, 0
    str_531: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_532: db 32, 32, 32, 32, 97, 100, 100, 0
    str_533: db 32, 32, 32, 32, 109, 117, 108, 0
    str_534: db 120, 109, 109, 48, 44, 32, 0
    str_535: db 32, 32, 32, 32, 109, 111, 118, 0
    str_536: db 120, 109, 109, 49, 44, 32, 0
    str_537: db 32, 32, 32, 32, 115, 117, 98, 0
    str_538: db 32, 32, 32, 32, 100, 105, 118, 0
    str_539: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_540: db 32, 32, 32, 32, 109, 111, 118, 0
    str_541: db 44, 32, 120, 109, 109, 48, 10, 0
    str_542: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_543: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_544: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_545: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_546: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_547: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_548: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_549: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_550: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_551: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_552: db 32, 32, 32, 32, 106, 109, 112, 0
    str_553: db 32, 32, 32, 32, 106, 109, 112, 0
    str_554: db 103, 108, 111, 98, 97, 108, 32, 104, 117, 95, 0
    str_555: db 104, 117, 95, 0
    str_556: db 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_557: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_558: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_559: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_560: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_561: db 44, 32, 0
    str_562: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_563: db 93, 44, 32, 0
    str_564: db 114, 99, 120, 10, 0
    str_565: db 114, 100, 120, 10, 0
    str_566: db 114, 56, 10, 0
    str_567: db 114, 57, 10, 0
    str_568: db 114, 100, 105, 10, 0
    str_569: db 114, 115, 105, 10, 0
    str_570: db 114, 100, 120, 10, 0
    str_571: db 114, 99, 120, 10, 0
    str_572: db 46, 76, 114, 101, 116, 95, 0
    str_573: db 58, 10, 0
    str_574: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_575: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_576: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_577: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_578: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_579: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_580: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_581: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_582: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_583: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_584: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_585: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_586: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_587: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_588: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_589: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_590: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_591: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_592: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_593: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_594: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_595: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_596: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_597: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_598: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_599: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_600: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_601: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_602: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_603: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_604: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_605: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_606: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_607: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_608: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_609: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_610: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_611: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_612: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_613: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_614: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_615: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_616: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_617: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_618: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_619: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_620: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_621: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_622: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_623: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_624: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_625: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_626: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_627: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_628: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_629: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_630: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_631: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_632: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_633: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_634: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_635: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_636: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_637: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_638: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_639: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_640: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_641: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_642: db 58, 32, 100, 100, 32, 0
    str_643: db 58, 32, 100, 113, 32, 0
    str_644: db 46, 48, 0
    str_645: db 44, 32, 48, 0
    str_646: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_647: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_648: db 58, 32, 100, 98, 32, 0
    str_649: db 44, 32, 0
    str_650: db 48, 10, 0
    str_651: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_652: db 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_653: db 58, 32, 100, 100, 32, 0
    str_654: db 58, 32, 100, 113, 32, 0
    str_655: db 45, 0
    str_656: db 48, 46, 48, 0
    str_657: db 46, 48, 0
    str_658: db 44, 32, 48, 0
    str_659: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_660: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_661: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_662: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_663: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_664: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_665: db 58, 32, 114, 101, 115, 98, 32, 0
    str_666: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_667: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_668: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_669: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_670: db 116, 101, 110, 111, 99, 104, 0
    str_671: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_672: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_673: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_674: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_675: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_676: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_677: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_678: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_679: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_680: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_681: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_682: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_683: db 109, 195, 161, 120, 105, 109, 111, 32, 52, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_684: db 108, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 32, 101, 120, 116, 101, 114, 110, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 0
    str_685: db 108, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 32, 40, 117, 115, 97, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_686: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_687: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_688: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_689: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_690: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_691: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_692: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_693: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_694: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_695: db 10, 0
    str_696: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_697: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 102, 117, 101, 110, 116, 101, 32, 101, 115, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 32, 103, 114, 97, 110, 100, 101, 0
    str_698: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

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
    glob_num_func: dq 0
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
    glob_func_npar: resb 4096
    alignb 8
    glob_msg_buf: resb 256
    alignb 8
    glob_copia: resb 192
