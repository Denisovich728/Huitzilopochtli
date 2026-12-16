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
    jmp .L194
.L195:
.L194:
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
.Lret_196:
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
    jmp .L208
.L209:
.L208:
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
    jmp .L200
.L201:
.L200:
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
    jmp .L221
.L222:
.L221:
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
    jmp .Lret_199
.Lret_199:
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
    jmp .L225
.L226:
.L225:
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
    jmp .L228
.L229:
.L228:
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
    jmp .L231
.L232:
.L231:
    mov rax, 1
    neg rax
    jmp .Lret_224
.Lret_224:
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
    mov rax, r14
    cmp rax, r13
    jge .L241
    mov rax, r15
    cmp rax, 1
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
    mov rax, r14
    cmp rax, r13
    jl .L250
    jmp .L241
    jmp .L249
.L250:
.L249:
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
    jmp .L251
.L252:
.L251:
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
    jmp .L256
.L257:
.L256:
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
    mov rax, r14
    cmp rax, r13
    jl .L268
    jmp .L241
    jmp .L267
.L268:
.L267:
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
    jmp .L269
.L270:
.L269:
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
    jmp .L273
.L274:
.L273:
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
    jmp .L275
.L276:
.L275:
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
    jmp .L283
.L284:
.L283:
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
    jmp .L277
.L278:
.L277:
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L290
    add r14, 1
    mov rax, 0
    mov [rbp - 80], rax
    mov rax, r14
    cmp rax, r13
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
    jmp .L289
.L290:
.L289:
    movzx eax, byte [rbp - 48]
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    jmp .L313
.L314:
.L313:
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    jmp .L340
.L341:
.L340:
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
    jmp .L303
.L304:
.L303:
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
    mov rax, r14
    cmp rax, r13
    jge .L376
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
    jmp .L373
.L374:
.L373:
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
    jmp .L385
.L386:
.L385:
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
    jmp .L390
.L391:
.L390:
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
    jmp .L395
.L396:
.L395:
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
    jmp .L400
.L401:
.L400:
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
    jmp .L403
.L404:
.L403:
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
    jmp .L406
.L407:
.L406:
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
    jmp .L409
.L410:
.L409:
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
    jmp .L412
.L413:
.L412:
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
    jmp .L415
.L416:
.L415:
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
    jmp .L418
.L419:
.L418:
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
    jmp .L421
.L422:
.L421:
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
    jmp .L424
.L425:
.L424:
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
    jmp .L427
.L428:
.L427:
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
    jmp .L430
.L431:
.L430:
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
    jmp .L433
.L434:
.L433:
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
    jmp .L436
.L437:
.L436:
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
    jmp .L439
.L440:
.L439:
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
    jmp .L442
.L443:
.L442:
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
    jmp .Lret_234
.Lret_234:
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
    jmp .Lret_477
.Lret_477:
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
    jmp .L481
.L482:
.L481:
    add r14, 1
    jmp .L479
.L480:
    xor rax, rax
    jmp .Lret_478
.Lret_478:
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
    jl .L485
    lea rax, [rel str_69]
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    jmp .L486
.L487:
.L486:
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
    jmp .Lret_483
.Lret_483:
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
.L496:
    mov rax, r14
    cmp rax, 0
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
    jmp .L498
.L499:
.L498:
    jmp .L496
.L497:
    mov rax, 1
    neg rax
    jmp .Lret_495
.Lret_495:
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
    jmp .L503
.L504:
.L503:
    add r14, 1
    jmp .L501
.L502:
    mov rax, 1
    neg rax
    jmp .Lret_500
.Lret_500:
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
.L506:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L507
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
    jz .L510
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
.L510:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L509
    mov rax, r14
    jmp .Lret_505
    jmp .L508
.L509:
.L508:
    add r14, 1
    jmp .L506
.L507:
    mov rax, 1
    neg rax
    jmp .Lret_505
.Lret_505:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_estructura
hu_buscar_estructura:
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
.L512:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L513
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
    jz .L515
    mov rax, r14
    jmp .Lret_511
    jmp .L514
.L515:
.L514:
    add r14, 1
    jmp .L512
.L513:
    mov rax, 1
    neg rax
    jmp .Lret_511
.Lret_511:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_campo
hu_buscar_campo:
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
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r15
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
.L517:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L518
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
    jz .L520
    mov rax, r15
    jmp .Lret_516
    jmp .L519
.L520:
.L519:
    add r15, 1
    jmp .L517
.L518:
    mov rax, 1
    neg rax
    jmp .Lret_516
.Lret_516:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_metodo
hu_buscar_metodo:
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
.L522:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L523
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L526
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
.L526:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L525
    mov rax, r15
    jmp .Lret_521
    jmp .L524
.L525:
.L524:
    add r15, 1
    jmp .L522
.L523:
    mov rax, 1
    neg rax
    jmp .Lret_521
.Lret_521:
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
    jl .L529
    lea rax, [rel str_70]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L528
.L529:
.L528:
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
    jmp .Lret_527
.Lret_527:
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
    jmp .Lret_530
.Lret_530:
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
    jmp .Lret_531
.Lret_531:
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
.Lret_532:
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
    jne .L535
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_533
    jmp .L534
.L535:
.L534:
    mov rax, r12
    cmp rax, 51
    jne .L537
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
    jmp .L536
.L537:
.L536:
    mov rax, r12
    cmp rax, 50
    jne .L539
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
    jmp .L538
.L539:
.L538:
    mov rax, r12
    cmp rax, 53
    jne .L541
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
    jmp .L540
.L541:
.L540:
    mov rax, r12
    cmp rax, 55
    jne .L543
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
    jmp .L542
.L543:
.L542:
    mov rax, r12
    cmp rax, 56
    jne .L545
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
    jmp .L544
.L545:
.L544:
    mov rax, r12
    cmp rax, 57
    jne .L547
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
    jmp .L546
.L547:
.L546:
    mov rax, r12
    cmp rax, 1
    jne .L549
    lea rax, [rel str_77]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L548
.L549:
.L548:
    lea rax, [rel str_78]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_533:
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
    je .L552
    lea rax, [rel str_79]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L551
.L552:
.L551:
.Lret_550:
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
    lea rax, [rel str_80]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L554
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
.L554:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L555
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
.L555:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L556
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
.L556:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L557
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
.L557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L558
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
.L558:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L559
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
    lea rax, [rel str_87]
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
    jmp .Lret_553
.Lret_553:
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
.L562:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L564
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L564:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L563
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
    jnz .L567
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L567:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L566
    add r13, 1
    jmp .L565
.L566:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L568
    sub r13, 1
    jmp .L565
.L568:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L569
    mov rax, r13
    cmp rax, 0
    jne .L571
    jmp .L563
    jmp .L570
.L571:
.L570:
    sub r13, 1
    jmp .L565
.L569:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L573
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L573:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L572
    add r14, 1
    jmp .L565
.L572:
.L565:
    mov rax, 1
    mov r15, rax
    add r12, 1
    jmp .L562
.L563:
    mov rax, r15
    cmp rax, 0
    jne .L575
    mov rax, 0
    jmp .Lret_561
    jmp .L574
.L575:
.L574:
    mov rax, r14
    add rax, 1
    jmp .Lret_561
.Lret_561:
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
    lea rax, [rel str_88]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L578
    mov rax, 1
    jmp .Lret_576
    jmp .L577
.L578:
.L577:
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
    jz .L580
    mov rax, 2
    jmp .Lret_576
    jmp .L579
.L580:
.L579:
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
    jz .L582
    mov rax, 4
    jmp .Lret_576
    jmp .L581
.L582:
.L581:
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
    jz .L584
    mov rax, 8
    jmp .Lret_576
    jmp .L583
.L584:
.L583:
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
    jz .L586
    mov rax, 16
    jmp .Lret_576
    jmp .L585
.L586:
.L585:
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
    jz .L588
    mov rax, 32
    jmp .Lret_576
    jmp .L587
.L588:
.L587:
    mov rax, 0
    jmp .Lret_576
.Lret_576:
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
    jne .L591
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
    jnz .L594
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
.L594:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L593
    mov rax, 1
    jmp .Lret_589
    jmp .L592
.L593:
.L592:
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
    jnz .L597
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
    lea rax, [rel str_98]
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
    lea rax, [rel str_99]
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
    jnz .L600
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
.L600:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L596
    mov rax, 0
    jmp .Lret_589
    jmp .L595
.L596:
.L595:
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
    jz .L602
    mov rax, 1
    jmp .Lret_589
    jmp .L601
.L602:
.L601:
    jmp .L590
.L591:
.L590:
    mov rax, r12
    cmp rax, 2
    jne .L604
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
    jz .L606
    mov rax, 0
    jmp .Lret_589
    jmp .L605
.L606:
.L605:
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
    jnz .L609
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
.L609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L610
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
.L610:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L611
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
.L611:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L608
    mov rax, 1
    jmp .Lret_589
    jmp .L607
.L608:
.L607:
    jmp .L603
.L604:
.L603:
    mov rax, r12
    cmp rax, 4
    jne .L613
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
    jz .L615
    mov rax, 1
    jmp .Lret_589
    jmp .L614
.L615:
.L614:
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
    jz .L617
    mov rax, 2
    jmp .Lret_589
    jmp .L616
.L617:
.L616:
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
    jnz .L620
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
.L620:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L619
    mov rax, 1
    neg rax
    jmp .Lret_589
    jmp .L618
.L619:
.L618:
    jmp .L612
.L613:
.L612:
    mov rax, r12
    cmp rax, 8
    jne .L622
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
    jnz .L625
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
.L625:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L626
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
.L626:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L627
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
.L627:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L624
    mov rax, 1
    jmp .Lret_589
    jmp .L623
.L624:
.L623:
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
    jz .L629
    mov rax, 2
    jmp .Lret_589
    jmp .L628
.L629:
.L628:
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
    jnz .L632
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
.L632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L631
    mov rax, 3
    jmp .Lret_589
    jmp .L630
.L631:
.L630:
    jmp .L621
.L622:
.L621:
    mov rax, r12
    cmp rax, 16
    jne .L634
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
    jnz .L637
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
.L637:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L636
    mov rax, 1
    jmp .Lret_589
    jmp .L635
.L636:
.L635:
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
    jnz .L640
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
.L640:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L639
    mov rax, 2
    jmp .Lret_589
    jmp .L638
.L639:
.L638:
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
    jz .L642
    mov rax, 2
    jmp .Lret_589
    jmp .L641
.L642:
.L641:
    jmp .L633
.L634:
.L633:
    mov rax, r12
    cmp rax, 32
    jne .L644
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
    jnz .L647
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
.L647:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L648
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
.L648:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L649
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
.L649:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L650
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
.L650:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L646
    mov rax, 1
    neg rax
    jmp .Lret_589
    jmp .L645
.L646:
.L645:
    jmp .L643
.L644:
.L643:
    mov rax, 2
    neg rax
    jmp .Lret_589
.Lret_589:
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
    jne .L653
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
    jmp .L652
.L653:
.L652:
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
    jne .L655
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
    jmp .L654
.L655:
.L654:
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
    jne .L657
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
    jmp .L656
.L657:
.L656:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L659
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
    jmp .L658
.L659:
.L658:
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
    je .L661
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
    jmp .L660
.L661:
.L660:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L663
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_mate
    add rsp, 32
    jmp .Lret_651
    jmp .L662
.L663:
.L662:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L665
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_memoria
    add rsp, 32
    jmp .L664
.L665:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L666
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_sin_args
    add rsp, 32
    jmp .L664
.L666:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L667
    sub rsp, 32
    call hu_llamada_escribelo
    add rsp, 32
    jmp .L664
.L667:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_un_arg
    add rsp, 32
.L664:
.Lret_651:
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
    lea rax, [rel str_133]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L670
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_134]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L669
.L670:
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
    jz .L671
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_136]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L669
.L671:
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
    jz .L672
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_138]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L669
.L672:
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
    jz .L673
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_140]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L669
.L673:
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
    jz .L674
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    lea rax, [rel str_142]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L669
.L674:
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    lea rax, [rel str_143]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L669:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_668:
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
    lea rax, [rel str_144]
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
    jne .L677
    lea rax, [rel str_145]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L676
.L677:
    lea rax, [rel str_146]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L676:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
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
.Lret_675:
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
    lea rax, [rel str_148]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L680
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
    lea rax, [rel str_149]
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
    jmp .Lret_678
    jmp .L679
.L680:
.L679:
    mov rax, 0
    mov r14, rax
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
    jnz .L683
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
.L683:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L684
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
.L684:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L682
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    jmp .L681
.L682:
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
    jz .L686
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L686:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L685
    mov rax, 1
    mov r14, rax
    jmp .L681
.L685:
    mov rax, 0
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L681:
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
    lea rax, [rel str_154]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L688
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_155]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L688:
    mov rax, r14
    cmp rax, 1
    jne .L689
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    lea rax, [rel str_156]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L689:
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
    jz .L690
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    lea rax, [rel str_158]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L690:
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
    jz .L691
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_160]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L691:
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
    jz .L692
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    lea rax, [rel str_162]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L692:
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
    jz .L693
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    lea rax, [rel str_164]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L693:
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
    jz .L694
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    lea rax, [rel str_166]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L687
.L694:
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    lea rax, [rel str_167]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L687:
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_678:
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
    lea rax, [rel str_168]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L697
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L699
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L698
.L699:
.L698:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L701
    lea rax, [rel str_169]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L700
.L701:
    lea rax, [rel str_170]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L700:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_695
    jmp .L696
.L697:
.L696:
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
    jz .L703
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L705
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L707
    lea rax, [rel str_172]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L706
.L707:
    lea rax, [rel str_173]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L706:
    jmp .L704
.L705:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L709
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L708
.L709:
.L708:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L711
    lea rax, [rel str_174]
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
    jmp .L710
.L711:
.L710:
.L704:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_695
    jmp .L702
.L703:
.L702:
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
    jz .L713
    sub rsp, 32
    call hu_llamada_potencia
    add rsp, 32
    jmp .Lret_695
    jmp .L712
.L713:
.L712:
    mov rax, 0
    mov r14, rax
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
    jz .L715
    mov rax, 1
    mov r14, rax
    jmp .L714
.L715:
.L714:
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
    jne .L717
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L716
.L717:
.L716:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L719
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L718
.L719:
.L718:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L721
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L720
.L721:
.L720:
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
    jne .L723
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
    jne .L725
    lea rax, [rel str_177]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L724
.L725:
    lea rax, [rel str_178]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L724:
    lea rax, [rel str_179]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L722
.L723:
    lea rax, [rel str_180]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L727
    mov rax, r14
    cmp rax, 1
    jne .L729
    lea rax, [rel str_181]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L728
.L729:
    lea rax, [rel str_182]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L728:
    jmp .L726
.L727:
    mov rax, r14
    cmp rax, 1
    jne .L731
    lea rax, [rel str_183]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L730
.L731:
    lea rax, [rel str_184]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L730:
.L726:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L722:
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_695:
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
    jz .L735
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L735:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L734
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L738
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L738:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L737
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
    jmp .L736
.L737:
.L736:
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    lea rax, [rel str_186]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 9
    jne .L740
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L739
.L740:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L739:
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_732
    jmp .L733
.L734:
.L733:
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
    lea rax, [rel str_187]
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
    jz .L743
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L743:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L744
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L745
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L745:
    test rax, rax
    setne al
    movzx rax, al
.L744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L742
    lea rax, [rel str_188]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L741
.L742:
.L741:
.Lret_732:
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
    jnz .L749
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L750
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L750:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L748
    mov rax, 1
    jmp .Lret_746
    jmp .L747
.L748:
.L747:
    mov rax, 0
    jmp .Lret_746
.Lret_746:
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
    jnz .L754
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L753
    lea rax, [rel str_189]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L752
.L753:
    mov rax, r12
    cmp rax, 10
    jne .L755
    lea rax, [rel str_190]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L752
.L755:
    mov rax, r12
    cmp rax, 9
    jne .L756
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    lea rax, [rel str_191]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L752
.L756:
    lea rax, [rel str_192]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L752:
.Lret_751:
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
    jnz .L760
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L760:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L759
    lea rax, [rel str_193]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L758
.L759:
    mov rax, r12
    cmp rax, 10
    jne .L761
    lea rax, [rel str_194]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L758
.L761:
    mov rax, r12
    cmp rax, 9
    jne .L762
    lea rax, [rel str_195]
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
    jmp .L758
.L762:
    lea rax, [rel str_196]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L758:
.Lret_757:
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
    lea rax, [rel str_197]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L765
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
    lea rax, [rel str_198]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L764
.L765:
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
    jz .L766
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
    lea rax, [rel str_200]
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
    lea rax, [rel str_201]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L764
.L766:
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
    jz .L767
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
    lea rax, [rel str_203]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L764
.L767:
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
    jz .L768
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
    lea rax, [rel str_205]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L764
.L768:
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
    jz .L769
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
    lea rax, [rel str_207]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L764
.L769:
    mov rax, 0
    mov r14, rax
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
    jz .L771
    mov rax, 1
    mov r14, rax
    jmp .L770
.L771:
.L770:
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    mov rax, 58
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
    jne .L773
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    jmp .L772
.L773:
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
.L772:
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    lea rax, [rel str_210]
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
    lea rax, [rel str_211]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 1
    jne .L775
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_212]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L774
.L775:
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    lea rax, [rel str_213]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L774:
.L764:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_763:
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
.Lret_776:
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
.Lret_777:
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
    jne .L780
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
    jmp .Lret_778
    jmp .L779
.L780:
.L779:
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
    jz .L783
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L783:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L782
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
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L785
    mov rax, 100
    add rax, r14
    mov r13, rax
    jmp .L784
.L785:
.L784:
    jmp .L781
.L782:
.L781:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L787
    lea rax, [rel str_214]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L786
.L787:
.L786:
    mov rax, r13
    mov qword [rel glob_tp_tipo], rax
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    mov rax, r12
    cmp rax, 32
    jne .L789
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L788
.L789:
.L788:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L791
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    je .L793
    lea rax, [rel str_215]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L792
.L793:
.L792:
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
    jmp .L790
.L791:
.L790:
.Lret_778:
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
.Lret_794:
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
    jne .L797
    lea rax, [rel str_216]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L796
.L797:
.L796:
.Lret_795:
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
    jne .L800
    lea rax, [rel str_217]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L799
.L800:
.L799:
.Lret_798:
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
    jne .L803
    lea rax, [rel str_218]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L802
.L803:
    lea rax, [rel str_219]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L802:
.Lret_801:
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
    jnz .L807
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L807:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L806
    mov rax, 0
    jmp .Lret_804
    jmp .L805
.L806:
.L805:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L810
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L810:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L811
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L811:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L809
    mov rax, 6
    jmp .Lret_804
    jmp .L808
.L809:
.L808:
    mov rax, r12
    cmp rax, 37
    jne .L813
    mov rax, 1
    jmp .Lret_804
    jmp .L812
.L813:
.L812:
    mov rax, r12
    cmp rax, 40
    jne .L815
    mov rax, 3
    jmp .Lret_804
    jmp .L814
.L815:
.L814:
    mov rax, r12
    cmp rax, 41
    jne .L817
    mov rax, 4
    jmp .Lret_804
    jmp .L816
.L817:
.L816:
    mov rax, r12
    cmp rax, 42
    jne .L819
    mov rax, 5
    jmp .Lret_804
    jmp .L818
.L819:
.L818:
    mov rax, r12
    cmp rax, 43
    jne .L821
    mov rax, 7
    jmp .Lret_804
    jmp .L820
.L821:
.L820:
    mov rax, r12
    cmp rax, 44
    jne .L823
    mov rax, 8
    jmp .Lret_804
    jmp .L822
.L823:
.L822:
    mov rax, r12
    cmp rax, 45
    jne .L825
    mov rax, 9
    jmp .Lret_804
    jmp .L824
.L825:
.L824:
    mov rax, r12
    cmp rax, 46
    jne .L827
    mov rax, 10
    jmp .Lret_804
    jmp .L826
.L827:
.L826:
    mov rax, 1
    neg rax
    jmp .Lret_804
.Lret_804:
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
    jne .L830
    lea rax, [rel str_220]
    jmp .Lret_828
    jmp .L829
.L830:
.L829:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L833
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L833:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L832
    lea rax, [rel str_221]
    jmp .Lret_828
    jmp .L831
.L832:
.L831:
    mov rax, r12
    cmp rax, 3
    jne .L835
    lea rax, [rel str_222]
    jmp .Lret_828
    jmp .L834
.L835:
.L834:
    mov rax, r12
    cmp rax, 4
    jne .L837
    lea rax, [rel str_223]
    jmp .Lret_828
    jmp .L836
.L837:
.L836:
    mov rax, r12
    cmp rax, 5
    jne .L839
    lea rax, [rel str_224]
    jmp .Lret_828
    jmp .L838
.L839:
.L838:
    mov rax, r12
    cmp rax, 6
    jne .L841
    lea rax, [rel str_225]
    jmp .Lret_828
    jmp .L840
.L841:
.L840:
    mov rax, r12
    cmp rax, 7
    jne .L843
    lea rax, [rel str_226]
    jmp .Lret_828
    jmp .L842
.L843:
.L842:
    mov rax, r12
    cmp rax, 8
    jne .L845
    lea rax, [rel str_227]
    jmp .Lret_828
    jmp .L844
.L845:
.L844:
    mov rax, r12
    cmp rax, 9
    jne .L847
    lea rax, [rel str_228]
    jmp .Lret_828
    jmp .L846
.L847:
.L846:
    mov rax, r12
    cmp rax, 10
    jne .L849
    lea rax, [rel str_229]
    jmp .Lret_828
    jmp .L848
.L849:
.L848:
    lea rax, [rel str_230]
    jmp .Lret_828
.Lret_828:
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
    jnz .L853
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L853:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L854
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L854:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L852
    mov rax, 1
    jmp .Lret_850
    jmp .L851
.L852:
.L851:
    mov rax, 0
    jmp .Lret_850
.Lret_850:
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
    jz .L858
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L858:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L857
    mov rax, 1
    jmp .Lret_855
    jmp .L856
.L857:
.L856:
    mov rax, 0
    jmp .Lret_855
.Lret_855:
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
    cmp rax, 100
    jl .L861
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_859
    jmp .L860
.L861:
.L860:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L864
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L864:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L863
    mov rax, 1
    jmp .Lret_859
    jmp .L862
.L863:
.L862:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L867
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L867:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L866
    mov rax, 2
    jmp .Lret_859
    jmp .L865
.L866:
.L865:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L870
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L870:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L871
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L871:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L869
    mov rax, 4
    jmp .Lret_859
    jmp .L868
.L869:
.L868:
    mov rax, 8
    jmp .Lret_859
.Lret_859:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_alin_tipo
hu_alin_tipo:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 8
    mov r12, rcx
    mov rax, r12
    cmp rax, 100
    jl .L874
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_872
    jmp .L873
.L874:
.L873:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    jmp .Lret_872
.Lret_872:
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
    jz .L878
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L879
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L879:
    test rax, rax
    setne al
    movzx rax, al
.L878:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L877
    mov rax, 0
    jmp .Lret_875
    jmp .L876
.L877:
.L876:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L882
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L883
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L883:
    test rax, rax
    setne al
    movzx rax, al
.L882:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L881
    mov rax, 0
    jmp .Lret_875
    jmp .L880
.L881:
.L880:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L886
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L887
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L887:
    test rax, rax
    setne al
    movzx rax, al
.L886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L885
    mov rax, 0
    jmp .Lret_875
    jmp .L884
.L885:
.L884:
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L890
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L891
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L891:
    test rax, rax
    setne al
    movzx rax, al
.L890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L889
    mov rax, 0
    jmp .Lret_875
    jmp .L888
.L889:
.L888:
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L894
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L895
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L895:
    test rax, rax
    setne al
    movzx rax, al
.L894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L893
    mov rax, 0
    jmp .Lret_875
    jmp .L892
.L893:
.L892:
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L898
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L899
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L899:
    test rax, rax
    setne al
    movzx rax, al
.L898:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L897
    mov rax, 0
    jmp .Lret_875
    jmp .L896
.L897:
.L896:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L902
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L902:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L901
    mov rax, 0
    jmp .Lret_875
    jmp .L900
.L901:
.L900:
    mov rax, 1
    jmp .Lret_875
.Lret_875:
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
    jne .L905
    mov rax, 1
    jmp .Lret_903
    jmp .L904
.L905:
.L904:
    mov rax, r12
    cmp rax, 12
    jne .L907
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L909
    mov rax, 0
    jmp .Lret_903
    jmp .L908
.L909:
.L908:
    mov rax, 1
    jmp .Lret_903
    jmp .L906
.L907:
.L906:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L912
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L911
    mov rax, 1
    jmp .Lret_903
    jmp .L910
.L911:
.L910:
    mov rax, r13
    cmp rax, 12
    jne .L914
    mov rax, 0
    jmp .Lret_903
    jmp .L913
.L914:
.L913:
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
    jnz .L917
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L917:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L916
    mov rax, 0
    jmp .Lret_903
    jmp .L915
.L916:
.L915:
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
    jne .L919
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
    jg .L921
    mov rax, 1
    jmp .Lret_903
    jmp .L920
.L921:
.L920:
    mov rax, 0
    jmp .Lret_903
    jmp .L918
.L919:
.L918:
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
    jz .L924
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
.L924:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L923
    mov rax, 1
    jmp .Lret_903
    jmp .L922
.L923:
.L922:
    mov rax, 0
    jmp .Lret_903
.Lret_903:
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
    lea rax, [rel str_231]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    mov rax, r14
    cmp rax, 0
    jle .L927
    sub r14, 1
    jmp .L926
.L927:
.L926:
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
    lea rax, [rel str_232]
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
    lea rax, [rel str_233]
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
    lea rax, [rel str_234]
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
.Lret_925:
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
    lea rax, [rel str_236]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    mov rax, r14
    cmp rax, 0
    jle .L930
    sub r14, 1
    jmp .L929
.L930:
.L929:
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
    push rax
    pop rcx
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
.Lret_928:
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
    jz .L934
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L934:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L933
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L937
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L937:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L936
    mov rax, 12
    jmp .Lret_931
    jmp .L935
.L936:
.L935:
    mov rax, 0
    jmp .Lret_931
    jmp .L932
.L933:
.L932:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L940
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L939
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L943
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L943:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L942
    mov rax, 12
    jmp .Lret_931
    jmp .L941
.L942:
.L941:
    mov rax, 0
    jmp .Lret_931
    jmp .L938
.L939:
.L938:
    mov rax, r12
    cmp rax, 2
    jne .L945
    mov rax, r14
    cmp rax, 2
    jne .L947
    mov rax, 2
    jmp .Lret_931
    jmp .L946
.L947:
.L946:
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
    jz .L950
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L950:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L951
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
.L951:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L949
    mov rax, 0
    jmp .Lret_931
    jmp .L948
.L949:
.L948:
    mov rax, r14
    jmp .Lret_931
    jmp .L944
.L945:
.L944:
    mov rax, r14
    cmp rax, 2
    jne .L953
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
    jz .L956
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L956:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L957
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
.L957:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L955
    mov rax, 0
    jmp .Lret_931
    jmp .L954
.L955:
.L954:
    mov rax, r12
    jmp .Lret_931
    jmp .L952
.L953:
.L952:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L960
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L960:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L959
    mov rax, r14
    jmp .Lret_931
    jmp .L958
.L959:
.L958:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L963
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L962
    mov rax, r12
    jmp .Lret_931
    jmp .L961
.L962:
.L961:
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
    jne .L965
    mov rax, r14
    jmp .Lret_931
    jmp .L964
.L965:
.L964:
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
    jne .L967
    mov rax, r12
    jmp .Lret_931
    jmp .L966
.L967:
.L966:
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
    jz .L970
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L970:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L971
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L971:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L972
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L972:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L969
    mov rax, 0
    jmp .Lret_931
    jmp .L968
.L969:
.L968:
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
    jmp .Lret_931
.Lret_931:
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
    jne .L975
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
    jmp .L974
.L975:
.L974:
.Lret_973:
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
    jz .L979
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L978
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
    jmp .L977
.L978:
.L977:
.Lret_976:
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
    jne .L982
    lea rax, [rel str_243]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L982:
    mov rax, r12
    cmp rax, 4
    jne .L983
    lea rax, [rel str_244]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L983:
    mov rax, r12
    cmp rax, 5
    jne .L984
    lea rax, [rel str_245]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L984:
    mov rax, r12
    cmp rax, 6
    jne .L985
    lea rax, [rel str_246]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L985:
    mov rax, r12
    cmp rax, 7
    jne .L986
    lea rax, [rel str_247]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L986:
    mov rax, r12
    cmp rax, 8
    jne .L987
    lea rax, [rel str_248]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L981
.L987:
.L981:
.Lret_980:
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
    jne .L990
    lea rax, [rel str_249]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L990:
    mov rax, r12
    cmp rax, 10
    jne .L991
    lea rax, [rel str_250]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L991:
    mov rax, r12
    cmp rax, 3
    jne .L992
    lea rax, [rel str_251]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L992:
    mov rax, r12
    cmp rax, 4
    jne .L993
    lea rax, [rel str_252]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L993:
    mov rax, r12
    cmp rax, 5
    jne .L994
    lea rax, [rel str_253]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L994:
    mov rax, r12
    cmp rax, 6
    jne .L995
    lea rax, [rel str_254]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L995:
    mov rax, r12
    cmp rax, 7
    jne .L996
    lea rax, [rel str_255]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L996:
    mov rax, r12
    cmp rax, 8
    jne .L997
    lea rax, [rel str_256]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L989
.L997:
    lea rax, [rel str_257]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L989:
.Lret_988:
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
    jne .L1000
    lea rax, [rel str_258]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L999
.L1000:
    mov rax, r12
    cmp rax, 10
    jne .L1001
    lea rax, [rel str_259]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L999
.L1001:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 1
    jne .L1002
    lea rax, [rel str_260]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L999
.L1002:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 2
    jne .L1003
    lea rax, [rel str_261]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L999
.L1003:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 4
    jne .L1004
    lea rax, [rel str_262]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L999
.L1004:
    lea rax, [rel str_263]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L999:
.Lret_998:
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
    jne .L1007
    jmp .Lret_1005
    jmp .L1006
.L1007:
.L1006:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1010
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L1010:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1011
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L1011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1009
    lea rax, [rel str_264]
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
    jne .L1013
    lea rax, [rel str_265]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1012
.L1013:
    mov rax, r14
    cmp rax, 4
    jne .L1014
    lea rax, [rel str_266]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1012
.L1014:
    lea rax, [rel str_267]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1012:
    jmp .L1008
.L1009:
    lea rax, [rel str_268]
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
    lea rax, [rel str_269]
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
    lea rax, [rel str_270]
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
.L1008:
.Lret_1005:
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
    jne .L1017
    lea rax, [rel str_271]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1016
.L1017:
    lea rax, [rel str_272]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1016:
.Lret_1015:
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
    jne .L1020
    lea rax, [rel str_273]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1020:
    mov rax, r12
    cmp rax, 10
    jne .L1021
    lea rax, [rel str_274]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1021:
    lea rax, [rel str_275]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1019:
.Lret_1018:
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
    jne .L1024
    mov rax, r12
    cmp rax, 2
    jne .L1026
    lea rax, [rel str_276]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1025
.L1026:
    mov rax, r12
    cmp rax, 11
    jne .L1027
    lea rax, [rel str_277]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1025
.L1027:
    lea rax, [rel str_278]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1025:
    jmp .L1023
.L1024:
    mov rax, r12
    cmp rax, 2
    jne .L1029
    lea rax, [rel str_279]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1028
.L1029:
    mov rax, r12
    cmp rax, 10
    jne .L1030
    lea rax, [rel str_280]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1028
.L1030:
    lea rax, [rel str_281]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1028:
.L1023:
    lea rax, [rel str_282]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1022:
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
    jne .L1033
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
    jmp .Lret_1031
    jmp .L1032
.L1033:
.L1032:
    mov rax, r13
    cmp rax, 2
    jne .L1035
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1037
    mov rax, r12
    cmp rax, 10
    jne .L1039
    lea rax, [rel str_283]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1038
.L1039:
    lea rax, [rel str_284]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1038:
    jmp .L1036
.L1037:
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
    jne .L1040
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L1036
.L1040:
.L1036:
    jmp .L1034
.L1035:
    mov rax, r13
    cmp rax, 11
    jne .L1041
    mov rax, r12
    cmp rax, 10
    jne .L1043
    lea rax, [rel str_285]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1042
.L1043:
    mov rax, r12
    cmp rax, 1
    je .L1044
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1042
.L1044:
.L1042:
    jmp .L1034
.L1041:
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
    jne .L1045
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1034
.L1045:
    mov rax, r13
    cmp rax, 10
    jne .L1046
    lea rax, [rel str_286]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1034
.L1046:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
.L1034:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1031:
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
    jz .L1050
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1050:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1051
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1051:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1049
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1048
.L1049:
.L1048:
.Lret_1047:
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
    jz .L1055
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1055:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1054
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1053
.L1054:
.L1053:
.Lret_1052:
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
    jne .L1058
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1060
    mov rax, r13
    cmp rax, 9
    jne .L1062
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L1061
.L1062:
    mov rax, r12
    cmp rax, 10
    jne .L1063
    lea rax, [rel str_287]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1061
.L1063:
    lea rax, [rel str_288]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1061:
    jmp .L1059
.L1060:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1065
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1065:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1064
    lea rax, [rel str_289]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1059
.L1064:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1067
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1067:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1066
    lea rax, [rel str_290]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1059
.L1066:
.L1059:
    jmp .L1057
.L1058:
    mov rax, r13
    cmp rax, 10
    jne .L1069
    lea rax, [rel str_291]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1068
.L1069:
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1070
    lea rax, [rel str_292]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1068
.L1070:
.L1068:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
.L1057:
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1056:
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
    lea rax, [rel str_293]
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
    lea rax, [rel str_296]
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
    lea rax, [rel str_297]
    push rax
    pop rcx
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
    push rax
    pop rcx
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
    lea rax, [rel str_302]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1071:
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
    jl .L1074
    lea rax, [rel str_303]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1073
.L1074:
.L1073:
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
    jmp .Lret_1072
.Lret_1072:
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
    jne .L1077
    mov rax, 1
    jmp .Lret_1075
    jmp .L1076
.L1077:
.L1076:
    mov rax, r12
    cmp rax, 74
    jne .L1079
    mov rax, 2
    jmp .Lret_1075
    jmp .L1078
.L1079:
.L1078:
    mov rax, r12
    cmp rax, 78
    jne .L1081
    mov rax, 3
    jmp .Lret_1075
    jmp .L1080
.L1081:
.L1080:
    mov rax, r12
    cmp rax, 79
    jne .L1083
    mov rax, 4
    jmp .Lret_1075
    jmp .L1082
.L1083:
.L1082:
    mov rax, r12
    cmp rax, 77
    jne .L1085
    mov rax, 5
    jmp .Lret_1075
    jmp .L1084
.L1085:
.L1084:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1088
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1088:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1087
    mov rax, 6
    jmp .Lret_1075
    jmp .L1086
.L1087:
.L1086:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1091
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1091:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1090
    mov rax, 7
    jmp .Lret_1075
    jmp .L1089
.L1090:
.L1089:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1094
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1094:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1093
    mov rax, 8
    jmp .Lret_1075
    jmp .L1092
.L1093:
.L1092:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1097
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1097:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1096
    mov rax, 9
    jmp .Lret_1075
    jmp .L1095
.L1096:
.L1095:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1100
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1100:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1099
    mov rax, 10
    jmp .Lret_1075
    jmp .L1098
.L1099:
.L1098:
    mov rax, 0
    jmp .Lret_1075
.Lret_1075:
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
    jne .L1103
    mov rax, 0
    jmp .Lret_1101
    jmp .L1102
.L1103:
.L1102:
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
    jle .L1105
    mov rax, 0
    jmp .Lret_1101
    jmp .L1104
.L1105:
.L1104:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1108
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1109
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1109:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1107
    mov rax, 1
    jmp .Lret_1101
    jmp .L1106
.L1107:
.L1106:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1112
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1112:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1113
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1113:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1114
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1111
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
    je .L1116
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1118
    mov rax, 0
    jmp .Lret_1101
    jmp .L1117
.L1118:
.L1117:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1121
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
.L1121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1122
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
.L1122:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1120
    mov rax, 2
    jmp .Lret_1101
    jmp .L1119
.L1120:
.L1119:
    mov rax, 0
    jmp .Lret_1101
    jmp .L1115
.L1116:
.L1115:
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
    jz .L1125
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1125:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1126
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
.L1126:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1124
    mov rax, 3
    jmp .Lret_1101
    jmp .L1123
.L1124:
.L1123:
    jmp .L1110
.L1111:
.L1110:
    mov rax, 0
    jmp .Lret_1101
.Lret_1101:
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
    jne .L1129
    lea rax, [rel str_304]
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
    lea rax, [rel str_305]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1128
.L1129:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1130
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
    jmp .L1128
.L1130:
    lea rax, [rel str_306]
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
    lea rax, [rel str_307]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1128:
.Lret_1127:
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
    jz .L1134
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1134:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1133
    mov rax, 0
    mov r15, rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1136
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
    jmp .L1135
.L1136:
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
.L1135:
    mov rax, r14
    cmp rax, 10
    jne .L1138
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1137
.L1138:
.L1137:
    lea rax, [rel str_308]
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
    lea rax, [rel str_309]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1132
.L1133:
    mov rax, r13
    cmp rax, 1
    jne .L1139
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
    jmp .L1132
.L1139:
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
.L1132:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
.Lret_1131:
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
    jne .L1142
    lea rax, [rel str_310]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1141
.L1142:
    mov rax, r12
    cmp rax, 65
    jne .L1143
    lea rax, [rel str_311]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1141
.L1143:
    mov rax, r13
    cmp rax, 1
    jne .L1144
    mov rax, r12
    cmp rax, 60
    jne .L1146
    lea rax, [rel str_312]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1145
.L1146:
    mov rax, r12
    cmp rax, 62
    jne .L1147
    lea rax, [rel str_313]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1145
.L1147:
    mov rax, r12
    cmp rax, 61
    jne .L1148
    lea rax, [rel str_314]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1145
.L1148:
    lea rax, [rel str_315]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1145:
    jmp .L1141
.L1144:
    mov rax, r12
    cmp rax, 60
    jne .L1150
    lea rax, [rel str_316]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1149
.L1150:
    mov rax, r12
    cmp rax, 62
    jne .L1151
    lea rax, [rel str_317]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1149
.L1151:
    mov rax, r12
    cmp rax, 61
    jne .L1152
    lea rax, [rel str_318]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1149
.L1152:
    lea rax, [rel str_319]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1149:
.L1141:
.Lret_1140:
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
    jne .L1155
    mov rax, 63
    jmp .Lret_1153
    jmp .L1154
.L1155:
.L1154:
    mov rax, r12
    cmp rax, 63
    jne .L1157
    mov rax, 60
    jmp .Lret_1153
    jmp .L1156
.L1157:
.L1156:
    mov rax, r12
    cmp rax, 61
    jne .L1159
    mov rax, 62
    jmp .Lret_1153
    jmp .L1158
.L1159:
.L1158:
    mov rax, r12
    cmp rax, 62
    jne .L1161
    mov rax, 61
    jmp .Lret_1153
    jmp .L1160
.L1161:
.L1160:
    mov rax, r12
    cmp rax, 64
    jne .L1163
    mov rax, 65
    jmp .Lret_1153
    jmp .L1162
.L1163:
.L1162:
    mov rax, 64
    jmp .Lret_1153
.Lret_1153:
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
    lea rax, [rel str_320]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 9
    jne .L1166
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
    jmp .L1165
.L1166:
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
.L1165:
    lea rax, [rel str_321]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
.Lret_1164:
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
    jne .L1169
    lea rax, [rel str_322]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1168
.L1169:
    lea rax, [rel str_323]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1168:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1172
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1172:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1171
    lea rax, [rel str_324]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1170
.L1171:
    lea rax, [rel str_325]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1170:
.Lret_1167:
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
    jnz .L1176
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1176:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1175
    lea rax, [rel str_326]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1174
.L1175:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1178
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1178:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1177
    lea rax, [rel str_327]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1174
.L1177:
    mov rax, r12
    cmp rax, 64
    jne .L1179
    lea rax, [rel str_328]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1174
.L1179:
    lea rax, [rel str_329]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1174:
    lea rax, [rel str_330]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
.Lret_1173:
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
    lea rax, [rel str_331]
    push rax
    pop rcx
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
    lea rax, [rel str_332]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1184:
    mov rax, r12
    cmp rax, 64
    jne .L1186
    lea rax, [rel str_333]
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
    lea rax, [rel str_334]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1186:
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r15, rax
    lea rax, [rel str_335]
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
    lea rax, [rel str_336]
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
    lea rax, [rel str_337]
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
    lea rax, [rel str_338]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1180
.L1181:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1180:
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
    jne .L1189
    lea rax, [rel str_339]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1189:
    mov rax, r12
    cmp rax, 70
    jne .L1190
    lea rax, [rel str_340]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1190:
    mov rax, r12
    cmp rax, 71
    jne .L1191
    lea rax, [rel str_341]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1191:
    mov rax, r12
    cmp rax, 77
    jne .L1192
    lea rax, [rel str_342]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1192:
    mov rax, r12
    cmp rax, 78
    jne .L1193
    lea rax, [rel str_343]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1193:
    mov rax, r12
    cmp rax, 79
    jne .L1194
    lea rax, [rel str_344]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1194:
    lea rax, [rel str_345]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1188:
.Lret_1187:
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
    jne .L1197
    lea rax, [rel str_346]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1196
.L1197:
    mov rax, r13
    cmp rax, 9
    jne .L1198
    lea rax, [rel str_347]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1196
.L1198:
    lea rax, [rel str_348]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1196:
.Lret_1195:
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
    jne .L1201
    lea rax, [rel str_349]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1200
.L1201:
    lea rax, [rel str_350]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1200:
    mov rax, r12
    cmp rax, 73
    jne .L1203
    lea rax, [rel str_351]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1202
.L1203:
.L1202:
.Lret_1199:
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
    jnz .L1207
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1207:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1206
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
    jmp .Lret_1204
    jmp .L1205
.L1206:
.L1205:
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
    jz .L1210
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1210:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1211
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1212
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1212:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1209
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1208
.L1209:
.L1208:
.Lret_1204:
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
    jne .L1215
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1215:
    mov rax, r12
    cmp rax, 70
    jne .L1216
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1216:
    mov rax, r12
    cmp rax, 71
    jne .L1217
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1217:
    mov rax, r12
    cmp rax, 77
    jne .L1218
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1218:
    mov rax, r12
    cmp rax, 78
    jne .L1219
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1219:
    mov rax, r12
    cmp rax, 79
    jne .L1220
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1220:
    mov rax, r12
    cmp rax, 81
    jne .L1221
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1221:
    mov rax, r12
    cmp rax, 82
    jne .L1222
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1214
.L1222:
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1214:
.Lret_1213:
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
    jnz .L1226
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1226:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1225
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1228
    mov rax, 0
    jmp .Lret_1223
    jmp .L1227
.L1228:
.L1227:
    jmp .L1224
.L1225:
.L1224:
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
    jnz .L1231
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1231:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1230
    mov rax, 0
    jmp .Lret_1223
    jmp .L1229
.L1230:
.L1229:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1234
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1234:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1233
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
    jmp .Lret_1223
    jmp .L1232
.L1233:
.L1232:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1237
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1237:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1236
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1239
    mov rax, 0
    jmp .Lret_1223
    jmp .L1238
.L1239:
.L1238:
    jmp .L1235
.L1236:
.L1235:
    mov rax, 2
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1241
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1243
    mov rax, 0
    jmp .Lret_1223
    jmp .L1242
.L1243:
.L1242:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1245
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1244
.L1245:
.L1244:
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
    jnz .L1248
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1248:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1247
    mov rax, 0
    jmp .Lret_1223
    jmp .L1246
.L1247:
.L1246:
    jmp .L1240
.L1241:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1249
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
    jmp .L1240
.L1249:
    mov rax, 0
    jmp .Lret_1223
.L1240:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1251
    mov rax, 0
    jmp .Lret_1223
    jmp .L1250
.L1251:
.L1250:
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1254
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1253
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1252
.L1253:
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
.L1252:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1257
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1257:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1256
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1259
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
    jmp .L1258
.L1259:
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
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_353]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1258:
    jmp .L1255
.L1256:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1261
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1261:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1262
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1263
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1264
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1265
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1265:
    test rax, rax
    setne al
    movzx rax, al
.L1262:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1260
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1267
    lea rax, [rel str_354]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1266
.L1267:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1268
    lea rax, [rel str_355]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1266
.L1268:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1269
    lea rax, [rel str_356]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1266
.L1269:
.L1266:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1255
.L1260:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1271
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1272
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1272:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1273
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1273:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1270
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1255
.L1270:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_357]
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
.L1255:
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
    jmp .Lret_1223
.Lret_1223:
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
    jne .L1276
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1279
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1280
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1280:
    test rax, rax
    setne al
    movzx rax, al
.L1279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1278
    mov rax, 0
    jmp .Lret_1274
    jmp .L1277
.L1278:
.L1277:
    jmp .L1275
.L1276:
    mov rax, r14
    cmp rax, 2
    jne .L1281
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
    je .L1283
    mov rax, 0
    jmp .Lret_1274
    jmp .L1282
.L1283:
.L1282:
    jmp .L1275
.L1281:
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
    je .L1284
    mov rax, 0
    jmp .Lret_1274
    jmp .L1275
.L1284:
.L1275:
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
    jnz .L1287
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1287:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1286
    mov rax, r13
    cmp rax, 10
    jne .L1289
    lea rax, [rel str_358]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_359]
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
    jmp .L1288
.L1289:
    lea rax, [rel str_360]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_361]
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
.L1288:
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
    jmp .Lret_1274
    jmp .L1285
.L1286:
.L1285:
    mov rax, r12
    cmp rax, 69
    jne .L1291
    lea rax, [rel str_362]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1290
.L1291:
    mov rax, r12
    cmp rax, 70
    jne .L1292
    lea rax, [rel str_363]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1290
.L1292:
    mov rax, r12
    cmp rax, 71
    jne .L1293
    lea rax, [rel str_364]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1290
.L1293:
    mov rax, r12
    cmp rax, 72
    jne .L1294
    lea rax, [rel str_365]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1290
.L1294:
    lea rax, [rel str_366]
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
.L1290:
    lea rax, [rel str_367]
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
    jmp .Lret_1274
.Lret_1274:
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
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_368]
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
    lea rax, [rel str_369]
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
    jmp .Lret_1295
    jmp .L1296
.L1297:
.L1296:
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
    jne .L1300
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1302
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1301
.L1302:
.L1301:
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
    jmp .Lret_1295
    jmp .L1299
.L1300:
.L1299:
    lea rax, [rel str_370]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 70
    jne .L1304
    lea rax, [rel str_371]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1304:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1306
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1306:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1305
    lea rax, [rel str_372]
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
    jmp .L1303
.L1305:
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
    jnz .L1308
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1308:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1307
    lea rax, [rel str_373]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1307:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_374]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1303:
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
    jz .L1311
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1312
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1312:
    test rax, rax
    setne al
    movzx rax, al
.L1311:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1310
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1309
.L1310:
.L1309:
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
.Lret_1295:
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
    jnz .L1316
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1316:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1315
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    jmp .Lret_1313
    jmp .L1314
.L1315:
.L1314:
    mov rax, r12
    cmp rax, 69
    jne .L1318
    lea rax, [rel str_375]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_376]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1317
.L1318:
    mov rax, r12
    cmp rax, 71
    jne .L1319
    lea rax, [rel str_377]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_378]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1317
.L1319:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1321
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1321:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1320
    mov rax, r12
    cmp rax, 70
    jne .L1323
    lea rax, [rel str_379]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1322
.L1323:
    lea rax, [rel str_380]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1322:
    lea rax, [rel str_381]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1317
.L1320:
    lea rax, [rel str_382]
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
.L1317:
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1313:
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
.Lret_1324:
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
.L1326:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 75
    jne .L1327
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
    lea rax, [rel str_383]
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
    lea rax, [rel str_384]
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
    lea rax, [rel str_385]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1326
.L1327:
.Lret_1325:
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
.L1329:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 74
    jne .L1330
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
    lea rax, [rel str_386]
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
    lea rax, [rel str_387]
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
    jmp .L1329
.L1330:
.Lret_1328:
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
    jl .L1333
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    jmp .L1332
.L1333:
    mov rax, r12
    add rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1332:
.Lret_1331:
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
.L1335:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    push rax
    pop rcx
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jne .L1336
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
    jnz .L1339
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1339:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1340
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1340:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1341
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1338
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1337
.L1338:
.L1337:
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
    jne .L1343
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
    jnz .L1346
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1346:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1347
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1345
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1344
.L1345:
.L1344:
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
    jmp .L1342
.L1343:
.L1342:
    jmp .L1335
.L1336:
.Lret_1334:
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
    jne .L1350
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1352
    lea rax, [rel str_389]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1351
.L1352:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1353
    lea rax, [rel str_390]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1351
.L1353:
    lea rax, [rel str_391]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1355
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1354
.L1355:
.L1354:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1357
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1356
.L1357:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L1356:
.L1351:
    jmp .Lret_1348
    jmp .L1349
.L1350:
.L1349:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 80
    jne .L1359
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_392]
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
    jnz .L1362
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1362:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1361
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1360
.L1361:
.L1360:
    mov rax, [rel glob_tipo_expr]
    push rax
    pop rcx
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .Lret_1348
    jmp .L1358
.L1359:
.L1358:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 76
    jne .L1364
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_393]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .Lret_1348
    jmp .L1363
.L1364:
.L1363:
    sub rsp, 32
    call hu_parse_primario
    add rsp, 32
.Lret_1348:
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
    jne .L1367
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    lea rax, [rel str_394]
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
    jmp .Lret_1365
    jmp .L1366
.L1367:
.L1366:
    mov rax, r12
    cmp rax, 6
    jne .L1369
    lea rax, [rel str_395]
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
    jmp .Lret_1365
    jmp .L1368
.L1369:
.L1368:
    mov rax, r12
    cmp rax, 7
    jne .L1371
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
    lea rax, [rel str_396]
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
    lea rax, [rel str_397]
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
    jmp .Lret_1365
    jmp .L1370
.L1371:
.L1370:
    mov rax, r12
    cmp rax, 25
    jne .L1373
    lea rax, [rel str_398]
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
    jmp .Lret_1365
    jmp .L1372
.L1373:
.L1372:
    mov rax, r12
    cmp rax, 26
    jne .L1375
    lea rax, [rel str_399]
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
    jmp .Lret_1365
    jmp .L1374
.L1375:
.L1374:
    mov rax, r12
    cmp rax, 27
    jne .L1377
    lea rax, [rel str_400]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1365
    jmp .L1376
.L1377:
.L1376:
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
    jz .L1380
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1380:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1379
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
    jne .L1382
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_401]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1381
.L1382:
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
.L1381:
    jmp .Lret_1365
    jmp .L1378
.L1379:
.L1378:
    mov rax, r12
    cmp rax, 36
    jne .L1384
    sub rsp, 32
    call hu_parse_dir
    add rsp, 32
    jmp .Lret_1365
    jmp .L1383
.L1384:
.L1383:
    mov rax, r12
    cmp rax, 5
    jne .L1386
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
    lea rax, [rel str_402]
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
    lea rax, [rel str_403]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .Lret_1365
    jmp .L1385
.L1386:
.L1385:
    mov rax, r12
    cmp rax, 52
    jne .L1388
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
    jmp .Lret_1365
    jmp .L1387
.L1388:
.L1387:
    mov rax, r12
    cmp rax, 3
    jne .L1390
    sub rsp, 32
    call hu_parse_nombre
    add rsp, 32
    jmp .Lret_1365
    jmp .L1389
.L1390:
.L1389:
    lea rax, [rel str_404]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_1365:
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
    jz .L1394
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
.L1394:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1393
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
    jmp .L1392
.L1393:
.L1392:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1396
    lea rax, [rel str_406]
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
    lea rax, [rel str_407]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1395
.L1396:
    lea rax, [rel str_408]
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
    lea rax, [rel str_409]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1395:
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.Lret_1391:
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
    sub rsp, 72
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
    jne .L1399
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
    je .L1401
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1403
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1402
.L1403:
.L1402:
    jmp .L1400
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
    setne al
    movzx rax, al
    test rax, rax
    jz .L1406
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1406:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1405
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1404
.L1405:
.L1404:
.L1400:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1408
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
    jne .L1410
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1412
    lea rax, [rel str_410]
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
    lea rax, [rel str_411]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1411
.L1412:
    lea rax, [rel str_412]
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
    lea rax, [rel str_413]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1411:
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
    jmp .Lret_1397
    jmp .L1409
.L1410:
.L1409:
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
    jne .L1414
    lea rax, [rel str_414]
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
    jmp .L1413
.L1414:
.L1413:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1416
    lea rax, [rel str_415]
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
    lea rax, [rel str_416]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1415
.L1416:
    lea rax, [rel str_417]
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
    lea rax, [rel str_418]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1415:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1418
    lea rax, [rel str_419]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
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
    jmp .L1417
.L1418:
.L1417:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_420]
    push rax
    pop rcx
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
    jmp .Lret_1397
    jmp .L1407
.L1408:
.L1407:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_modulo
    add rsp, 32
    jmp .Lret_1397
    jmp .L1398
.L1399:
.L1398:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1420
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_funcion
    add rsp, 32
    jmp .Lret_1397
    jmp .L1419
.L1420:
.L1419:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L1422
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_elemento
    add rsp, 32
    jmp .Lret_1397
    jmp .L1421
.L1422:
.L1421:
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
    je .L1424
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1426
    lea rax, [rel str_421]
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
    jmp .L1425
.L1426:
.L1425:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1428
    lea rax, [rel str_422]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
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
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1427
.L1428:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_423]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_424]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1427:
    jmp .Lret_1397
    jmp .L1423
.L1424:
.L1423:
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
    je .L1430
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
    jne .L1432
    lea rax, [rel str_425]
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
    jmp .L1431
.L1432:
.L1431:
    mov rax, [rbp - 64]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_426]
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
    lea rax, [rel str_427]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    mov qword [rel glob_tipo_expr], rax
    jmp .Lret_1397
    jmp .L1429
.L1430:
.L1429:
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
    jz .L1434
    lea rax, [rel str_428]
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
    jmp .L1433
.L1434:
.L1433:
    lea rax, [rel str_429]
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
.Lret_1397:
    add rsp, 72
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
    jne .L1437
    mov rax, r12
    cmp rax, 0
    jne .L1439
    lea rax, [rel str_430]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1438
.L1439:
    mov rax, r12
    cmp rax, 1
    jne .L1440
    lea rax, [rel str_431]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1438
.L1440:
    mov rax, r12
    cmp rax, 2
    jne .L1441
    lea rax, [rel str_432]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1438
.L1441:
    lea rax, [rel str_433]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1438:
    jmp .L1436
.L1437:
    mov rax, r12
    cmp rax, 0
    jne .L1443
    lea rax, [rel str_434]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1442
.L1443:
    mov rax, r12
    cmp rax, 1
    jne .L1444
    lea rax, [rel str_435]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1442
.L1444:
    mov rax, r12
    cmp rax, 2
    jne .L1445
    lea rax, [rel str_436]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1442
.L1445:
    lea rax, [rel str_437]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1442:
.L1436:
.Lret_1435:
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
    jne .L1448
    lea rax, [rel str_438]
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
    jmp .L1447
.L1448:
.L1447:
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
    je .L1450
    lea rax, [rel str_439]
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
    jmp .L1449
.L1450:
.L1449:
    mov rax, 0
    mov r15, rax
.L1451:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1453
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1453:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1452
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
    jne .L1455
    lea rax, [rel str_440]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1454
.L1455:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1456
    lea rax, [rel str_441]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1454
.L1456:
.L1454:
    lea rax, [rel str_442]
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
    je .L1458
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1457
.L1458:
.L1457:
    jmp .L1451
.L1452:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r15
    mov [rbp - 8], rax
.L1459:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1460
    sub qword [rbp - 8], 1
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1459
.L1460:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_443]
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
.Lret_1446:
    add rsp, 24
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
    sub rsp, 24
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
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1463
    lea rax, [rel str_444]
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
    jmp .L1462
.L1463:
.L1462:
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
    je .L1465
    lea rax, [rel str_445]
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
    jmp .L1464
.L1465:
.L1464:
    lea rax, [rel str_446]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 1
    mov [rbp - 8], rax
.L1466:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1468
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1468:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1467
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1470
    lea rax, [rel str_447]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1469
.L1470:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1471
    lea rax, [rel str_448]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1469
.L1471:
.L1469:
    lea rax, [rel str_449]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add qword [rbp - 8], 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1473
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1472
.L1473:
.L1472:
    jmp .L1466
.L1467:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 8]
    mov [rbp - 16], rax
.L1474:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1475
    sub qword [rbp - 16], 1
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1474
.L1475:
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    lea rax, [rel str_450]
    push rax
    pop rcx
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
    lea rax, [rel str_451]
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
.Lret_1461:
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
    je .L1478
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1480
    lea rax, [rel str_452]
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
    lea rax, [rel str_453]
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
    jmp .Lret_1476
    jmp .L1479
.L1480:
.L1479:
    lea rax, [rel str_454]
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
    jmp .Lret_1476
    jmp .L1477
.L1478:
.L1477:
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
    jne .L1482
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
    jmp .L1481
.L1482:
.L1481:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1484
    lea rax, [rel str_456]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1483
.L1484:
    lea rax, [rel str_457]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1483:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_458]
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
    jne .L1486
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1476
    jmp .L1485
.L1486:
.L1485:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1476
.Lret_1476:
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
    je .L1489
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1491
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1487
    jmp .L1490
.L1491:
.L1490:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1487
    jmp .L1488
.L1489:
.L1488:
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
    jne .L1493
    lea rax, [rel str_459]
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
    jmp .L1492
.L1493:
.L1492:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1495
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1487
    jmp .L1494
.L1495:
.L1494:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1487
.Lret_1487:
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
    sub rsp, 40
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
    lea rax, [rel str_460]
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
    lea rax, [rel str_461]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    cmp rax, 100
    jl .L1498
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1500
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_462]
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
    lea rax, [rel str_463]
    push rax
    pop rcx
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
    lea rax, [rel str_464]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1496
    jmp .L1499
.L1500:
.L1499:
    mov rax, 59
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
    jne .L1502
    lea rax, [rel str_465]
    push rax
    pop rcx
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
    jmp .Lret_1496
    jmp .L1501
.L1502:
.L1501:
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
    jne .L1504
    lea rax, [rel str_466]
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
    jmp .L1503
.L1504:
.L1503:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1506
    lea rax, [rel str_467]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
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
    jmp .L1505
.L1506:
.L1505:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_468]
    push rax
    pop rcx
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
    jmp .Lret_1496
    jmp .L1497
.L1498:
.L1497:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    lea rax, [rel str_469]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1496:
    add rsp, 40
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
    jne .L1509
    sub rsp, 32
    call hu_comparacion_unica
    add rsp, 32
    mov r13, rax
    mov rax, r13
    cmp rax, 0
    je .L1511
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
    jmp .Lret_1507
    jmp .L1510
.L1511:
.L1510:
    jmp .L1508
.L1509:
.L1508:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    lea rax, [rel str_470]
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
.Lret_1507:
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
.L1513:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1515
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1515:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1514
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
    jnz .L1518
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1518:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1517
    add r13, 1
    jmp .L1516
.L1517:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1520
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1520:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1519
    sub r13, 1
    jmp .L1516
.L1519:
    mov rax, r13
    cmp rax, 0
    jne .L1521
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
    jz .L1524
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1524:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1523
    mov rax, 0
    jmp .Lret_1512
    jmp .L1522
.L1523:
.L1522:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1527
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1527:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1526
    mov rax, r14
    cmp rax, 0
    je .L1529
    mov rax, 0
    jmp .Lret_1512
    jmp .L1528
.L1529:
.L1528:
    mov rax, r15
    mov r14, rax
    jmp .L1525
.L1526:
.L1525:
    jmp .L1516
.L1521:
.L1516:
    add r12, 1
    jmp .L1513
.L1514:
    mov rax, r14
    jmp .Lret_1512
.Lret_1512:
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
    lea rax, [rel str_471]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 9
    jne .L1532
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
    jmp .L1531
.L1532:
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
.L1531:
    lea rax, [rel str_472]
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
.Lret_1530:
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
    jz .L1536
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1537
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1537:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1538
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1538:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1539
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1539:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1535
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
    lea rax, [rel str_473]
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
    jmp .Lret_1533
    jmp .L1534
.L1535:
.L1534:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1542
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1542:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1541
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
    jne .L1544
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
    lea rax, [rel str_474]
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
    jmp .Lret_1533
    jmp .L1543
.L1544:
.L1543:
    jmp .L1540
.L1541:
.L1540:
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
    jne .L1546
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1548
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1547
.L1548:
.L1547:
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
    jmp .Lret_1533
    jmp .L1545
.L1546:
.L1545:
    lea rax, [rel str_475]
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
.Lret_1533:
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
.L1550:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1552
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1552:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1551
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
    jmp .L1550
.L1551:
    mov rax, 2
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1554
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    jmp .L1553
.L1554:
.L1553:
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
.Lret_1549:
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
.L1556:
    mov rax, r13
    cmp rax, r12
    jle .L1557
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
    jne .L1559
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1558
.L1559:
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
.L1558:
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1556
.L1557:
.Lret_1555:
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
    jl .L1562
    lea rax, [rel str_476]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1561
.L1562:
.L1561:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 0
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L1564
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    je .L1566
    lea rax, [rel str_477]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1565
.L1566:
.L1565:
    jmp .L1563
.L1564:
.L1563:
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
.L1567:
    mov rax, r14
    cmp rax, 1
    jne .L1568
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    jne .L1570
    lea rax, [rel str_478]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1569
.L1570:
.L1569:
    sub rsp, 32
    call hu_validar_diferido
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1572
    add r13, 1
    jmp .L1571
.L1572:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L1573
    sub r13, 1
    mov rax, r13
    cmp rax, 0
    jne .L1575
    mov rax, 0
    mov r14, rax
    jmp .L1574
.L1575:
.L1574:
    jmp .L1571
.L1573:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1577
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1577:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1576
    mov rax, 0
    mov r14, rax
    jmp .L1571
.L1576:
.L1571:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1567
.L1568:
.Lret_1560:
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
    jnz .L1581
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1581:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1582
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1582:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1580
    lea rax, [rel str_479]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1579
.L1580:
.L1579:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1585
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1585:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1586
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1586:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1584
    lea rax, [rel str_480]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1583
.L1584:
.L1583:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1589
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
    lea rax, [rel str_481]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1589:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1588
    lea rax, [rel str_482]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1587
.L1588:
.L1587:
.Lret_1578:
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
.L1591:
    mov rax, r13
    cmp rax, 1
    jne .L1592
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
    lea rax, [rel str_483]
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
    lea rax, [rel str_484]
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
    lea rax, [rel str_485]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 19
    jne .L1594
    mov rax, 1
    mov r13, rax
    jmp .L1593
.L1594:
    mov rax, 0
    mov r13, rax
.L1593:
    jmp .L1591
.L1592:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 20
    jne .L1596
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
    jmp .L1595
.L1596:
.L1595:
    lea rax, [rel str_486]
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
    lea rax, [rel str_487]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1590:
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
    lea rax, [rel str_488]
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
    lea rax, [rel str_489]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1597:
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
    lea rax, [rel str_490]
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
.Lret_1598:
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
    jl .L1601
    lea rax, [rel str_491]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1600
.L1601:
.L1600:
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
    lea rax, [rel str_492]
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
.Lret_1599:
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
    jle .L1604
    lea rax, [rel str_493]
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
    lea rax, [rel str_494]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1603
.L1604:
    lea rax, [rel str_495]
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
    lea rax, [rel str_496]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1603:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1606
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1605
.L1606:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1607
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
    jmp .L1605
.L1607:
    lea rax, [rel str_497]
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
    lea rax, [rel str_498]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1605:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1602:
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
    jle .L1610
    lea rax, [rel str_499]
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
    lea rax, [rel str_500]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1609
.L1610:
    lea rax, [rel str_501]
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
    lea rax, [rel str_502]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1609:
.Lret_1608:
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
    jnz .L1614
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
    lea rax, [rel str_503]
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
.L1614:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1613
    lea rax, [rel str_504]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1612
.L1613:
.L1612:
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
    jne .L1616
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1615
.L1616:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 94
    je .L1617
    lea rax, [rel str_505]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1615
.L1617:
.L1615:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_506]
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
    jz .L1620
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1620:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1621
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1621:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1622
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1622:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1623
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1623:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1619
    mov rax, 1
    mov qword [rbp - 24], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1618
.L1619:
.L1618:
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
    jnz .L1626
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1626:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1627
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1627:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1625
    mov rax, 0
    mov qword [rbp - 40], rax
    jmp .L1624
.L1625:
.L1624:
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
    jne .L1629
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
    jmp .L1628
.L1629:
.L1628:
    lea rax, [rel str_507]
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
.Lret_1611:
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
    jne .L1632
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1631
.L1632:
.L1631:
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
    jne .L1634
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1636
    lea rax, [rel str_508]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1635
.L1636:
    lea rax, [rel str_509]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1635:
    jmp .L1633
.L1634:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1638
    lea rax, [rel str_510]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1637
.L1638:
    lea rax, [rel str_511]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1637:
.L1633:
    mov rax, [rbp - 8]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1640
    lea rax, [rel str_512]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1639
.L1640:
.L1639:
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
    jne .L1642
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
    jne .L1644
    lea rax, [rel str_513]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1643
.L1644:
    lea rax, [rel str_514]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1643:
    mov rax, r12
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    lea rax, [rel str_515]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1641
.L1642:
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
    jne .L1646
    lea rax, [rel str_516]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1645
.L1646:
    lea rax, [rel str_517]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1645:
.L1641:
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
.Lret_1630:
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
    jle .L1649
    lea rax, [rel str_518]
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
    jmp .L1648
.L1649:
    lea rax, [rel str_519]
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
    lea rax, [rel str_520]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1648:
.Lret_1647:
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
    jne .L1652
    mov rax, 1
    mov r12, rax
    jmp .L1651
.L1652:
.L1651:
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
    jz .L1655
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1655:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1656
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    setne al
    movzx rax, al
.L1656:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1654
    lea rax, [rel str_521]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1653
.L1654:
.L1653:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1658
    mov rax, r15
    cmp rax, 1
    jne .L1660
    lea rax, [rel str_522]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1659
.L1660:
.L1659:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1662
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1650
    jmp .L1661
.L1662:
.L1661:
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
    jne .L1664
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1666
    lea rax, [rel str_523]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1665
.L1666:
    lea rax, [rel str_524]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1665:
    lea rax, [rel str_525]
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
    lea rax, [rel str_526]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1663
.L1664:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
.L1663:
    jmp .L1657
.L1658:
.L1657:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1650:
    add rsp, 24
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
    sub rsp, 72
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
    je .L1669
    lea rax, [rel str_527]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1668
.L1669:
.L1668:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 56
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L1670:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1671
    mov rax, r13
    cmp rax, 0
    jl .L1673
    lea rax, [rel str_528]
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
    sub rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_529]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1672
.L1673:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1674
    lea rax, [rel str_530]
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
    lea rax, [rel str_531]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1672
.L1674:
    lea rax, [rel str_532]
    push rax
    pop rcx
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
    jle .L1676
    lea rax, [rel str_533]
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
    jmp .L1675
.L1676:
.L1675:
    lea rax, [rel str_534]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1672:
    add qword [rbp - 24], 8
    jmp .L1670
.L1671:
    mov rax, 0
    mov [rbp - 32], rax
.L1677:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L1679
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1679:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1678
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
    jz .L1682
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1682:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1681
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
    jne .L1684
    lea rax, [rel str_535]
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
    jmp .L1683
.L1684:
.L1683:
    jmp .L1680
.L1681:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L1686
    lea rax, [rel str_536]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1685
.L1686:
.L1685:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1680:
    add qword [rbp - 32], 1
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    mov rax, r13
    cmp rax, 0
    jl .L1688
    lea rax, [rel str_537]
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
    lea rax, [rel str_538]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1687
.L1688:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1689
    lea rax, [rel str_539]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1687
.L1689:
    lea rax, [rel str_540]
    push rax
    pop rcx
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
    lea rax, [rel str_541]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1687:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1691
    lea rax, [rel str_542]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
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
    jmp .L1690
.L1691:
.L1690:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    je .L1693
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1692
.L1693:
.L1692:
    jmp .L1677
.L1678:
    mov rax, 57
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1667:
    add rsp, 72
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
    sub rsp, 56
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
    je .L1696
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1698
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1697
.L1698:
.L1697:
    jmp .L1695
.L1696:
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
    jz .L1701
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1701:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1700
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1699
.L1700:
.L1699:
.L1695:
    mov rax, [rbp - 32]
    cmp rax, 100
    jge .L1703
    lea rax, [rel str_543]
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
    jmp .L1702
.L1703:
.L1702:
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
    jne .L1705
    lea rax, [rel str_544]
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
    jmp .L1704
.L1705:
.L1704:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    mov rax, [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1708
    mov rax, [rbp - 8]
    cmp rax, 66
    setne al
    movzx rax, al
.L1708:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1709
    mov rax, [rbp - 8]
    cmp rax, 67
    setne al
    movzx rax, al
.L1709:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1710
    mov rax, [rbp - 8]
    cmp rax, 68
    setne al
    movzx rax, al
.L1710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1711
    mov rax, [rbp - 8]
    cmp rax, 84
    setne al
    movzx rax, al
.L1711:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1712
    mov rax, [rbp - 8]
    cmp rax, 85
    setne al
    movzx rax, al
.L1712:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1707
    lea rax, [rel str_545]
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
    jmp .L1706
.L1707:
.L1706:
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
    jnz .L1715
    mov rax, [rbp - 8]
    cmp rax, 91
    sete al
    movzx rax, al
.L1715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1714
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1713
.L1714:
    mov rax, [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1713:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1717
    mov rax, [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1719
    lea rax, [rel str_546]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1718
.L1719:
    lea rax, [rel str_547]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1718:
    jmp .L1716
.L1717:
.L1716:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1721
    lea rax, [rel str_548]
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
    lea rax, [rel str_549]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1720
.L1721:
    lea rax, [rel str_550]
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
    lea rax, [rel str_551]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1720:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1723
    lea rax, [rel str_552]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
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
    jmp .L1722
.L1723:
.L1722:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1725
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 48]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1724
.L1725:
.L1724:
    mov rax, [rbp - 48]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
.Lret_1694:
    add rsp, 56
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
    sub rsp, 56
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
    mov rax, r14
    cmp rax, 100
    jl .L1728
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1730
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    lea rax, [rel str_553]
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
    lea rax, [rel str_554]
    push rax
    pop rcx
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
    lea rax, [rel str_555]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1726
    jmp .L1729
.L1730:
.L1729:
    mov rax, 59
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
    jne .L1732
    lea rax, [rel str_556]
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
    lea rax, [rel str_557]
    push rax
    pop rcx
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1726
    jmp .L1731
.L1732:
.L1731:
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
    jne .L1734
    lea rax, [rel str_558]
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
    jmp .L1733
.L1734:
.L1733:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1736
    mov rax, 66
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1735
.L1736:
.L1735:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1739
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L1739:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1740
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L1740:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1741
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L1741:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1742
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L1742:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1743
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L1743:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1738
    lea rax, [rel str_559]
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
    jmp .L1737
.L1738:
.L1737:
    lea rax, [rel str_560]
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
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1746
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L1746:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1745
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1744
.L1745:
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1744:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1748
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1750
    lea rax, [rel str_561]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1749
.L1750:
    lea rax, [rel str_562]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1749:
    jmp .L1747
.L1748:
.L1747:
    lea rax, [rel str_563]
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
    lea rax, [rel str_564]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    lea rax, [rel str_565]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1752
    lea rax, [rel str_566]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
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
    jmp .L1751
.L1752:
.L1751:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1754
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1753
.L1754:
.L1753:
    mov rax, [rbp - 24]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    jmp .Lret_1726
    jmp .L1727
.L1728:
.L1727:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 40], rax
    mov rax, [rbp - 40]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1756
    mov rax, 66
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1755
.L1756:
.L1755:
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
    jz .L1759
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L1759:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1760
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L1760:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1761
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L1761:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1762
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L1762:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1763
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L1763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1758
    lea rax, [rel str_567]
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
    jmp .L1757
.L1758:
.L1757:
    lea rax, [rel str_568]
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
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1766
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L1766:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1765
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1764
.L1765:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1764:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1768
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1770
    lea rax, [rel str_569]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1769
.L1770:
    lea rax, [rel str_570]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1769:
    jmp .L1767
.L1768:
.L1767:
    lea rax, [rel str_571]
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
    lea rax, [rel str_572]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    lea rax, [rel str_573]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1772
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1771
.L1772:
.L1771:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
.Lret_1726:
    add rsp, 56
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
    lea rax, [rel str_574]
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
    jne .L1775
    mov rax, r14
    cmp rax, 69
    jne .L1777
    lea rax, [rel str_575]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1776
.L1777:
    mov rax, r14
    cmp rax, 70
    jne .L1778
    lea rax, [rel str_576]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1776
.L1778:
    mov rax, r14
    cmp rax, 71
    jne .L1779
    lea rax, [rel str_577]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1776
.L1779:
    lea rax, [rel str_578]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1776:
    lea rax, [rel str_579]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1773
    jmp .L1774
.L1775:
.L1774:
    lea rax, [rel str_580]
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
    jnz .L1782
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L1782:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1781
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1780
.L1781:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1784
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L1784:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1783
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_581]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1780
.L1783:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_582]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1780:
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    lea rax, [rel str_583]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1773:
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
    jnz .L1788
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L1788:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1789
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L1789:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1787
    mov rax, 1
    jmp .Lret_1785
    jmp .L1786
.L1787:
.L1786:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1792
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L1792:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1791
    mov rax, 1
    jmp .Lret_1785
    jmp .L1790
.L1791:
.L1790:
    mov rax, 0
    jmp .Lret_1785
.Lret_1785:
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
    jne .L1795
    mov rax, 69
    jmp .Lret_1793
    jmp .L1794
.L1795:
.L1794:
    mov rax, r12
    cmp rax, 68
    jne .L1797
    mov rax, 70
    jmp .Lret_1793
    jmp .L1796
.L1797:
.L1796:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1800
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L1800:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1799
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_1793
    jmp .L1798
.L1799:
.L1798:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1803
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L1803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1802
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_1793
    jmp .L1801
.L1802:
.L1801:
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
    jmp .Lret_1793
.Lret_1793:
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
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1806
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1808
    lea rax, [rel str_584]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1807
.L1808:
.L1807:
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
    jmp .L1805
.L1806:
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
    jne .L1810
    lea rax, [rel str_585]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1809
.L1810:
.L1809:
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
.L1805:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1812
    lea rax, [rel str_586]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1811
.L1812:
.L1811:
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
    cmp rax, 100
    jl .L1814
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L1816
    lea rax, [rel str_587]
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
    jmp .L1815
.L1816:
.L1815:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .Lret_1804
    jmp .L1813
.L1814:
.L1813:
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1818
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
    jmp .L1817
.L1818:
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
.L1817:
.Lret_1804:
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
    jne .L1821
    lea rax, [rel str_588]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1820
.L1821:
    mov rax, r14
    cmp rax, 67
    jne .L1822
    lea rax, [rel str_589]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1820
.L1822:
    mov rax, r14
    cmp rax, 68
    jne .L1823
    lea rax, [rel str_590]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1820
.L1823:
    mov rax, r14
    cmp rax, 87
    jne .L1824
    lea rax, [rel str_591]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1820
.L1824:
    mov rax, r14
    cmp rax, 88
    jne .L1825
    lea rax, [rel str_592]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1820
.L1825:
    lea rax, [rel str_593]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1820:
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
    jne .L1827
    lea rax, [rel str_594]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1826
.L1827:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1828
    lea rax, [rel str_595]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1826
.L1828:
.L1826:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    lea rax, [rel str_596]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1819:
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
    je .L1831
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1833
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1832
.L1833:
.L1832:
    jmp .L1830
.L1831:
.L1830:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1835
    lea rax, [rel str_597]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1834
.L1835:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
.L1834:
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
.Lret_1829:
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
    jnz .L1839
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L1839:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1840
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1841
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L1841:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1842
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1843
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L1843:
    test rax, rax
    setne al
    movzx rax, al
.L1842:
    test rax, rax
    setne al
    movzx rax, al
.L1840:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1838
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1837
.L1838:
.L1837:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1846
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1846:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1847
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1847:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1848
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L1848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1849
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1849:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1850
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1850:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1845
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
    jmp .Lret_1836
    jmp .L1844
.L1845:
.L1844:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, r14
    cmp rax, 66
    je .L1852
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1851
.L1852:
.L1851:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1855
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L1855:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1854
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1853
.L1854:
    mov rax, r15
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1853:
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
    jnz .L1858
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1858:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1857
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
    lea rax, [rel str_598]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .Lret_1836
    jmp .L1856
.L1857:
.L1856:
    mov rax, r14
    push rax
    pop rcx
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov [rbp - 16], rax
    lea rax, [rel str_599]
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
    jnz .L1861
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L1861:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1860
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1859
.L1860:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1863
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L1863:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1862
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    lea rax, [rel str_600]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1859
.L1862:
    mov rax, [rbp - 16]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    lea rax, [rel str_601]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1859:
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
    lea rax, [rel str_602]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1836:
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
    jz .L1867
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L1867:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1868
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L1868:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1869
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L1869:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1870
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L1870:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1866
    lea rax, [rel str_603]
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
    jnz .L1873
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L1873:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1872
    mov rax, r14
    cmp rax, 67
    jne .L1875
    lea rax, [rel str_604]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1874
.L1875:
    lea rax, [rel str_605]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1874:
    lea rax, [rel str_606]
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
    jmp .L1871
.L1872:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1877
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L1877:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1876
    lea rax, [rel str_607]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    lea rax, [rel str_608]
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
    jne .L1879
    lea rax, [rel str_609]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1878
.L1879:
    lea rax, [rel str_610]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1878:
    lea rax, [rel str_611]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1871
.L1876:
.L1871:
    lea rax, [rel str_612]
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
    lea rax, [rel str_613]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_1864:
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
    je .L1882
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L1881
.L1882:
    mov rax, [rel glob_fun_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1883
    lea rax, [rel str_614]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1881
.L1883:
.L1881:
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L1885
    sub rsp, 32
    call hu_diferidos_al_retornar
    add rsp, 32
    jmp .L1884
.L1885:
.L1884:
    lea rax, [rel str_615]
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
.Lret_1880:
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
    jne .L1888
    lea rax, [rel str_616]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1887
.L1888:
    lea rax, [rel str_617]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1887:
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
    jne .L1890
    lea rax, [rel str_618]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1889
.L1890:
    lea rax, [rel str_619]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1889:
.Lret_1886:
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
    jz .L1894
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
    lea rax, [rel str_620]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1893
    sub rsp, 32
    call hu_parse_al_salir
    add rsp, 32
    jmp .Lret_1891
    jmp .L1892
.L1893:
.L1892:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1897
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
.L1897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1896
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
    jz .L1900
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
.L1900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1899
    lea rax, [rel str_621]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1898
.L1899:
.L1898:
    jmp .L1895
.L1896:
.L1895:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1903
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1903:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1902
    sub rsp, 32
    call hu_parse_declaracion
    add rsp, 32
    jmp .Lret_1891
    jmp .L1901
.L1902:
.L1901:
    mov rax, r12
    cmp rax, 18
    jne .L1905
    sub rsp, 32
    call hu_parse_si
    add rsp, 32
    jmp .Lret_1891
    jmp .L1904
.L1905:
.L1904:
    mov rax, r12
    cmp rax, 21
    jne .L1907
    sub rsp, 32
    call hu_parse_mientras
    add rsp, 32
    jmp .Lret_1891
    jmp .L1906
.L1907:
.L1906:
    mov rax, r12
    cmp rax, 38
    jne .L1909
    sub rsp, 32
    call hu_parse_para
    add rsp, 32
    jmp .Lret_1891
    jmp .L1908
.L1909:
.L1908:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1912
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1911
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L1914
    mov rax, r12
    cmp rax, 22
    jne .L1916
    lea rax, [rel str_622]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1915
.L1916:
.L1915:
    lea rax, [rel str_623]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1913
.L1914:
.L1913:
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
    jne .L1918
    lea rax, [rel str_624]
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
    jmp .L1917
.L1918:
    lea rax, [rel str_625]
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
.L1917:
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_1891
    jmp .L1910
.L1911:
.L1910:
    mov rax, r12
    cmp rax, 24
    jne .L1920
    sub rsp, 32
    call hu_parse_retorno
    add rsp, 32
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    jmp .Lret_1891
    jmp .L1919
.L1920:
.L1919:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1923
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 54
    sete al
    movzx rax, al
.L1923:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1922
    sub rsp, 32
    call hu_parse_asigna_elemento
    add rsp, 32
    jmp .Lret_1891
    jmp .L1921
.L1922:
.L1921:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1926
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 59
    sete al
    movzx rax, al
.L1926:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1927
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L1927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1928
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1928:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1925
    sub rsp, 32
    call hu_parse_asigna_campo
    add rsp, 32
    jmp .Lret_1891
    jmp .L1924
.L1925:
.L1924:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1931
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
.L1931:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1930
    sub rsp, 32
    call hu_parse_asignacion
    add rsp, 32
    jmp .Lret_1891
    jmp .L1929
.L1930:
.L1929:
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    mov rax, 51
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1891:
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
    sub rsp, 56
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
.L1933:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L1934
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L1937
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L1937:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1938
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L1938:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1936
    mov rax, [rel glob_num_dir]
    cmp rax, 128
    jge .L1940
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
    jmp .L1939
.L1940:
.L1939:
    jmp .L1935
.L1936:
.L1935:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1943
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L1943:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1942
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L1941
.L1942:
.L1941:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1946
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L1946:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1945
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L1944
.L1945:
.L1944:
    add qword [rbp - 8], 1
    jmp .L1933
.L1934:
    mov rax, r12
    mov qword [rbp - 8], rax
.L1947:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1949
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L1949:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1948
    add qword [rbp - 8], 1
    jmp .L1947
.L1948:
.L1950:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1952
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L1952:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1951
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1955
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L1955:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1954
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
    jne .L1957
    add r15, 1
    jmp .L1956
.L1957:
    add r14, 8
.L1956:
    jmp .L1953
.L1954:
.L1953:
    add qword [rbp - 8], 1
    jmp .L1950
.L1951:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L1959
.L1960:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1962
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L1962:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1961
    add qword [rbp - 8], 1
    jmp .L1960
.L1961:
.L1963:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1965
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L1965:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1964
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1968
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L1968:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1967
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
    jne .L1970
    add r15, 1
    jmp .L1969
.L1970:
    add r14, 8
.L1969:
    jmp .L1966
.L1967:
.L1966:
    add qword [rbp - 8], 1
    jmp .L1963
.L1964:
    jmp .L1958
.L1959:
.L1958:
.L1971:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L1972
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1975
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L1975:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1974
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L1976:
    mov rax, [rbp - 16]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L1978
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L1978:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1977
    mov rax, 1
    mov qword [rbp - 24], rax
    add qword [rbp - 16], 1
    jmp .L1976
.L1977:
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
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1981
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L1981:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1980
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
    je .L1983
    mov rax, 100
    add rax, [rbp - 40]
    mov qword [rbp - 32], rax
    jmp .L1982
.L1983:
.L1982:
    jmp .L1979
.L1980:
.L1979:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1985
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L1984
.L1985:
.L1984:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1988
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L1988:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1987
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
    jmp .L1986
.L1987:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1990
    mov rax, [rbp - 32]
    cmp rax, 100
    setge al
    movzx rax, al
.L1990:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1989
    mov rax, [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    push rax
    pop rcx
    sub rsp, 32
    call hu_redondear8
    add rsp, 32
    add r14, rax
    jmp .L1986
.L1989:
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
    jne .L1991
    add r15, 1
    jmp .L1986
.L1991:
    add r14, 8
.L1986:
    jmp .L1973
.L1974:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L1992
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
    jne .L1994
    add r15, 1
    jmp .L1993
.L1994:
    add r14, 8
.L1993:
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
    jne .L1996
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1999
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L1999:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1998
    add r15, 1
    jmp .L1997
.L1998:
    add r14, 8
.L1997:
    jmp .L1995
.L1996:
.L1995:
    jmp .L1973
.L1992:
.L1973:
    add qword [rbp - 8], 1
    jmp .L1971
.L1972:
    mov rax, r14
    jmp .Lret_1932
.Lret_1932:
    add rsp, 56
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
    jge .L2002
    mov rax, 8
    jmp .Lret_2000
    jmp .L2001
.L2002:
.L2001:
    mov rax, r12
    add rax, 7
    push rax
    mov rax, 8
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    shl rax, 3
    jmp .Lret_2000
.Lret_2000:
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
    jnz .L2006
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2006:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2007
    mov rax, r13
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2007:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2008
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2008:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2005
    mov rax, 0
    jmp .Lret_2003
    jmp .L2004
.L2005:
.L2004:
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
    jz .L2010
    mov rax, 0
    jmp .Lret_2003
    jmp .L2009
.L2010:
.L2009:
    mov rax, 1
    jmp .Lret_2003
.Lret_2003:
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
    jne .L2013
    mov rax, 0
    jmp .Lret_2011
    jmp .L2012
.L2013:
.L2012:
.L2014:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2016
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2017
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2017:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2015
    add r12, 1
    jmp .L2014
.L2015:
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
    jz .L2020
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2020:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2021
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2021:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2022
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2022:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2019
    mov rax, 1
    jmp .Lret_2011
    jmp .L2018
.L2019:
.L2018:
    mov rax, 0
    jmp .Lret_2011
.Lret_2011:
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
    sub rsp, 120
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
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2025
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2024
.L2025:
.L2024:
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
    mov [rbp - 8], rax
    mov rax, 0
    mov [rbp - 16], rax
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2027
    mov rax, 4
    mov qword [rbp - 16], rax
    jmp .L2026
.L2027:
.L2026:
    mov rax, 1
    add rax, [rbp - 16]
    push rax
    mov rax, 2
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    mov rax, rdx
    mov [rbp - 24], rax
    mov rax, 0
    mov [rbp - 32], rax
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L2029
    mov rax, [rbp - 8]
    add rax, 15
    push rax
    mov rax, 16
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    imul rax, 16
    mov qword [rbp - 32], rax
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L2031
    add qword [rbp - 32], 8
    jmp .L2030
.L2031:
.L2030:
    jmp .L2028
.L2029:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2033
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    mov rax, 8
    mov qword [rbp - 32], rax
    jmp .L2028
.L2032:
.L2028:
    lea rax, [rel str_626]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 0
    jl .L2035
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r13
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
    lea rax, [rel str_627]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2034
.L2035:
.L2034:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    lea rax, [rel str_628]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r13
    cmp rax, 0
    jl .L2037
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_est_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r13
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
    lea rax, [rel str_629]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2036
.L2037:
.L2036:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    lea rax, [rel str_630]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 16]
    cmp rax, 4
    jne .L2039
    lea rax, [rel str_631]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2038
.L2039:
.L2038:
    lea rax, [rel str_632]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L2041
    lea rax, [rel str_633]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2040
.L2041:
.L2040:
    mov rax, 0
    mov [rbp - 40], rax
    mov rax, r13
    cmp rax, 0
    jl .L2043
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
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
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
    mov [rbp - 64], rax
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 72], rax
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2045
    lea rax, [rel str_634]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_635]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2044
.L2045:
    lea rax, [rel str_636]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 64]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_637]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2044:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2047
    lea rax, [rel str_638]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2046
.L2047:
    lea rax, [rel str_639]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2046:
    mov rax, 53
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2042
.L2043:
.L2042:
    mov rax, 52
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.L2048:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2050
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2050:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2049
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 88], rax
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
    mov rax, [rbp - 80]
    push rax
    mov rax, [rbp - 88]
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
    mov [rbp - 96], rax
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 104], rax
    mov rax, [rbp - 104]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2052
    lea rax, [rel str_640]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 104]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    lea rax, [rel str_641]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2051
.L2052:
    lea rax, [rel str_642]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 96]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    lea rax, [rel str_643]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2051:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2054
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L2056
    lea rax, [rel str_644]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2055
.L2056:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2057
    lea rax, [rel str_645]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2055
.L2057:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L2058
    lea rax, [rel str_646]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2055
.L2058:
    lea rax, [rel str_647]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2055:
    jmp .L2053
.L2054:
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L2060
    lea rax, [rel str_648]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2059
.L2060:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2061
    lea rax, [rel str_649]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2059
.L2061:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L2062
    lea rax, [rel str_650]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2059
.L2062:
    lea rax, [rel str_651]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2059:
.L2053:
    add qword [rbp - 40], 1
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L2064
    mov rax, 58
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2063
.L2064:
.L2063:
    jmp .L2048
.L2049:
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
    jne .L2066
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    jmp .L2065
.L2066:
.L2065:
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    lea rax, [rel str_652]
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
    lea rax, [rel str_653]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L2068
    lea rax, [rel str_654]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2067
.L2068:
.L2067:
    mov rax, [rbp - 16]
    cmp rax, 4
    jne .L2070
    lea rax, [rel str_655]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2069
.L2070:
.L2069:
    lea rax, [rel str_656]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_2023:
    add rsp, 120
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
    jne .L2073
    lea rax, [rel str_657]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2072
.L2073:
.L2072:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2075
    lea rax, [rel str_658]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2074
.L2075:
.L2074:
.Lret_2071:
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
    je .L2078
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2080
    lea rax, [rel str_659]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2079
.L2080:
    lea rax, [rel str_660]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2079:
    jmp .L2077
.L2078:
.L2077:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2082
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2084
    lea rax, [rel str_661]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2083
.L2084:
    lea rax, [rel str_662]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2083:
    jmp .L2081
.L2082:
.L2081:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2086
    lea rax, [rel str_663]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2085
.L2086:
.L2085:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2088
    lea rax, [rel str_664]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2087
.L2088:
.L2087:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2090
    lea rax, [rel str_665]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2089
.L2090:
.L2089:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2092
    lea rax, [rel str_666]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2091
.L2092:
.L2091:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2094
    lea rax, [rel str_667]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2093
.L2094:
.L2093:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2096
    lea rax, [rel str_668]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2095
.L2096:
.L2095:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2098
    lea rax, [rel str_669]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2097
.L2098:
.L2097:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2100
    lea rax, [rel str_670]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2099
.L2100:
.L2099:
.Lret_2076:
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
    jne .L2103
    mov rax, 0
    mov r12, rax
    mov rax, 0
    mov r13, rax
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2106
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2106:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2107
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2107:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2108
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2105
    mov rax, 1
    mov r12, rax
    lea rax, [rel str_671]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2104
.L2105:
.L2104:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2111
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2111:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2112
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2112:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2113
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2113:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2114
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2110
    mov rax, 1
    mov r13, rax
    lea rax, [rel str_672]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2109
.L2110:
.L2109:
    lea rax, [rel str_673]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, r12
    cmp rax, 1
    jne .L2116
    lea rax, [rel str_674]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2115
.L2116:
.L2115:
    mov rax, r13
    cmp rax, 1
    jne .L2118
    lea rax, [rel str_675]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2117
.L2118:
.L2117:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2120
    lea rax, [rel str_676]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2119
.L2120:
.L2119:
    lea rax, [rel str_677]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2102
.L2103:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2122
    lea rax, [rel str_678]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2124
    lea rax, [rel str_679]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2123
.L2124:
.L2123:
    lea rax, [rel str_680]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2121
.L2122:
    lea rax, [rel str_681]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2126
    lea rax, [rel str_682]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2125
.L2126:
.L2125:
    lea rax, [rel str_683]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2121:
.L2102:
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
    jnz .L2129
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2128
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2131
    lea rax, [rel str_684]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2130
.L2131:
    lea rax, [rel str_685]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2130:
    jmp .L2127
.L2128:
.L2127:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2133
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2135
    lea rax, [rel str_686]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2134
.L2135:
    lea rax, [rel str_687]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2134:
    jmp .L2132
.L2133:
.L2132:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2137
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2139
    lea rax, [rel str_688]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2138
.L2139:
    lea rax, [rel str_689]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2138:
    jmp .L2136
.L2137:
.L2136:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2141
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2143
    lea rax, [rel str_690]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    lea rax, [rel str_691]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2142
.L2143:
    lea rax, [rel str_692]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2142:
    jmp .L2140
.L2141:
.L2140:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2145
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2147
    lea rax, [rel str_693]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2146
.L2147:
    lea rax, [rel str_694]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2146:
    jmp .L2144
.L2145:
.L2144:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2149
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2151
    lea rax, [rel str_695]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2150
.L2151:
    lea rax, [rel str_696]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2150:
    jmp .L2148
.L2149:
.L2148:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2153
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2155
    lea rax, [rel str_697]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2154
.L2155:
    lea rax, [rel str_698]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2154:
    jmp .L2152
.L2153:
.L2152:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2157
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2159
    lea rax, [rel str_699]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2158
.L2159:
    lea rax, [rel str_700]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2158:
    jmp .L2156
.L2157:
.L2156:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2161
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2163
    lea rax, [rel str_701]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2162
.L2163:
    lea rax, [rel str_702]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2162:
    jmp .L2160
.L2161:
.L2160:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2165
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2167
    lea rax, [rel str_703]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2166
.L2167:
    lea rax, [rel str_704]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2169
    lea rax, [rel str_705]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2168
.L2169:
.L2168:
    lea rax, [rel str_706]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2166:
    jmp .L2164
.L2165:
.L2164:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2171
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2173
    lea rax, [rel str_707]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2172
.L2173:
    lea rax, [rel str_708]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2172:
    jmp .L2170
.L2171:
.L2170:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2175
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2177
    lea rax, [rel str_709]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2176
.L2177:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2179
    lea rax, [rel str_710]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2178
.L2179:
    lea rax, [rel str_711]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2178:
    lea rax, [rel str_712]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2176:
    jmp .L2174
.L2175:
.L2174:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2181
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2183
    lea rax, [rel str_713]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2182
.L2183:
    lea rax, [rel str_714]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2185
    lea rax, [rel str_715]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2184
.L2185:
.L2184:
    lea rax, [rel str_716]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2182:
    jmp .L2180
.L2181:
.L2180:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2187
    lea rax, [rel str_717]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2186
.L2187:
.L2186:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2189
    lea rax, [rel str_718]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2188
.L2189:
.L2188:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2192
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2192:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2191
    lea rax, [rel str_719]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2190
.L2191:
.L2190:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2194
    lea rax, [rel str_720]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r14, rax
.L2195:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2196
    lea rax, [rel str_721]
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
    jne .L2198
    lea rax, [rel str_722]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2197
.L2198:
    lea rax, [rel str_723]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2197:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2200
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
    jmp .L2199
.L2200:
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
    lea rax, [rel str_724]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2199:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2202
    lea rax, [rel str_725]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2201
.L2202:
.L2201:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add r14, 1
    jmp .L2195
.L2196:
    jmp .L2193
.L2194:
.L2193:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2204
    lea rax, [rel str_726]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r15, rax
.L2205:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2206
    lea rax, [rel str_727]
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
    lea rax, [rel str_728]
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
.L2207:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2208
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
    jz .L2211
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2210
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
    jne .L2213
    mov rax, 10
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2212
.L2213:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2214
    mov rax, 9
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2212
.L2214:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2215
    mov rax, 0
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2212
.L2215:
    movzx eax, byte [rbp - 40]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2212:
    jmp .L2209
.L2210:
    movzx eax, byte [rbp - 32]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2209:
    lea rax, [rel str_729]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add qword [rbp - 8], 1
    jmp .L2207
.L2208:
    lea rax, [rel str_730]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    add r15, 1
    jmp .L2205
.L2206:
    jmp .L2203
.L2204:
.L2203:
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
.L2216:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2217
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2219
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2222
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2221
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2220
.L2221:
    add qword [rbp - 56], 1
.L2220:
    jmp .L2218
.L2219:
.L2218:
    add qword [rbp - 64], 1
    jmp .L2216
.L2217:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2224
    lea rax, [rel str_731]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov qword [rbp - 64], rax
.L2225:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2226
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2229
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2229:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2230
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2230:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2228
    lea rax, [rel str_732]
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
    jne .L2232
    lea rax, [rel str_733]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2231
.L2232:
    lea rax, [rel str_734]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2231:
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
    jne .L2234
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
    jmp .L2233
.L2234:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2236
    lea rax, [rel str_735]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2235
.L2236:
.L2235:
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
    jne .L2238
    lea rax, [rel str_736]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2237
.L2238:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2239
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
    jmp .L2237
.L2239:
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
    lea rax, [rel str_737]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2237:
.L2233:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2241
    lea rax, [rel str_738]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2240
.L2241:
.L2240:
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2227
.L2228:
.L2227:
    add qword [rbp - 64], 1
    jmp .L2225
.L2226:
    jmp .L2223
.L2224:
.L2223:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2243
    lea rax, [rel str_739]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2245
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2247
    lea rax, [rel str_740]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2246
.L2247:
    lea rax, [rel str_741]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2246:
    jmp .L2244
.L2245:
.L2244:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2249
    lea rax, [rel str_742]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2248
.L2249:
.L2248:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2252
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2252:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2251
    lea rax, [rel str_743]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2250
.L2251:
.L2250:
    mov rax, 0
    mov qword [rbp - 64], rax
.L2253:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2254
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2257
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2258
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2258:
    test rax, rax
    setne al
    movzx rax, al
.L2257:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2256
    lea rax, [rel str_744]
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
    lea rax, [rel str_745]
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
    jmp .L2255
.L2256:
.L2255:
    add qword [rbp - 64], 1
    jmp .L2253
.L2254:
    jmp .L2242
.L2243:
.L2242:
.Lret_2101:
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
.L2260:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2261
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2264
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
    lea rax, [rel str_746]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2265
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2265:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2263
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2262
.L2263:
.L2262:
    add r12, 1
    jmp .L2260
.L2261:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2267
    mov rax, 0
    mov r12, rax
.L2268:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2269
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    add r12, 1
    jmp .L2268
.L2269:
    jmp .Lret_2259
    jmp .L2266
.L2267:
.L2266:
    mov rax, 1
    mov r13, rax
.L2270:
    mov rax, r13
    cmp rax, 1
    jne .L2271
    mov rax, 0
    mov r13, rax
    mov rax, 0
    mov r14, rax
.L2272:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2273
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2275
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
.L2276:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2277
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2279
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
    jz .L2282
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2281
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
    jmp .L2280
.L2281:
.L2280:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2285
    mov rax, r15
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2286
    mov rax, r15
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2286:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2284
    mov rax, 0
    mov [rbp - 24], rax
.L2287:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2288
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2291
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2291:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2292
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
.L2292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2290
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
    jmp .L2289
.L2290:
.L2289:
    add qword [rbp - 24], 1
    jmp .L2287
.L2288:
    jmp .L2283
.L2284:
.L2283:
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
    jz .L2295
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2294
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
    jmp .L2293
.L2294:
.L2293:
    jmp .L2278
.L2279:
.L2278:
    add r15, 1
    jmp .L2276
.L2277:
    jmp .L2274
.L2275:
.L2274:
    add r14, 1
    jmp .L2272
.L2273:
    jmp .L2270
.L2271:
.Lret_2259:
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
.Lret_2296:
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
    jnz .L2300
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2300:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2299
    mov rax, 0
    jmp .Lret_2297
    jmp .L2298
.L2299:
.L2298:
    mov rax, r13
    jmp .Lret_2297
.Lret_2297:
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
    sub rsp, 248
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
    lea rax, [rel str_747]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2303
    lea rax, [rel str_748]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2302
.L2303:
.L2302:
    lea rax, [rel str_749]
    push rax
    pop rcx
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    mov rax, 0
    mov r12, rax
.L2304:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    je .L2305
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 10
    jne .L2307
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
    lea rax, [rel str_750]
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
    jz .L2309
    lea rax, [rel str_751]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2308
.L2309:
.L2308:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L2311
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
    jne .L2313
    lea rax, [rel str_752]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2312
.L2313:
.L2312:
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
    jne .L2315
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2314
.L2315:
.L2314:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2310
.L2311:
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2310:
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
    jmp .L2306
.L2307:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 15
    jne .L2316
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2306
.L2316:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 16
    jne .L2317
    mov rax, 1
    mov r12, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2306
.L2317:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 47
    jne .L2318
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 0
    mov r14, rax
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2321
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
    lea rax, [rel str_753]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2321:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2320
    mov rax, 1
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2319
.L2320:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2323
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
    lea rax, [rel str_754]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2322
    mov rax, 2
    mov r14, rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2319
.L2322:
.L2319:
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
    je .L2325
    lea rax, [rel str_755]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2324
.L2325:
.L2324:
    mov rax, [rel glob_num_est]
    cmp rax, 128
    jl .L2327
    lea rax, [rel str_756]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2326
.L2327:
.L2326:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    mov rax, 50
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, [rel glob_num_cam]
    mov [rbp - 16], rax
    mov rax, 0
    mov [rbp - 24], rax
.L2328:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2330
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2330:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2329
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2332
    lea rax, [rel str_757]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2331
.L2332:
.L2331:
    mov rax, [rel glob_num_cam]
    cmp rax, 1024
    jl .L2334
    lea rax, [rel str_758]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2333
.L2334:
.L2333:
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2328
.L2329:
    mov rax, 2
    push rax
    pop rcx
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    mov rax, 1
    mov [rbp - 48], rax
    mov rax, 0
    mov [rbp - 56], rax
    mov rax, r14
    cmp rax, 2
    jne .L2336
    mov rax, 0
    mov [rbp - 64], rax
.L2337:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 24]
    jge .L2338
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    add qword [rbp - 64], 1
    jmp .L2337
.L2338:
    jmp .L2335
.L2336:
    mov rax, r14
    cmp rax, 1
    jne .L2339
    mov rax, 0
    mov [rbp - 80], rax
.L2340:
    mov rax, [rbp - 80]
    cmp rax, [rbp - 24]
    jge .L2341
    mov rax, [rbp - 16]
    add rax, [rbp - 80]
    mov [rbp - 88], rax
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_alin_tipo
    add rsp, 32
    mov [rbp - 96], rax
    mov rax, [rbp - 96]
    cmp rax, [rbp - 48]
    jle .L2343
    mov rax, [rbp - 96]
    mov qword [rbp - 48], rax
    jmp .L2342
.L2343:
.L2342:
    mov rax, [rbp - 56]
    add rax, [rbp - 96]
    sub rax, 1
    push rax
    mov rax, [rbp - 96]
    pop rcx
    xchg rax, rcx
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    add qword [rbp - 80], 1
    jmp .L2340
.L2341:
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    push rax
    mov rax, [rbp - 48]
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
    jmp .L2335
.L2339:
    mov rax, 8
    mov [rbp - 104], rax
.L2344:
    mov rax, [rbp - 104]
    cmp rax, 1
    jl .L2345
    mov rax, 0
    mov [rbp - 112], rax
.L2346:
    mov rax, [rbp - 112]
    cmp rax, [rbp - 24]
    jge .L2347
    mov rax, [rbp - 16]
    add rax, [rbp - 112]
    mov [rbp - 120], rax
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    sub rsp, 32
    call hu_alin_tipo
    add rsp, 32
    mov [rbp - 128], rax
    mov rax, [rbp - 104]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2350
    mov rax, [rbp - 128]
    cmp rax, 8
    setge al
    movzx rax, al
.L2350:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2351
    mov rax, [rbp - 128]
    cmp rax, [rbp - 104]
    sete al
    movzx rax, al
.L2351:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2349
    mov rax, [rbp - 128]
    cmp rax, [rbp - 48]
    jle .L2353
    mov rax, [rbp - 128]
    mov qword [rbp - 48], rax
    jmp .L2352
.L2353:
.L2352:
    mov rax, [rbp - 56]
    add rax, [rbp - 128]
    sub rax, 1
    push rax
    mov rax, [rbp - 128]
    pop rcx
    xchg rax, rcx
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
    push rax
    pop rcx
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    add qword [rbp - 56], rax
    jmp .L2348
.L2349:
.L2348:
    add qword [rbp - 112], 1
    jmp .L2346
.L2347:
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 104]
    cqo
    idiv rcx
    mov qword [rbp - 104], rax
    jmp .L2344
.L2345:
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    push rax
    mov rax, [rbp - 48]
    pop rcx
    xchg rax, rcx
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
.L2335:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2355
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2354
.L2355:
.L2354:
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
    jmp .L2306
.L2318:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 14
    jne .L2356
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
    je .L2358
    lea rax, [rel str_759]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2357
.L2358:
.L2357:
    mov rax, [rel glob_num_glob]
    cmp rax, 512
    jl .L2360
    lea rax, [rel str_760]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2359
.L2360:
.L2359:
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
    jne .L2362
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2364
    lea rax, [rel str_761]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2363
.L2364:
.L2363:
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
    jne .L2366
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
    jmp .L2365
.L2366:
.L2365:
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2368
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2371
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 7
    setne al
    movzx rax, al
.L2371:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2370
    lea rax, [rel str_762]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2369
.L2370:
.L2369:
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2367
.L2368:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2373
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2373:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2372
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
    jne .L2375
    mov rax, [rbp - 152]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2374
.L2375:
.L2374:
    jmp .L2367
.L2372:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2376
    mov rax, 1
    mov qword [rbp - 152], rax
    jmp .L2367
.L2376:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2378
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 27
    setne al
    movzx rax, al
.L2378:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2377
    lea rax, [rel str_763]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2367
.L2377:
.L2367:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2361
.L2362:
.L2361:
    mov rax, 51
    push rax
    pop rcx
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
    jmp .L2306
.L2356:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    jne .L2379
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
    jne .L2381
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
    push rax
    pop rcx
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
    jnz .L2384
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2384:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2383
    lea rax, [rel str_764]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2382
.L2383:
.L2382:
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 176], rax
    mov rax, 53
    push rax
    pop rcx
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
    jmp .L2380
.L2381:
.L2380:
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
    jz .L2387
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
.L2387:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2386
    lea rax, [rel str_765]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2385
.L2386:
.L2385:
    mov rax, [rbp - 176]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2390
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
.L2390:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2389
    lea rax, [rel str_766]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2388
.L2389:
.L2388:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2392
    lea rax, [rel str_767]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2391
.L2392:
.L2391:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    je .L2394
    lea rax, [rel str_768]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2393
.L2394:
.L2393:
.L2395:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2397
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2398
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
.L2398:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2396
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L2400
    mov rax, [rbp - 184]
    cmp rax, 4
    jge .L2402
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
    jmp .L2401
.L2402:
.L2401:
    add qword [rbp - 184], 1
    jmp .L2399
.L2400:
.L2399:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2395
.L2396:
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
    jz .L2405
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2405:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2404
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
    mov [rbp - 208], rax
    mov rax, [rbp - 208]
    push rax
    pop rcx
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2408
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2409
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    lea rax, [rel str_769]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2409:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2407
    lea rax, [rel str_770]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2406
.L2407:
.L2406:
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 208]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2403
.L2404:
.L2403:
    mov rax, [rbp - 184]
    cmp rax, 4
    jle .L2411
    lea rax, [rel str_771]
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
    jmp .L2410
.L2411:
.L2410:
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
.L2412:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2414
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2414:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2413
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2412
.L2413:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2416
    mov rax, 1
    mov [rbp - 216], rax
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
.L2417:
    mov rax, [rbp - 216]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2419
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2419:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2418
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2421
    add qword [rbp - 216], 1
    jmp .L2420
.L2421:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L2422
    sub qword [rbp - 216], 1
    jmp .L2420
.L2422:
.L2420:
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2417
.L2418:
    jmp .L2415
.L2416:
.L2415:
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
    jmp .L2306
.L2379:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 17
    jne .L2423
    lea rax, [rel str_772]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2306
.L2423:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L2424
    lea rax, [rel str_773]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2306
.L2424:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2427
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
.L2427:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2426
    lea rax, [rel str_774]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2425
.L2426:
.L2425:
    lea rax, [rel str_775]
    push rax
    pop rcx
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2306:
    jmp .L2304
.L2305:
    mov rax, 0
    mov [rbp - 224], rax
    mov rax, 0
    mov [rbp - 232], rax
.L2428:
    mov rax, [rbp - 232]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2429
    mov rax, [rbp - 232]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 232]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_776]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2431
    mov rax, 1
    mov qword [rbp - 224], rax
    jmp .L2430
.L2431:
.L2430:
    add qword [rbp - 232], 1
    jmp .L2428
.L2429:
    mov rax, [rbp - 224]
    cmp rax, 0
    jne .L2433
    lea rax, [rel str_777]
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
    jmp .L2432
.L2433:
.L2432:
    sub rsp, 32
    call hu_ejecutar_purga
    add rsp, 32
    mov rax, 0
    mov [rbp - 240], rax
.L2434:
    mov rax, [rbp - 240]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2435
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2437
    mov rax, [rbp - 240]
    push rax
    pop rcx
    sub rsp, 32
    call hu_revisar_funcion
    add rsp, 32
    jmp .L2436
.L2437:
.L2436:
    add qword [rbp - 240], 1
    jmp .L2434
.L2435:
    mov rax, 0
    mov qword [rbp - 240], rax
.L2438:
    mov rax, [rbp - 240]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2439
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2441
    mov rax, [rbp - 240]
    push rax
    pop rcx
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    jmp .L2440
.L2441:
.L2440:
    add qword [rbp - 240], 1
    jmp .L2438
.L2439:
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
.Lret_2301:
    add rsp, 248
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
    jge .L2444
    lea rax, [rel str_778]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2442
    jmp .L2443
.L2444:
.L2443:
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
.L2445:
    mov rax, r15
    cmp rax, r12
    jge .L2446
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov [rbp - 8], rax
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_779]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2448
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L2447
.L2448:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_780]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2449
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L2447
.L2449:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_781]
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
    jz .L2450
    lea rax, [rel str_782]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    lea rax, [rel str_783]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2442
    jmp .L2447
.L2450:
.L2447:
    add r15, 1
    jmp .L2445
.L2446:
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
    jne .L2452
    lea rax, [rel str_784]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2442
    jmp .L2451
.L2452:
.L2451:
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
    jl .L2454
    mov rax, 0
    push rax
    lea rax, [rel str_785]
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
    jmp .L2453
.L2454:
.L2453:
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
    je .L2456
    lea rax, [rel str_786]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    mov rax, 1
    jmp .Lret_2442
    jmp .L2455
.L2456:
.L2455:
    mov rax, 0
    jmp .Lret_2442
.Lret_2442:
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
    str_352: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_353: db 99, 108, 10, 0
    str_354: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_355: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_356: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_357: db 0
    str_358: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_359: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_360: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_361: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_362: db 32, 32, 32, 32, 97, 100, 100, 0
    str_363: db 32, 32, 32, 32, 115, 117, 98, 0
    str_364: db 32, 32, 32, 32, 109, 117, 108, 0
    str_365: db 32, 32, 32, 32, 100, 105, 118, 0
    str_366: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_367: db 120, 109, 109, 48, 44, 32, 0
    str_368: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_369: db 99, 108, 10, 0
    str_370: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_371: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_372: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_373: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_374: db 114, 99, 120, 10, 0
    str_375: db 32, 32, 32, 32, 97, 100, 100, 0
    str_376: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_377: db 32, 32, 32, 32, 109, 117, 108, 0
    str_378: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_379: db 32, 32, 32, 32, 115, 117, 98, 0
    str_380: db 32, 32, 32, 32, 100, 105, 118, 0
    str_381: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_382: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_383: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_384: db 46, 76, 0
    str_385: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_386: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_387: db 46, 76, 0
    str_388: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_389: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_390: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_391: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_392: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_393: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_394: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_395: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_396: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_397: db 93, 10, 0
    str_398: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_399: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_400: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_401: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_402: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_403: db 93, 10, 0
    str_404: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_405: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_406: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_407: db 93, 10, 0
    str_408: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_409: db 93, 10, 0
    str_410: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_411: db 93, 10, 0
    str_412: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_413: db 93, 10, 0
    str_414: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_415: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_416: db 93, 10, 0
    str_417: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_418: db 93, 10, 0
    str_419: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_420: db 91, 114, 99, 120, 93, 10, 0
    str_421: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_422: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_423: db 91, 114, 98, 112, 32, 45, 32, 0
    str_424: db 93, 10, 0
    str_425: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_426: db 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_427: db 93, 10, 0
    str_428: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_429: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_430: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_431: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_432: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_433: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_434: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_435: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_436: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_437: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_438: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_439: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_440: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_441: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_442: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_443: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_444: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_445: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_446: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_447: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_448: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_449: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_450: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_451: db 95, 95, 0
    str_452: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_453: db 93, 10, 0
    str_454: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_455: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_456: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_457: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_458: db 93, 10, 0
    str_459: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_460: db 114, 97, 120, 0
    str_461: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_462: db 114, 97, 120, 0
    str_463: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_464: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_465: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_466: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_467: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_468: db 91, 114, 99, 120, 93, 10, 0
    str_469: db 91, 114, 99, 120, 93, 10, 0
    str_470: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_471: db 32, 32, 32, 32, 106, 0
    str_472: db 32, 46, 76, 0
    str_473: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_474: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_475: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_476: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_477: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_478: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_479: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_480: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_481: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_482: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_483: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_484: db 46, 76, 0
    str_485: db 58, 10, 0
    str_486: db 46, 76, 0
    str_487: db 58, 10, 0
    str_488: db 46, 76, 0
    str_489: db 58, 10, 0
    str_490: db 32, 46, 76, 0
    str_491: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_492: db 32, 32, 32, 32, 106, 109, 112, 0
    str_493: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_494: db 44, 32, 0
    str_495: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_496: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_497: db 91, 114, 98, 112, 32, 45, 32, 0
    str_498: db 93, 0
    str_499: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_500: db 44, 32, 114, 97, 120, 10, 0
    str_501: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_502: db 93, 44, 32, 114, 97, 120, 10, 0
    str_503: db 101, 110, 0
    str_504: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_505: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_506: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_507: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_508: db 32, 32, 32, 32, 106, 97, 0
    str_509: db 32, 32, 32, 32, 106, 103, 0
    str_510: db 32, 32, 32, 32, 106, 97, 101, 0
    str_511: db 32, 32, 32, 32, 106, 103, 101, 0
    str_512: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_513: db 32, 32, 32, 32, 106, 97, 101, 0
    str_514: db 32, 32, 32, 32, 106, 103, 101, 0
    str_515: db 32, 32, 32, 32, 106, 109, 112, 0
    str_516: db 32, 32, 32, 32, 106, 98, 0
    str_517: db 32, 32, 32, 32, 106, 108, 0
    str_518: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_519: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_520: db 93, 10, 0
    str_521: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_522: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_523: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_524: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_525: db 91, 114, 98, 112, 32, 45, 32, 0
    str_526: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_527: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_528: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_529: db 93, 44, 32, 48, 10, 0
    str_530: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_531: db 93, 44, 32, 48, 10, 0
    str_532: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_533: db 32, 43, 32, 0
    str_534: db 93, 44, 32, 48, 10, 0
    str_535: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_536: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_537: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_538: db 93, 10, 0
    str_539: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_540: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_541: db 93, 10, 0
    str_542: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_543: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_544: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_545: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_546: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_547: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_548: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_549: db 93, 10, 0
    str_550: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 103, 108, 111, 98, 95, 0
    str_551: db 93, 10, 0
    str_552: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_553: db 114, 97, 120, 0
    str_554: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_555: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_556: db 114, 97, 120, 0
    str_557: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_558: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_559: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_560: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_561: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_562: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_563: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_564: db 114, 100, 120, 0
    str_565: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_566: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_567: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_568: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_569: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_570: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_571: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_572: db 114, 100, 120, 0
    str_573: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_574: db 91, 114, 99, 120, 93, 10, 0
    str_575: db 32, 32, 32, 32, 97, 100, 100, 0
    str_576: db 32, 32, 32, 32, 115, 117, 98, 0
    str_577: db 32, 32, 32, 32, 109, 117, 108, 0
    str_578: db 32, 32, 32, 32, 100, 105, 118, 0
    str_579: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_580: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_581: db 99, 108, 10, 0
    str_582: db 114, 99, 120, 10, 0
    str_583: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_584: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_585: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_586: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_587: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_588: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_589: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_590: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_591: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_592: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_593: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_594: db 113, 119, 111, 114, 100, 32, 0
    str_595: db 113, 119, 111, 114, 100, 32, 0
    str_596: db 44, 32, 0
    str_597: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_598: db 114, 97, 120, 10, 0
    str_599: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_600: db 99, 108, 10, 0
    str_601: db 114, 99, 120, 10, 0
    str_602: db 114, 97, 120, 10, 0
    str_603: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_604: db 32, 32, 32, 32, 97, 100, 100, 0
    str_605: db 32, 32, 32, 32, 109, 117, 108, 0
    str_606: db 120, 109, 109, 48, 44, 32, 0
    str_607: db 32, 32, 32, 32, 109, 111, 118, 0
    str_608: db 120, 109, 109, 49, 44, 32, 0
    str_609: db 32, 32, 32, 32, 115, 117, 98, 0
    str_610: db 32, 32, 32, 32, 100, 105, 118, 0
    str_611: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_612: db 32, 32, 32, 32, 109, 111, 118, 0
    str_613: db 44, 32, 120, 109, 109, 48, 10, 0
    str_614: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_615: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_616: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_617: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_618: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_619: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_620: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_621: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_622: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_623: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_624: db 32, 32, 32, 32, 106, 109, 112, 0
    str_625: db 32, 32, 32, 32, 106, 109, 112, 0
    str_626: db 103, 108, 111, 98, 97, 108, 32, 104, 117, 95, 0
    str_627: db 95, 95, 0
    str_628: db 104, 117, 95, 0
    str_629: db 95, 95, 0
    str_630: db 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_631: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_632: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_633: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_634: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_635: db 44, 32, 0
    str_636: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_637: db 93, 44, 32, 0
    str_638: db 114, 99, 120, 10, 0
    str_639: db 114, 100, 105, 10, 0
    str_640: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_641: db 44, 32, 0
    str_642: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_643: db 93, 44, 32, 0
    str_644: db 114, 99, 120, 10, 0
    str_645: db 114, 100, 120, 10, 0
    str_646: db 114, 56, 10, 0
    str_647: db 114, 57, 10, 0
    str_648: db 114, 100, 105, 10, 0
    str_649: db 114, 115, 105, 10, 0
    str_650: db 114, 100, 120, 10, 0
    str_651: db 114, 99, 120, 10, 0
    str_652: db 46, 76, 114, 101, 116, 95, 0
    str_653: db 58, 10, 0
    str_654: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_655: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_656: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_657: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_658: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_659: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_660: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_661: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_662: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_663: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_664: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_665: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_666: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_667: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_668: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_669: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_670: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_671: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_672: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_673: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_674: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_675: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_676: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_677: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_678: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_679: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_680: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_681: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_682: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_683: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_684: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_685: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_686: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_687: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_688: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_689: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_690: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_691: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_692: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_693: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_694: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_695: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_696: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_697: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_698: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_699: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_700: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_701: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_702: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_703: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_704: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_705: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_706: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_707: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_708: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_709: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_710: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_711: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_712: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_713: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_714: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_715: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_716: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_717: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_718: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_719: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_720: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_721: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_722: db 58, 32, 100, 100, 32, 0
    str_723: db 58, 32, 100, 113, 32, 0
    str_724: db 46, 48, 0
    str_725: db 44, 32, 48, 0
    str_726: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_727: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_728: db 58, 32, 100, 98, 32, 0
    str_729: db 44, 32, 0
    str_730: db 48, 10, 0
    str_731: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_732: db 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_733: db 58, 32, 100, 100, 32, 0
    str_734: db 58, 32, 100, 113, 32, 0
    str_735: db 45, 0
    str_736: db 48, 46, 48, 0
    str_737: db 46, 48, 0
    str_738: db 44, 32, 48, 0
    str_739: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_740: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_741: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_742: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_743: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_744: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_745: db 58, 32, 114, 101, 115, 98, 32, 0
    str_746: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_747: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_748: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_749: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_750: db 116, 101, 110, 111, 99, 104, 0
    str_751: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_752: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_753: db 102, 105, 106, 97, 0
    str_754: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_755: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_756: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_757: db 97, 114, 114, 101, 103, 108, 111, 115, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 115, 111, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_758: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_759: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_760: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_761: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_762: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_763: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_764: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_765: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_766: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_767: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_768: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_769: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_770: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_771: db 109, 195, 161, 120, 105, 109, 111, 32, 52, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_772: db 108, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 32, 101, 120, 116, 101, 114, 110, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 0
    str_773: db 108, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 32, 40, 117, 115, 97, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_774: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_775: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_776: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_777: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_778: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_779: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_780: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_781: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_782: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_783: db 10, 0
    str_784: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_785: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 102, 117, 101, 110, 116, 101, 32, 101, 115, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 32, 103, 114, 97, 110, 100, 101, 0
    str_786: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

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
    glob_func_npar: resb 4096
    alignb 8
    glob_msg_buf: resb 256
    alignb 8
    glob_copia: resb 192
