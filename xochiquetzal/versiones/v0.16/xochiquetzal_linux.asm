; Generado por Xochiquetzal v0.6 (optimizador en .hu)
bits 64
default rel

section .text
global hu_init_tablas
hu_init_tablas:
    sub rsp, 8
    ; L203: emisor_asm.iniciar();
    call hu_m4_iniciar
    ; L204: cap_fuente_total = 2097152;
    mov rax, 2097152
    mov qword [rel glob_cap_fuente_total], rax
    ; L205: buf_fuente_total = util_texto.crecer_carac(nulo, 0, cap_fuente_total);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_fuente_total]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_carac
    mov qword [rel glob_buf_fuente_total], rax
    ; L206: cap_tok = 131072;
    mov rax, 131072
    mov qword [rel glob_cap_tok], rax
    ; L207: tok_tipo = util_texto.crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_tipo], rax
    ; L208: tok_ini = util_texto.crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_ini], rax
    ; L209: tok_len = util_texto.crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_len], rax
    ; L210: tok_val = util_texto.crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_val], rax
    ; L211: cap_cad = 2048;
    mov rax, 2048
    mov qword [rel glob_cap_cad], rax
    ; L212: cad_ini = util_texto.crecer_ent64(nulo, 0, cap_cad);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_cad_ini], rax
    ; L213: cad_len = util_texto.crecer_ent64(nulo, 0, cap_cad);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_cad_len], rax
    add rsp, 8
    ret

global hu_em_carac
hu_em_carac:
    push r12
    mov r12, rdi
    ; L216: emisor_asm.carac_em(c);
    mov rdi, r12
    call hu_m4_carac_em
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    ; L219: emisor_asm.nl();
    call hu_m4_nl
    add rsp, 8
    ret

global hu_em_texto
hu_em_texto:
    push r12
    mov r12, rdi
    ; L222: emisor_asm.texto_em(s);
    mov rdi, r12
    call hu_m4_texto_em
    pop r12
    ret

global hu_em_rango
hu_em_rango:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L225: emisor_asm.rango(fuente_src, ini, len);
    mov rax, [rel glob_fuente_src]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m4_rango
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_ent
hu_em_ent:
    push r12
    mov r12, rdi
    ; L228: emisor_asm.ent(n);
    mov rdi, r12
    call hu_m4_ent
    pop r12
    ret

global hu_em_reg
hu_em_reg:
    push r12
    mov r12, rdi
    ; L231: emisor_asm.reg(r);
    mov rdi, r12
    call hu_m4_reg
    pop r12
    ret

global hu_escribir_rango
hu_escribir_rango:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L237: variable i: ent64 = 0;
    mov r14, 0
    ; L238: mientras i < len && i < 255:
.L9:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L11
    mov rax, r14
    cmp rax, 255
    setl al
    movzx rax, al
.L11:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L10
    ; L239: msg_buf[i] = fuente_src[ini + i];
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
    ; L240: i += 1;
    add r14, 1
    jmp .L9
.L10:
    ; L241: msg_buf[i] = '\0';
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L242: consola.escribir(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_consola_escribir
    pop r14
    pop r13
    pop r12
    ret

global hu_linea_de
hu_linea_de:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    ; L245: variable i: ent64 = 0;
    mov r13, 0
    ; L246: variable m: ent64 = 0;
    mov r14, 0
    ; L247: mientras m < num_umod:
.L13:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L14
    ; L248: si pos >= umod_src_ini[m] && pos < umod_src_fin[m]:
    mov rax, r12
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_ini]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setge al
    movzx rax, al
    test rax, rax
    jz .L17
    mov rax, r12
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_fin]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L17:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L16
    ; L249: i = umod_src_ini[m];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L250: romper;
    jmp .L14
.L16:
    ; L251: m += 1;
    add r14, 1
    jmp .L13
.L14:
    ; L252: variable linea: ent64 = 1;
    mov r15, 1
    ; L253: mientras i < pos && fuente_src[i] != '\0':
.L18:
    mov rax, r13
    cmp rax, r12
    setl al
    movzx rax, al
    test rax, rax
    jz .L20
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L20:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L19
    ; L254: si fuente_src[i] == '\n':
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L22
    ; L255: linea += 1;
    add r15, 1
    jmp .L21
.L22:
.L21:
    ; L256: i += 1;
    add r13, 1
    jmp .L18
.L19:
    ; L257: retornar linea;
    mov rax, r15
    add rsp, 8
    pop r15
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L260: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L261: consola.escribir(":");
    lea rdi, [rel str_0]
    call rt_consola_escribir
    ; L262: consola.escribir_ent(linea_de(pos));
    mov rdi, r12
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L263: consola.escribir(": error: ");
    lea rdi, [rel str_1]
    call rt_consola_escribir
    ; L264: consola.escribir(msg);
    mov rdi, r13
    call rt_consola_escribir
    ; L265: si len > 0:
    cmp r15, 0
    jle .L25
    ; L266: consola.escribir(" '");
    lea rdi, [rel str_2]
    call rt_consola_escribir
    ; L267: escribir_rango(ini, len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L268: consola.escribir("'");
    lea rdi, [rel str_3]
    call rt_consola_escribir
    jmp .L24
.L25:
.L24:
    ; L269: consola.escribir("\n");
    lea rdi, [rel str_4]
    call rt_consola_escribir
    ; L270: si pos >= 0 && fuente_src[0] != '\0':
    mov rax, r12
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L28
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L28:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L27
    ; L271: variable l_ini: ent64 = pos;
    mov rax, r12
    mov [rbp - 8], rax
    ; L272: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L29:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L31
    mov rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L31:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L30
    ; L273: l_ini -= 1;
    sub qword [rbp - 8], 1
    jmp .L29
.L30:
    ; L274: variable l_fin: ent64 = pos;
    mov rax, r12
    mov [rbp - 16], rax
    ; L275: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L32:
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L34
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L34:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L35
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L35:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L33
    ; L276: l_fin += 1;
    add qword [rbp - 16], 1
    jmp .L32
.L33:
    ; L277: si l_fin > l_ini:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L37
    ; L278: consola.escribir("  ");
    lea rdi, [rel str_5]
    call rt_consola_escribir
    ; L279: escribir_rango(l_ini, l_fin - l_ini);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    sub rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L280: consola.escribir("\n  ");
    lea rdi, [rel str_6]
    call rt_consola_escribir
    ; L281: variable k: ent64 = l_ini;
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
    ; L282: mientras k < pos:
.L38:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L39
    ; L283: variable ch: ent64 = ent64(fuente_src[k]);
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L284: si ch == 9:
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L41
    ; L285: consola.escribir("\t");
    lea rdi, [rel str_7]
    call rt_consola_escribir
    jmp .L40
.L41:
    mov rax, [rbp - 32]
    cmp rax, 128
    setl al
    movzx rax, al
    test rax, rax
    jnz .L43
    mov rax, [rbp - 32]
    cmp rax, 192
    setge al
    movzx rax, al
.L43:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L42
    ; L287: consola.escribir(" ");
    lea rdi, [rel str_8]
    call rt_consola_escribir
    jmp .L40
.L42:
.L40:
    ; L288: k += 1;
    add qword [rbp - 24], 1
    jmp .L38
.L39:
    ; L289: consola.escribir("^\n");
    lea rdi, [rel str_9]
    call rt_consola_escribir
    jmp .L36
.L37:
.L36:
    jmp .L26
.L27:
.L26:
    ; L290: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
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
    mov r12, rdi
    ; L293: si tok_tipo[idx_tok] == 3:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L46
    ; L294: error_en(tok_ini[idx_tok], msg, tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L45
.L46:
.L45:
    ; L295: error_en(tok_ini[idx_tok], msg, 0, 0);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    pop r12
    ret

global hu_error_prev
hu_error_prev:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L298: variable k: ent64 = idx_tok - 1;
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    ; L299: si k < 0:
    cmp r15, 0
    jge .L49
    ; L300: k = 0;
    mov rax, 0
    mov r15, rax
    jmp .L48
.L49:
.L48:
    ; L301: error_en(tok_ini[k], msg, ini, len);
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    add rsp, 8
    pop r15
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L307: variable i: ent64 = 0;
    mov r15, 0
    ; L308: mientras i < len:
.L51:
    cmp r15, r13
    jge .L52
    ; L309: si b[i] == '\0' || fuente_src[ini + i] != b[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L55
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
.L55:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L54
    ; L310: retornar falso;
    xor rax, rax
    jmp .Lret_50
.L54:
    ; L311: i += 1;
    add r15, 1
    jmp .L51
.L52:
    ; L312: retornar b[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_50:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L315: si l1 != l2:
    cmp r13, r15
    je .L58
    ; L316: retornar falso;
    xor rax, rax
    jmp .Lret_56
.L58:
    ; L317: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L318: mientras i < l1:
.L59:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L60
    ; L319: si fuente_src[i1 + i] != fuente_src[i2 + i]:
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
    je .L62
    ; L320: retornar falso;
    xor rax, rax
    jmp .Lret_56
.L62:
    ; L321: i += 1;
    add qword [rbp - 8], 1
    jmp .L59
.L60:
    ; L322: retornar verdadero;
    mov rax, 1
.Lret_56:
    add rsp, 16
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
    sub rsp, 16
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L328: si (num_tok + 4) >= cap_tok:
    mov rax, [rel glob_num_tok]
    add rax, 4
    push rax
    mov rax, [rel glob_cap_tok]
    pop rcx
    cmp rcx, rax
    jl .L65
    ; L329: variable ncap: ent64 = cap_tok * 2;
    mov rax, [rel glob_cap_tok]
    shl rax, 1
    mov [rbp - 8], rax
    ; L330: tok_tipo = util_texto.crecer_ent64(tok_tipo, cap_tok, ncap);
    mov rax, [rel glob_tok_tipo]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_tipo], rax
    ; L331: tok_ini = util_texto.crecer_ent64(tok_ini, cap_tok, ncap);
    mov rax, [rel glob_tok_ini]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_ini], rax
    ; L332: tok_len = util_texto.crecer_ent64(tok_len, cap_tok, ncap);
    mov rax, [rel glob_tok_len]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_len], rax
    ; L333: tok_val = util_texto.crecer_ent64(tok_val, cap_tok, ncap);
    mov rax, [rel glob_tok_val]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_tok_val], rax
    ; L334: cap_tok = ncap;
    mov rax, [rbp - 8]
    mov qword [rel glob_cap_tok], rax
    jmp .L64
.L65:
.L64:
    ; L335: tok_tipo[num_tok] = tipo;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L336: tok_ini[num_tok] = ini;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L337: tok_len[num_tok] = len;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    mov rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L338: tok_val[num_tok] = val;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    mov rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L339: num_tok += 1;
    add qword [rel glob_num_tok], 1
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_saltar_comentario
hu_saltar_comentario:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L343: variable p: ent64 = i;
    mov rax, r13
    mov r15, rax
    ; L344: si src[p] == '#':
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L68
    ; L345: si (p + 2) < n && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L71
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L71:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L72
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L72:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L70
    ; L346: p += 3;
    add r15, 3
    ; L347: mientras (p + 2) < n:
.L73:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L74
    ; L348: si src[p] == '#' && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
    test rax, rax
    jz .L77
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L77:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L78
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L78:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L76
    ; L349: retornar p + 3;
    mov rax, r15
    add rax, 3
    jmp .Lret_66
.L76:
    ; L350: p += 1;
    add r15, 1
    jmp .L73
.L74:
    ; L351: error_en(i, "comentario '###' sin cerrar", 0, 0);
    mov rax, r13
    push rax
    lea rax, [rel str_10]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L69
.L70:
.L69:
    ; L352: mientras p < n && src[p] != '\n':
.L79:
    mov rax, r15
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L81
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L81:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L80
    ; L353: p += 1;
    add r15, 1
    jmp .L79
.L80:
    ; L354: retornar p;
    mov rax, r15
    jmp .Lret_66
.L68:
    ; L355: si src[p] == '/' && (p + 1) < n && src[p + 1] == '*':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L84
    mov rax, r15
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L84:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L85
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
.L85:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L83
    ; L356: p += 2;
    add r15, 2
    ; L357: mientras (p + 1) < n:
.L86:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L87
    ; L358: si src[p] == '*' && src[p + 1] == '/':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L90
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
.L90:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L89
    ; L359: retornar p + 2;
    mov rax, r15
    add rax, 2
    jmp .Lret_66
.L89:
    ; L360: p += 1;
    add r15, 1
    jmp .L86
.L87:
    ; L361: error_en(i, "comentario '/*' sin cerrar", 0, 0);
    mov rax, r13
    push rax
    lea rax, [rel str_11]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L82
.L83:
.L82:
    ; L362: retornar i;
    mov rax, r13
.Lret_66:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_tokenizar_desde
hu_tokenizar_desde:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 208
    mov r12, rdi
    mov r13, rsi
    ; L366: variable src: texto = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov r14, rax
    ; L367: variable n: ent64 = base_off + len;
    mov rax, r12
    add rax, r13
    mov r15, rax
    ; L368: variable i: ent64 = base_off;
    mov rax, r12
    mov [rbp - 8], rax
    ; L369: variable al_inicio: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L370: variable tope: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L371: variable agrup: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L372: pila_sangria[0] = 0;
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L375: si len >= 3 && ent64(src[i]) == 239 && ent64(src[i + 1]) == 187 && ent64(src[i + 2]) == 191:
    mov rax, r13
    cmp rax, 3
    setge al
    movzx rax, al
    test rax, rax
    jz .L94
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 239
    sete al
    movzx rax, al
.L94:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L95
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 187
    sete al
    movzx rax, al
.L95:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L96
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 191
    sete al
    movzx rax, al
.L96:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L93
    ; L376: i += 3;
    add qword [rbp - 8], 3
    jmp .L92
.L93:
.L92:
    ; L378: mientras i < n:
.L97:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L98
    ; L379: si al_inicio == 1:
    mov rax, [rbp - 16]
    cmp rax, 1
    jne .L100
    ; L380: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L102
    ; L381: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L101
.L102:
    ; L383: variable esp: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L384: mientras i < n && src[i] == ' ':
.L103:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L105
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
.L105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L104
    ; L385: esp += 1;
    add qword [rbp - 40], 1
    ; L386: i += 1;
    add qword [rbp - 8], 1
    jmp .L103
.L104:
    ; L387: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L107
    ; L388: romper;
    jmp .L98
.L107:
    ; L389: si src[i] == '\n' || src[i] == 13:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L110
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L110:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L109
    ; L390: i += 1;
    add qword [rbp - 8], 1
    ; L391: continuar;
    jmp .L97
.L109:
    ; L392: si src[i] == '\t':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L112
    ; L393: error_en(i, "tabulador prohibido en la sangría; usa espacios (ejemplo: 4 espacios)", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_12]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L111
.L112:
.L111:
    ; L394: variable tras: ent64 = saltar_comentario(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_saltar_comentario
    mov [rbp - 48], rax
    ; L395: si tras != i:
    mov rax, [rbp - 48]
    cmp rax, [rbp - 8]
    je .L114
    ; L396: i = tras;
    mov rax, [rbp - 48]
    mov qword [rbp - 8], rax
    ; L397: continuar;
    jmp .L97
.L114:
    ; L398: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    ; L399: variable actual: ent64 = pila_sangria[tope];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L400: si esp > actual:
    mov rax, [rbp - 40]
    cmp rax, [rbp - 56]
    jle .L116
    ; L401: si tope >= 62:
    mov rax, [rbp - 24]
    cmp rax, 62
    jl .L118
    ; L402: error_en(i, "demasiados niveles de sangría", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_13]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L117
.L118:
.L117:
    ; L403: tope += 1;
    add qword [rbp - 24], 1
    ; L404: pila_sangria[tope] = esp;
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L405: agregar_tok(1, i, 0, 0);
    mov rax, 1
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L115
.L116:
    ; L407: mientras esp < pila_sangria[tope] && tope > 0:
.L119:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L121
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L120
    ; L408: tope -= 1;
    sub qword [rbp - 24], 1
    ; L409: agregar_tok(2, i, 0, 0);
    mov rax, 2
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L119
.L120:
    ; L410: si esp != pila_sangria[tope]:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L123
    ; L411: error_en(i, "sangría inconsistente; alinea el bloque con el mismo número de espacios", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_14]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L122
.L123:
.L122:
.L115:
.L101:
    jmp .L99
.L100:
.L99:
    ; L413: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L125
    ; L414: romper;
    jmp .L98
.L125:
    ; L416: variable c: carac = src[i];
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 64], rax
    ; L417: si c == ' ' || c == '\t' || c == 13:
    movzx eax, byte [rbp - 64]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L128
    movzx eax, byte [rbp - 64]
    cmp rax, 9
    sete al
    movzx rax, al
.L128:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L129
    movzx eax, byte [rbp - 64]
    cmp rax, 13
    sete al
    movzx rax, al
.L129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L127
    ; L418: i += 1;
    add qword [rbp - 8], 1
    ; L419: continuar;
    jmp .L97
.L127:
    ; L420: si c == '\n':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L131
    ; L421: i += 1;
    add qword [rbp - 8], 1
    ; L422: al_inicio = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    ; L423: continuar;
    jmp .L97
.L131:
    ; L424: variable tras_c: ent64 = saltar_comentario(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_saltar_comentario
    mov [rbp - 72], rax
    ; L425: si tras_c != i:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 8]
    je .L133
    ; L426: i = tras_c;
    mov rax, [rbp - 72]
    mov qword [rbp - 8], rax
    ; L427: continuar;
    jmp .L97
.L133:
    ; L429: si c == '"':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L135
    ; L430: i += 1;
    add qword [rbp - 8], 1
    ; L431: variable c_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 80], rax
    ; L432: mientras i < n && src[i] != '"' && src[i] != '\n':
.L136:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L138
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L138:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L139
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L139:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L137
    ; L433: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L142
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L142:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L141
    ; L434: i += 2;
    add qword [rbp - 8], 2
    ; L435: continuar;
    jmp .L136
.L141:
    ; L436: i += 1;
    add qword [rbp - 8], 1
    jmp .L136
.L137:
    ; L437: variable c_len: ent64 = i - c_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L438: si i >= n || src[i] != '"':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L145
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L145:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L144
    ; L439: error_en(c_ini, "cadena de texto sin cerrar", 0, 0);
    mov rax, [rbp - 80]
    push rax
    lea rax, [rel str_15]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L143
.L144:
.L143:
    ; L440: i += 1;
    add qword [rbp - 8], 1
    ; L441: agregar_tok(5, c_ini, c_len, 0);
    mov rax, 5
    push rax
    mov rax, [rbp - 80]
    push rax
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L442: continuar;
    jmp .L97
.L135:
    ; L444: si c == '\'':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L147
    ; L445: i += 1;
    add qword [rbp - 8], 1
    ; L446: variable cv: ent64 = 0;
    mov rax, 0
    mov [rbp - 96], rax
    ; L447: si i < n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L149
    ; L448: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L152
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L152:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L151
    ; L449: i += 1;
    add qword [rbp - 8], 1
    ; L450: si src[i] == 'n':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L154
    ; L451: cv = 10;
    mov rax, 10
    mov qword [rbp - 96], rax
    jmp .L153
.L154:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L155
    ; L453: cv = 9;
    mov rax, 9
    mov qword [rbp - 96], rax
    jmp .L153
.L155:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L156
    ; L455: cv = 0;
    mov rax, 0
    mov qword [rbp - 96], rax
    jmp .L153
.L156:
    ; L457: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L153:
    jmp .L150
.L151:
    ; L459: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L150:
    ; L460: i += 1;
    add qword [rbp - 8], 1
    jmp .L148
.L149:
.L148:
    ; L461: si i >= n || src[i] != '\'':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L159
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 39
    setne al
    movzx rax, al
.L159:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L158
    ; L462: error_en(i - 1, "literal de carácter mal formado (ejemplo: 'a' o '\\n')", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_16]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L157
.L158:
.L157:
    ; L463: i += 1;
    add qword [rbp - 8], 1
    ; L464: agregar_tok(6, i - 1, 0, cv);
    mov rax, 6
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 96]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L465: continuar;
    jmp .L97
.L147:
    ; L467: si util_texto.es_digito(c):
    movzx eax, byte [rbp - 64]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jz .L161
    ; L468: variable val: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L469: variable base: ent64 = 10;
    mov rax, 10
    mov [rbp - 112], rax
    ; L470: si c == '0' && (i + 1) < n:
    movzx eax, byte [rbp - 64]
    cmp rax, 48
    sete al
    movzx rax, al
    test rax, rax
    jz .L164
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L164:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L163
    ; L471: si src[i + 1] == 'x' || src[i + 1] == 'X':
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
    test rax, rax
    jnz .L167
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 88
    sete al
    movzx rax, al
.L167:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L166
    ; L472: base = 16;
    mov rax, 16
    mov qword [rbp - 112], rax
    jmp .L165
.L166:
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 98
    sete al
    movzx rax, al
    test rax, rax
    jnz .L169
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 66
    sete al
    movzx rax, al
.L169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L168
    ; L474: base = 2;
    mov rax, 2
    mov qword [rbp - 112], rax
    jmp .L165
.L168:
.L165:
    jmp .L162
.L163:
.L162:
    ; L475: si base != 10:
    mov rax, [rbp - 112]
    cmp rax, 10
    je .L171
    ; L476: i += 2;
    add qword [rbp - 8], 2
    ; L477: variable digitos: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L478: variable significativos: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L479: mientras i < n && (src[i] == '_' || (util_texto.valor_digito(src[i]) >= 0 && util_texto.valor_digito
.L172:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L174
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
    test rax, rax
    jnz .L175
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_valor_digito
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L176
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_valor_digito
    cmp rax, [rbp - 112]
    setl al
    movzx rax, al
.L176:
    test rax, rax
    setne al
    movzx rax, al
.L175:
    test rax, rax
    setne al
    movzx rax, al
.L174:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L173
    ; L480: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L178
    ; L481: val = val * base + util_texto.valor_digito(src[i]);
    mov rax, [rbp - 104]
    imul rax, [rbp - 112]
    push rax
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_valor_digito
    pop rcx
    add rax, rcx
    mov qword [rbp - 104], rax
    ; L482: digitos += 1;
    add qword [rbp - 120], 1
    ; L483: si val != 0:
    mov rax, [rbp - 104]
    cmp rax, 0
    je .L180
    ; L484: significativos += 1;
    add qword [rbp - 128], 1
    jmp .L179
.L180:
.L179:
    jmp .L177
.L178:
.L177:
    ; L485: i += 1;
    add qword [rbp - 8], 1
    jmp .L172
.L173:
    ; L486: si digitos == 0 || (base == 16 && significativos > 16) || (base == 2 && significativos > 64):
    mov rax, [rbp - 120]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L183
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L184
    mov rax, [rbp - 128]
    cmp rax, 16
    setg al
    movzx rax, al
.L184:
    test rax, rax
    setne al
    movzx rax, al
.L183:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L185
    mov rax, [rbp - 112]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L186
    mov rax, [rbp - 128]
    cmp rax, 64
    setg al
    movzx rax, al
.L186:
    test rax, rax
    setne al
    movzx rax, al
.L185:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L182
    ; L487: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_17]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L181
.L182:
.L181:
    ; L488: si i < n && (util_texto.es_digito(src[i]) || util_texto.len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L189
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jnz .L190
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L190:
    test rax, rax
    setne al
    movzx rax, al
.L189:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L188
    ; L489: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_18]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L187
.L188:
.L187:
    ; L490: agregar_tok(4, i - 1, 0, val);
    mov rax, 4
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L491: continuar;
    jmp .L97
.L171:
    ; L492: mientras i < n && (util_texto.es_digito(src[i]) || src[i] == '_'):
.L191:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L193
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jnz .L194
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L194:
    test rax, rax
    setne al
    movzx rax, al
.L193:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L192
    ; L493: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L196
    ; L494: val = val * 10 + (ent64(src[i]) - 48);
    mov rax, [rbp - 104]
    imul rax, 10
    push rax
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    sub rax, 48
    pop rcx
    add rax, rcx
    mov qword [rbp - 104], rax
    jmp .L195
.L196:
.L195:
    ; L495: i += 1;
    add qword [rbp - 8], 1
    jmp .L191
.L192:
    ; L496: si (i + 1) < n && src[i] == '.' && util_texto.es_digito(src[i + 1]):
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L199
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
.L199:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L200
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
.L200:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L198
    ; L498: variable r_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 136], rax
    ; L499: mientras r_ini > 0 && (util_texto.es_digito(src[r_ini - 1]) || src[r_ini - 1] == '_'):
.L201:
    mov rax, [rbp - 136]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L203
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jnz .L204
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L204:
    test rax, rax
    setne al
    movzx rax, al
.L203:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L202
    ; L500: r_ini -= 1;
    sub qword [rbp - 136], 1
    jmp .L201
.L202:
    ; L501: i += 1;
    add qword [rbp - 8], 1
    ; L502: mientras i < n && (util_texto.es_digito(src[i]) || src[i] == '_'):
.L205:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L207
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jnz .L208
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L208:
    test rax, rax
    setne al
    movzx rax, al
.L207:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L206
    ; L503: i += 1;
    add qword [rbp - 8], 1
    jmp .L205
.L206:
    ; L504: si i < n && (src[i] == 'e' || src[i] == 'E'):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L211
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
    test rax, rax
    jnz .L212
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 69
    sete al
    movzx rax, al
.L212:
    test rax, rax
    setne al
    movzx rax, al
.L211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L210
    ; L505: i += 1;
    add qword [rbp - 8], 1
    ; L506: si i < n && (src[i] == '+' || src[i] == '-'):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L215
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jnz .L216
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 45
    sete al
    movzx rax, al
.L216:
    test rax, rax
    setne al
    movzx rax, al
.L215:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L214
    ; L507: i += 1;
    add qword [rbp - 8], 1
    jmp .L213
.L214:
.L213:
    ; L508: si i >= n || !util_texto.es_digito(src[i]):
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L219
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    sete al
    movzx rax, al
.L219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L218
    ; L509: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_19]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L217
.L218:
.L217:
    ; L510: mientras i < n && util_texto.es_digito(src[i]):
.L220:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L222
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
.L222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L221
    ; L511: i += 1;
    add qword [rbp - 8], 1
    jmp .L220
.L221:
    jmp .L209
.L210:
.L209:
    ; L512: si i < n && (util_texto.es_digito(src[i]) || util_texto.len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L225
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jnz .L226
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L226:
    test rax, rax
    setne al
    movzx rax, al
.L225:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L224
    ; L513: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_20]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L223
.L224:
.L223:
    ; L514: agregar_tok(7, r_ini, i - r_ini, 0);
    mov rax, 7
    push rax
    mov rax, [rbp - 136]
    push rax
    mov rax, [rbp - 8]
    sub rax, [rbp - 136]
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L515: continuar;
    jmp .L97
.L198:
    ; L516: si i < n && util_texto.len_letra_utf8(src, i, n) > 0:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L229
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L229:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L228
    ; L517: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_21]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L227
.L228:
.L227:
    ; L518: agregar_tok(4, i - 1, 0, val);
    mov rax, 4
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 104]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L519: continuar;
    jmp .L97
.L161:
    ; L521: variable ll: ent64 = util_texto.len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_letra_utf8
    mov [rbp - 144], rax
    ; L522: si ll > 0:
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L231
    ; L523: variable p_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 152], rax
    ; L524: i += ll;
    mov rax, [rbp - 144]
    add qword [rbp - 8], rax
    ; L525: mientras i < n:
.L232:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L233
    ; L526: si util_texto.es_digito(src[i]):
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jz .L235
    ; L527: i += 1;
    add qword [rbp - 8], 1
    jmp .L234
.L235:
    ; L529: variable l2: ent64 = util_texto.len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_letra_utf8
    mov [rbp - 160], rax
    ; L530: si l2 > 0:
    mov rax, [rbp - 160]
    cmp rax, 0
    jle .L237
    ; L531: i += l2;
    mov rax, [rbp - 160]
    add qword [rbp - 8], rax
    jmp .L236
.L237:
    ; L533: romper;
    jmp .L233
.L236:
.L234:
    jmp .L232
.L233:
    ; L534: variable p_len: ent64 = i - p_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 152]
    mov [rbp - 168], rax
    ; L535: variable kw: ent64 = palabras_clave.buscar_kw(fuente_src, p_ini, p_len);
    mov rax, [rel glob_fuente_src]
    push rax
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 168]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_buscar_kw
    mov [rbp - 176], rax
    ; L536: agregar_tok(kw, p_ini, p_len, 0);
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 168]
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L537: continuar;
    jmp .L97
.L231:
    ; L539: variable sig: carac = '\0';
    mov rax, 0
    mov [rbp - 184], rax
    ; L540: si (i + 1) < n:
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    jge .L239
    ; L541: sig = src[i + 1];
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 184], rax
    jmp .L238
.L239:
.L238:
    ; L543: variable ter: carac = '\0';
    mov rax, 0
    mov [rbp - 192], rax
    ; L544: si (i + 2) < n:
    mov rax, [rbp - 8]
    add rax, 2
    cmp rax, r15
    jge .L241
    ; L545: ter = src[i + 2];
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 192], rax
    jmp .L240
.L241:
.L240:
    ; L546: si c == '<' && sig == '<':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L244
    movzx eax, byte [rbp - 184]
    cmp rax, 60
    sete al
    movzx rax, al
.L244:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L243
    ; L547: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L246
    ; L548: agregar_tok(90, i, 3, 0);
    mov rax, 90
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L549: i += 3;
    add qword [rbp - 8], 3
    jmp .L245
.L246:
    ; L551: agregar_tok(81, i, 2, 0);
    mov rax, 81
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L552: i += 2;
    add qword [rbp - 8], 2
.L245:
    ; L553: continuar;
    jmp .L97
.L243:
    ; L554: si c == '>' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L249
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L248
    ; L555: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L251
    ; L556: agregar_tok(91, i, 3, 0);
    mov rax, 91
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L557: i += 3;
    add qword [rbp - 8], 3
    jmp .L250
.L251:
    ; L559: agregar_tok(82, i, 2, 0);
    mov rax, 82
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L560: i += 2;
    add qword [rbp - 8], 2
.L250:
    ; L561: continuar;
    jmp .L97
.L248:
    ; L562: si c == '.' && sig == '.':
    movzx eax, byte [rbp - 64]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L254
    movzx eax, byte [rbp - 184]
    cmp rax, 46
    sete al
    movzx rax, al
.L254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L253
    ; L563: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L256
    ; L564: agregar_tok(95, i, 3, 0);
    mov rax, 95
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 3
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L565: i += 3;
    add qword [rbp - 8], 3
    jmp .L255
.L256:
    ; L567: agregar_tok(94, i, 2, 0);
    mov rax, 94
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L568: i += 2;
    add qword [rbp - 8], 2
.L255:
    ; L569: continuar;
    jmp .L97
.L253:
    ; L570: si c == '&' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L259
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L259:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L258
    ; L571: agregar_tok(87, i, 2, 0);
    mov rax, 87
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L572: i += 2;
    add qword [rbp - 8], 2
    ; L573: continuar;
    jmp .L97
.L258:
    ; L574: si c == '|' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L262
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L262:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L261
    ; L575: agregar_tok(88, i, 2, 0);
    mov rax, 88
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L576: i += 2;
    add qword [rbp - 8], 2
    ; L577: continuar;
    jmp .L97
.L261:
    ; L578: si c == '^' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 94
    sete al
    movzx rax, al
    test rax, rax
    jz .L265
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L265:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L264
    ; L579: agregar_tok(89, i, 2, 0);
    mov rax, 89
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L580: i += 2;
    add qword [rbp - 8], 2
    ; L581: continuar;
    jmp .L97
.L264:
    ; L582: si c == '-' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L268
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L267
    ; L583: agregar_tok(83, i, 2, 0);
    mov rax, 83
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L584: i += 2;
    add qword [rbp - 8], 2
    ; L585: continuar;
    jmp .L97
.L267:
    ; L586: si c == '<' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L271
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L270
    ; L587: agregar_tok(62, i, 2, 0);
    mov rax, 62
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L588: i += 2;
    add qword [rbp - 8], 2
    ; L589: continuar;
    jmp .L97
.L270:
    ; L590: si c == '>' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L274
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L274:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L273
    ; L591: agregar_tok(63, i, 2, 0);
    mov rax, 63
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L592: i += 2;
    add qword [rbp - 8], 2
    ; L593: continuar;
    jmp .L97
.L273:
    ; L594: si c == '=' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 61
    sete al
    movzx rax, al
    test rax, rax
    jz .L277
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L277:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L276
    ; L595: agregar_tok(64, i, 2, 0);
    mov rax, 64
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L596: i += 2;
    add qword [rbp - 8], 2
    ; L597: continuar;
    jmp .L97
.L276:
    ; L598: si c == '!' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 33
    sete al
    movzx rax, al
    test rax, rax
    jz .L280
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L280:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L279
    ; L599: agregar_tok(65, i, 2, 0);
    mov rax, 65
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L600: i += 2;
    add qword [rbp - 8], 2
    ; L601: continuar;
    jmp .L97
.L279:
    ; L602: si c == '+' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jz .L283
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L283:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L282
    ; L603: agregar_tok(67, i, 2, 0);
    mov rax, 67
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L604: i += 2;
    add qword [rbp - 8], 2
    ; L605: continuar;
    jmp .L97
.L282:
    ; L606: si c == '-' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L286
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L286:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L285
    ; L607: agregar_tok(68, i, 2, 0);
    mov rax, 68
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L608: i += 2;
    add qword [rbp - 8], 2
    ; L609: continuar;
    jmp .L97
.L285:
    ; L610: si c == '*' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L289
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L289:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L288
    ; L611: agregar_tok(84, i, 2, 0);
    mov rax, 84
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L612: i += 2;
    add qword [rbp - 8], 2
    ; L613: continuar;
    jmp .L97
.L288:
    ; L614: si c == '/' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L292
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L291
    ; L615: agregar_tok(85, i, 2, 0);
    mov rax, 85
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L616: i += 2;
    add qword [rbp - 8], 2
    ; L617: continuar;
    jmp .L97
.L291:
    ; L618: si c == '%' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 37
    sete al
    movzx rax, al
    test rax, rax
    jz .L295
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L294
    ; L619: agregar_tok(86, i, 2, 0);
    mov rax, 86
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L620: i += 2;
    add qword [rbp - 8], 2
    ; L621: continuar;
    jmp .L97
.L294:
    ; L622: si c == '&' && sig == '&':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L298
    movzx eax, byte [rbp - 184]
    cmp rax, 38
    sete al
    movzx rax, al
.L298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L297
    ; L623: agregar_tok(74, i, 2, 0);
    mov rax, 74
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L624: i += 2;
    add qword [rbp - 8], 2
    ; L625: continuar;
    jmp .L97
.L297:
    ; L626: si c == '|' && sig == '|':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L301
    movzx eax, byte [rbp - 184]
    cmp rax, 124
    sete al
    movzx rax, al
.L301:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L300
    ; L627: agregar_tok(75, i, 2, 0);
    mov rax, 75
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L628: i += 2;
    add qword [rbp - 8], 2
    ; L629: continuar;
    jmp .L97
.L300:
    ; L631: i += 1;
    add qword [rbp - 8], 1
    ; L632: si c == ':':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L303
    ; L633: agregar_tok(50, i - 1, 1, 0);
    mov rax, 50
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L303:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 59
    pop rcx
    cmp rcx, rax
    jne .L304
    ; L635: agregar_tok(51, i - 1, 1, 0);
    mov rax, 51
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L304:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 40
    pop rcx
    cmp rcx, rax
    jne .L305
    ; L637: agrup += 1;
    add qword [rbp - 32], 1
    ; L638: agregar_tok(52, i - 1, 1, 0);
    mov rax, 52
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L305:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 41
    pop rcx
    cmp rcx, rax
    jne .L306
    ; L640: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L308
    ; L641: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L307
.L308:
.L307:
    ; L642: agregar_tok(53, i - 1, 1, 0);
    mov rax, 53
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L306:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 91
    pop rcx
    cmp rcx, rax
    jne .L309
    ; L644: agrup += 1;
    add qword [rbp - 32], 1
    ; L645: agregar_tok(54, i - 1, 1, 0);
    mov rax, 54
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L309:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 93
    pop rcx
    cmp rcx, rax
    jne .L310
    ; L647: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L312
    ; L648: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L311
.L312:
.L311:
    ; L649: agregar_tok(55, i - 1, 1, 0);
    mov rax, 55
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L310:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 123
    pop rcx
    cmp rcx, rax
    jne .L313
    ; L651: agrup += 1;
    add qword [rbp - 32], 1
    ; L652: agregar_tok(56, i - 1, 1, 0);
    mov rax, 56
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L313:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 125
    pop rcx
    cmp rcx, rax
    jne .L314
    ; L654: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L316
    ; L655: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L315
.L316:
.L315:
    ; L656: agregar_tok(57, i - 1, 1, 0);
    mov rax, 57
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L314:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 44
    pop rcx
    cmp rcx, rax
    jne .L317
    ; L658: agregar_tok(58, i - 1, 1, 0);
    mov rax, 58
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L317:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 46
    pop rcx
    cmp rcx, rax
    jne .L318
    ; L660: agregar_tok(59, i - 1, 1, 0);
    mov rax, 59
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L318:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 60
    pop rcx
    cmp rcx, rax
    jne .L319
    ; L662: agregar_tok(60, i - 1, 1, 0);
    mov rax, 60
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L319:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 62
    pop rcx
    cmp rcx, rax
    jne .L320
    ; L664: agregar_tok(61, i - 1, 1, 0);
    mov rax, 61
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L320:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L321
    ; L666: agregar_tok(66, i - 1, 1, 0);
    mov rax, 66
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L321:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 43
    pop rcx
    cmp rcx, rax
    jne .L322
    ; L668: agregar_tok(69, i - 1, 1, 0);
    mov rax, 69
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L322:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 45
    pop rcx
    cmp rcx, rax
    jne .L323
    ; L670: agregar_tok(70, i - 1, 1, 0);
    mov rax, 70
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L323:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 42
    pop rcx
    cmp rcx, rax
    jne .L324
    ; L672: agregar_tok(71, i - 1, 1, 0);
    mov rax, 71
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L324:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 47
    pop rcx
    cmp rcx, rax
    jne .L325
    ; L674: agregar_tok(72, i - 1, 1, 0);
    mov rax, 72
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L325:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 37
    pop rcx
    cmp rcx, rax
    jne .L326
    ; L676: agregar_tok(73, i - 1, 1, 0);
    mov rax, 73
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L326:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 33
    pop rcx
    cmp rcx, rax
    jne .L327
    ; L678: agregar_tok(76, i - 1, 1, 0);
    mov rax, 76
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L327:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 38
    pop rcx
    cmp rcx, rax
    jne .L328
    ; L680: agregar_tok(77, i - 1, 1, 0);
    mov rax, 77
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L328:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 124
    pop rcx
    cmp rcx, rax
    jne .L329
    ; L682: agregar_tok(78, i - 1, 1, 0);
    mov rax, 78
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L329:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 94
    pop rcx
    cmp rcx, rax
    jne .L330
    ; L684: agregar_tok(79, i - 1, 1, 0);
    mov rax, 79
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L330:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 126
    pop rcx
    cmp rcx, rax
    jne .L331
    ; L686: agregar_tok(80, i - 1, 1, 0);
    mov rax, 80
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 1
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L302
.L331:
    ; L688: variable clen: ent64 = util_texto.len_utf8_car(src, i - 1, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_len_utf8_car
    mov [rbp - 200], rax
    ; L689: error_en(i - 1, "carácter no reconocido", i - 1, clen);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_22]
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, [rbp - 200]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
.L302:
    jmp .L97
.L98:
    ; L691: mientras tope > 0:
.L332:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L333
    ; L692: tope -= 1;
    sub qword [rbp - 24], 1
    ; L693: agregar_tok(2, i, 0, 0);
    mov rax, 2
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L332
.L333:
    ; L694: retornar num_tok;
    mov rax, [rel glob_num_tok]
    add rsp, 208
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_buscar_umod_ruta
hu_buscar_umod_ruta:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    ; L697: variable m: ent64 = 0;
    mov r13, 0
    ; L698: mientras m < num_umod:
.L335:
    mov rax, r13
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L336
    ; L699: si umod_ruta_len[m] == r_len:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_umod_ruta_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    jne .L338
    ; L700: variable k: ent64 = 0;
    mov r14, 0
    ; L701: variable ig: ent64 = 1;
    mov r15, 1
    ; L702: mientras k < r_len:
.L339:
    cmp r14, r12
    jge .L340
    ; L703: si umod_ruta_buf[umod_ruta_ini[m] + k] != msg_buf[k]:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_umod_ruta_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, r14
    lea rcx, [rel glob_umod_ruta_buf]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, r14
    lea rcx, [rel glob_msg_buf]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    je .L342
    ; L704: ig = 0;
    mov rax, 0
    mov r15, rax
    ; L705: romper;
    jmp .L340
.L342:
    ; L706: k += 1;
    add r14, 1
    jmp .L339
.L340:
    ; L707: si ig == 1:
    cmp r15, 1
    jne .L344
    ; L708: retornar m;
    mov rax, r13
    jmp .Lret_334
.L344:
    jmp .L337
.L338:
.L337:
    ; L709: m += 1;
    add r13, 1
    jmp .L335
.L336:
    ; L710: retornar -1;
    mov rax, 1
    neg rax
.Lret_334:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_copiar_a_fuente_total
hu_copiar_a_fuente_total:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    ; L713: variable ini: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov r13, rax
    ; L714: variable k: ent64 = 0;
    mov r14, 0
    ; L715: mientras src[k] != '\0':
.L346:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L347
    ; L716: si (pos_fuente_total + 16) >= cap_fuente_total:
    mov rax, [rel glob_pos_fuente_total]
    add rax, 16
    push rax
    mov rax, [rel glob_cap_fuente_total]
    pop rcx
    cmp rcx, rax
    jl .L349
    ; L717: variable ncap: ent64 = cap_fuente_total * 2;
    mov rax, [rel glob_cap_fuente_total]
    shl rax, 1
    mov r15, rax
    ; L718: buf_fuente_total = util_texto.crecer_carac(buf_fuente_total, cap_fuente_total, ncap);
    mov rax, [rel glob_buf_fuente_total]
    push rax
    mov rax, [rel glob_cap_fuente_total]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_carac
    mov qword [rel glob_buf_fuente_total], rax
    ; L719: cap_fuente_total = ncap;
    mov rax, r15
    mov qword [rel glob_cap_fuente_total], rax
    ; L720: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    jmp .L348
.L349:
.L348:
    ; L721: buf_fuente_total[pos_fuente_total] = src[k];
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    mov rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L722: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L723: k += 1;
    add r14, 1
    jmp .L346
.L347:
    ; L724: buf_fuente_total[pos_fuente_total] = '\0';
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, 0
    pop rdx
    mov rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L725: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L726: retornar ini;
    mov rax, r13
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_cargar_fuente_y_modulos
hu_cargar_fuente_y_modulos:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 384
    mov r12, rdi
    ; L729: variable src0: texto = archivo.leelo(ruta_in);
    mov rdi, r12
    call rt_arch_leelo
    mov r13, rax
    ; L730: si src0 == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L352
    ; L731: consola.escribir("Error: no se pudo leer entrada\n");
    lea rdi, [rel str_23]
    call rt_consola_escribir
    ; L732: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L351
.L352:
.L351:
    ; L733: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    ; L734: pos_fuente_total = 0;
    mov rax, 0
    mov qword [rel glob_pos_fuente_total], rax
    ; L735: num_tok = 0;
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    ; L736: num_umod = 0;
    mov rax, 0
    mov qword [rel glob_num_umod], rax
    ; L737: umod_ruta_pos = 0;
    mov rax, 0
    mov qword [rel glob_umod_ruta_pos], rax
    ; L739: variable len0: ent64 = util_texto.longitud_texto(src0);
    mov rdi, r13
    call hu_m1_longitud_texto
    mov r14, rax
    ; L740: copiar_a_fuente_total(src0);
    mov rdi, r13
    call hu_copiar_a_fuente_total
    ; L741: tokenizar_desde(0, len0);
    mov rax, 0
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L743: variable dir_len: ent64 = 0;
    mov r15, 0
    ; L744: variable ri: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L745: mientras ruta_in[ri] != '\0':
.L353:
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L354
    ; L746: si ruta_in[ri] == '/' || ruta_in[ri] == '\\':
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L357
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L357:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L356
    ; L747: dir_len = ri + 1;
    mov rax, [rbp - 8]
    add rax, 1
    mov r15, rax
    jmp .L355
.L356:
.L355:
    ; L748: ri += 1;
    add qword [rbp - 8], 1
    jmp .L353
.L354:
    ; L750: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L751: mientras p < num_tok:
.L358:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    jge .L359
    ; L752: si tok_tipo[p] == 10 && (p + 3) < num_tok && tok_tipo[p + 1] == 60 && tok_tipo[p + 2] == 3:
    mov rax, [rbp - 16]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L362
    mov rax, [rbp - 16]
    add rax, 3
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L362:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L363
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 60
    sete al
    movzx rax, al
.L363:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L364
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L364:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L361
    ; L753: si !rango_igual_cstr(tok_ini[p + 2], tok_len[p + 2], "tenoch"):
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L366
    ; L754: variable q: ent64 = p + 2;
    mov rax, [rbp - 16]
    add rax, 2
    mov [rbp - 24], rax
    ; L755: variable seg_ini: ent64 = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L756: variable seg_len: ent64 = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L757: variable rp: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L758: variable d: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L759: mientras d < dir_len && rp < 240:
.L367:
    mov rax, [rbp - 56]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L369
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L369:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L368
    ; L760: msg_buf[rp] = ruta_in[d];
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L761: rp += 1;
    add qword [rbp - 48], 1
    ; L762: d += 1;
    add qword [rbp - 56], 1
    jmp .L367
.L368:
    ; L763: variable rel_ini: ent64 = rp;
    mov rax, [rbp - 48]
    mov [rbp - 64], rax
    ; L764: mientras q < num_tok && tok_tipo[q] == 3:
.L370:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L372
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L372:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L371
    ; L765: seg_ini = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    ; L766: seg_len = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 40], rax
    ; L767: variable s: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L768: mientras s < seg_len && rp < 240:
.L373:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 40]
    setl al
    movzx rax, al
    test rax, rax
    jz .L375
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L375:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L374
    ; L769: msg_buf[rp] = buf_fuente_total[seg_ini + s];
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 32]
    add rax, [rbp - 72]
    mov rcx, [rel glob_buf_fuente_total]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L770: rp += 1;
    add qword [rbp - 48], 1
    ; L771: s += 1;
    add qword [rbp - 72], 1
    jmp .L373
.L374:
    ; L772: q += 1;
    add qword [rbp - 24], 1
    ; L773: si q < num_tok && tok_tipo[q] == 59:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L378
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L378:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L377
    ; L774: msg_buf[rp] = '/';
    mov rax, [rbp - 48]
    push rax
    mov rax, 47
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L775: rp += 1;
    add qword [rbp - 48], 1
    ; L776: q += 1;
    add qword [rbp - 24], 1
    jmp .L376
.L377:
    ; L778: romper;
    jmp .L371
.L376:
    jmp .L370
.L371:
    ; L779: msg_buf[rp] = '.';
    mov rax, [rbp - 48]
    push rax
    mov rax, 46
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L780: msg_buf[rp + 1] = 'h';
    mov rax, [rbp - 48]
    add rax, 1
    push rax
    mov rax, 104
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L781: msg_buf[rp + 2] = 'u';
    mov rax, [rbp - 48]
    add rax, 2
    push rax
    mov rax, 117
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L782: msg_buf[rp + 3] = '\0';
    mov rax, [rbp - 48]
    add rax, 3
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L783: rp += 3;
    add qword [rbp - 48], 3
    ; L784: si buscar_umod_ruta(rp) == -1:
    mov rdi, [rbp - 48]
    call hu_buscar_umod_ruta
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L380
    ; L785: variable m_src: texto = archivo.leelo(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_arch_leelo
    mov [rbp - 80], rax
    ; L786: si m_src == nulo && dir_len > 0:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L383
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
.L383:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L382
    ; L787: variable alt: carac[256];
    ; L788: variable ak: ent64 = 0;
    mov rax, 0
    mov [rbp - 344], rax
    ; L789: mientras (rel_ini + ak) <= rp && ak < 255:
.L384:
    mov rax, [rbp - 64]
    add rax, [rbp - 344]
    cmp rax, [rbp - 48]
    setle al
    movzx rax, al
    test rax, rax
    jz .L386
    mov rax, [rbp - 344]
    cmp rax, 255
    setl al
    movzx rax, al
.L386:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L385
    ; L790: alt[ak] = msg_buf[rel_ini + ak];
    mov rax, [rbp - 344]
    push rax
    mov rax, [rbp - 64]
    add rax, [rbp - 344]
    lea rcx, [rel glob_msg_buf]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rbp - 336]
    add rcx, rdx
    mov [rcx], al
    ; L791: ak += 1;
    add qword [rbp - 344], 1
    jmp .L384
.L385:
    ; L792: m_src = archivo.leelo(dir(alt));
    lea rdi, [rbp - 336]
    call rt_arch_leelo
    mov qword [rbp - 80], rax
    jmp .L381
.L382:
.L381:
    ; L793: si m_src == nulo:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L388
    ; L794: error_en(tok_ini[p + 2], "no se pudo abrir el módulo", seg_ini, seg_len);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_25]
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L387
.L388:
.L387:
    ; L795: si num_umod >= 255:
    mov rax, [rel glob_num_umod]
    cmp rax, 255
    jl .L390
    ; L796: error_en(tok_ini[p + 2], "demasiados módulos importados", 0, 0);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_26]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_error_en
    jmp .L389
.L390:
.L389:
    ; L797: variable m_id: ent64 = num_umod + 1;
    mov rax, [rel glob_num_umod]
    add rax, 1
    mov [rbp - 352], rax
    ; L798: variable m_base: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov [rbp - 360], rax
    ; L799: variable m_len: ent64 = util_texto.longitud_texto(m_src);
    mov rdi, [rbp - 80]
    call hu_m1_longitud_texto
    mov [rbp - 368], rax
    ; L800: copiar_a_fuente_total(m_src);
    mov rdi, [rbp - 80]
    call hu_copiar_a_fuente_total
    ; L801: umod_ini[num_umod] = seg_ini;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_umod_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L802: umod_len[num_umod] = seg_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_umod_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L803: umod_src_ini[num_umod] = m_base;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_umod_src_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L804: umod_src_fin[num_umod] = m_base + m_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    add rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_umod_src_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L805: umod_ruta_ini[num_umod] = umod_ruta_pos;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rel glob_umod_ruta_pos]
    pop rdx
    lea rcx, [rel glob_umod_ruta_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L806: umod_ruta_len[num_umod] = rp;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_umod_ruta_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L807: variable rc: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L808: mientras rc < rp && umod_ruta_pos < 16380:
.L391:
    mov rax, [rbp - 376]
    cmp rax, [rbp - 48]
    setl al
    movzx rax, al
    test rax, rax
    jz .L393
    mov rax, [rel glob_umod_ruta_pos]
    cmp rax, 16380
    setl al
    movzx rax, al
.L393:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L392
    ; L809: umod_ruta_buf[umod_ruta_pos] = msg_buf[rc];
    mov rax, [rel glob_umod_ruta_pos]
    push rax
    mov rax, [rbp - 376]
    lea rcx, [rel glob_msg_buf]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_umod_ruta_buf]
    add rcx, rdx
    mov [rcx], al
    ; L810: umod_ruta_pos += 1;
    add qword [rel glob_umod_ruta_pos], 1
    ; L811: rc += 1;
    add qword [rbp - 376], 1
    jmp .L391
.L392:
    ; L812: num_umod += 1;
    add qword [rel glob_num_umod], 1
    ; L813: agregar_tok(48, 0, 0, m_id);
    mov rax, 48
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 352]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    ; L814: tokenizar_desde(m_base, m_len);
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L815: agregar_tok(49, 0, 0, 0);
    mov rax, 49
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    jmp .L379
.L380:
.L379:
    ; L816: p = q;
    mov rax, [rbp - 24]
    mov qword [rbp - 16], rax
    jmp .L365
.L366:
.L365:
    jmp .L360
.L361:
.L360:
    ; L817: p += 1;
    add qword [rbp - 16], 1
    jmp .L358
.L359:
    ; L818: agregar_tok(0, pos_fuente_total, 0, 0);
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_tok
    add rsp, 384
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_nueva_etq
hu_nueva_etq:
    push r12
    ; L824: variable r: ent64 = cont_etq;
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    ; L825: cont_etq += 1;
    add qword [rel glob_cont_etq], 1
    ; L826: retornar r;
    mov rax, r12
    pop r12
    ret

global hu_tiene_dir_tomado
hu_tiene_dir_tomado:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L829: variable i: ent64 = 0;
    mov r14, 0
    ; L830: mientras i < num_dir:
.L396:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L397
    ; L831: si rangos_iguales(dir_ini[i], dir_len[i], ini, len):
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L399
    ; L832: retornar verdadero;
    mov rax, 1
    jmp .Lret_395
.L399:
    ; L833: i += 1;
    add r14, 1
    jmp .L396
.L397:
    ; L834: retornar falso;
    xor rax, rax
.Lret_395:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L837: si num_loc >= 2048:
    mov rax, [rel glob_num_loc]
    cmp rax, 2048
    jl .L402
    ; L838: error_tok("demasiadas variables en una funcion");
    lea rdi, [rel str_27]
    call hu_error_tok
    jmp .L401
.L402:
.L401:
    ; L839: si opt_activo == 1 && es_arr == 0 && tp_tipo < 100 && es_flotante(tp_tipo) == 0 && regs_usados < 4 &
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L405
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L405:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L406
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setl al
    movzx rax, al
.L406:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L407
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L407:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L408
    mov rax, [rel glob_regs_usados]
    cmp rax, 4
    setl al
    movzx rax, al
.L408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L409
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tiene_dir_tomado
    test rax, rax
    sete al
    movzx rax, al
.L409:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L404
    ; L840: variable reg: ent64 = 12 + regs_usados;
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L841: regs_usados += 1;
    add qword [rel glob_regs_usados], 1
    ; L842: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L843: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L844: loc_off[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L845: loc_reg[num_loc] = reg;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L846: loc_es_arr[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L847: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L848: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L849: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L850: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L851: retornar 0;
    mov rax, 0
    jmp .Lret_400
.L404:
    ; L853: variable alin: ent64 = ((bytes + 7) / 8) * 8;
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
    ; L854: si alin < 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L411
    ; L855: alin = 8;
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L410
.L411:
.L410:
    ; L856: tam_pila += alin;
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    ; L857: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L858: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L859: loc_off[num_loc] = tam_pila;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L860: loc_reg[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L861: loc_es_arr[num_loc] = es_arr;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L862: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L863: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L864: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L865: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L866: retornar tam_pila;
    mov rax, [rel glob_tam_pila]
.Lret_400:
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
    mov r12, rdi
    mov r13, rsi
    ; L869: variable i: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r14, rax
    ; L870: mientras i > 0:
.L413:
    cmp r14, 0
    jle .L414
    ; L871: i -= 1;
    sub r14, 1
    ; L872: si rangos_iguales(loc_ini[i], loc_len[i], ini, len):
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L416
    ; L873: retornar i;
    mov rax, r14
    jmp .Lret_412
.L416:
    jmp .L413
.L414:
    ; L874: retornar -1;
    mov rax, 1
    neg rax
.Lret_412:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_global
hu_buscar_global:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L877: variable i: ent64 = 0;
    mov r14, 0
    ; L878: mientras i < num_glob:
.L418:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L419
    ; L879: si glob_mod[i] == cur_mod && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L422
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L422:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L421
    ; L880: retornar i;
    mov rax, r14
    jmp .Lret_417
.L421:
    ; L881: i += 1;
    add r14, 1
    jmp .L418
.L419:
    ; L882: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L424
    ; L883: i = 0;
    mov rax, 0
    mov r14, rax
    ; L884: mientras i < num_glob:
.L425:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L426
    ; L885: si glob_mod[i] == 0 && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L429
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L428
    ; L886: retornar i;
    mov rax, r14
    jmp .Lret_417
.L428:
    ; L887: i += 1;
    add r14, 1
    jmp .L425
.L426:
    jmp .L423
.L424:
.L423:
    ; L888: retornar -1;
    mov rax, 1
    neg rax
.Lret_417:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_cglob
hu_buscar_cglob:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L891: variable i: ent64 = 0;
    mov r14, 0
    ; L892: mientras i < num_cglob:
.L431:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L432
    ; L893: si rangos_iguales(cglob_ini[i], cglob_len[i], ini, len):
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L434
    ; L894: retornar i;
    mov rax, r14
    jmp .Lret_430
.L434:
    ; L895: i += 1;
    add r14, 1
    jmp .L431
.L432:
    ; L896: retornar -1;
    mov rax, 1
    neg rax
.Lret_430:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_func
hu_buscar_func:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L899: variable i: ent64 = 0;
    mov r14, 0
    ; L900: mientras i < num_func:
.L436:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L437
    ; L901: si func_rec_est[i] == -1 && func_mod[i] == cur_mod && rangos_iguales(func_ini[i], func_len[i], ini, 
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
    jz .L440
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L440:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L441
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L439
    ; L902: retornar i;
    mov rax, r14
    jmp .Lret_435
.L439:
    ; L903: i += 1;
    add r14, 1
    jmp .L436
.L437:
    ; L904: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L443
    ; L905: i = 0;
    mov rax, 0
    mov r14, rax
    ; L906: mientras i < num_func:
.L444:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L445
    ; L907: si func_rec_est[i] == -1 && func_mod[i] == 0 && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    jz .L448
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L448:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L449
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L449:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L447
    ; L908: retornar i;
    mov rax, r14
    jmp .Lret_435
.L447:
    ; L909: i += 1;
    add r14, 1
    jmp .L444
.L445:
    jmp .L442
.L443:
.L442:
    ; L910: retornar -1;
    mov rax, 1
    neg rax
.Lret_435:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_umod
hu_buscar_umod:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L913: variable m: ent64 = 0;
    mov r14, 0
    ; L914: mientras m < num_umod:
.L451:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L452
    ; L915: si rangos_iguales(umod_ini[m], umod_len[m], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L454
    ; L916: retornar m + 1;
    mov rax, r14
    add rax, 1
    jmp .Lret_450
.L454:
    ; L917: m += 1;
    add r14, 1
    jmp .L451
.L452:
    ; L918: retornar -1;
    mov rax, 1
    neg rax
.Lret_450:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_func_en_mod
hu_buscar_func_en_mod:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L921: variable i: ent64 = 0;
    mov r15, 0
    ; L922: mientras i < num_func:
.L456:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L457
    ; L923: si func_rec_est[i] == -1 && func_mod[i] == m_id && rangos_iguales(func_ini[i], func_len[i], ini, len
    mov rax, r15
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
    jz .L460
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
.L460:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L461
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L461:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L459
    ; L924: retornar i;
    mov rax, r15
    jmp .Lret_455
.L459:
    ; L925: i += 1;
    add r15, 1
    jmp .L456
.L457:
    ; L926: retornar -1;
    mov rax, 1
    neg rax
.Lret_455:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_nombre_func
hu_em_nombre_func:
    push r12
    mov r12, rdi
    ; L929: si func_ext[fi] == 1:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L464
    ; L930: em_rango(func_ini[fi], func_len[fi]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L463
.L464:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L465
    ; L932: em_texto("hu_m");
    lea rdi, [rel str_28]
    call hu_em_texto
    ; L933: em_ent(func_mod[fi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L934: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L935: em_rango(func_ini[fi], func_len[fi]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L463
.L465:
    ; L937: em_texto("hu_");
    lea rdi, [rel str_29]
    call hu_em_texto
    ; L938: em_rango(func_ini[fi], func_len[fi]);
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
    pop rsi
    pop rdi
    call hu_em_rango
.L463:
    pop r12
    ret

global hu_em_nombre_glob
hu_em_nombre_glob:
    push r12
    mov r12, rdi
    ; L941: si glob_mod[gi] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L468
    ; L942: em_texto("glob_m");
    lea rdi, [rel str_30]
    call hu_em_texto
    ; L943: em_ent(glob_mod[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L944: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L945: em_rango(glob_ini[gi], glob_len[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L467
.L468:
    ; L947: em_texto("glob_");
    lea rdi, [rel str_31]
    call hu_em_texto
    ; L948: em_rango(glob_ini[gi], glob_len[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
.L467:
    pop r12
    ret

global hu_buscar_estructura
hu_buscar_estructura:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L951: variable i: ent64 = 0;
    mov r14, 0
    ; L952: mientras i < num_est:
.L470:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L471
    ; L953: si rangos_iguales(est_ini[i], est_len[i], ini, len):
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L473
    ; L954: retornar i;
    mov rax, r14
    jmp .Lret_469
.L473:
    ; L955: i += 1;
    add r14, 1
    jmp .L470
.L471:
    ; L956: retornar -1;
    mov rax, 1
    neg rax
.Lret_469:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L959: variable c: ent64 = est_cam_ini[s_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L960: variable fin_c: ent64 = c + est_cam_num[s_idx];
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L961: mientras c < fin_c:
.L475:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L476
    ; L962: si rangos_iguales(cam_ini[c], cam_len[c], ini, len):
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L478
    ; L963: retornar c;
    mov rax, r15
    jmp .Lret_474
.L478:
    ; L964: c += 1;
    add r15, 1
    jmp .L475
.L476:
    ; L965: retornar -1;
    mov rax, 1
    neg rax
.Lret_474:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L968: variable i: ent64 = 0;
    mov r15, 0
    ; L969: mientras i < num_func:
.L480:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L481
    ; L970: si func_rec_est[i] == s_idx && rangos_iguales(func_ini[i], func_len[i], ini, len):
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L484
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
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L484:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L483
    ; L971: retornar i;
    mov rax, r15
    jmp .Lret_479
.L483:
    ; L972: i += 1;
    add r15, 1
    jmp .L480
.L481:
    ; L973: retornar -1;
    mov rax, 1
    neg rax
.Lret_479:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_enum
hu_buscar_enum:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L976: variable i: ent64 = 0;
    mov r14, 0
    ; L977: mientras i < num_enum:
.L486:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_enum]
    pop rcx
    cmp rcx, rax
    jge .L487
    ; L978: si rangos_iguales(enum_ini[i], enum_len[i], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_enum_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_enum_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
    test rax, rax
    jz .L489
    ; L979: retornar i;
    mov rax, r14
    jmp .Lret_485
.L489:
    ; L980: i += 1;
    add r14, 1
    jmp .L486
.L487:
    ; L981: retornar -1;
    mov rax, 1
    neg rax
.Lret_485:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_eval
hu_buscar_eval:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L984: variable i: ent64 = 0;
    mov r15, 0
    ; L985: mientras i < num_eval:
.L491:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_eval]
    pop rcx
    cmp rcx, rax
    jge .L492
    ; L986: si eval_enum[i] == e_idx && rangos_iguales(eval_ini[i], eval_len[i], ini, len):
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_eval_enum]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L495
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_eval_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_eval_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L495:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L494
    ; L987: retornar i;
    mov rax, r15
    jmp .Lret_490
.L494:
    ; L988: i += 1;
    add r15, 1
    jmp .L491
.L492:
    ; L989: retornar -1;
    mov rax, 1
    neg rax
.Lret_490:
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
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L992: variable id: ent64 = num_cad;
    mov rax, [rel glob_num_cad]
    mov r14, rax
    ; L993: si id >= cap_cad:
    push rax
    mov rax, [rel glob_cap_cad]
    pop rcx
    cmp rcx, rax
    jl .L498
    ; L994: variable ncap: ent64 = cap_cad * 2;
    mov rax, [rel glob_cap_cad]
    shl rax, 1
    mov r15, rax
    ; L995: cad_ini = util_texto.crecer_ent64(cad_ini, cap_cad, ncap);
    mov rax, [rel glob_cad_ini]
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_cad_ini], rax
    ; L996: cad_len = util_texto.crecer_ent64(cad_len, cap_cad, ncap);
    mov rax, [rel glob_cad_len]
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m1_crecer_ent64
    mov qword [rel glob_cad_len], rax
    ; L997: cap_cad = ncap;
    mov rax, r15
    mov qword [rel glob_cap_cad], rax
    jmp .L497
.L498:
.L497:
    ; L998: cad_ini[id] = ini;
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L999: cad_len[id] = len;
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1000: num_cad += 1;
    add qword [rel glob_num_cad], 1
    ; L1001: retornar id;
    mov rax, r14
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_tt
hu_tt:
    sub rsp, 8
    ; L1007: retornar tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    add rsp, 8
    ret

global hu_tt_sig
hu_tt_sig:
    sub rsp, 8
    ; L1010: retornar tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    add rsp, 8
    ret

global hu_avanzar
hu_avanzar:
    sub rsp, 8
    ; L1013: idx_tok += 1;
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rdi
    ; L1016: si tt() == t:
    call hu_tt
    cmp rax, r12
    jne .L504
    ; L1017: avanzar();
    call hu_avanzar
    ; L1018: retornar;
    jmp .Lret_502
.L504:
    ; L1019: si t == 51:
    cmp r12, 51
    jne .L506
    ; L1020: error_prev("falta ';' al final de la sentencia", 0, 0);
    lea rax, [rel str_32]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L505
.L506:
.L505:
    ; L1021: si t == 50:
    cmp r12, 50
    jne .L508
    ; L1022: error_prev("falta ':' para abrir el bloque (ejemplo: si x > 0:)", 0, 0);
    lea rax, [rel str_33]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L507
.L508:
.L507:
    ; L1023: si t == 53:
    cmp r12, 53
    jne .L510
    ; L1024: error_prev("falta ')' para cerrar la expresión o llamada", 0, 0);
    lea rax, [rel str_34]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L509
.L510:
.L509:
    ; L1025: si t == 55:
    cmp r12, 55
    jne .L512
    ; L1026: error_prev("falta ']' para cerrar el índice o tamaño de arreglo", 0, 0);
    lea rax, [rel str_35]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L511
.L512:
.L511:
    ; L1027: si t == 56:
    cmp r12, 56
    jne .L514
    ; L1028: error_prev("falta '{' para abrir el inicializador de estructura", 0, 0);
    lea rax, [rel str_36]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L513
.L514:
.L513:
    ; L1029: si t == 57:
    cmp r12, 57
    jne .L516
    ; L1030: error_prev("falta '}' para cerrar el inicializador de estructura", 0, 0);
    lea rax, [rel str_37]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L515
.L516:
.L515:
    ; L1031: si t == 1:
    cmp r12, 1
    jne .L518
    ; L1032: error_tok("se esperaba un bloque con sangría de espacios después de ':'");
    lea rdi, [rel str_38]
    call hu_error_tok
    jmp .L517
.L518:
.L517:
    ; L1033: error_tok("error de sintaxis");
    lea rdi, [rel str_39]
    call hu_error_tok
.Lret_502:
    pop r12
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    sub rsp, 8
    ; L1036: si tt() != 3:
    call hu_tt
    cmp rax, 3
    je .L521
    ; L1037: error_tok("se esperaba un nombre de identificador");
    lea rdi, [rel str_40]
    call hu_error_tok
    jmp .L520
.L521:
.L520:
    add rsp, 8
    ret

global hu_eval_cglob_prim
hu_eval_cglob_prim:
    push r12
    push r13
    push r14
    ; L1041: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L524
    ; L1042: avanzar();
    call hu_avanzar
    ; L1043: variable v: ent64 = eval_cglob_expr();
    call hu_eval_cglob_expr
    mov r12, rax
    ; L1044: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1045: retornar v;
    mov rax, r12
    jmp .Lret_522
.L524:
    ; L1046: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L526
    ; L1047: avanzar();
    call hu_avanzar
    ; L1048: retornar -eval_cglob_prim();
    call hu_eval_cglob_prim
    neg rax
    jmp .Lret_522
.L526:
    ; L1049: si tt() == 85:
    call hu_tt
    cmp rax, 85
    jne .L528
    ; L1050: avanzar();
    call hu_avanzar
    ; L1051: retornar ~eval_cglob_prim();
    call hu_eval_cglob_prim
    not rax
    jmp .Lret_522
.L528:
    ; L1052: si tt() == 4 || tt() == 6:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L531
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L531:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L530
    ; L1053: variable v: ent64 = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L1054: avanzar();
    call hu_avanzar
    ; L1055: retornar v;
    mov rax, r13
    jmp .Lret_522
.L530:
    ; L1056: si tt() == 25:
    call hu_tt
    cmp rax, 25
    jne .L533
    ; L1057: avanzar();
    call hu_avanzar
    ; L1058: retornar 1;
    mov rax, 1
    jmp .Lret_522
.L533:
    ; L1059: si tt() == 26:
    call hu_tt
    cmp rax, 26
    jne .L535
    ; L1060: avanzar();
    call hu_avanzar
    ; L1061: retornar 0;
    mov rax, 0
    jmp .Lret_522
.L535:
    ; L1062: si tt() == 3:
    call hu_tt
    cmp rax, 3
    jne .L537
    ; L1063: variable ci: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov r14, rax
    ; L1064: si ci != -1 && es_flotante(cglob_tipo[ci]) == 0:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L540
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L540:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L539
    ; L1065: avanzar();
    call hu_avanzar
    ; L1066: retornar cglob_val[ci];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_522
.L539:
    jmp .L536
.L537:
.L536:
    ; L1067: error_tok("el valor de una constante global debe ser una expresión constante entera");
    lea rdi, [rel str_41]
    call hu_error_tok
    ; L1068: retornar 0;
    mov rax, 0
.Lret_522:
    pop r14
    pop r13
    pop r12
    ret

global hu_eval_cglob_mul
hu_eval_cglob_mul:
    push r12
    push r13
    push r14
    ; L1071: variable v: ent64 = eval_cglob_prim();
    call hu_eval_cglob_prim
    mov r12, rax
    ; L1072: mientras tt() == 71 || tt() == 72 || tt() == 73:
.L542:
    call hu_tt
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jnz .L544
    call hu_tt
    cmp rax, 72
    sete al
    movzx rax, al
.L544:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L545
    call hu_tt
    cmp rax, 73
    sete al
    movzx rax, al
.L545:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L543
    ; L1073: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L1074: avanzar();
    call hu_avanzar
    ; L1075: variable d: ent64 = eval_cglob_prim();
    call hu_eval_cglob_prim
    mov r14, rax
    ; L1076: si op == 71:
    cmp r13, 71
    jne .L547
    ; L1077: v = v * d;
    mov rax, r12
    imul rax, r14
    mov r12, rax
    jmp .L546
.L547:
    cmp r13, 72
    jne .L548
    ; L1079: si d == 0:
    cmp r14, 0
    jne .L550
    ; L1080: error_tok("división entre cero en constante global");
    lea rdi, [rel str_42]
    call hu_error_tok
    jmp .L549
.L550:
.L549:
    ; L1081: v = v / d;
    mov rax, r12
    mov rcx, r14
    cqo
    idiv rcx
    mov r12, rax
    jmp .L546
.L548:
    ; L1083: si d == 0:
    cmp r14, 0
    jne .L552
    ; L1084: error_tok("módulo entre cero en constante global");
    lea rdi, [rel str_43]
    call hu_error_tok
    jmp .L551
.L552:
.L551:
    ; L1085: v = v % d;
    mov rax, r12
    mov rcx, r14
    cqo
    idiv rcx
    mov rax, rdx
    mov r12, rax
.L546:
    jmp .L542
.L543:
    ; L1086: retornar v;
    mov rax, r12
    pop r14
    pop r13
    pop r12
    ret

global hu_eval_cglob_sum
hu_eval_cglob_sum:
    push r12
    push r13
    push r14
    ; L1089: variable v: ent64 = eval_cglob_mul();
    call hu_eval_cglob_mul
    mov r12, rax
    ; L1090: mientras tt() == 69 || tt() == 70:
.L554:
    call hu_tt
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L556
    call hu_tt
    cmp rax, 70
    sete al
    movzx rax, al
.L556:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L555
    ; L1091: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L1092: avanzar();
    call hu_avanzar
    ; L1093: variable d: ent64 = eval_cglob_mul();
    call hu_eval_cglob_mul
    mov r14, rax
    ; L1094: si op == 69:
    cmp r13, 69
    jne .L558
    ; L1095: v = v + d;
    mov rax, r12
    add rax, r14
    mov r12, rax
    jmp .L557
.L558:
    ; L1097: v = v - d;
    mov rax, r12
    sub rax, r14
    mov r12, rax
.L557:
    jmp .L554
.L555:
    ; L1098: retornar v;
    mov rax, r12
    pop r14
    pop r13
    pop r12
    ret

global hu_eval_cglob_expr
hu_eval_cglob_expr:
    push r12
    push r13
    push r14
    ; L1101: variable v: ent64 = eval_cglob_sum();
    call hu_eval_cglob_sum
    mov r12, rax
    ; L1102: mientras tt() == 81 || tt() == 82 || tt() == 77 || tt() == 78 || tt() == 79:
.L560:
    call hu_tt
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L562
    call hu_tt
    cmp rax, 82
    sete al
    movzx rax, al
.L562:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L563
    call hu_tt
    cmp rax, 77
    sete al
    movzx rax, al
.L563:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L564
    call hu_tt
    cmp rax, 78
    sete al
    movzx rax, al
.L564:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L565
    call hu_tt
    cmp rax, 79
    sete al
    movzx rax, al
.L565:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L561
    ; L1103: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L1104: avanzar();
    call hu_avanzar
    ; L1105: variable d: ent64 = eval_cglob_sum();
    call hu_eval_cglob_sum
    mov r14, rax
    ; L1106: si op == 81:
    cmp r13, 81
    jne .L567
    ; L1107: v = v << d;
    mov rax, r12
    mov rcx, r14
    shl rax, cl
    mov r12, rax
    jmp .L566
.L567:
    cmp r13, 82
    jne .L568
    ; L1109: v = v >> d;
    mov rax, r12
    mov rcx, r14
    sar rax, cl
    mov r12, rax
    jmp .L566
.L568:
    cmp r13, 77
    jne .L569
    ; L1111: v = v & d;
    mov rax, r12
    and rax, r14
    mov r12, rax
    jmp .L566
.L569:
    cmp r13, 78
    jne .L570
    ; L1113: v = v | d;
    mov rax, r12
    or  rax, r14
    mov r12, rax
    jmp .L566
.L570:
    ; L1115: v = v ^ d;
    mov rax, r12
    xor rax, r14
    mov r12, rax
.L566:
    jmp .L560
.L561:
    ; L1116: retornar v;
    mov rax, r12
    pop r14
    pop r13
    pop r12
    ret

global hu_es_pendiente
hu_es_pendiente:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1119: retornar rango_igual_cstr(ini, len, "arena") || rango_igual_cstr(ini, len, "asm");
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_44]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L572
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_45]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L572:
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
    ; L1123: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L1124: variable prof: ent64 = 0;
    mov r13, 0
    ; L1125: variable comas: ent64 = 0;
    mov r14, 0
    ; L1126: variable algo: ent64 = 0;
    mov r15, 0
    ; L1127: mientras tok_tipo[p] != 0 && tok_tipo[p] != 51:
.L574:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L576
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L576:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L575
    ; L1128: variable k: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L1129: si k == 52 || k == 54:
    mov rax, [rbp - 8]
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L579
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L579:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L578
    ; L1130: prof += 1;
    add r13, 1
    jmp .L577
.L578:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L580
    ; L1132: prof -= 1;
    sub r13, 1
    jmp .L577
.L580:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L581
    ; L1134: si prof == 0:
    cmp r13, 0
    jne .L583
    ; L1135: romper;
    jmp .L575
.L583:
    ; L1136: prof -= 1;
    sub r13, 1
    jmp .L577
.L581:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L585
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L585:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L584
    ; L1138: comas += 1;
    add r14, 1
    jmp .L577
.L584:
.L577:
    ; L1139: algo = 1;
    mov rax, 1
    mov r15, rax
    ; L1140: p += 1;
    add r12, 1
    jmp .L574
.L575:
    ; L1141: si algo == 0:
    cmp r15, 0
    jne .L587
    ; L1142: retornar 0;
    mov rax, 0
    jmp .Lret_573
.L587:
    ; L1143: retornar comas + 1;
    mov rax, r14
    add rax, 1
.Lret_573:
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
    mov r12, rdi
    mov r13, rsi
    ; L1146: si rango_igual_cstr(ini, len, "consola"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_46]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L590
    ; L1147: retornar 1;
    mov rax, 1
    jmp .Lret_588
.L590:
    ; L1148: si rango_igual_cstr(ini, len, "sistema"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_47]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L592
    ; L1149: retornar 2;
    mov rax, 2
    jmp .Lret_588
.L592:
    ; L1150: si rango_igual_cstr(ini, len, "archivo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_48]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L594
    ; L1151: retornar 4;
    mov rax, 4
    jmp .Lret_588
.L594:
    ; L1152: si rango_igual_cstr(ini, len, "memoria"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_49]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L596
    ; L1153: retornar 8;
    mov rax, 8
    jmp .Lret_588
.L596:
    ; L1154: si rango_igual_cstr(ini, len, "mate"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_50]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L598
    ; L1155: retornar 16;
    mov rax, 16
    jmp .Lret_588
.L598:
    ; L1156: si rango_igual_cstr(ini, len, "texto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_51]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L600
    ; L1157: retornar 32;
    mov rax, 32
    jmp .Lret_588
.L600:
    ; L1158: retornar 0;
    mov rax, 0
.Lret_588:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_aridad_modulo
hu_aridad_modulo:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L1162: si mb == 1:
    cmp r12, 1
    jne .L603
    ; L1163: si rango_igual_cstr(ini, len, "escribir") || rango_igual_cstr(ini, len, "escribir_ent"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_52]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L606
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_53]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L606:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L605
    ; L1164: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L605:
    ; L1165: si rango_igual_cstr(ini, len, "tecla_sin_espera") || rango_igual_cstr(ini, len, "leer_ent") || rango
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_54]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L609
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_55]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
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
    lea rax, [rel str_56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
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
    lea rax, [rel str_57]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L611:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L612
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_58]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L612:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L608
    ; L1166: retornar 0;
    mov rax, 0
    jmp .Lret_601
.L608:
    ; L1167: si rango_igual_cstr(ini, len, "escribir_real"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_59]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L614
    ; L1168: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L614:
    jmp .L602
.L603:
.L602:
    ; L1169: si mb == 2:
    cmp r12, 2
    jne .L616
    ; L1170: si rango_igual_cstr(ini, len, "queargumentos"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_60]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L618
    ; L1171: retornar 0;
    mov rax, 0
    jmp .Lret_601
.L618:
    ; L1172: si rango_igual_cstr(ini, len, "cualargumento") || rango_igual_cstr(ini, len, "terminalo") || rango_i
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_61]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L621
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_62]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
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
    lea rax, [rel str_63]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L622:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L623
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L623:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L620
    ; L1173: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L620:
    jmp .L615
.L616:
.L615:
    ; L1174: si mb == 4:
    cmp r12, 4
    jne .L625
    ; L1175: si rango_igual_cstr(ini, len, "leelo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_65]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L627
    ; L1176: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L627:
    ; L1177: si rango_igual_cstr(ini, len, "escribelo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_66]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L629
    ; L1178: retornar 2;
    mov rax, 2
    jmp .Lret_601
.L629:
    ; L1179: si rango_igual_cstr(ini, len, "verificalo") || rango_igual_cstr(ini, len, "borralo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_67]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L632
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_68]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L631
    ; L1180: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_601
.L631:
    jmp .L624
.L625:
.L624:
    ; L1181: si mb == 8:
    cmp r12, 8
    jne .L634
    ; L1182: si rango_igual_cstr(ini, len, "creaarena") || rango_igual_cstr(ini, len, "terminaarena") || rango_ig
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_69]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L637
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_70]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L637:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L638
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_71]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L638:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L639
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_72]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L639:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L636
    ; L1183: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L636:
    ; L1184: si rango_igual_cstr(ini, len, "damebytes"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_73]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L641
    ; L1185: retornar 2;
    mov rax, 2
    jmp .Lret_601
.L641:
    ; L1186: si rango_igual_cstr(ini, len, "copialoya") || rango_igual_cstr(ini, len, "llenaloya"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_74]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L644
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_75]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L644:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L643
    ; L1187: retornar 3;
    mov rax, 3
    jmp .Lret_601
.L643:
    jmp .L633
.L634:
.L633:
    ; L1188: si mb == 16:
    cmp r12, 16
    jne .L646
    ; L1189: si rango_igual_cstr(ini, len, "raizcuadrada") || rango_igual_cstr(ini, len, "leytlatoani"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_76]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L649
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_77]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L649:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L648
    ; L1190: retornar 1;
    mov rax, 1
    jmp .Lret_601
.L648:
    ; L1191: si rango_igual_cstr(ini, len, "minimo") || rango_igual_cstr(ini, len, "maximo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_78]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L652
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_79]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L652:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L651
    ; L1192: retornar 2;
    mov rax, 2
    jmp .Lret_601
.L651:
    ; L1193: si rango_igual_cstr(ini, len, "potencia"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_80]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L654
    ; L1194: retornar 2;
    mov rax, 2
    jmp .Lret_601
.L654:
    jmp .L645
.L646:
.L645:
    ; L1195: si mb == 32:
    cmp r12, 32
    jne .L656
    ; L1196: si rango_igual_cstr(ini, len, "cuentaletra") || rango_igual_cstr(ini, len, "comparaletra") || rango_
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_81]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L659
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_82]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L659:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L660
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_83]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L660:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L661
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_84]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L661:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L662
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_85]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L662:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L658
    ; L1197: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_601
.L658:
    jmp .L655
.L656:
.L655:
    ; L1198: retornar -2;
    mov rax, 2
    neg rax
.Lret_601:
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
    sub rsp, 48
    mov r12, rdi
    mov r13, rsi
    ; L1202: avanzar();
    call hu_avanzar
    ; L1203: esperar_nombre();
    call hu_esperar_nombre
    ; L1204: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1205: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1206: avanzar();
    call hu_avanzar
    ; L1207: variable todo: ent64 = (m_ini + m_len) - n_ini;
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    ; L1208: variable mb: ent64 = bit_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_bit_modulo
    mov [rbp - 16], rax
    ; L1209: si mb == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L665
    ; L1210: variable um: ent64 = buscar_umod(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_umod
    mov [rbp - 24], rax
    ; L1211: si um != -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L667
    ; L1212: variable fm: ent64 = buscar_func_en_mod(um, m_ini, m_len);
    mov rax, [rbp - 24]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_func_en_mod
    mov [rbp - 32], rax
    ; L1213: si fm == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L669
    ; L1214: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_86]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L668
.L669:
.L668:
    ; L1215: si func_pub[fm] == 0 && func_exp[fm] == 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_pub]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L672
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L672:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L671
    ; L1216: error_prev("la función es privada en el módulo; márcala con 'publico'", n_ini, todo);
    lea rax, [rel str_87]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L670
.L671:
.L670:
    ; L1217: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1218: parse_llamada_func_idx(fm, m_ini, m_len);
    mov rax, [rbp - 32]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_llamada_func_idx
    ; L1219: retornar;
    jmp .Lret_663
.L667:
    ; L1220: error_prev("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)", n_ini, n_l
    lea rax, [rel str_88]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L664
.L665:
.L664:
    ; L1221: variable ar: ent64 = aridad_modulo(mb, m_ini, m_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_aridad_modulo
    mov [rbp - 40], rax
    ; L1222: si ar == -2:
    mov rax, [rbp - 40]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L674
    ; L1223: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_89]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L673
.L674:
.L673:
    ; L1224: si (cod_mods / mb) % 2 == 0:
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
    jne .L676
    ; L1225: error_prev("falta importar el códice arriba (ejemplo: codice<tenoch.consola>;) para usar", n_ini, t
    lea rax, [rel str_90]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L675
.L676:
.L675:
    ; L1226: si ar == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L678
    ; L1227: error_prev("esta función aún no está implementada en Xochiquetzal", n_ini, todo);
    lea rax, [rel str_91]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L677
.L678:
.L677:
    ; L1228: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1229: si contar_args() != ar:
    call hu_contar_args
    cmp rax, [rbp - 40]
    je .L680
    ; L1230: error_prev("número de argumentos incorrecto en", n_ini, todo);
    lea rax, [rel str_92]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L679
.L680:
.L679:
    ; L1231: si mb == 16:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L682
    ; L1232: llamada_mate(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_mate
    ; L1233: retornar;
    jmp .Lret_663
.L682:
    ; L1234: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1235: si mb == 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L684
    ; L1236: llamada_memoria(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_memoria
    jmp .L683
.L684:
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L685
    ; L1238: llamada_sin_args(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_sin_args
    jmp .L683
.L685:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L686
    ; L1240: llamada_escribelo();
    call hu_llamada_escribelo
    jmp .L683
.L686:
    ; L1242: llamada_un_arg(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_un_arg
.L683:
.Lret_663:
    add rsp, 48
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
    mov r12, rdi
    mov r13, rsi
    ; L1245: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1246: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1247: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1248: si rango_igual_cstr(m_ini, m_len, "queargumentos"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_93]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L689
    ; L1249: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1250: em_texto("    call rt_sis_queargumentos\n");
    lea rdi, [rel str_94]
    call hu_em_texto
    jmp .L688
.L689:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_95]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L690
    ; L1252: usa_tecla = 1;
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    ; L1253: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1254: em_texto("    call rt_consola_tecla\n");
    lea rdi, [rel str_96]
    call hu_em_texto
    jmp .L688
.L690:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_97]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L691
    ; L1256: usa_lent = 1;
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    ; L1257: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1258: em_texto("    call rt_consola_leer_ent\n");
    lea rdi, [rel str_98]
    call hu_em_texto
    jmp .L688
.L691:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_99]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L692
    ; L1260: usa_lreal = 1;
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    ; L1261: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1262: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1263: em_texto("    call rt_consola_leer_real\n");
    lea rdi, [rel str_100]
    call hu_em_texto
    jmp .L688
.L692:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_101]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L693
    ; L1265: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1266: em_texto("    call rt_consola_leer_linea\n");
    lea rdi, [rel str_102]
    call hu_em_texto
    jmp .L688
.L693:
    ; L1268: usa_lcar = 1;
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    ; L1269: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1270: em_texto("    call rt_consola_leer_carac\n");
    lea rdi, [rel str_103]
    call hu_em_texto
.L688:
    ; L1271: em_shadow_post();
    call hu_em_shadow_post
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_llamada_escribelo
hu_llamada_escribelo:
    sub rsp, 8
    ; L1274: parse_expr();
    call hu_parse_expr
    ; L1275: exigir_puntero();
    call hu_exigir_puntero
    ; L1276: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1277: em_texto("    push rax\n");
    lea rdi, [rel str_104]
    call hu_em_texto
    ; L1278: parse_expr();
    call hu_parse_expr
    ; L1279: exigir_puntero();
    call hu_exigir_puntero
    ; L1280: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1281: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L696
    ; L1282: em_texto("    mov rdx, rax\n    pop rcx\n");
    lea rdi, [rel str_105]
    call hu_em_texto
    jmp .L695
.L696:
    ; L1284: em_texto("    mov rsi, rax\n    pop rdi\n");
    lea rdi, [rel str_106]
    call hu_em_texto
.L695:
    ; L1285: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1286: usa_arch_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    ; L1287: em_texto("    call rt_arch_escribelo\n");
    lea rdi, [rel str_107]
    call hu_em_texto
    ; L1288: em_shadow_post();
    call hu_em_shadow_post
    ; L1289: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    add rsp, 8
    ret

global hu_llamada_un_arg
hu_llamada_un_arg:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1292: parse_expr();
    call hu_parse_expr
    ; L1293: si rango_igual_cstr(m_ini, m_len, "escribir_real"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_108]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L699
    ; L1294: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    ; L1295: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1296: usa_esc_real = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    ; L1297: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1298: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1299: em_texto("    call rt_consola_escribir_real\n");
    lea rdi, [rel str_109]
    call hu_em_texto
    ; L1300: em_shadow_post();
    call hu_em_shadow_post
    ; L1301: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1302: retornar;
    jmp .Lret_697
.L699:
    ; L1303: variable es_nat: ent64 = 0;
    mov r14, 0
    ; L1304: si rango_igual_cstr(m_ini, m_len, "escribir") || rango_igual_cstr(m_ini, m_len, "leelo") || rango_ig
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_110]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L702
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_111]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L702:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L703
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_112]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L703:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L701
    ; L1305: exigir_puntero();
    call hu_exigir_puntero
    jmp .L700
.L701:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_113]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L705
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L704
    ; L1307: es_nat = 1;
    mov rax, 1
    mov r14, rax
    jmp .L700
.L704:
    ; L1309: convertir_a(0);
    mov rdi, 0
    call hu_convertir_a
.L700:
    ; L1310: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1311: em_poner_arg0();
    call hu_em_poner_arg0
    ; L1312: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1313: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1314: si rango_igual_cstr(m_ini, m_len, "escribir"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_114]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L707
    ; L1315: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1316: em_texto("    call rt_consola_escribir\n");
    lea rdi, [rel str_115]
    call hu_em_texto
    jmp .L706
.L707:
    cmp r14, 1
    jne .L708
    ; L1318: usa_esc_nat = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    ; L1319: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1320: em_texto("    call rt_consola_escribir_nat\n");
    lea rdi, [rel str_116]
    call hu_em_texto
    jmp .L706
.L708:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_117]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L709
    ; L1322: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1323: em_texto("    call rt_consola_escribir_ent\n");
    lea rdi, [rel str_118]
    call hu_em_texto
    jmp .L706
.L709:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_119]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L710
    ; L1325: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1326: em_texto("    call rt_sis_cualargumento\n");
    lea rdi, [rel str_120]
    call hu_em_texto
    jmp .L706
.L710:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_121]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L711
    ; L1328: usa_arch_leelo = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    ; L1329: em_texto("    call rt_arch_leelo\n");
    lea rdi, [rel str_122]
    call hu_em_texto
    jmp .L706
.L711:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_123]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L712
    ; L1331: usa_dormir = 1;
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    ; L1332: em_texto("    call rt_sis_dormir_ms\n");
    lea rdi, [rel str_124]
    call hu_em_texto
    jmp .L706
.L712:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_125]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L713
    ; L1334: usa_term = 1;
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    ; L1335: em_texto("    call rt_sis_terminalo\n");
    lea rdi, [rel str_126]
    call hu_em_texto
    jmp .L706
.L713:
    ; L1337: usa_quees = 1;
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    ; L1338: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1339: em_texto("    call rt_sis_quees\n");
    lea rdi, [rel str_127]
    call hu_em_texto
.L706:
    ; L1340: em_shadow_post();
    call hu_em_shadow_post
.Lret_697:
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
    mov r12, rdi
    mov r13, rsi
    ; L1344: parse_expr();
    call hu_parse_expr
    ; L1345: si rango_igual_cstr(m_ini, m_len, "raizcuadrada"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L716
    ; L1346: si es_flotante(tipo_expr) == 0:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 0
    jne .L718
    ; L1347: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    jmp .L717
.L718:
.L717:
    ; L1348: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L720
    ; L1349: em_texto("    sqrtss xmm0, xmm0\n");
    lea rdi, [rel str_129]
    call hu_em_texto
    jmp .L719
.L720:
    ; L1351: em_texto("    sqrtsd xmm0, xmm0\n");
    lea rdi, [rel str_130]
    call hu_em_texto
    ; L1352: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L719:
    ; L1353: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1354: retornar;
    jmp .Lret_714
.L716:
    ; L1355: si rango_igual_cstr(m_ini, m_len, "leytlatoani"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_131]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L722
    ; L1356: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L724
    ; L1357: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L726
    ; L1358: em_texto("    movd eax, xmm0\n    btr eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_132]
    call hu_em_texto
    jmp .L725
.L726:
    ; L1360: em_texto("    movq rax, xmm0\n    btr rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_133]
    call hu_em_texto
    ; L1361: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L725:
    jmp .L723
.L724:
    ; L1363: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L728
    ; L1364: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L727
.L728:
.L727:
    ; L1365: si tipo_expr != 9:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L730
    ; L1366: em_texto("    mov rcx, rax\n    neg rax\n    cmovs rax, rcx\n");
    lea rdi, [rel str_134]
    call hu_em_texto
    ; L1367: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    jmp .L729
.L730:
.L729:
.L723:
    ; L1368: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1369: retornar;
    jmp .Lret_714
.L722:
    ; L1370: si rango_igual_cstr(m_ini, m_len, "potencia"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_135]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L732
    ; L1371: llamada_potencia();
    call hu_llamada_potencia
    ; L1372: retornar;
    jmp .Lret_714
.L732:
    ; L1374: variable es_min: ent64 = 0;
    mov r14, 0
    ; L1375: si rango_igual_cstr(m_ini, m_len, "minimo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_136]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L734
    ; L1376: es_min = 1;
    mov rax, 1
    mov r14, rax
    jmp .L733
.L734:
.L733:
    ; L1377: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L1378: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L1379: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1380: em_push(ta);
    mov rdi, r15
    call hu_em_push
    ; L1381: parse_expr();
    call hu_parse_expr
    ; L1382: variable r: ent64 = unir(ta, va, tipo_expr, lit_val);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 16], rax
    ; L1383: si r == 2:
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L736
    ; L1384: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L735
.L736:
.L735:
    ; L1385: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L738
    ; L1386: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L737
.L738:
.L737:
    ; L1387: si es_flotante(r) == 0:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 0
    jne .L740
    ; L1388: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L739
.L740:
.L739:
    ; L1389: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L1390: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1391: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L742
    ; L1392: em_pop_flotante(ta, r);
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L1393: si es_min == 1:
    cmp r14, 1
    jne .L744
    ; L1394: em_con_sufijo("    min", r);
    lea rax, [rel str_137]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L743
.L744:
    ; L1396: em_con_sufijo("    max", r);
    lea rax, [rel str_138]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L743:
    ; L1397: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_139]
    call hu_em_texto
    jmp .L741
.L742:
    ; L1399: em_texto("    pop rcx\n    cmp rax, rcx\n");
    lea rdi, [rel str_140]
    call hu_em_texto
    ; L1400: si r == 9:
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L746
    ; L1401: si es_min == 1:
    cmp r14, 1
    jne .L748
    ; L1402: em_texto("    cmova rax, rcx\n");
    lea rdi, [rel str_141]
    call hu_em_texto
    jmp .L747
.L748:
    ; L1404: em_texto("    cmovb rax, rcx\n");
    lea rdi, [rel str_142]
    call hu_em_texto
.L747:
    jmp .L745
.L746:
    ; L1406: si es_min == 1:
    cmp r14, 1
    jne .L750
    ; L1407: em_texto("    cmovg rax, rcx\n");
    lea rdi, [rel str_143]
    call hu_em_texto
    jmp .L749
.L750:
    ; L1409: em_texto("    cmovl rax, rcx\n");
    lea rdi, [rel str_144]
    call hu_em_texto
.L749:
.L745:
    ; L1410: marcar_sucio(r);
    mov rdi, [rbp - 16]
    call hu_marcar_sucio
.L741:
    ; L1411: tipo_expr = r;
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_714:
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
    ; L1415: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    ; L1416: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1417: em_push(ta);
    mov rdi, r12
    call hu_em_push
    ; L1418: parse_expr();
    call hu_parse_expr
    ; L1419: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1420: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1421: si es_flotante(ta) == 0 && es_flotante(tb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L754
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L753
    ; L1422: si tb == 2 && lit_val < 0:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L757
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L757:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L756
    ; L1423: error_prev("con exponente negativo usa reales, por ejemplo potencia(2.0, -1)", 0, 0);
    lea rax, [rel str_145]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L755
.L756:
.L755:
    ; L1424: usa_pot_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    ; L1425: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mate_potencia_ent\n");
    lea rdi, [rel str_146]
    call hu_em_texto
    ; L1426: si ta == 9:
    cmp r12, 9
    jne .L759
    ; L1427: tipo_expr = 9;
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L758
.L759:
    ; L1429: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L758:
    ; L1430: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1431: retornar;
    jmp .Lret_751
.L753:
    ; L1432: usa_pot = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    ; L1433: exponente_a_xmm1(tb);
    mov rdi, r13
    call hu_exponente_a_xmm1
    ; L1434: base_a_xmm0(ta);
    mov rdi, r12
    call hu_base_a_xmm0
    ; L1435: em_texto("    add rsp, 8\n    call rt_mate_potencia\n");
    lea rdi, [rel str_147]
    call hu_em_texto
    ; L1436: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1437: si es_simple32(ta) == 1 && es_simple32(tb) == 1 && (ta == 10 || tb == 10):
    mov rdi, r12
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L762
    mov rdi, r13
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
.L762:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L763
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L764
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L764:
    test rax, rax
    setne al
    movzx rax, al
.L763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L761
    ; L1438: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_148]
    call hu_em_texto
    ; L1439: tipo_expr = 10;
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L760
.L761:
.L760:
.Lret_751:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_es_simple32
hu_es_simple32:
    push r12
    mov r12, rdi
    ; L1442: si t == 2 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L768
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L768:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L769
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L769:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L767
    ; L1443: retornar 1;
    mov rax, 1
    jmp .Lret_765
.L767:
    ; L1444: retornar 0;
    mov rax, 0
.Lret_765:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rdi
    ; L1447: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L773
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L773:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L772
    ; L1448: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_149]
    call hu_em_texto
    jmp .L771
.L772:
    cmp r12, 10
    jne .L774
    ; L1450: em_texto("    cvtss2sd xmm1, xmm0\n");
    lea rdi, [rel str_150]
    call hu_em_texto
    jmp .L771
.L774:
    cmp r12, 9
    jne .L775
    ; L1452: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    ; L1453: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_151]
    call hu_em_texto
    jmp .L771
.L775:
    ; L1455: em_texto("    cvtsi2sd xmm1, rax\n");
    lea rdi, [rel str_152]
    call hu_em_texto
.L771:
    pop r12
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push r12
    mov r12, rdi
    ; L1458: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L779
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L779:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L778
    ; L1459: em_texto("    movsd xmm0, [rsp]\n");
    lea rdi, [rel str_153]
    call hu_em_texto
    jmp .L777
.L778:
    cmp r12, 10
    jne .L780
    ; L1461: em_texto("    cvtss2sd xmm0, dword [rsp]\n");
    lea rdi, [rel str_154]
    call hu_em_texto
    jmp .L777
.L780:
    cmp r12, 9
    jne .L781
    ; L1463: em_texto("    mov rax, [rsp]\n");
    lea rdi, [rel str_155]
    call hu_em_texto
    ; L1464: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    jmp .L777
.L781:
    ; L1466: em_texto("    cvtsi2sd xmm0, qword [rsp]\n");
    lea rdi, [rel str_156]
    call hu_em_texto
.L777:
    pop r12
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1470: si rango_igual_cstr(m_ini, m_len, "creaarena"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_157]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L784
    ; L1471: usa_mem = usa_mem | 1;
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    ; L1472: arg_entero();
    call hu_arg_entero
    ; L1473: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1474: em_texto("    call rt_mem_creaarena\n");
    lea rdi, [rel str_158]
    call hu_em_texto
    jmp .L783
.L784:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_159]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L785
    ; L1476: usa_mem = usa_mem | 2;
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    ; L1477: arg_puntero();
    call hu_arg_puntero
    ; L1478: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1479: em_texto("    push rax\n");
    lea rdi, [rel str_160]
    call hu_em_texto
    ; L1480: arg_entero();
    call hu_arg_entero
    ; L1481: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1482: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mem_damebytes\n");
    lea rdi, [rel str_161]
    call hu_em_texto
    jmp .L783
.L785:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_162]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L786
    ; L1484: usa_mem = usa_mem | 4;
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    ; L1485: arg_puntero();
    call hu_arg_puntero
    ; L1486: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1487: em_texto("    call rt_mem_terminaarena\n");
    lea rdi, [rel str_163]
    call hu_em_texto
    jmp .L783
.L786:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_164]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L787
    ; L1489: usa_mem = usa_mem | 8;
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    ; L1490: arg_entero();
    call hu_arg_entero
    ; L1491: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1492: em_texto("    call rt_mem_damebloque\n");
    lea rdi, [rel str_165]
    call hu_em_texto
    jmp .L783
.L787:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_166]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L788
    ; L1494: usa_mem = usa_mem | 16;
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    ; L1495: arg_puntero();
    call hu_arg_puntero
    ; L1496: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1497: em_texto("    call rt_mem_adiosbloque\n");
    lea rdi, [rel str_167]
    call hu_em_texto
    jmp .L783
.L788:
    ; L1499: variable es_copia: ent64 = 0;
    mov r14, 0
    ; L1500: si rango_igual_cstr(m_ini, m_len, "copialoya"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_168]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L790
    ; L1501: es_copia = 1;
    mov rax, 1
    mov r14, rax
    jmp .L789
.L790:
.L789:
    ; L1502: arg_puntero();
    call hu_arg_puntero
    ; L1503: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1504: em_texto("    push rax\n");
    lea rdi, [rel str_169]
    call hu_em_texto
    ; L1505: si es_copia == 1:
    cmp r14, 1
    jne .L792
    ; L1506: arg_puntero();
    call hu_arg_puntero
    jmp .L791
.L792:
    ; L1508: arg_entero();
    call hu_arg_entero
.L791:
    ; L1509: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1510: em_texto("    push rax\n");
    lea rdi, [rel str_170]
    call hu_em_texto
    ; L1511: arg_entero();
    call hu_arg_entero
    ; L1512: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1513: em_texto("    mov rdx, rax\n    pop rcx\n    pop rax\n");
    lea rdi, [rel str_171]
    call hu_em_texto
    ; L1514: si es_copia == 1:
    cmp r14, 1
    jne .L794
    ; L1515: usa_mem = usa_mem | 32;
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    ; L1516: em_texto("    call rt_mem_copialoya\n");
    lea rdi, [rel str_172]
    call hu_em_texto
    jmp .L793
.L794:
    ; L1518: usa_mem = usa_mem | 64;
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    ; L1519: em_texto("    call rt_mem_llenaloya\n");
    lea rdi, [rel str_173]
    call hu_em_texto
.L793:
.L783:
    ; L1520: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1521: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    ; L1524: parse_expr();
    call hu_parse_expr
    ; L1525: exigir_entero();
    call hu_exigir_entero
    ; L1526: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    ; L1529: parse_expr();
    call hu_parse_expr
    ; L1530: exigir_puntero();
    call hu_exigir_puntero
    add rsp, 8
    ret

global hu_saltar_tipo_rec
hu_saltar_tipo_rec:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    ; L1534: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L1535: si t == 11:
    cmp r12, 11
    jne .L799
    ; L1536: avanzar();
    call hu_avanzar
    ; L1537: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1538: variable par_f: ent64 = 1;
    mov r13, 1
    ; L1539: mientras par_f > 0 && tt() != 0:
.L800:
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L802
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L802:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L801
    ; L1540: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L804
    ; L1541: par_f += 1;
    add r13, 1
    jmp .L803
.L804:
    call hu_tt
    cmp rax, 53
    jne .L805
    ; L1543: par_f -= 1;
    sub r13, 1
    jmp .L803
.L805:
.L803:
    ; L1544: avanzar();
    call hu_avanzar
    jmp .L800
.L801:
    ; L1545: variable ret_f: ent64 = 0;
    mov r14, 0
    ; L1546: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L807
    ; L1547: avanzar();
    call hu_avanzar
    ; L1548: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1549: ret_f = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov r14, rax
    jmp .L806
.L807:
.L806:
    ; L1550: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1551: tp_apunta = 200 + ret_f;
    mov rax, 200
    add rax, r14
    mov qword [rel glob_tp_apunta], rax
    ; L1552: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1553: retornar;
    jmp .Lret_797
.L799:
    ; L1554: si t == 33:
    cmp r12, 33
    jne .L809
    ; L1555: avanzar();
    call hu_avanzar
    ; L1556: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1557: tp_apunta = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    ; L1558: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1559: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1560: retornar;
    jmp .Lret_797
.L809:
    ; L1561: variable tipo: ent64 = tipo_de_token(t);
    mov rdi, r12
    call hu_tipo_de_token
    mov r15, rax
    ; L1562: si tipo == -1 && t == 3:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L812
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L812:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L811
    ; L1563: variable si_est: ent64 = buscar_estructura(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    mov [rbp - 8], rax
    ; L1564: si si_est != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L814
    ; L1565: tipo = 100 + si_est;
    mov rax, 100
    add rax, [rbp - 8]
    mov r15, rax
    jmp .L813
.L814:
    ; L1567: variable ei_t: ent64 = buscar_enum(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov [rbp - 16], rax
    ; L1568: si ei_t != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L816
    ; L1569: tipo = enum_base[ei_t];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    jmp .L815
.L816:
.L815:
.L813:
    jmp .L810
.L811:
.L810:
    ; L1570: si tipo == -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L818
    ; L1571: error_tok("tipo no reconocido (ejemplos: ent64, real64, texto, logico, puntero ent64)");
    lea rdi, [rel str_174]
    call hu_error_tok
    jmp .L817
.L818:
.L817:
    ; L1572: tp_tipo = tipo;
    mov rax, r15
    mov qword [rel glob_tp_tipo], rax
    ; L1573: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1574: si t == 32:
    cmp r12, 32
    jne .L820
    ; L1575: tp_apunta = 6;
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L819
.L820:
.L819:
    ; L1576: avanzar();
    call hu_avanzar
    ; L1577: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L822
    ; L1578: avanzar();
    call hu_avanzar
    ; L1579: si tt() == 4:
    call hu_tt
    cmp rax, 4
    jne .L824
    ; L1580: tp_count = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L823
.L824:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L826
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L826:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L825
    ; L1582: tp_count = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L823
.L825:
    ; L1584: error_tok("el tamaño del arreglo debe ser un número entero (ejemplo: ent64[10])");
    lea rdi, [rel str_175]
    call hu_error_tok
.L823:
    ; L1585: tp_es_arr = 1;
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    ; L1586: avanzar();
    call hu_avanzar
    ; L1587: esperar(55);
    mov rdi, 55
    call hu_esperar
    jmp .L821
.L822:
.L821:
.Lret_797:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_saltar_tipo
hu_saltar_tipo:
    sub rsp, 8
    ; L1590: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1591: tp_count = 1;
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    ; L1592: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1593: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1594: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    ; L1597: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L830
    ; L1598: em_texto("    sub rsp, 32\n");
    lea rdi, [rel str_176]
    call hu_em_texto
    jmp .L829
.L830:
.L829:
    add rsp, 8
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    sub rsp, 8
    ; L1601: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L833
    ; L1602: em_texto("    add rsp, 32\n");
    lea rdi, [rel str_177]
    call hu_em_texto
    jmp .L832
.L833:
.L832:
    add rsp, 8
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    sub rsp, 8
    ; L1605: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L836
    ; L1606: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_178]
    call hu_em_texto
    jmp .L835
.L836:
    ; L1608: em_texto("    mov rdi, rax\n");
    lea rdi, [rel str_179]
    call hu_em_texto
.L835:
    add rsp, 8
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push r12
    mov r12, rdi
    ; L1621: si t == 28 || t == 32:
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L840
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L840:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L839
    ; L1622: retornar 0;
    mov rax, 0
    jmp .Lret_837
.L839:
    ; L1623: si t == 29 || t == 30 || t == 31:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L843
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L843:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L844
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L844:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L842
    ; L1624: retornar 6;
    mov rax, 6
    jmp .Lret_837
.L842:
    ; L1625: si t == 37:
    cmp r12, 37
    jne .L846
    ; L1626: retornar 1;
    mov rax, 1
    jmp .Lret_837
.L846:
    ; L1627: si t == 40:
    cmp r12, 40
    jne .L848
    ; L1628: retornar 3;
    mov rax, 3
    jmp .Lret_837
.L848:
    ; L1629: si t == 41:
    cmp r12, 41
    jne .L850
    ; L1630: retornar 4;
    mov rax, 4
    jmp .Lret_837
.L850:
    ; L1631: si t == 42:
    cmp r12, 42
    jne .L852
    ; L1632: retornar 5;
    mov rax, 5
    jmp .Lret_837
.L852:
    ; L1633: si t == 43:
    cmp r12, 43
    jne .L854
    ; L1634: retornar 7;
    mov rax, 7
    jmp .Lret_837
.L854:
    ; L1635: si t == 44:
    cmp r12, 44
    jne .L856
    ; L1636: retornar 8;
    mov rax, 8
    jmp .Lret_837
.L856:
    ; L1637: si t == 45:
    cmp r12, 45
    jne .L858
    ; L1638: retornar 9;
    mov rax, 9
    jmp .Lret_837
.L858:
    ; L1639: si t == 46:
    cmp r12, 46
    jne .L860
    ; L1640: retornar 10;
    mov rax, 10
    jmp .Lret_837
.L860:
    ; L1641: retornar -1;
    mov rax, 1
    neg rax
.Lret_837:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rdi
    ; L1644: si t == 12:
    cmp r12, 12
    jne .L863
    ; L1645: retornar "logico";
    lea rax, [rel str_180]
    jmp .Lret_861
.L863:
    ; L1646: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L866
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L866:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L865
    ; L1647: retornar "real64";
    lea rax, [rel str_181]
    jmp .Lret_861
.L865:
    ; L1648: si t == 3:
    cmp r12, 3
    jne .L868
    ; L1649: retornar "ent8";
    lea rax, [rel str_182]
    jmp .Lret_861
.L868:
    ; L1650: si t == 4:
    cmp r12, 4
    jne .L870
    ; L1651: retornar "ent16";
    lea rax, [rel str_183]
    jmp .Lret_861
.L870:
    ; L1652: si t == 5:
    cmp r12, 5
    jne .L872
    ; L1653: retornar "ent32";
    lea rax, [rel str_184]
    jmp .Lret_861
.L872:
    ; L1654: si t == 6:
    cmp r12, 6
    jne .L874
    ; L1655: retornar "nat8";
    lea rax, [rel str_185]
    jmp .Lret_861
.L874:
    ; L1656: si t == 7:
    cmp r12, 7
    jne .L876
    ; L1657: retornar "nat16";
    lea rax, [rel str_186]
    jmp .Lret_861
.L876:
    ; L1658: si t == 8:
    cmp r12, 8
    jne .L878
    ; L1659: retornar "nat32";
    lea rax, [rel str_187]
    jmp .Lret_861
.L878:
    ; L1660: si t == 9:
    cmp r12, 9
    jne .L880
    ; L1661: retornar "nat64";
    lea rax, [rel str_188]
    jmp .Lret_861
.L880:
    ; L1662: si t == 10:
    cmp r12, 10
    jne .L882
    ; L1663: retornar "real32";
    lea rax, [rel str_189]
    jmp .Lret_861
.L882:
    ; L1664: retornar "ent64";
    lea rax, [rel str_190]
.Lret_861:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rdi
    ; L1667: si t == 1 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L886
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L887
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L887:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L885
    ; L1668: retornar 1;
    mov rax, 1
    jmp .Lret_883
.L885:
    ; L1669: retornar 0;
    mov rax, 0
.Lret_883:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rdi
    ; L1672: si t >= 6 && t <= 9:
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L891
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L891:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L890
    ; L1673: retornar 1;
    mov rax, 1
    jmp .Lret_888
.L890:
    ; L1674: retornar 0;
    mov rax, 0
.Lret_888:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rdi
    ; L1677: si t >= 100:
    cmp r12, 100
    jl .L894
    ; L1678: retornar est_tam[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_892
.L894:
    ; L1679: si t == 3 || t == 6:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L897
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L896
    ; L1680: retornar 1;
    mov rax, 1
    jmp .Lret_892
.L896:
    ; L1681: si t == 4 || t == 7:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L900
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L899
    ; L1682: retornar 2;
    mov rax, 2
    jmp .Lret_892
.L899:
    ; L1683: si t == 5 || t == 8 || t == 10:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L903
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L903:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L904
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L904:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L902
    ; L1684: retornar 4;
    mov rax, 4
    jmp .Lret_892
.L902:
    ; L1685: retornar 8;
    mov rax, 8
.Lret_892:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rdi
    ; L1688: si t >= 100:
    cmp r12, 100
    jl .L907
    ; L1689: retornar est_alin[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_905
.L907:
    ; L1690: retornar tam_tipo(t);
    mov rdi, r12
    call hu_tam_tipo
.Lret_905:
    pop r12
    ret

global hu_cabe_literal
hu_cabe_literal:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1693: si t == 3 && (v < -128 || v > 127):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L911
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L912
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L912:
    test rax, rax
    setne al
    movzx rax, al
.L911:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L910
    ; L1694: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L910:
    ; L1695: si t == 4 && (v < -32768 || v > 32767):
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L915
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L916
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L916:
    test rax, rax
    setne al
    movzx rax, al
.L915:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L914
    ; L1696: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L914:
    ; L1697: si t == 5 && (v < -2147483648 || v > 2147483647):
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L919
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L920
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L920:
    test rax, rax
    setne al
    movzx rax, al
.L919:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L918
    ; L1698: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L918:
    ; L1699: si t == 6 && (v < 0 || v > 255):
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L923
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L924
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L924:
    test rax, rax
    setne al
    movzx rax, al
.L923:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L922
    ; L1700: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L922:
    ; L1701: si t == 7 && (v < 0 || v > 65535):
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L927
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L928
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L928:
    test rax, rax
    setne al
    movzx rax, al
.L927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L926
    ; L1702: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L926:
    ; L1703: si t == 8 && (v < 0 || v > 4294967295):
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L931
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L932
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L932:
    test rax, rax
    setne al
    movzx rax, al
.L931:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L930
    ; L1704: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L930:
    ; L1705: si t == 9 && lit_neg == 1:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L935
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L935:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L934
    ; L1706: retornar 0;
    mov rax, 0
    jmp .Lret_908
.L934:
    ; L1707: retornar 1;
    mov rax, 1
.Lret_908:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_amplia
hu_amplia:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1711: si s == d:
    cmp r12, r13
    jne .L938
    ; L1712: retornar 1;
    mov rax, 1
    jmp .Lret_936
.L938:
    ; L1713: si s == 12:
    cmp r12, 12
    jne .L940
    ; L1714: si es_flotante(d) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L942
    ; L1715: retornar 0;
    mov rax, 0
    jmp .Lret_936
.L942:
    ; L1716: retornar 1;
    mov rax, 1
    jmp .Lret_936
.L940:
    ; L1717: si s == 10 && d == 1:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L945
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L945:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L944
    ; L1718: retornar 1;
    mov rax, 1
    jmp .Lret_936
.L944:
    ; L1720: si d == 12:
    cmp r13, 12
    jne .L947
    ; L1721: retornar 0;
    mov rax, 0
    jmp .Lret_936
.L947:
    ; L1722: si es_flotante(s) == 1 || es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L950
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L950:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L949
    ; L1723: retornar 0;
    mov rax, 0
    jmp .Lret_936
.L949:
    ; L1724: si sin_signo(s) == sin_signo(d):
    mov rdi, r12
    call hu_sin_signo
    push rax
    mov rdi, r13
    call hu_sin_signo
    pop rcx
    cmp rcx, rax
    jne .L952
    ; L1725: si tam_tipo(s) <= tam_tipo(d):
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    jg .L954
    ; L1726: retornar 1;
    mov rax, 1
    jmp .Lret_936
.L954:
    ; L1727: retornar 0;
    mov rax, 0
    jmp .Lret_936
.L952:
    ; L1728: si sin_signo(s) == 1 && tam_tipo(s) < tam_tipo(d):
    mov rdi, r12
    call hu_sin_signo
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L957
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L957:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L956
    ; L1729: retornar 1;
    mov rax, 1
    jmp .Lret_936
.L956:
    ; L1730: retornar 0;
    mov rax, 0
.Lret_936:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_error_conversion
hu_error_conversion:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1733: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1734: consola.escribir(":");
    lea rdi, [rel str_191]
    call rt_consola_escribir
    ; L1735: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1736: si p > 0:
    cmp r14, 0
    jle .L960
    ; L1737: p -= 1;
    sub r14, 1
    jmp .L959
.L960:
.L959:
    ; L1738: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1739: consola.escribir(": error: no se convierte solo de ");
    lea rdi, [rel str_192]
    call rt_consola_escribir
    ; L1740: consola.escribir(nombre_tipo(s));
    mov rdi, r12
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1741: consola.escribir(" a ");
    lea rdi, [rel str_193]
    call rt_consola_escribir
    ; L1742: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1743: consola.escribir("; usa ");
    lea rdi, [rel str_194]
    call rt_consola_escribir
    ; L1744: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1745: consola.escribir("(x)\n");
    lea rdi, [rel str_195]
    call rt_consola_escribir
    ; L1746: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    pop r14
    pop r13
    pop r12
    ret

global hu_error_no_cabe
hu_error_no_cabe:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1749: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1750: consola.escribir(":");
    lea rdi, [rel str_196]
    call rt_consola_escribir
    ; L1751: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1752: si p > 0:
    cmp r14, 0
    jle .L963
    ; L1753: p -= 1;
    sub r14, 1
    jmp .L962
.L963:
.L962:
    ; L1754: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1755: consola.escribir(": error: el numero ");
    lea rdi, [rel str_197]
    call rt_consola_escribir
    ; L1756: consola.escribir_ent(v);
    mov rdi, r12
    call rt_consola_escribir_ent
    ; L1757: consola.escribir(" no cabe en ");
    lea rdi, [rel str_198]
    call rt_consola_escribir
    ; L1758: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1759: consola.escribir("\n");
    lea rdi, [rel str_199]
    call rt_consola_escribir
    ; L1760: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L1765: si a == 12 && b == 2:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L967
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L967:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L966
    ; L1766: si vb == 0 || vb == 1:
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L970
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L970:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L969
    ; L1767: retornar 12;
    mov rax, 12
    jmp .Lret_964
.L969:
    ; L1768: retornar 0;
    mov rax, 0
    jmp .Lret_964
.L966:
    ; L1769: si b == 12 && a == 2:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L973
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L972
    ; L1770: si va == 0 || va == 1:
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L976
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L976:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L975
    ; L1771: retornar 12;
    mov rax, 12
    jmp .Lret_964
.L975:
    ; L1772: retornar 0;
    mov rax, 0
    jmp .Lret_964
.L972:
    ; L1773: si a == 2:
    cmp r12, 2
    jne .L978
    ; L1774: si b == 2:
    cmp r14, 2
    jne .L980
    ; L1775: retornar 2;
    mov rax, 2
    jmp .Lret_964
.L980:
    ; L1776: si es_flotante(b) == 0 && b != 9 && cabe_literal(b, va) == 0:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L983
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L983:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L984
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    sete al
    movzx rax, al
.L984:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L982
    ; L1777: retornar 0;
    mov rax, 0
    jmp .Lret_964
.L982:
    ; L1778: retornar b;
    mov rax, r14
    jmp .Lret_964
.L978:
    ; L1779: si b == 2:
    cmp r14, 2
    jne .L986
    ; L1780: si es_flotante(a) == 0 && a != 9 && cabe_literal(a, vb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L989
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L989:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L990
    mov rax, r12
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    sete al
    movzx rax, al
.L990:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L988
    ; L1781: retornar 0;
    mov rax, 0
    jmp .Lret_964
.L988:
    ; L1782: retornar a;
    mov rax, r12
    jmp .Lret_964
.L986:
    ; L1783: si a == 11 && es_flotante(b) == 1:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L993
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L993:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L992
    ; L1784: retornar b;
    mov rax, r14
    jmp .Lret_964
.L992:
    ; L1785: si b == 11 && es_flotante(a) == 1:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L996
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L996:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L995
    ; L1786: retornar a;
    mov rax, r12
    jmp .Lret_964
.L995:
    ; L1787: si amplia(a, b) == 1:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L998
    ; L1788: retornar b;
    mov rax, r14
    jmp .Lret_964
.L998:
    ; L1789: si amplia(b, a) == 1:
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L1000
    ; L1790: retornar a;
    mov rax, r12
    jmp .Lret_964
.L1000:
    ; L1792: si es_flotante(a) == 0 && es_flotante(b) == 0 && a != 9 && b != 9:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1003
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1003:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1004
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L1004:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1005
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L1005:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1002
    ; L1793: retornar 0;
    mov rax, 0
    jmp .Lret_964
.L1002:
    ; L1794: error_prev("tipos incompatibles; convierte uno, por ejemplo con ent64(x) o real64(x)", 0, 0);
    lea rax, [rel str_200]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    ; L1795: retornar 0;
    mov rax, 0
.Lret_964:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_exigir_entero
hu_exigir_entero:
    sub rsp, 8
    ; L1798: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L1008
    ; L1799: error_prev("se esperaba un entero; usa ent64(x) para convertir un real", 0, 0);
    lea rax, [rel str_201]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1007
.L1008:
.L1007:
    add rsp, 8
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    sub rsp, 8
    ; L1802: si tipo_expr != 0 && tipo_expr != 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L1012
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L1012:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1011
    ; L1803: error_prev("se esperaba un texto", 0, 0);
    lea rax, [rel str_202]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1010
.L1011:
.L1010:
    add rsp, 8
    ret

global hu_normalizar
hu_normalizar:
    push r12
    mov r12, rdi
    ; L1807: si t == 3:
    cmp r12, 3
    jne .L1015
    ; L1808: em_texto("    movsx rax, al\n");
    lea rdi, [rel str_203]
    call hu_em_texto
    jmp .L1014
.L1015:
    cmp r12, 4
    jne .L1016
    ; L1810: em_texto("    movsx rax, ax\n");
    lea rdi, [rel str_204]
    call hu_em_texto
    jmp .L1014
.L1016:
    cmp r12, 5
    jne .L1017
    ; L1812: em_texto("    movsxd rax, eax\n");
    lea rdi, [rel str_205]
    call hu_em_texto
    jmp .L1014
.L1017:
    cmp r12, 6
    jne .L1018
    ; L1814: em_texto("    movzx eax, al\n");
    lea rdi, [rel str_206]
    call hu_em_texto
    jmp .L1014
.L1018:
    cmp r12, 7
    jne .L1019
    ; L1816: em_texto("    movzx eax, ax\n");
    lea rdi, [rel str_207]
    call hu_em_texto
    jmp .L1014
.L1019:
    cmp r12, 8
    jne .L1020
    ; L1818: em_texto("    mov eax, eax\n");
    lea rdi, [rel str_208]
    call hu_em_texto
    jmp .L1014
.L1020:
.L1014:
    pop r12
    ret

global hu_em_carga
hu_em_carga:
    push r12
    mov r12, rdi
    ; L1822: si t == 1:
    cmp r12, 1
    jne .L1023
    ; L1823: em_texto("    movsd xmm0, ");
    lea rdi, [rel str_209]
    call hu_em_texto
    jmp .L1022
.L1023:
    cmp r12, 10
    jne .L1024
    ; L1825: em_texto("    movss xmm0, ");
    lea rdi, [rel str_210]
    call hu_em_texto
    jmp .L1022
.L1024:
    cmp r12, 3
    jne .L1025
    ; L1827: em_texto("    movsx rax, byte ");
    lea rdi, [rel str_211]
    call hu_em_texto
    jmp .L1022
.L1025:
    cmp r12, 4
    jne .L1026
    ; L1829: em_texto("    movsx rax, word ");
    lea rdi, [rel str_212]
    call hu_em_texto
    jmp .L1022
.L1026:
    cmp r12, 5
    jne .L1027
    ; L1831: em_texto("    movsxd rax, dword ");
    lea rdi, [rel str_213]
    call hu_em_texto
    jmp .L1022
.L1027:
    cmp r12, 6
    jne .L1028
    ; L1833: em_texto("    movzx eax, byte ");
    lea rdi, [rel str_214]
    call hu_em_texto
    jmp .L1022
.L1028:
    cmp r12, 7
    jne .L1029
    ; L1835: em_texto("    movzx eax, word ");
    lea rdi, [rel str_215]
    call hu_em_texto
    jmp .L1022
.L1029:
    cmp r12, 8
    jne .L1030
    ; L1837: em_texto("    mov eax, dword ");
    lea rdi, [rel str_216]
    call hu_em_texto
    jmp .L1022
.L1030:
    ; L1839: em_texto("    mov rax, ");
    lea rdi, [rel str_217]
    call hu_em_texto
.L1022:
    pop r12
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push r12
    mov r12, rdi
    ; L1843: si t == 1:
    cmp r12, 1
    jne .L1033
    ; L1844: em_texto("    movsd [rcx], xmm0\n");
    lea rdi, [rel str_218]
    call hu_em_texto
    jmp .L1032
.L1033:
    cmp r12, 10
    jne .L1034
    ; L1846: em_texto("    movss [rcx], xmm0\n");
    lea rdi, [rel str_219]
    call hu_em_texto
    jmp .L1032
.L1034:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 1
    jne .L1035
    ; L1848: em_texto("    mov [rcx], al\n");
    lea rdi, [rel str_220]
    call hu_em_texto
    jmp .L1032
.L1035:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 2
    jne .L1036
    ; L1850: em_texto("    mov [rcx], ax\n");
    lea rdi, [rel str_221]
    call hu_em_texto
    jmp .L1032
.L1036:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 4
    jne .L1037
    ; L1852: em_texto("    mov [rcx], eax\n");
    lea rdi, [rel str_222]
    call hu_em_texto
    jmp .L1032
.L1037:
    ; L1854: em_texto("    mov [rcx], rax\n");
    lea rdi, [rel str_223]
    call hu_em_texto
.L1032:
    pop r12
    ret

global hu_em_escala
hu_em_escala:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1857: variable b: ent64 = tam_tipo(t);
    mov rdi, r13
    call hu_tam_tipo
    mov r14, rax
    ; L1858: si b == 1:
    cmp r14, 1
    jne .L1040
    ; L1859: retornar;
    jmp .Lret_1038
.L1040:
    ; L1860: si b == 2 || b == 4 || b == 8:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1043
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L1043:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1044
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L1044:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1042
    ; L1861: em_texto("    shl ");
    lea rdi, [rel str_224]
    call hu_em_texto
    ; L1862: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1863: si b == 2:
    cmp r14, 2
    jne .L1046
    ; L1864: em_texto(", 1\n");
    lea rdi, [rel str_225]
    call hu_em_texto
    jmp .L1045
.L1046:
    cmp r14, 4
    jne .L1047
    ; L1866: em_texto(", 2\n");
    lea rdi, [rel str_226]
    call hu_em_texto
    jmp .L1045
.L1047:
    ; L1868: em_texto(", 3\n");
    lea rdi, [rel str_227]
    call hu_em_texto
.L1045:
    jmp .L1041
.L1042:
    ; L1870: em_texto("    imul ");
    lea rdi, [rel str_228]
    call hu_em_texto
    ; L1871: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1872: em_texto(", ");
    lea rdi, [rel str_229]
    call hu_em_texto
    ; L1873: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1874: em_texto(", ");
    lea rdi, [rel str_230]
    call hu_em_texto
    ; L1875: em_ent(b);
    mov rdi, r14
    call hu_em_ent
    ; L1876: em_nl();
    call hu_em_nl
.L1041:
.Lret_1038:
    pop r14
    pop r13
    pop r12
    ret

global hu_em_con_sufijo
hu_em_con_sufijo:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1880: em_texto(mnem);
    mov rdi, r12
    call hu_em_texto
    ; L1881: si t == 10:
    cmp r13, 10
    jne .L1050
    ; L1882: em_texto("ss ");
    lea rdi, [rel str_231]
    call hu_em_texto
    jmp .L1049
.L1050:
    ; L1884: em_texto("sd ");
    lea rdi, [rel str_232]
    call hu_em_texto
.L1049:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_push
hu_em_push:
    push r12
    mov r12, rdi
    ; L1887: si es_flotante(t) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    jne .L1053
    ; L1888: em_texto("    push rax\n");
    lea rdi, [rel str_233]
    call hu_em_texto
    jmp .L1052
.L1053:
    cmp r12, 10
    jne .L1054
    ; L1890: em_texto("    sub rsp, 8\n    movss [rsp], xmm0\n");
    lea rdi, [rel str_234]
    call hu_em_texto
    jmp .L1052
.L1054:
    ; L1892: em_texto("    sub rsp, 8\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_235]
    call hu_em_texto
.L1052:
    pop r12
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1896: si r == 10:
    cmp r13, 10
    jne .L1057
    ; L1897: si a == 2:
    cmp r12, 2
    jne .L1059
    ; L1898: em_texto("    cvtsi2ss xmm1, qword [rsp]\n");
    lea rdi, [rel str_236]
    call hu_em_texto
    jmp .L1058
.L1059:
    cmp r12, 11
    jne .L1060
    ; L1900: em_texto("    cvtsd2ss xmm1, [rsp]\n");
    lea rdi, [rel str_237]
    call hu_em_texto
    jmp .L1058
.L1060:
    ; L1902: em_texto("    movss xmm1, [rsp]\n");
    lea rdi, [rel str_238]
    call hu_em_texto
.L1058:
    jmp .L1056
.L1057:
    ; L1904: si a == 2:
    cmp r12, 2
    jne .L1062
    ; L1905: em_texto("    cvtsi2sd xmm1, qword [rsp]\n");
    lea rdi, [rel str_239]
    call hu_em_texto
    jmp .L1061
.L1062:
    cmp r12, 10
    jne .L1063
    ; L1907: em_texto("    cvtss2sd xmm1, dword [rsp]\n");
    lea rdi, [rel str_240]
    call hu_em_texto
    jmp .L1061
.L1063:
    ; L1909: em_texto("    movsd xmm1, [rsp]\n");
    lea rdi, [rel str_241]
    call hu_em_texto
.L1061:
.L1056:
    ; L1910: em_texto("    add rsp, 8\n");
    lea rdi, [rel str_242]
    call hu_em_texto
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_convertir_a
hu_convertir_a:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L1914: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1915: si s == d:
    cmp r13, r12
    jne .L1066
    ; L1916: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
    ; L1917: retornar;
    jmp .Lret_1064
.L1066:
    ; L1918: si s == 2:
    cmp r13, 2
    jne .L1068
    ; L1919: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1070
    ; L1920: si d == 10:
    cmp r12, 10
    jne .L1072
    ; L1921: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_243]
    call hu_em_texto
    jmp .L1071
.L1072:
    ; L1923: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_244]
    call hu_em_texto
.L1071:
    jmp .L1069
.L1070:
    mov rax, r12
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L1073
    ; L1925: error_no_cabe(lit_val, d);
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L1069
.L1073:
.L1069:
    jmp .L1067
.L1068:
    cmp r13, 11
    jne .L1074
    ; L1927: si d == 10:
    cmp r12, 10
    jne .L1076
    ; L1928: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_245]
    call hu_em_texto
    jmp .L1075
.L1076:
    cmp r12, 1
    je .L1077
    ; L1930: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1075
.L1077:
.L1075:
    jmp .L1067
.L1074:
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 0
    jne .L1078
    ; L1932: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1067
.L1078:
    cmp r13, 10
    jne .L1079
    ; L1934: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_246]
    call hu_em_texto
    jmp .L1067
.L1079:
    ; L1936: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
.L1067:
    ; L1937: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1064:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push r12
    mov r12, rdi
    ; L1940: si sucio == 1 && es_flotante(d) == 0 && tam_tipo(d) < 8:
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1083
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1083:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1084
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1082
    ; L1941: normalizar(d);
    mov rdi, r12
    call hu_normalizar
    ; L1942: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1081
.L1082:
.L1081:
    pop r12
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push r12
    mov r12, rdi
    ; L1946: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1947: si es_flotante(t) == 0 && tam_tipo(t) < 8:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1088
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1088:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1087
    ; L1948: sucio = 1;
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1086
.L1087:
.L1086:
    pop r12
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L1952: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1953: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1091
    ; L1954: si es_flotante(s) == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    jne .L1093
    ; L1955: si s == 9:
    cmp r13, 9
    jne .L1095
    ; L1956: em_nat64_a_real(d);
    mov rdi, r12
    call hu_em_nat64_a_real
    jmp .L1094
.L1095:
    cmp r12, 10
    jne .L1096
    ; L1958: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_247]
    call hu_em_texto
    jmp .L1094
.L1096:
    ; L1960: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_248]
    call hu_em_texto
.L1094:
    jmp .L1092
.L1093:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1098
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1097
    ; L1962: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_249]
    call hu_em_texto
    jmp .L1092
.L1097:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1100
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1100:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1099
    ; L1964: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_250]
    call hu_em_texto
    jmp .L1092
.L1099:
.L1092:
    jmp .L1090
.L1091:
    ; L1966: si s == 10:
    cmp r13, 10
    jne .L1102
    ; L1967: em_texto("    cvttss2si rax, xmm0\n");
    lea rdi, [rel str_251]
    call hu_em_texto
    jmp .L1101
.L1102:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L1103
    ; L1969: em_texto("    cvttsd2si rax, xmm0\n");
    lea rdi, [rel str_252]
    call hu_em_texto
    jmp .L1101
.L1103:
.L1101:
    ; L1970: normalizar(d);
    mov rdi, r12
    call hu_normalizar
.L1090:
    ; L1971: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    ; L1972: sucio = 0;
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
    mov r12, rdi
    ; L1976: variable l_grande: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L1977: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L1978: em_texto("    test rax, rax\n    js .L");
    lea rdi, [rel str_253]
    call hu_em_texto
    ; L1979: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L1980: em_nl();
    call hu_em_nl
    ; L1981: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_254]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1982: em_texto("xmm0, rax\n    jmp .L");
    lea rdi, [rel str_255]
    call hu_em_texto
    ; L1983: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L1984: em_texto("\n.L");
    lea rdi, [rel str_256]
    call hu_em_texto
    ; L1985: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L1986: em_texto(":\n    mov rcx, rax\n    and ecx, 1\n    shr rax, 1\n    or  rax, rcx\n");
    lea rdi, [rel str_257]
    call hu_em_texto
    ; L1987: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_258]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1988: em_texto("xmm0, rax\n");
    lea rdi, [rel str_259]
    call hu_em_texto
    ; L1989: em_con_sufijo("    add", d);
    lea rax, [rel str_260]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1990: em_texto("xmm0, xmm0\n.L");
    lea rdi, [rel str_261]
    call hu_em_texto
    ; L1991: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L1992: em_texto(":\n");
    lea rdi, [rel str_262]
    call hu_em_texto
    pop r14
    pop r13
    pop r12
    ret

global hu_registrar_cte
hu_registrar_cte:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L1995: si num_cte >= 4096:
    mov rax, [rel glob_num_cte]
    cmp rax, 4096
    jl .L1107
    ; L1996: error_tok("demasiadas constantes reales");
    lea rdi, [rel str_263]
    call hu_error_tok
    jmp .L1106
.L1107:
.L1106:
    ; L1997: cte_ini[num_cte] = ini;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1998: cte_len[num_cte] = len;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1999: cte_val[num_cte] = val;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2000: cte_32[num_cte] = 0;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2001: num_cte += 1;
    add qword [rel glob_num_cte], 1
    ; L2002: retornar num_cte - 1;
    mov rax, [rel glob_num_cte]
    sub rax, 1
    pop r14
    pop r13
    pop r12
    ret

global hu_precedencia
hu_precedencia:
    push r12
    mov r12, rdi
    ; L2006: si t == 75:
    cmp r12, 75
    jne .L1110
    ; L2007: retornar 1;
    mov rax, 1
    jmp .Lret_1108
.L1110:
    ; L2008: si t == 74:
    cmp r12, 74
    jne .L1112
    ; L2009: retornar 2;
    mov rax, 2
    jmp .Lret_1108
.L1112:
    ; L2010: si t == 78:
    cmp r12, 78
    jne .L1114
    ; L2011: retornar 3;
    mov rax, 3
    jmp .Lret_1108
.L1114:
    ; L2012: si t == 79:
    cmp r12, 79
    jne .L1116
    ; L2013: retornar 4;
    mov rax, 4
    jmp .Lret_1108
.L1116:
    ; L2014: si t == 77:
    cmp r12, 77
    jne .L1118
    ; L2015: retornar 5;
    mov rax, 5
    jmp .Lret_1108
.L1118:
    ; L2016: si t == 64 || t == 65:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1121
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1120
    ; L2017: retornar 6;
    mov rax, 6
    jmp .Lret_1108
.L1120:
    ; L2018: si t >= 60 && t <= 63:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1124
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1123
    ; L2019: retornar 7;
    mov rax, 7
    jmp .Lret_1108
.L1123:
    ; L2020: si t == 81 || t == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1127
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1127:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1126
    ; L2021: retornar 8;
    mov rax, 8
    jmp .Lret_1108
.L1126:
    ; L2022: si t == 69 || t == 70:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1130
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1129
    ; L2023: retornar 9;
    mov rax, 9
    jmp .Lret_1108
.L1129:
    ; L2024: si t >= 71 && t <= 73:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1133
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1133:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1132
    ; L2025: retornar 10;
    mov rax, 10
    jmp .Lret_1108
.L1132:
    ; L2026: retornar 0;
    mov rax, 0
.Lret_1108:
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
    mov r12, rdi
    ; L2030: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1136
    ; L2031: retornar 0;
    mov rax, 0
    jmp .Lret_1134
.L1136:
    ; L2032: variable t0: ent64 = tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2033: variable t1: ent64 = tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2034: si precedencia(t1) > nivel:
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jle .L1138
    ; L2035: retornar 0;
    mov rax, 0
    jmp .Lret_1134
.L1138:
    ; L2036: si t0 == 4 || t0 == 6 || t0 == 7:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1141
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1142
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1142:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1140
    ; L2037: retornar 1;
    mov rax, 1
    jmp .Lret_1134
.L1140:
    ; L2038: si t0 == 3 && t1 != 52 && t1 != 54 && t1 != 59:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1145
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1145:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1146
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1146:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1147
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1147:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1144
    ; L2039: variable li: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L2040: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1149
    ; L2041: si loc_es_arr[li] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1151
    ; L2042: retornar 0;
    mov rax, 0
    jmp .Lret_1134
.L1151:
    ; L2044: si loc_reg[li] > 0 || tam_tipo(loc_tipo[li]) == 8 || es_flotante(loc_tipo[li]) == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1154
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    cmp rax, 8
    sete al
    movzx rax, al
.L1154:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1155
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1155:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1153
    ; L2045: retornar 2;
    mov rax, 2
    jmp .Lret_1134
.L1153:
    ; L2046: retornar 0;
    mov rax, 0
    jmp .Lret_1134
.L1149:
    ; L2047: variable gi: ent64 = buscar_global(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov [rbp - 8], rax
    ; L2048: si gi != -1 && glob_es_arr[gi] == 0 && es_flotante(glob_tipo[gi]) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1158
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1158:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1159
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1159:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1157
    ; L2049: retornar 3;
    mov rax, 3
    jmp .Lret_1134
.L1157:
    jmp .L1143
.L1144:
.L1143:
    ; L2050: retornar 0;
    mov rax, 0
.Lret_1134:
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
    mov r12, rdi
    mov r13, rsi
    ; L2054: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2055: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1162
    ; L2056: em_texto("[rel ");
    lea rdi, [rel str_264]
    call hu_em_texto
    ; L2057: em_nombre_glob(buscar_global(ini, len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L2058: em_texto("]");
    lea rdi, [rel str_265]
    call hu_em_texto
    jmp .L1161
.L1162:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1163
    ; L2060: em_reg(loc_reg[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1161
.L1163:
    ; L2062: em_texto("[rbp - ");
    lea rdi, [rel str_266]
    call hu_em_texto
    ; L2063: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2064: em_texto("]");
    lea rdi, [rel str_267]
    call hu_em_texto
.L1161:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2068: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L2069: si k == 1 && es_flotante(t) == 1:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1167
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1167:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1166
    ; L2070: variable cid: ent64 = 0;
    mov r15, 0
    ; L2071: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1169
    ; L2072: cid = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_registrar_cte
    mov r15, rax
    jmp .L1168
.L1169:
    ; L2074: cid = registrar_cte(0, 0, tok_val[idx_tok]);
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_registrar_cte
    mov r15, rax
.L1168:
    ; L2075: si t == 10:
    cmp r14, 10
    jne .L1171
    ; L2076: cte_32[cid] = 1;
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1170
.L1171:
.L1170:
    ; L2077: em_texto("[rel flt_");
    lea rdi, [rel str_268]
    call hu_em_texto
    ; L2078: em_ent(cid);
    mov rdi, r15
    call hu_em_ent
    ; L2079: em_texto("]");
    lea rdi, [rel str_269]
    call hu_em_texto
    jmp .L1165
.L1166:
    cmp r13, 1
    jne .L1172
    ; L2081: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L1165
.L1172:
    ; L2083: em_destino(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
.L1165:
    ; L2084: em_nl();
    call hu_em_nl
    ; L2085: avanzar();
    call hu_avanzar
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
    mov r12, rdi
    mov r13, rsi
    ; L2089: si op == 64:
    cmp r12, 64
    jne .L1175
    ; L2090: em_texto("e");
    lea rdi, [rel str_270]
    call hu_em_texto
    jmp .L1174
.L1175:
    cmp r12, 65
    jne .L1176
    ; L2092: em_texto("ne");
    lea rdi, [rel str_271]
    call hu_em_texto
    jmp .L1174
.L1176:
    cmp r13, 1
    jne .L1177
    ; L2094: si op == 60:
    cmp r12, 60
    jne .L1179
    ; L2095: em_texto("b");
    lea rdi, [rel str_272]
    call hu_em_texto
    jmp .L1178
.L1179:
    cmp r12, 62
    jne .L1180
    ; L2097: em_texto("be");
    lea rdi, [rel str_273]
    call hu_em_texto
    jmp .L1178
.L1180:
    cmp r12, 61
    jne .L1181
    ; L2099: em_texto("a");
    lea rdi, [rel str_274]
    call hu_em_texto
    jmp .L1178
.L1181:
    ; L2101: em_texto("ae");
    lea rdi, [rel str_275]
    call hu_em_texto
.L1178:
    jmp .L1174
.L1177:
    ; L2103: si op == 60:
    cmp r12, 60
    jne .L1183
    ; L2104: em_texto("l");
    lea rdi, [rel str_276]
    call hu_em_texto
    jmp .L1182
.L1183:
    cmp r12, 62
    jne .L1184
    ; L2106: em_texto("le");
    lea rdi, [rel str_277]
    call hu_em_texto
    jmp .L1182
.L1184:
    cmp r12, 61
    jne .L1185
    ; L2108: em_texto("g");
    lea rdi, [rel str_278]
    call hu_em_texto
    jmp .L1182
.L1185:
    ; L2110: em_texto("ge");
    lea rdi, [rel str_279]
    call hu_em_texto
.L1182:
.L1174:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push r12
    mov r12, rdi
    ; L2113: si op == 60:
    cmp r12, 60
    jne .L1188
    ; L2114: retornar 63;
    mov rax, 63
    jmp .Lret_1186
.L1188:
    ; L2115: si op == 63:
    cmp r12, 63
    jne .L1190
    ; L2116: retornar 60;
    mov rax, 60
    jmp .Lret_1186
.L1190:
    ; L2117: si op == 61:
    cmp r12, 61
    jne .L1192
    ; L2118: retornar 62;
    mov rax, 62
    jmp .Lret_1186
.L1192:
    ; L2119: si op == 62:
    cmp r12, 62
    jne .L1194
    ; L2120: retornar 61;
    mov rax, 61
    jmp .Lret_1186
.L1194:
    ; L2121: si op == 64:
    cmp r12, 64
    jne .L1196
    ; L2122: retornar 65;
    mov rax, 65
    jmp .Lret_1186
.L1196:
    ; L2123: retornar 64;
    mov rax, 64
.Lret_1186:
    pop r12
    ret

global hu_em_set_entero
hu_em_set_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2126: em_texto("    set");
    lea rdi, [rel str_280]
    call hu_em_texto
    ; L2127: si t == 9:
    cmp r13, 9
    jne .L1199
    ; L2128: em_cc(op, 1);
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1198
.L1199:
    ; L2130: em_cc(op, 0);
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1198:
    ; L2131: em_texto(" al\n    movzx rax, al\n");
    lea rdi, [rel str_281]
    call hu_em_texto
    ; L2132: tipo_expr = 12;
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
    mov r12, rdi
    mov r13, rsi
    ; L2136: si t == 10:
    cmp r13, 10
    jne .L1202
    ; L2137: em_texto("    ucomiss ");
    lea rdi, [rel str_282]
    call hu_em_texto
    jmp .L1201
.L1202:
    ; L2139: em_texto("    ucomisd ");
    lea rdi, [rel str_283]
    call hu_em_texto
.L1201:
    ; L2140: si op == 60 || op == 62:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1205
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1205:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1204
    ; L2141: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_284]
    call hu_em_texto
    jmp .L1203
.L1204:
    ; L2143: em_texto("xmm1, xmm0\n");
    lea rdi, [rel str_285]
    call hu_em_texto
.L1203:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_set_flotante
hu_em_set_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2146: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2147: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1209
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1208
    ; L2148: em_texto("    seta al\n");
    lea rdi, [rel str_286]
    call hu_em_texto
    jmp .L1207
.L1208:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1211
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1210
    ; L2150: em_texto("    setae al\n");
    lea rdi, [rel str_287]
    call hu_em_texto
    jmp .L1207
.L1210:
    cmp r12, 64
    jne .L1212
    ; L2152: em_texto("    sete al\n    setnp cl\n    and al, cl\n");
    lea rdi, [rel str_288]
    call hu_em_texto
    jmp .L1207
.L1212:
    ; L2154: em_texto("    setne al\n    setp cl\n    or  al, cl\n");
    lea rdi, [rel str_289]
    call hu_em_texto
.L1207:
    ; L2155: em_texto("    movzx rax, al\n");
    lea rdi, [rel str_290]
    call hu_em_texto
    ; L2156: tipo_expr = 12;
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2160: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2161: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1216
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1215
    ; L2162: em_texto("    jbe .L");
    lea rdi, [rel str_291]
    call hu_em_texto
    jmp .L1214
.L1215:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1218
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1218:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1217
    ; L2164: em_texto("    jb .L");
    lea rdi, [rel str_292]
    call hu_em_texto
    jmp .L1214
.L1217:
    cmp r12, 64
    jne .L1219
    ; L2166: em_texto("    jp .L");
    lea rdi, [rel str_293]
    call hu_em_texto
    ; L2167: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2168: em_texto("\n    jne .L");
    lea rdi, [rel str_294]
    call hu_em_texto
    jmp .L1214
.L1219:
    ; L2170: variable si_v: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L2171: em_texto("    jp .L");
    lea rdi, [rel str_295]
    call hu_em_texto
    ; L2172: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2173: em_texto("\n    je .L");
    lea rdi, [rel str_296]
    call hu_em_texto
    ; L2174: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2175: em_texto("\n.L");
    lea rdi, [rel str_297]
    call hu_em_texto
    ; L2176: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2177: em_texto(":\n");
    lea rdi, [rel str_298]
    call hu_em_texto
    ; L2178: retornar;
    jmp .Lret_1213
.L1214:
    ; L2179: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2180: em_nl();
    call hu_em_nl
.Lret_1213:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_mnemonico
hu_em_mnemonico:
    push r12
    mov r12, rdi
    ; L2184: si op == 69:
    cmp r12, 69
    jne .L1222
    ; L2185: em_texto("    add rax, ");
    lea rdi, [rel str_299]
    call hu_em_texto
    jmp .L1221
.L1222:
    cmp r12, 70
    jne .L1223
    ; L2187: em_texto("    sub rax, ");
    lea rdi, [rel str_300]
    call hu_em_texto
    jmp .L1221
.L1223:
    cmp r12, 71
    jne .L1224
    ; L2189: em_texto("    imul rax, ");
    lea rdi, [rel str_301]
    call hu_em_texto
    jmp .L1221
.L1224:
    cmp r12, 77
    jne .L1225
    ; L2191: em_texto("    and rax, ");
    lea rdi, [rel str_302]
    call hu_em_texto
    jmp .L1221
.L1225:
    cmp r12, 78
    jne .L1226
    ; L2193: em_texto("    or  rax, ");
    lea rdi, [rel str_303]
    call hu_em_texto
    jmp .L1221
.L1226:
    cmp r12, 79
    jne .L1227
    ; L2195: em_texto("    xor rax, ");
    lea rdi, [rel str_304]
    call hu_em_texto
    jmp .L1221
.L1227:
    ; L2197: em_texto("    cmp rax, ");
    lea rdi, [rel str_305]
    call hu_em_texto
.L1221:
    pop r12
    ret

global hu_em_desplaza
hu_em_desplaza:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2200: si op == 81:
    cmp r12, 81
    jne .L1230
    ; L2201: em_texto("    shl rax, ");
    lea rdi, [rel str_306]
    call hu_em_texto
    jmp .L1229
.L1230:
    cmp r13, 9
    jne .L1231
    ; L2203: em_texto("    shr rax, ");
    lea rdi, [rel str_307]
    call hu_em_texto
    jmp .L1229
.L1231:
    ; L2205: em_texto("    sar rax, ");
    lea rdi, [rel str_308]
    call hu_em_texto
.L1229:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_division
hu_em_division:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2208: si t == 9:
    cmp r13, 9
    jne .L1234
    ; L2209: em_texto("    xor edx, edx\n    div rcx\n");
    lea rdi, [rel str_309]
    call hu_em_texto
    jmp .L1233
.L1234:
    ; L2211: em_texto("    cqo\n    idiv rcx\n");
    lea rdi, [rel str_310]
    call hu_em_texto
.L1233:
    ; L2212: si op == 73:
    cmp r12, 73
    jne .L1236
    ; L2213: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_311]
    call hu_em_texto
    jmp .L1235
.L1236:
.L1235:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_cerrar_entero
hu_cerrar_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2217: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1240
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1240:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1239
    ; L2218: em_set_entero(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_entero
    ; L2219: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2220: retornar;
    jmp .Lret_1237
.L1239:
    ; L2221: marcar_sucio(r);
    mov rdi, r13
    call hu_marcar_sucio
    ; L2222: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2224: si r == 12 && op != 77 && op != 78 && op != 79:
    mov rax, r13
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1243
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1243:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1244
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1244:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1245
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1242
    ; L2225: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1241
.L1242:
.L1241:
.Lret_1237:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_plegar_literal
hu_plegar_literal:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2228: si op == 69:
    cmp r12, 69
    jne .L1248
    ; L2229: lit_val = va + vb;
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1248:
    cmp r12, 70
    jne .L1249
    ; L2231: lit_val = va - vb;
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1249:
    cmp r12, 71
    jne .L1250
    ; L2233: lit_val = va * vb;
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1250:
    cmp r12, 77
    jne .L1251
    ; L2235: lit_val = va & vb;
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1251:
    cmp r12, 78
    jne .L1252
    ; L2237: lit_val = va | vb;
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1252:
    cmp r12, 79
    jne .L1253
    ; L2239: lit_val = va ^ vb;
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1253:
    cmp r12, 81
    jne .L1254
    ; L2241: lit_val = va << vb;
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1254:
    cmp r12, 82
    jne .L1255
    ; L2243: lit_val = va >> vb;
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1247
.L1255:
    ; L2245: lit_val = va;
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1247:
    pop r14
    pop r13
    pop r12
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L2249: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1259
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1259:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1258
    ; L2250: si es_flotante(ti) == 0 && opt_activo == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1262
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L1262:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1261
    ; L2251: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1261:
    jmp .L1257
.L1258:
.L1257:
    ; L2252: variable k: ent64 = operando_simple(nivel);
    mov rdi, r15
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L2253: si k == 0 || ti == 11:
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1265
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1265:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1264
    ; L2254: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1264:
    ; L2255: si ti == 1 || ti == 10:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1268
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1267
    ; L2256: retornar rapido_flotante(op, ti, k);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rapido_flotante
    jmp .Lret_1256
.L1267:
    ; L2257: si ti == 2 && k != 2:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1271
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1270
    ; L2259: si tok_tipo[idx_tok] != 4:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1273
    ; L2260: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1273:
    jmp .L1269
.L1270:
.L1269:
    ; L2261: variable tb: ent64 = 2;
    mov rax, 2
    mov [rbp - 16], rax
    ; L2262: variable vb: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2263: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1275
    ; L2264: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1277
    ; L2265: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1277:
    ; L2266: si tok_tipo[idx_tok] == 6:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1279
    ; L2267: tb = 6;
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1278
.L1279:
.L1278:
    ; L2268: vb = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    ; L2270: si vb < 0 || vb > 2147483647:
    mov rax, [rbp - 24]
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1282
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1281
    ; L2271: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1281:
    jmp .L1274
.L1275:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1283
    ; L2273: tb = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1274
.L1283:
    ; L2275: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1274:
    ; L2276: si es_flotante(tb) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1285
    ; L2277: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1285:
    ; L2278: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2279: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1288
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1288:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1287
    ; L2280: r = ti;
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1286
.L1287:
    ; L2282: r = unir(ti, vi, tb, vb);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov qword [rbp - 32], rax
.L1286:
    ; L2283: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1291
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1291:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1290
    ; L2284: si opt_activo == 1 && k == 1 && vb >= 1 && r != 9:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1294
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1294:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1295
    mov rax, [rbp - 24]
    cmp rax, 1
    setge al
    movzx rax, al
.L1295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1296
    mov rax, [rbp - 32]
    cmp rax, 9
    setne al
    movzx rax, al
.L1296:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1293
    ; L2285: avanzar();
    call hu_avanzar
    ; L2286: si vb == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1298
    ; L2287: si op == 73:
    cmp r12, 73
    jne .L1300
    ; L2288: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_312]
    call hu_em_texto
    jmp .L1299
.L1300:
.L1299:
    jmp .L1297
.L1298:
    ; L2290: aritmetica_magica.calcular(vb);
    mov rdi, [rbp - 24]
    call hu_m3_calcular
    ; L2291: em_texto("    mov r8, rax\n    mov rcx, ");
    lea rdi, [rel str_313]
    call hu_em_texto
    ; L2292: em_ent(aritmetica_magica.magico());
    call hu_m3_magico
    mov rdi, rax
    call hu_em_ent
    ; L2293: em_texto("\n    imul rcx\n");
    lea rdi, [rel str_314]
    call hu_em_texto
    ; L2294: si aritmetica_magica.sumar() == 1:
    call hu_m3_sumar
    cmp rax, 1
    jne .L1302
    ; L2295: em_texto("    add rdx, r8\n");
    lea rdi, [rel str_315]
    call hu_em_texto
    jmp .L1301
.L1302:
.L1301:
    ; L2296: si aritmetica_magica.desp() > 0:
    call hu_m3_desp
    cmp rax, 0
    jle .L1304
    ; L2297: em_texto("    sar rdx, ");
    lea rdi, [rel str_316]
    call hu_em_texto
    ; L2298: em_ent(aritmetica_magica.desp());
    call hu_m3_desp
    mov rdi, rax
    call hu_em_ent
    ; L2299: em_nl();
    call hu_em_nl
    jmp .L1303
.L1304:
.L1303:
    ; L2300: em_texto("    mov rcx, r8\n    sar rcx, 63\n    sub rdx, rcx\n");
    lea rdi, [rel str_317]
    call hu_em_texto
    ; L2301: si op == 72:
    cmp r12, 72
    jne .L1306
    ; L2302: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_318]
    call hu_em_texto
    jmp .L1305
.L1306:
    ; L2304: em_texto("    imul rdx, rdx, ");
    lea rdi, [rel str_319]
    call hu_em_texto
    ; L2305: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2306: em_texto("\n    sub r8, rdx\n    mov rax, r8\n");
    lea rdi, [rel str_320]
    call hu_em_texto
.L1305:
.L1297:
    jmp .L1292
.L1293:
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1308
    mov rax, [rbp - 24]
    cmp rax, 0
    setne al
    movzx rax, al
.L1308:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1307
    ; L2308: em_texto("    mov rcx, ");
    lea rdi, [rel str_321]
    call hu_em_texto
    ; L2309: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2310: em_nl();
    call hu_em_nl
    ; L2311: avanzar();
    call hu_avanzar
    ; L2312: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1292
.L1307:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1309
    ; L2314: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_322]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2315: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1292
.L1309:
    ; L2317: retornar 0;
    mov rax, 0
    jmp .Lret_1256
.L1292:
    jmp .L1289
.L1290:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1311
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1311:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1310
    ; L2319: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1313
    ; L2320: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2321: em_ent(vb % 64);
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
    mov rdi, r8
    call hu_em_ent
    ; L2322: em_nl();
    call hu_em_nl
    ; L2323: avanzar();
    call hu_avanzar
    jmp .L1312
.L1313:
    ; L2325: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_323]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2326: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2327: em_texto("cl\n");
    lea rdi, [rel str_324]
    call hu_em_texto
.L1312:
    jmp .L1289
.L1310:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1315
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1315:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1316
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1317
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L1317:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1318
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1318:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1319
    mov rax, [rbp - 24]
    cmp rax, 3
    sete al
    movzx rax, al
.L1319:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1320
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1320:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1321
    mov rax, [rbp - 24]
    cmp rax, 5
    sete al
    movzx rax, al
.L1321:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1322
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1323
    mov rax, [rbp - 24]
    cmp rax, 9
    sete al
    movzx rax, al
.L1323:
    test rax, rax
    setne al
    movzx rax, al
.L1316:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1314
    ; L2329: si vb == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1325
    ; L2330: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_325]
    call hu_em_texto
    jmp .L1324
.L1325:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1326
    ; L2332: em_texto("    shl rax, 1\n");
    lea rdi, [rel str_326]
    call hu_em_texto
    jmp .L1324
.L1326:
    mov rax, [rbp - 24]
    cmp rax, 3
    jne .L1327
    ; L2334: em_texto("    lea rax, [rax + rax*2]\n");
    lea rdi, [rel str_327]
    call hu_em_texto
    jmp .L1324
.L1327:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1328
    ; L2336: em_texto("    shl rax, 2\n");
    lea rdi, [rel str_328]
    call hu_em_texto
    jmp .L1324
.L1328:
    mov rax, [rbp - 24]
    cmp rax, 5
    jne .L1329
    ; L2338: em_texto("    lea rax, [rax + rax*4]\n");
    lea rdi, [rel str_329]
    call hu_em_texto
    jmp .L1324
.L1329:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1330
    ; L2340: em_texto("    shl rax, 3\n");
    lea rdi, [rel str_330]
    call hu_em_texto
    jmp .L1324
.L1330:
    mov rax, [rbp - 24]
    cmp rax, 9
    jne .L1331
    ; L2342: em_texto("    lea rax, [rax + rax*8]\n");
    lea rdi, [rel str_331]
    call hu_em_texto
    jmp .L1324
.L1331:
.L1324:
    ; L2343: avanzar();
    call hu_avanzar
    jmp .L1289
.L1314:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1333
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1333:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1334
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1334:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1335
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1335:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1332
    ; L2345: avanzar();
    call hu_avanzar
    jmp .L1289
.L1332:
    ; L2347: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2348: em_con_operando("", k, 0);
    lea rax, [rel str_332]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1289:
    ; L2349: plegar_literal(op, vi, vb);
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_plegar_literal
    ; L2350: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2351: retornar 1;
    mov rax, 1
.Lret_1256:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2354: si k == 1:
    cmp r14, 1
    jne .L1338
    ; L2355: si tok_tipo[idx_tok] != 7 && (tok_tipo[idx_tok] != 4 || tok_val[idx_tok] < 0):
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1341
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1342
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1342:
    test rax, rax
    setne al
    movzx rax, al
.L1341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1340
    ; L2356: retornar 0;
    mov rax, 0
    jmp .Lret_1336
.L1340:
    jmp .L1337
.L1338:
    cmp r14, 2
    jne .L1343
    ; L2358: si loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])] != t:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r13
    je .L1345
    ; L2359: retornar 0;
    mov rax, 0
    jmp .Lret_1336
.L1345:
    jmp .L1337
.L1343:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r13
    je .L1346
    ; L2361: retornar 0;
    mov rax, 0
    jmp .Lret_1336
.L1346:
.L1337:
    ; L2362: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1349
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1349:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1348
    ; L2363: si t == 10:
    cmp r13, 10
    jne .L1351
    ; L2364: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_333]
    call hu_em_texto
    ; L2365: em_con_operando("    movss xmm0, ", k, t);
    lea rax, [rel str_334]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    jmp .L1350
.L1351:
    ; L2367: em_texto("    movapd xmm1, xmm0\n");
    lea rdi, [rel str_335]
    call hu_em_texto
    ; L2368: em_con_operando("    movsd xmm0, ", k, t);
    lea rax, [rel str_336]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1350:
    ; L2369: em_set_flotante(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2370: retornar 1;
    mov rax, 1
    jmp .Lret_1336
.L1348:
    ; L2371: si op == 69:
    cmp r12, 69
    jne .L1353
    ; L2372: em_con_sufijo("    add", t);
    lea rax, [rel str_337]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1352
.L1353:
    cmp r12, 70
    jne .L1354
    ; L2374: em_con_sufijo("    sub", t);
    lea rax, [rel str_338]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1352
.L1354:
    cmp r12, 71
    jne .L1355
    ; L2376: em_con_sufijo("    mul", t);
    lea rax, [rel str_339]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1352
.L1355:
    cmp r12, 72
    jne .L1356
    ; L2378: em_con_sufijo("    div", t);
    lea rax, [rel str_340]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1352
.L1356:
    ; L2380: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_341]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1352:
    ; L2381: em_con_operando("xmm0, ", k, t);
    lea rax, [rel str_342]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2382: tipo_expr = t;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2383: retornar 1;
    mov rax, 1
.Lret_1336:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2387: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L2388: variable vb: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L2389: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1360
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1359
    ; L2390: exigir_entero();
    call hu_exigir_entero
    ; L2391: em_texto("    mov rcx, rax\n    pop rax\n");
    lea rdi, [rel str_343]
    call hu_em_texto
    ; L2392: em_desplaza(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2393: em_texto("cl\n");
    lea rdi, [rel str_344]
    call hu_em_texto
    ; L2394: cerrar_entero(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2395: retornar;
    jmp .Lret_1357
.L1359:
    ; L2396: variable r: ent64 = unir(ti, vi, tb, vb);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 16], rax
    ; L2397: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1362
    ; L2398: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1364
    ; L2399: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1363
.L1364:
.L1363:
    ; L2400: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L2401: em_pop_flotante(ti, r);
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L2402: combinar_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_combinar_flotante
    ; L2403: retornar;
    jmp .Lret_1357
.L1362:
    ; L2404: em_texto("    pop rcx\n");
    lea rdi, [rel str_345]
    call hu_em_texto
    ; L2405: si op == 70:
    cmp r12, 70
    jne .L1366
    ; L2406: em_texto("    xchg rax, rcx\n    sub rax, rcx\n");
    lea rdi, [rel str_346]
    call hu_em_texto
    jmp .L1365
.L1366:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1368
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1368:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1367
    ; L2408: em_texto("    xchg rax, rcx\n");
    lea rdi, [rel str_347]
    call hu_em_texto
    ; L2409: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1365
.L1367:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1370
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1369
    ; L2411: em_texto("    cmp rcx, rax\n");
    lea rdi, [rel str_348]
    call hu_em_texto
    jmp .L1365
.L1369:
    ; L2413: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2414: em_texto("rcx\n");
    lea rdi, [rel str_349]
    call hu_em_texto
.L1365:
    ; L2415: plegar_literal(op, vi, vb);
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_plegar_literal
    ; L2417: si r == 2 && (op == 72 || op == 73):
    mov rax, [rbp - 16]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1373
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1374
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1374:
    test rax, rax
    setne al
    movzx rax, al
.L1373:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1372
    ; L2418: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1371
.L1372:
.L1371:
    ; L2419: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
.Lret_1357:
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
    mov r12, rdi
    mov r13, rsi
    ; L2423: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1378
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1378:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1377
    ; L2424: em_set_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2425: retornar;
    jmp .Lret_1375
.L1377:
    ; L2426: si op == 69:
    cmp r12, 69
    jne .L1380
    ; L2427: em_con_sufijo("    add", r);
    lea rax, [rel str_350]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2428: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_351]
    call hu_em_texto
    jmp .L1379
.L1380:
    cmp r12, 71
    jne .L1381
    ; L2430: em_con_sufijo("    mul", r);
    lea rax, [rel str_352]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2431: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_353]
    call hu_em_texto
    jmp .L1379
.L1381:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1383
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1383:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1382
    ; L2433: si op == 70:
    cmp r12, 70
    jne .L1385
    ; L2434: em_con_sufijo("    sub", r);
    lea rax, [rel str_354]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1384
.L1385:
    ; L2436: em_con_sufijo("    div", r);
    lea rax, [rel str_355]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L1384:
    ; L2437: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_356]
    call hu_em_texto
    jmp .L1379
.L1382:
    ; L2439: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_357]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1379:
    ; L2440: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1375:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_expr
hu_parse_expr:
    sub rsp, 8
    ; L2443: parse_or();
    call hu_parse_or
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    ; L2446: parse_and();
    call hu_parse_and
    ; L2447: mientras tt() == 75:
.L1388:
    call hu_tt
    cmp rax, 75
    jne .L1389
    ; L2448: exigir_entero();
    call hu_exigir_entero
    ; L2449: avanzar();
    call hu_avanzar
    ; L2450: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2451: em_texto("    test rax, rax\n    jnz .L");
    lea rdi, [rel str_358]
    call hu_em_texto
    ; L2452: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2453: em_nl();
    call hu_em_nl
    ; L2454: parse_and();
    call hu_parse_and
    ; L2455: exigir_entero();
    call hu_exigir_entero
    ; L2456: em_texto(".L");
    lea rdi, [rel str_359]
    call hu_em_texto
    ; L2457: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2458: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_360]
    call hu_em_texto
    ; L2459: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2460: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1388
.L1389:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    ; L2463: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2464: mientras tt() == 74:
.L1391:
    call hu_tt
    cmp rax, 74
    jne .L1392
    ; L2465: exigir_entero();
    call hu_exigir_entero
    ; L2466: avanzar();
    call hu_avanzar
    ; L2467: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2468: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_361]
    call hu_em_texto
    ; L2469: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2470: em_nl();
    call hu_em_nl
    ; L2471: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2472: exigir_entero();
    call hu_exigir_entero
    ; L2473: em_texto(".L");
    lea rdi, [rel str_362]
    call hu_em_texto
    ; L2474: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2475: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_363]
    call hu_em_texto
    ; L2476: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2477: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1391
.L1392:
    pop r12
    ret

global hu_parse_operando
hu_parse_operando:
    push r12
    mov r12, rdi
    ; L2480: si nivel >= 10:
    cmp r12, 10
    jl .L1395
    ; L2481: parse_unario();
    call hu_parse_unario
    jmp .L1394
.L1395:
    ; L2483: parse_binario(nivel + 1);
    mov rax, r12
    add rax, 1
    mov rdi, rax
    call hu_parse_binario
.L1394:
    pop r12
    ret

global hu_parse_binario
hu_parse_binario:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    ; L2487: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2488: mientras precedencia(tt()) == nivel:
.L1397:
    call hu_tt
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jne .L1398
    ; L2489: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L2490: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L2491: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L2493: si nivel == 3 || nivel == 4 || nivel == 5 || nivel == 8:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1401
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1401:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1402
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1402:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1403
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1403:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1400
    ; L2494: exigir_entero();
    call hu_exigir_entero
    jmp .L1399
.L1400:
.L1399:
    ; L2495: avanzar();
    call hu_avanzar
    ; L2496: si binario_rapido(op, ti, vi, nivel) == 0:
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_binario_rapido
    cmp rax, 0
    jne .L1405
    ; L2497: em_push(ti);
    mov rdi, r14
    call hu_em_push
    ; L2498: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2499: si nivel == 3 || nivel == 4 || nivel == 5:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1408
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1409
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1409:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1407
    ; L2500: exigir_entero();
    call hu_exigir_entero
    jmp .L1406
.L1407:
.L1406:
    ; L2501: combinar(op, ti, vi);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_combinar
    jmp .L1404
.L1405:
.L1404:
    jmp .L1397
.L1398:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_unario
hu_parse_unario:
    sub rsp, 8
    ; L2504: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L1412
    ; L2505: avanzar();
    call hu_avanzar
    ; L2506: parse_unario();
    call hu_parse_unario
    ; L2507: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1414
    ; L2508: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_364]
    call hu_em_texto
    jmp .L1413
.L1414:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L1415
    ; L2510: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_365]
    call hu_em_texto
    jmp .L1413
.L1415:
    ; L2512: em_texto("    neg rax\n");
    lea rdi, [rel str_366]
    call hu_em_texto
    ; L2513: si tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1417
    ; L2514: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1416
.L1417:
.L1416:
    ; L2515: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1419
    ; L2516: lit_val = 0 - lit_val;
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    ; L2517: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1418
.L1419:
    ; L2519: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
.L1418:
.L1413:
    ; L2520: retornar;
    jmp .Lret_1410
.L1412:
    ; L2521: si tt() == 80:
    call hu_tt
    cmp rax, 80
    jne .L1421
    ; L2522: avanzar();
    call hu_avanzar
    ; L2523: parse_unario();
    call hu_parse_unario
    ; L2524: exigir_entero();
    call hu_exigir_entero
    ; L2525: em_texto("    not rax\n");
    lea rdi, [rel str_367]
    call hu_em_texto
    ; L2526: si tipo_expr == 2 || tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1424
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1424:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1423
    ; L2527: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1422
.L1423:
.L1422:
    ; L2528: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    ; L2529: retornar;
    jmp .Lret_1410
.L1421:
    ; L2530: si tt() == 76:
    call hu_tt
    cmp rax, 76
    jne .L1426
    ; L2531: avanzar();
    call hu_avanzar
    ; L2532: parse_unario();
    call hu_parse_unario
    ; L2533: exigir_entero();
    call hu_exigir_entero
    ; L2534: em_texto("    test rax, rax\n    sete al\n    movzx rax, al\n");
    lea rdi, [rel str_368]
    call hu_em_texto
    ; L2535: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2536: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2537: retornar;
    jmp .Lret_1410
.L1426:
    ; L2538: parse_primario();
    call hu_parse_primario
.Lret_1410:
    add rsp, 8
    ret

global hu_parse_primario
hu_parse_primario:
    push r12
    push r13
    push r14
    ; L2541: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L2542: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2543: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L2544: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2545: si t == 4:
    cmp r12, 4
    jne .L1429
    ; L2546: lit_val = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    ; L2547: em_texto("    mov rax, ");
    lea rdi, [rel str_369]
    call hu_em_texto
    ; L2548: em_ent(lit_val);
    mov rdi, [rel glob_lit_val]
    call hu_em_ent
    ; L2549: em_nl();
    call hu_em_nl
    ; L2550: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    ; L2551: avanzar();
    call hu_avanzar
    ; L2552: retornar;
    jmp .Lret_1427
.L1429:
    ; L2553: si t == 6:
    cmp r12, 6
    jne .L1431
    ; L2554: em_texto("    mov rax, ");
    lea rdi, [rel str_370]
    call hu_em_texto
    ; L2555: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2556: em_nl();
    call hu_em_nl
    ; L2557: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L2558: avanzar();
    call hu_avanzar
    ; L2559: retornar;
    jmp .Lret_1427
.L1431:
    ; L2560: si t == 7:
    cmp r12, 7
    jne .L1433
    ; L2561: variable cid: ent64 = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_registrar_cte
    mov r13, rax
    ; L2562: em_texto("    movsd xmm0, [rel flt_");
    lea rdi, [rel str_371]
    call hu_em_texto
    ; L2563: em_ent(cid);
    mov rdi, r13
    call hu_em_ent
    ; L2564: em_texto("]\n");
    lea rdi, [rel str_372]
    call hu_em_texto
    ; L2565: tipo_expr = 11;
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    ; L2566: avanzar();
    call hu_avanzar
    ; L2567: retornar;
    jmp .Lret_1427
.L1433:
    ; L2568: si t == 25:
    cmp r12, 25
    jne .L1435
    ; L2569: em_texto("    mov rax, 1\n");
    lea rdi, [rel str_373]
    call hu_em_texto
    ; L2570: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2571: avanzar();
    call hu_avanzar
    ; L2572: retornar;
    jmp .Lret_1427
.L1435:
    ; L2573: si t == 26:
    cmp r12, 26
    jne .L1437
    ; L2574: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_374]
    call hu_em_texto
    ; L2575: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2576: avanzar();
    call hu_avanzar
    ; L2577: retornar;
    jmp .Lret_1427
.L1437:
    ; L2578: si t == 27:
    cmp r12, 27
    jne .L1439
    ; L2579: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_375]
    call hu_em_texto
    ; L2580: avanzar();
    call hu_avanzar
    ; L2581: retornar;
    jmp .Lret_1427
.L1439:
    ; L2582: si tipo_de_token(t) != -1 && t != 32:
    mov rdi, r12
    call hu_tipo_de_token
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1442
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1442:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1441
    ; L2583: avanzar();
    call hu_avanzar
    ; L2584: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2585: parse_expr();
    call hu_parse_expr
    ; L2586: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2587: si t == 31:
    cmp r12, 31
    jne .L1444
    ; L2588: exigir_entero();
    call hu_exigir_entero
    ; L2589: em_texto("    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_376]
    call hu_em_texto
    ; L2590: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2591: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1443
.L1444:
    ; L2593: convertir_explicito(tipo_de_token(t));
    mov rdi, r12
    call hu_tipo_de_token
    mov rdi, rax
    call hu_convertir_explicito
.L1443:
    ; L2594: retornar;
    jmp .Lret_1427
.L1441:
    ; L2595: si t == 36:
    cmp r12, 36
    jne .L1446
    ; L2596: parse_dir();
    call hu_parse_dir
    ; L2597: retornar;
    jmp .Lret_1427
.L1446:
    ; L2598: si t == 5:
    cmp r12, 5
    jne .L1448
    ; L2599: variable sid: ent64 = registrar_cad(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_registrar_cad
    mov r14, rax
    ; L2600: em_texto("    lea rax, [rel str_");
    lea rdi, [rel str_377]
    call hu_em_texto
    ; L2601: em_ent(sid);
    mov rdi, r14
    call hu_em_ent
    ; L2602: em_texto("]\n");
    lea rdi, [rel str_378]
    call hu_em_texto
    ; L2603: avanzar();
    call hu_avanzar
    ; L2604: retornar;
    jmp .Lret_1427
.L1448:
    ; L2605: si t == 52:
    cmp r12, 52
    jne .L1450
    ; L2606: avanzar();
    call hu_avanzar
    ; L2607: parse_expr();
    call hu_parse_expr
    ; L2608: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2609: retornar;
    jmp .Lret_1427
.L1450:
    ; L2610: si t == 3:
    cmp r12, 3
    jne .L1452
    ; L2611: parse_nombre();
    call hu_parse_nombre
    ; L2612: retornar;
    jmp .Lret_1427
.L1452:
    ; L2613: error_tok("error de sintaxis");
    lea rdi, [rel str_379]
    call hu_error_tok
.Lret_1427:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_dir
hu_parse_dir:
    push r12
    push r13
    push r14
    ; L2616: avanzar();
    call hu_avanzar
    ; L2617: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2618: esperar_nombre();
    call hu_esperar_nombre
    ; L2619: variable d_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2620: variable d_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2621: avanzar();
    call hu_avanzar
    ; L2622: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2623: variable li: ent64 = buscar_local_idx(d_ini, d_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2624: si li == -1 && buscar_global(d_ini, d_len) == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1456
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1455
    ; L2625: error_prev("identificador no declarado", d_ini, d_len);
    lea rax, [rel str_380]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1454
.L1455:
.L1454:
    ; L2626: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1458
    ; L2627: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_381]
    call hu_em_texto
    ; L2628: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2629: em_texto("]\n");
    lea rdi, [rel str_382]
    call hu_em_texto
    jmp .L1457
.L1458:
    ; L2631: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_383]
    call hu_em_texto
    ; L2632: em_nombre_glob(buscar_global(d_ini, d_len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L2633: em_texto("]\n");
    lea rdi, [rel str_384]
    call hu_em_texto
.L1457:
    ; L2634: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_em_leer_campo
hu_em_leer_campo:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L2637: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2638: em_texto("[rcx]\n");
    lea rdi, [rel str_385]
    call hu_em_texto
    ; L2639: si cam_bit_w[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1461
    ; L2640: si cam_bit_off[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1463
    ; L2641: em_texto("    shr rax, ");
    lea rdi, [rel str_386]
    call hu_em_texto
    ; L2642: em_ent(cam_bit_off[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2643: em_nl();
    call hu_em_nl
    jmp .L1462
.L1463:
.L1462:
    ; L2644: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
    mov rax, 1
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    pop rax
    shl rax, cl
    sub rax, 1
    mov r13, rax
    ; L2645: em_texto("    and rax, ");
    lea rdi, [rel str_387]
    call hu_em_texto
    ; L2646: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2647: em_nl();
    call hu_em_nl
    jmp .L1460
.L1461:
.L1460:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_escribir_campo
hu_em_escribir_campo:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    ; L2650: si cam_bit_w[c_idx] == 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1466
    ; L2651: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
    ; L2652: retornar;
    jmp .Lret_1464
.L1466:
    ; L2653: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
    mov rax, 1
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    pop rax
    shl rax, cl
    sub rax, 1
    mov r13, rax
    ; L2654: variable boff: ent64 = cam_bit_off[c_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2655: em_texto("    and rax, ");
    lea rdi, [rel str_388]
    call hu_em_texto
    ; L2656: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2657: em_nl();
    call hu_em_nl
    ; L2658: si boff > 0:
    cmp r14, 0
    jle .L1468
    ; L2659: em_texto("    shl rax, ");
    lea rdi, [rel str_389]
    call hu_em_texto
    ; L2660: em_ent(boff);
    mov rdi, r14
    call hu_em_ent
    ; L2661: em_nl();
    call hu_em_nl
    jmp .L1467
.L1468:
.L1467:
    ; L2662: variable clear_m: ent64 = ~(mask << boff);
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    not rax
    mov r15, rax
    ; L2663: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_390]
    call hu_em_texto
    ; L2664: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2665: em_texto("[rcx]\n    mov r9, ");
    lea rdi, [rel str_391]
    call hu_em_texto
    ; L2666: em_ent(clear_m);
    mov rdi, r15
    call hu_em_ent
    ; L2667: em_texto("\n    and rax, r9\n    or  rax, r8\n");
    lea rdi, [rel str_392]
    call hu_em_texto
    ; L2668: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
.Lret_1464:
    add rsp, 8
    pop r15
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
    sub rsp, 144
    ; L2671: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2672: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2673: avanzar();
    call hu_avanzar
    ; L2674: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L1471
    ; L2675: variable li_e: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2676: variable gi_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov r15, rax
    ; L2677: variable te_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L2678: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1473
    ; L2679: si loc_es_arr[li_e] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1475
    ; L2680: te_e = loc_tipo[li_e];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1474
.L1475:
.L1474:
    jmp .L1472
.L1473:
    ; L2682: gi_e = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L2683: si gi_e != -1 && glob_es_arr[gi_e] == 0:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1478
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1478:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1477
    ; L2684: te_e = glob_tipo[gi_e];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1476
.L1477:
.L1476:
.L1472:
    ; L2685: si te_e >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1480
    ; L2686: avanzar();
    call hu_avanzar
    ; L2687: esperar_nombre();
    call hu_esperar_nombre
    ; L2688: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L2689: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L2690: avanzar();
    call hu_avanzar
    ; L2691: variable s_idx: ent64 = te_e - 100;
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    ; L2692: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1482
    ; L2693: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1484
    ; L2694: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_393]
    call hu_em_texto
    ; L2695: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2696: em_texto("]\n");
    lea rdi, [rel str_394]
    call hu_em_texto
    jmp .L1483
.L1484:
    ; L2698: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_395]
    call hu_em_texto
    ; L2699: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2700: em_texto("]\n");
    lea rdi, [rel str_396]
    call hu_em_texto
.L1483:
    ; L2701: parse_llamada_metodo(s_idx, m_ini, m_len);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_llamada_metodo
    ; L2702: retornar;
    jmp .Lret_1469
.L1482:
    ; L2703: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_campo
    mov [rbp - 40], rax
    ; L2704: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1486
    ; L2705: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_397]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1485
.L1486:
.L1485:
    ; L2706: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1488
    ; L2707: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L2708: parse_expr();
    call hu_parse_expr
    ; L2709: exigir_entero();
    call hu_exigir_entero
    ; L2710: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L2711: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_398]
    push rax
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L2712: em_texto("    push rax\n");
    lea rdi, [rel str_399]
    call hu_em_texto
    jmp .L1487
.L1488:
.L1487:
    ; L2713: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1490
    ; L2714: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_400]
    call hu_em_texto
    ; L2715: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2716: em_texto("]\n");
    lea rdi, [rel str_401]
    call hu_em_texto
    jmp .L1489
.L1490:
    ; L2718: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_402]
    call hu_em_texto
    ; L2719: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2720: em_texto("]\n");
    lea rdi, [rel str_403]
    call hu_em_texto
.L1489:
    ; L2721: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1492
    ; L2722: em_texto("    add rcx, ");
    lea rdi, [rel str_404]
    call hu_em_texto
    ; L2723: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2724: em_nl();
    call hu_em_nl
    jmp .L1491
.L1492:
.L1491:
    ; L2725: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1494
    ; L2726: em_texto("    pop rax\n    add rcx, rax\n");
    lea rdi, [rel str_405]
    call hu_em_texto
    jmp .L1493
.L1494:
.L1493:
    ; L2727: em_leer_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_leer_campo
    ; L2728: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2729: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2730: retornar;
    jmp .Lret_1469
.L1480:
    ; L2731: variable ei_n: ent64 = buscar_enum(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov [rbp - 48], rax
    ; L2732: si ei_n != -1:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1496
    ; L2733: avanzar();
    call hu_avanzar
    ; L2734: esperar_nombre();
    call hu_esperar_nombre
    ; L2735: variable ev_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L2736: variable ev_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L2737: avanzar();
    call hu_avanzar
    ; L2738: variable ev_i: ent64 = buscar_eval(ei_n, ev_ini, ev_len);
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_eval
    mov [rbp - 72], rax
    ; L2739: si ev_i == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1498
    ; L2740: error_prev("variante desconocida en la enumeración", ev_ini, ev_len);
    lea rax, [rel str_406]
    push rax
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1497
.L1498:
.L1497:
    ; L2741: variable ev_v: ent64 = eval_val[ev_i];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_eval_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L2742: si ev_v == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1500
    ; L2743: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_407]
    call hu_em_texto
    jmp .L1499
.L1500:
    ; L2745: em_texto("    mov rax, ");
    lea rdi, [rel str_408]
    call hu_em_texto
    ; L2746: em_ent(ev_v);
    mov rdi, [rbp - 80]
    call hu_em_ent
    ; L2747: em_nl();
    call hu_em_nl
.L1499:
    ; L2748: tipo_expr = enum_base[ei_n];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2749: lit_val = ev_v;
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    ; L2750: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2751: retornar;
    jmp .Lret_1469
.L1496:
    ; L2752: parse_llamada_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_modulo
    ; L2753: retornar;
    jmp .Lret_1469
.L1471:
    ; L2754: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1502
    ; L2755: parse_llamada_funcion(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_funcion
    ; L2756: retornar;
    jmp .Lret_1469
.L1502:
    ; L2757: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L1504
    ; L2758: parse_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_elemento
    ; L2759: retornar;
    jmp .Lret_1469
.L1504:
    ; L2760: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 88], rax
    ; L2761: si li != -1:
    mov rax, [rbp - 88]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1506
    ; L2762: si loc_es_arr[li] == 1:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1508
    ; L2763: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_409]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1507
.L1508:
.L1507:
    ; L2764: si loc_reg[li] > 0:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1510
    ; L2765: em_texto("    mov rax, ");
    lea rdi, [rel str_410]
    call hu_em_texto
    ; L2766: em_reg(loc_reg[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L2767: em_nl();
    call hu_em_nl
    ; L2768: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1509
.L1510:
    ; L2770: em_carga(loc_tipo[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2771: em_texto("[rbp - ");
    lea rdi, [rel str_411]
    call hu_em_texto
    ; L2772: em_ent(loc_off[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2773: em_texto("]\n");
    lea rdi, [rel str_412]
    call hu_em_texto
    ; L2774: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1509:
    ; L2775: retornar;
    jmp .Lret_1469
.L1506:
    ; L2776: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov [rbp - 96], rax
    ; L2777: si gi != -1:
    mov rax, [rbp - 96]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1512
    ; L2778: variable tg: ent64 = glob_tipo[gi];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L2779: si glob_es_arr[gi] == 1:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1514
    ; L2780: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_413]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1513
.L1514:
.L1513:
    ; L2781: em_carga(tg);
    mov rdi, [rbp - 104]
    call hu_em_carga
    ; L2782: em_texto("[rel ");
    lea rdi, [rel str_414]
    call hu_em_texto
    ; L2783: em_nombre_glob(gi);
    mov rdi, [rbp - 96]
    call hu_em_nombre_glob
    ; L2784: em_texto("]\n");
    lea rdi, [rel str_415]
    call hu_em_texto
    ; L2785: tipo_expr = tg;
    mov rax, [rbp - 104]
    mov qword [rel glob_tipo_expr], rax
    ; L2786: retornar;
    jmp .Lret_1469
.L1512:
    ; L2787: variable ci: ent64 = buscar_cglob(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 112], rax
    ; L2788: si ci != -1:
    mov rax, [rbp - 112]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1516
    ; L2789: si cglob_ftok[ci] != -1:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_ftok]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1518
    ; L2790: variable ftk: ent64 = cglob_ftok[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L2791: variable cid: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L2792: si tok_tipo[ftk] == 7:
    mov rax, [rbp - 120]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1520
    ; L2793: cid = registrar_cte(tok_ini[ftk], tok_len[ftk], 0);
    mov rax, [rbp - 120]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 120]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_registrar_cte
    mov qword [rbp - 128], rax
    jmp .L1519
.L1520:
    ; L2795: cid = registrar_cte(0, 0, tok_val[ftk]);
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 120]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_registrar_cte
    mov qword [rbp - 128], rax
.L1519:
    ; L2796: si cglob_tipo[ci] == 10:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L1522
    ; L2797: cte_32[cid] = 1;
    mov rax, [rbp - 128]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2798: em_texto("    movss xmm0, [rel flt_");
    lea rdi, [rel str_416]
    call hu_em_texto
    jmp .L1521
.L1522:
    ; L2800: em_texto("    movsd xmm0, [rel flt_");
    lea rdi, [rel str_417]
    call hu_em_texto
.L1521:
    ; L2801: em_ent(cid);
    mov rdi, [rbp - 128]
    call hu_em_ent
    ; L2802: em_texto("]\n");
    lea rdi, [rel str_418]
    call hu_em_texto
    ; L2803: si cglob_fneg[ci] == 1:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1524
    ; L2804: si cglob_tipo[ci] == 10:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L1526
    ; L2805: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_419]
    call hu_em_texto
    jmp .L1525
.L1526:
    ; L2807: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_420]
    call hu_em_texto
.L1525:
    jmp .L1523
.L1524:
.L1523:
    ; L2808: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2809: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2810: retornar;
    jmp .Lret_1469
.L1518:
    ; L2811: variable cv: ent64 = cglob_val[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 136], rax
    ; L2812: si cv == 0:
    mov rax, [rbp - 136]
    cmp rax, 0
    jne .L1528
    ; L2813: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_421]
    call hu_em_texto
    jmp .L1527
.L1528:
    ; L2815: em_texto("    mov rax, ");
    lea rdi, [rel str_422]
    call hu_em_texto
    ; L2816: em_ent(cv);
    mov rdi, [rbp - 136]
    call hu_em_ent
    ; L2817: em_nl();
    call hu_em_nl
.L1527:
    ; L2818: si cglob_tipo[ci] == 0:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1530
    ; L2819: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1529
.L1530:
    ; L2821: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1529:
    ; L2822: lit_val = cv;
    mov rax, [rbp - 136]
    mov qword [rel glob_lit_val], rax
    ; L2823: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2824: retornar;
    jmp .Lret_1469
.L1516:
    ; L2825: si es_pendiente(n_ini, n_len):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_es_pendiente
    test rax, rax
    jz .L1532
    ; L2826: error_prev("aún no está implementado en Xochiquetzal:", n_ini, n_len);
    lea rax, [rel str_423]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1531
.L1532:
.L1531:
    ; L2827: variable fj_p: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov [rbp - 144], rax
    ; L2828: si fj_p != -1:
    mov rax, [rbp - 144]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1534
    ; L2829: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_424]
    call hu_em_texto
    ; L2830: em_nombre_func(fj_p);
    mov rdi, [rbp - 144]
    call hu_em_nombre_func
    ; L2831: em_texto("]\n");
    lea rdi, [rel str_425]
    call hu_em_texto
    ; L2832: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2833: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2834: retornar;
    jmp .Lret_1469
.L1534:
    ; L2835: error_prev("identificador no declarado (decláralo con 'variable' o 'global')", n_ini, n_len);
    lea rax, [rel str_426]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.Lret_1469:
    add rsp, 144
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_pop_arg
hu_em_pop_arg:
    push r12
    mov r12, rdi
    ; L2838: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1537
    ; L2839: si k == 0:
    cmp r12, 0
    jne .L1539
    ; L2840: em_texto("    pop rcx\n");
    lea rdi, [rel str_427]
    call hu_em_texto
    jmp .L1538
.L1539:
    cmp r12, 1
    jne .L1540
    ; L2842: em_texto("    pop rdx\n");
    lea rdi, [rel str_428]
    call hu_em_texto
    jmp .L1538
.L1540:
    cmp r12, 2
    jne .L1541
    ; L2844: em_texto("    pop r8\n");
    lea rdi, [rel str_429]
    call hu_em_texto
    jmp .L1538
.L1541:
    ; L2846: em_texto("    pop r9\n");
    lea rdi, [rel str_430]
    call hu_em_texto
.L1538:
    jmp .L1536
.L1537:
    ; L2848: si k == 0:
    cmp r12, 0
    jne .L1543
    ; L2849: em_texto("    pop rdi\n");
    lea rdi, [rel str_431]
    call hu_em_texto
    jmp .L1542
.L1543:
    cmp r12, 1
    jne .L1544
    ; L2851: em_texto("    pop rsi\n");
    lea rdi, [rel str_432]
    call hu_em_texto
    jmp .L1542
.L1544:
    cmp r12, 2
    jne .L1545
    ; L2853: em_texto("    pop rdx\n");
    lea rdi, [rel str_433]
    call hu_em_texto
    jmp .L1542
.L1545:
    cmp r12, 3
    jne .L1546
    ; L2855: em_texto("    pop rcx\n");
    lea rdi, [rel str_434]
    call hu_em_texto
    jmp .L1542
.L1546:
    cmp r12, 4
    jne .L1547
    ; L2857: em_texto("    pop r8\n");
    lea rdi, [rel str_435]
    call hu_em_texto
    jmp .L1542
.L1547:
    ; L2859: em_texto("    pop r9\n");
    lea rdi, [rel str_436]
    call hu_em_texto
.L1542:
.L1536:
    pop r12
    ret

global hu_em_cargar_arg_reg_desde_pila
hu_em_cargar_arg_reg_desde_pila:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2862: em_texto("    mov ");
    lea rdi, [rel str_437]
    call hu_em_texto
    ; L2863: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1550
    ; L2864: si k == 0:
    cmp r12, 0
    jne .L1552
    ; L2865: em_texto("rcx");
    lea rdi, [rel str_438]
    call hu_em_texto
    jmp .L1551
.L1552:
    cmp r12, 1
    jne .L1553
    ; L2867: em_texto("rdx");
    lea rdi, [rel str_439]
    call hu_em_texto
    jmp .L1551
.L1553:
    cmp r12, 2
    jne .L1554
    ; L2869: em_texto("r8");
    lea rdi, [rel str_440]
    call hu_em_texto
    jmp .L1551
.L1554:
    ; L2871: em_texto("r9");
    lea rdi, [rel str_441]
    call hu_em_texto
.L1551:
    jmp .L1549
.L1550:
    ; L2873: si k == 0:
    cmp r12, 0
    jne .L1556
    ; L2874: em_texto("rdi");
    lea rdi, [rel str_442]
    call hu_em_texto
    jmp .L1555
.L1556:
    cmp r12, 1
    jne .L1557
    ; L2876: em_texto("rsi");
    lea rdi, [rel str_443]
    call hu_em_texto
    jmp .L1555
.L1557:
    cmp r12, 2
    jne .L1558
    ; L2878: em_texto("rdx");
    lea rdi, [rel str_444]
    call hu_em_texto
    jmp .L1555
.L1558:
    cmp r12, 3
    jne .L1559
    ; L2880: em_texto("rcx");
    lea rdi, [rel str_445]
    call hu_em_texto
    jmp .L1555
.L1559:
    cmp r12, 4
    jne .L1560
    ; L2882: em_texto("r8");
    lea rdi, [rel str_446]
    call hu_em_texto
    jmp .L1555
.L1560:
    ; L2884: em_texto("r9");
    lea rdi, [rel str_447]
    call hu_em_texto
.L1555:
.L1549:
    ; L2885: em_texto(", [rsp + ");
    lea rdi, [rel str_448]
    call hu_em_texto
    ; L2886: em_ent(off);
    mov rdi, r13
    call hu_em_ent
    ; L2887: em_texto("]\n");
    lea rdi, [rel str_449]
    call hu_em_texto
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_preparar_args_pila
hu_em_preparar_args_pila:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 48
    mov r12, rdi
    ; L2890: variable reg_max: ent64 = 6;
    mov r13, 6
    ; L2891: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1563
    ; L2892: reg_max = 4;
    mov rax, 4
    mov r13, rax
    jmp .L1562
.L1563:
.L1562:
    ; L2893: si nargs <= reg_max:
    cmp r12, r13
    jg .L1565
    ; L2894: variable k: ent64 = nargs;
    mov rax, r12
    mov r14, rax
    ; L2895: mientras k > 0:
.L1566:
    cmp r14, 0
    jle .L1567
    ; L2896: k -= 1;
    sub r14, 1
    ; L2897: em_pop_arg(k);
    mov rdi, r14
    call hu_em_pop_arg
    jmp .L1566
.L1567:
    ; L2898: retornar 0;
    mov rax, 0
    jmp .Lret_1561
.L1565:
    ; L2899: variable n_stk: ent64 = nargs - reg_max;
    mov rax, r12
    sub rax, r13
    mov r15, rax
    ; L2900: variable extra_pad: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L2901: si ((nargs + n_stk) % 2) == 1:
    mov rax, r12
    add rax, r15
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
    cmp rax, 1
    jne .L1569
    ; L2902: extra_pad = 8;
    mov rax, 8
    mov qword [rbp - 8], rax
    ; L2903: em_texto("    sub rsp, 8\n");
    lea rdi, [rel str_450]
    call hu_em_texto
    jmp .L1568
.L1569:
.L1568:
    ; L2904: variable j: ent64 = nargs - 1;
    mov rax, r12
    sub rax, 1
    mov [rbp - 16], rax
    ; L2905: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2906: mientras j >= reg_max:
.L1570:
    mov rax, [rbp - 16]
    cmp rax, r13
    jl .L1571
    ; L2907: em_texto("    mov rax, [rsp + ");
    lea rdi, [rel str_451]
    call hu_em_texto
    ; L2908: em_ent(extra_pad + 2 * p * 8);
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    imul rax, [rbp - 24]
    shl rax, 3
    pop rcx
    add rax, rcx
    mov rdi, rax
    call hu_em_ent
    ; L2909: em_texto("]\n    push rax\n");
    lea rdi, [rel str_452]
    call hu_em_texto
    ; L2910: p += 1;
    add qword [rbp - 24], 1
    ; L2911: j -= 1;
    sub qword [rbp - 16], 1
    jmp .L1570
.L1571:
    ; L2912: variable k: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2913: mientras k < reg_max:
.L1572:
    mov rax, [rbp - 32]
    cmp rax, r13
    jge .L1573
    ; L2914: variable off_reg: ent64 = extra_pad + (n_stk + (nargs - 1 - k)) * 8;
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    mov rax, r12
    sub rax, 1
    sub rax, [rbp - 32]
    pop rcx
    add rax, rcx
    shl rax, 3
    pop rcx
    add rax, rcx
    mov [rbp - 40], rax
    ; L2915: em_cargar_arg_reg_desde_pila(k, off_reg);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_cargar_arg_reg_desde_pila
    ; L2916: k += 1;
    add qword [rbp - 32], 1
    jmp .L1572
.L1573:
    ; L2917: retornar (nargs + n_stk) * 8 + extra_pad;
    mov rax, r12
    add rax, r15
    shl rax, 3
    add rax, [rbp - 8]
.Lret_1561:
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_llamada_func_idx
hu_parse_llamada_func_idx:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2920: si contar_args() != func_npar[fj]:
    call hu_contar_args
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1576
    ; L2921: error_prev("número de argumentos incorrecto en", n_ini, n_len);
    lea rax, [rel str_453]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1575
.L1576:
.L1575:
    ; L2922: variable es_win_ext: ent64 = 0;
    mov r15, 0
    ; L2923: si func_ext[fj] == 1 && destino_win == 1:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1579
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    sete al
    movzx rax, al
.L1579:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1578
    ; L2924: es_win_ext = 1;
    mov rax, 1
    mov r15, rax
    jmp .L1577
.L1578:
.L1577:
    ; L2925: si opt_activo == 1 && func_npar[fj] == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1582
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L1582:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1581
    ; L2926: parse_expr();
    call hu_parse_expr
    ; L2927: convertir_a(func_ptipo[fj * 12]);
    mov rax, r12
    imul rax, 12
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L2928: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1584
    ; L2929: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_454]
    call hu_em_texto
    jmp .L1583
.L1584:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1585
    ; L2931: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_455]
    call hu_em_texto
    jmp .L1583
.L1585:
.L1583:
    ; L2932: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2933: em_poner_arg0();
    call hu_em_poner_arg0
    ; L2934: si es_win_ext == 1:
    cmp r15, 1
    jne .L1587
    ; L2935: em_texto("    mov r10, rsp\n    and rsp, -16\n    sub rsp, 8\n    push r10\n");
    lea rdi, [rel str_456]
    call hu_em_texto
    jmp .L1586
.L1587:
.L1586:
    ; L2936: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2937: em_texto("    call ");
    lea rdi, [rel str_457]
    call hu_em_texto
    ; L2938: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L2939: em_nl();
    call hu_em_nl
    ; L2940: em_shadow_post();
    call hu_em_shadow_post
    ; L2941: si es_win_ext == 1:
    cmp r15, 1
    jne .L1589
    ; L2942: em_texto("    pop rsp\n");
    lea rdi, [rel str_458]
    call hu_em_texto
    jmp .L1588
.L1589:
.L1588:
    ; L2943: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2944: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2945: retornar;
    jmp .Lret_1574
.L1581:
    ; L2946: variable nargs: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L2947: mientras tt() != 53 && tt() != 0:
.L1590:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1592
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1592:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1591
    ; L2948: parse_expr();
    call hu_parse_expr
    ; L2949: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r12
    imul rax, 12
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L2951: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1594
    ; L2952: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_459]
    call hu_em_texto
    jmp .L1593
.L1594:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1595
    ; L2954: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_460]
    call hu_em_texto
    jmp .L1593
.L1595:
.L1593:
    ; L2955: em_texto("    push rax\n");
    lea rdi, [rel str_461]
    call hu_em_texto
    ; L2956: nargs += 1;
    add qword [rbp - 8], 1
    ; L2957: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1597
    ; L2958: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1596
.L1597:
.L1596:
    jmp .L1590
.L1591:
    ; L2959: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2960: si es_win_ext == 1:
    cmp r15, 1
    jne .L1599
    ; L2961: si nargs <= 4:
    mov rax, [rbp - 8]
    cmp rax, 4
    jg .L1601
    ; L2962: variable limpiar_w: ent64 = em_preparar_args_pila(nargs);
    mov rdi, [rbp - 8]
    call hu_em_preparar_args_pila
    mov [rbp - 16], rax
    ; L2963: em_texto("    mov r10, rsp\n    and rsp, -16\n    sub rsp, 8\n    push r10\n");
    lea rdi, [rel str_462]
    call hu_em_texto
    ; L2964: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2965: em_texto("    call ");
    lea rdi, [rel str_463]
    call hu_em_texto
    ; L2966: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L2967: em_nl();
    call hu_em_nl
    ; L2968: em_shadow_post();
    call hu_em_shadow_post
    ; L2969: em_texto("    pop rsp\n");
    lea rdi, [rel str_464]
    call hu_em_texto
    jmp .L1600
.L1601:
    ; L2971: variable n_stk_w: ent64 = nargs - 4;
    mov rax, [rbp - 8]
    sub rax, 4
    mov [rbp - 24], rax
    ; L2972: variable pad_w: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2973: si (n_stk_w % 2) == 0:
    mov rax, [rbp - 24]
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
    jne .L1603
    ; L2974: pad_w = 8;
    mov rax, 8
    mov qword [rbp - 32], rax
    jmp .L1602
.L1603:
.L1602:
    ; L2975: em_texto("    mov r10, rsp\n    and rsp, -16\n");
    lea rdi, [rel str_465]
    call hu_em_texto
    ; L2976: si pad_w > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L1605
    ; L2977: em_texto("    sub rsp, 8\n");
    lea rdi, [rel str_466]
    call hu_em_texto
    jmp .L1604
.L1605:
.L1604:
    ; L2978: em_texto("    push r10\n");
    lea rdi, [rel str_467]
    call hu_em_texto
    ; L2979: variable jw: ent64 = nargs - 1;
    mov rax, [rbp - 8]
    sub rax, 1
    mov [rbp - 40], rax
    ; L2980: mientras jw >= 4:
.L1606:
    mov rax, [rbp - 40]
    cmp rax, 4
    jl .L1607
    ; L2981: em_texto("    mov rax, [r10 + ");
    lea rdi, [rel str_468]
    call hu_em_texto
    ; L2982: em_ent((nargs - 1 - jw) * 8);
    mov rax, [rbp - 8]
    sub rax, 1
    sub rax, [rbp - 40]
    shl rax, 3
    mov rdi, rax
    call hu_em_ent
    ; L2983: em_texto("]\n    push rax\n");
    lea rdi, [rel str_469]
    call hu_em_texto
    ; L2984: jw -= 1;
    sub qword [rbp - 40], 1
    jmp .L1606
.L1607:
    ; L2985: variable kw: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L2986: mientras kw < 4:
.L1608:
    mov rax, [rbp - 48]
    cmp rax, 4
    jge .L1609
    ; L2987: variable off_w: ent64 = (nargs - 1 - kw) * 8;
    mov rax, [rbp - 8]
    sub rax, 1
    sub rax, [rbp - 48]
    shl rax, 3
    mov [rbp - 56], rax
    ; L2988: si kw == 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L1611
    ; L2989: em_texto("    mov rcx");
    lea rdi, [rel str_470]
    call hu_em_texto
    jmp .L1610
.L1611:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L1612
    ; L2991: em_texto("    mov rdx");
    lea rdi, [rel str_471]
    call hu_em_texto
    jmp .L1610
.L1612:
    mov rax, [rbp - 48]
    cmp rax, 2
    jne .L1613
    ; L2993: em_texto("    mov r8");
    lea rdi, [rel str_472]
    call hu_em_texto
    jmp .L1610
.L1613:
    ; L2995: em_texto("    mov r9");
    lea rdi, [rel str_473]
    call hu_em_texto
.L1610:
    ; L2996: em_texto(", [r10 + ");
    lea rdi, [rel str_474]
    call hu_em_texto
    ; L2997: em_ent(off_w);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L2998: em_texto("]\n");
    lea rdi, [rel str_475]
    call hu_em_texto
    ; L2999: kw += 1;
    add qword [rbp - 48], 1
    jmp .L1608
.L1609:
    ; L3000: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3001: em_texto("    call ");
    lea rdi, [rel str_476]
    call hu_em_texto
    ; L3002: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L3003: em_nl();
    call hu_em_nl
    ; L3004: em_shadow_post();
    call hu_em_shadow_post
    ; L3005: em_texto("    add rsp, ");
    lea rdi, [rel str_477]
    call hu_em_texto
    ; L3006: em_ent(n_stk_w * 8);
    mov rax, [rbp - 24]
    shl rax, 3
    mov rdi, rax
    call hu_em_ent
    ; L3007: em_texto("\n    pop rsp\n    add rsp, ");
    lea rdi, [rel str_478]
    call hu_em_texto
    ; L3008: em_ent(nargs * 8);
    mov rax, [rbp - 8]
    shl rax, 3
    mov rdi, rax
    call hu_em_ent
    ; L3009: em_nl();
    call hu_em_nl
.L1600:
    ; L3010: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3011: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3012: retornar;
    jmp .Lret_1574
.L1599:
    ; L3013: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, [rbp - 8]
    call hu_em_preparar_args_pila
    mov [rbp - 64], rax
    ; L3014: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3015: em_texto("    call ");
    lea rdi, [rel str_479]
    call hu_em_texto
    ; L3016: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L3017: em_nl();
    call hu_em_nl
    ; L3018: em_shadow_post();
    call hu_em_shadow_post
    ; L3019: si limpiar_rsp > 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jle .L1615
    ; L3020: em_texto("    add rsp, ");
    lea rdi, [rel str_480]
    call hu_em_texto
    ; L3021: em_ent(limpiar_rsp);
    mov rdi, [rbp - 64]
    call hu_em_ent
    ; L3022: em_nl();
    call hu_em_nl
    jmp .L1614
.L1615:
.L1614:
    ; L3023: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3024: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1574:
    add rsp, 64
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
    sub rsp, 32
    mov r12, rdi
    mov r13, rsi
    ; L3027: avanzar();
    call hu_avanzar
    ; L3028: variable fj: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov r14, rax
    ; L3029: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1618
    ; L3030: variable li_pf: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3031: variable gi_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L3032: variable ap_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3033: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1620
    ; L3034: ap_pf = loc_apunta[li_pf];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1619
.L1620:
    ; L3036: gi_pf = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 8], rax
    ; L3037: si gi_pf != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1622
    ; L3038: ap_pf = glob_apunta[gi_pf];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1621
.L1622:
.L1621:
.L1619:
    ; L3039: si ap_pf < 200:
    mov rax, [rbp - 16]
    cmp rax, 200
    jge .L1624
    ; L3040: error_prev("función no declarada", n_ini, n_len);
    lea rax, [rel str_481]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1623
.L1624:
.L1623:
    ; L3041: variable nargs_pf: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3042: mientras tt() != 53 && tt() != 0:
.L1625:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1627
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1627:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1626
    ; L3043: parse_expr();
    call hu_parse_expr
    ; L3044: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1629
    ; L3045: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_482]
    call hu_em_texto
    jmp .L1628
.L1629:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1630
    ; L3047: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_483]
    call hu_em_texto
    jmp .L1628
.L1630:
.L1628:
    ; L3048: em_texto("    push rax\n");
    lea rdi, [rel str_484]
    call hu_em_texto
    ; L3049: nargs_pf += 1;
    add qword [rbp - 24], 1
    ; L3050: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1632
    ; L3051: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1631
.L1632:
.L1631:
    jmp .L1625
.L1626:
    ; L3052: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3053: variable limpiar_pf: ent64 = em_preparar_args_pila(nargs_pf);
    mov rdi, [rbp - 24]
    call hu_em_preparar_args_pila
    mov [rbp - 32], rax
    ; L3054: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1634
    ; L3055: em_texto("    mov r10, ");
    lea rdi, [rel str_485]
    call hu_em_texto
    ; L3056: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3057: em_nl();
    call hu_em_nl
    jmp .L1633
.L1634:
    ; L3059: em_texto("    mov r10, [rel ");
    lea rdi, [rel str_486]
    call hu_em_texto
    ; L3060: em_nombre_glob(gi_pf);
    mov rdi, [rbp - 8]
    call hu_em_nombre_glob
    ; L3061: em_texto("]\n");
    lea rdi, [rel str_487]
    call hu_em_texto
.L1633:
    ; L3062: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3063: em_texto("    call r10\n");
    lea rdi, [rel str_488]
    call hu_em_texto
    ; L3064: em_shadow_post();
    call hu_em_shadow_post
    ; L3065: si limpiar_pf > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L1636
    ; L3066: em_texto("    add rsp, ");
    lea rdi, [rel str_489]
    call hu_em_texto
    ; L3067: em_ent(limpiar_pf);
    mov rdi, [rbp - 32]
    call hu_em_ent
    ; L3068: em_nl();
    call hu_em_nl
    jmp .L1635
.L1636:
.L1635:
    ; L3069: tipo_expr = ap_pf - 200;
    mov rax, [rbp - 16]
    sub rax, 200
    mov qword [rel glob_tipo_expr], rax
    ; L3070: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3071: retornar;
    jmp .Lret_1616
.L1618:
    ; L3072: parse_llamada_func_idx(fj, n_ini, n_len);
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_llamada_func_idx
.Lret_1616:
    add rsp, 32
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3075: avanzar();
    call hu_avanzar
    ; L3076: variable fj: ent64 = buscar_metodo(s_idx, m_ini, m_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_metodo
    mov r15, rax
    ; L3077: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1639
    ; L3078: error_prev("método no declarado en la estructura", m_ini, m_len);
    lea rax, [rel str_490]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1638
.L1639:
.L1638:
    ; L3079: si (1 + contar_args()) != func_npar[fj]:
    mov rax, 1
    push rax
    call hu_contar_args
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
    je .L1641
    ; L3080: error_prev("número de argumentos incorrecto en", m_ini, m_len);
    lea rax, [rel str_491]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1640
.L1641:
.L1640:
    ; L3081: em_texto("    push rax\n");
    lea rdi, [rel str_492]
    call hu_em_texto
    ; L3082: variable nargs: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L3083: mientras tt() != 53 && tt() != 0:
.L1642:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1644
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1644:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1643
    ; L3084: parse_expr();
    call hu_parse_expr
    ; L3085: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r15
    imul rax, 12
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3086: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1646
    ; L3087: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_493]
    call hu_em_texto
    jmp .L1645
.L1646:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1647
    ; L3089: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_494]
    call hu_em_texto
    jmp .L1645
.L1647:
.L1645:
    ; L3090: em_texto("    push rax\n");
    lea rdi, [rel str_495]
    call hu_em_texto
    ; L3091: nargs += 1;
    add qword [rbp - 8], 1
    ; L3092: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1649
    ; L3093: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1648
.L1649:
.L1648:
    jmp .L1642
.L1643:
    ; L3094: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3095: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, [rbp - 8]
    call hu_em_preparar_args_pila
    mov [rbp - 16], rax
    ; L3096: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3097: em_texto("    call hu_");
    lea rdi, [rel str_496]
    call hu_em_texto
    ; L3098: em_rango(est_ini[s_idx], est_len[s_idx]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    ; L3099: em_texto("__");
    lea rdi, [rel str_497]
    call hu_em_texto
    ; L3100: em_rango(m_ini, m_len);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L3101: em_nl();
    call hu_em_nl
    ; L3102: em_shadow_post();
    call hu_em_shadow_post
    ; L3103: si limpiar_rsp > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1651
    ; L3104: em_texto("    add rsp, ");
    lea rdi, [rel str_498]
    call hu_em_texto
    ; L3105: em_ent(limpiar_rsp);
    mov rdi, [rbp - 16]
    call hu_em_ent
    ; L3106: em_nl();
    call hu_em_nl
    jmp .L1650
.L1651:
.L1650:
    ; L3107: tipo_expr = func_rtipo[fj];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3108: sucio = 0;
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
    mov r12, rdi
    mov r13, rsi
    ; L3112: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3113: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1654
    ; L3114: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1656
    ; L3115: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_499]
    call hu_em_texto
    ; L3116: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3117: em_texto("]\n");
    lea rdi, [rel str_500]
    call hu_em_texto
    ; L3118: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1652
.L1656:
    ; L3119: em_texto("    mov rcx, ");
    lea rdi, [rel str_501]
    call hu_em_texto
    ; L3120: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3121: em_nl();
    call hu_em_nl
    ; L3122: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1652
.L1654:
    ; L3123: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L3124: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1658
    ; L3125: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_502]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1657
.L1658:
.L1657:
    ; L3126: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1660
    ; L3127: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_503]
    call hu_em_texto
    jmp .L1659
.L1660:
    ; L3129: em_texto("    mov rcx, [rel ");
    lea rdi, [rel str_504]
    call hu_em_texto
.L1659:
    ; L3130: em_nombre_glob(gi);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L3131: em_texto("]\n");
    lea rdi, [rel str_505]
    call hu_em_texto
    ; L3132: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1662
    ; L3133: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1652
.L1662:
    ; L3134: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1652:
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
    mov r12, rdi
    mov r13, rsi
    ; L3137: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3138: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1665
    ; L3139: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1667
    ; L3140: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1663
.L1667:
    ; L3141: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1663
.L1665:
    ; L3142: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L3143: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1669
    ; L3144: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_506]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1668
.L1669:
.L1668:
    ; L3145: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1671
    ; L3146: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1663
.L1671:
    ; L3147: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1663:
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
    mov r12, rdi
    mov r13, rsi
    ; L3150: avanzar();
    call hu_avanzar
    ; L3151: parse_expr();
    call hu_parse_expr
    ; L3152: exigir_entero();
    call hu_exigir_entero
    ; L3153: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3154: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L3155: em_escala("rax", te);
    lea rax, [rel str_507]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3156: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3157: em_texto("    add rcx, rax\n");
    lea rdi, [rel str_508]
    call hu_em_texto
    ; L3158: si te >= 100:
    cmp r14, 100
    jl .L1674
    ; L3159: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1676
    ; L3160: avanzar();
    call hu_avanzar
    ; L3161: em_escala("rax", te);
    lea rax, [rel str_509]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3162: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3163: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_510]
    call hu_em_texto
    ; L3164: parse_init_estructura(te - 100, -2, -1);
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, 2
    neg rax
    push rax
    mov rax, 1
    neg rax
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_init_estructura
    ; L3165: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_511]
    call hu_em_texto
    ; L3166: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3167: retornar;
    jmp .Lret_1672
.L1676:
    ; L3168: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3169: esperar_nombre();
    call hu_esperar_nombre
    ; L3170: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3171: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3172: avanzar();
    call hu_avanzar
    ; L3173: variable s_idx: ent64 = te - 100;
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    ; L3174: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1678
    ; L3175: em_texto("    mov rax, rcx\n");
    lea rdi, [rel str_512]
    call hu_em_texto
    ; L3176: parse_llamada_metodo(s_idx, m_ini, m_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_llamada_metodo
    ; L3177: retornar;
    jmp .Lret_1672
.L1678:
    ; L3178: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_campo
    mov [rbp - 24], rax
    ; L3179: si c_idx == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1680
    ; L3180: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_513]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1679
.L1680:
.L1679:
    ; L3181: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1682
    ; L3182: em_texto("    push rcx\n");
    lea rdi, [rel str_514]
    call hu_em_texto
    ; L3183: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3184: parse_expr();
    call hu_parse_expr
    ; L3185: exigir_entero();
    call hu_exigir_entero
    ; L3186: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3187: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_515]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3188: em_texto("    pop rcx\n    add rcx, rax\n");
    lea rdi, [rel str_516]
    call hu_em_texto
    jmp .L1681
.L1682:
.L1681:
    ; L3189: si cam_off[c_idx] > 0:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1684
    ; L3190: em_texto("    add rcx, ");
    lea rdi, [rel str_517]
    call hu_em_texto
    ; L3191: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3192: em_nl();
    call hu_em_nl
    jmp .L1683
.L1684:
.L1683:
    ; L3193: em_leer_campo(c_idx);
    mov rdi, [rbp - 24]
    call hu_em_leer_campo
    ; L3194: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3195: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3196: retornar;
    jmp .Lret_1672
.L1674:
    ; L3197: em_carga(te);
    mov rdi, r14
    call hu_em_carga
    ; L3198: em_texto("[rcx]\n");
    lea rdi, [rel str_518]
    call hu_em_texto
    ; L3199: tipo_expr = te;
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    ; L3200: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1672:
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
    mov r12, rdi
    ; L3204: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1687
    ; L3205: variable op_tok: ent64 = comparacion_unica();
    call hu_comparacion_unica
    mov r13, rax
    ; L3206: si op_tok != 0:
    cmp r13, 0
    je .L1689
    ; L3207: si tt() == 3 && tt_sig() == op_tok:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1692
    call hu_tt_sig
    cmp rax, r13
    sete al
    movzx rax, al
.L1692:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1691
    ; L3208: variable li_c: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3209: si li_c != -1 && loc_reg[li_c] > 0 && loc_es_arr[li_c] == 0 && loc_tipo[li_c] < 100 && es_flotante(l
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1695
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1695:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1696
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1696:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1697
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1697:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1698
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1698:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1694
    ; L3210: variable t2: ent64 = tok_tipo[idx_tok + 2];
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3211: variable t3: ent64 = tok_tipo[idx_tok + 3];
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3212: si t2 == 4 && t3 == 50 && tok_val[idx_tok + 2] >= 0 && tok_val[idx_tok + 2] <= 2147483647:
    mov rax, r15
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1701
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1701:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1702
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1702:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1703
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1703:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1700
    ; L3213: em_texto("    cmp ");
    lea rdi, [rel str_519]
    call hu_em_texto
    ; L3214: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3215: em_texto(", ");
    lea rdi, [rel str_520]
    call hu_em_texto
    ; L3216: em_ent(tok_val[idx_tok + 2]);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3217: em_nl();
    call hu_em_nl
    ; L3218: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3219: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
    ; L3220: retornar;
    jmp .Lret_1685
.L1700:
    ; L3221: si t2 == 3 && t3 == 50:
    mov rax, r15
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1706
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1706:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1705
    ; L3222: variable cg_c: ent64 = buscar_cglob(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 16], rax
    ; L3223: si cg_c != -1 && cglob_val[cg_c] >= 0 && cglob_val[cg_c] <= 2147483647:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1709
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1709:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1710
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1708
    ; L3224: em_texto("    cmp ");
    lea rdi, [rel str_521]
    call hu_em_texto
    ; L3225: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3226: em_texto(", ");
    lea rdi, [rel str_522]
    call hu_em_texto
    ; L3227: em_ent(cglob_val[cg_c]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3228: em_nl();
    call hu_em_nl
    ; L3229: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3230: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
    ; L3231: retornar;
    jmp .Lret_1685
.L1708:
    ; L3232: variable li_d: ent64 = buscar_local_idx(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 24], rax
    ; L3233: si li_d != -1 && loc_reg[li_d] > 0 && loc_es_arr[li_d] == 0 && loc_tipo[li_d] < 100 && es_flotante(l
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1713
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1714
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1714:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1715
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1716
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1716:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1717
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
.L1717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1712
    ; L3234: em_texto("    cmp ");
    lea rdi, [rel str_523]
    call hu_em_texto
    ; L3235: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3236: em_texto(", ");
    lea rdi, [rel str_524]
    call hu_em_texto
    ; L3237: em_reg(loc_reg[li_d]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3238: em_nl();
    call hu_em_nl
    ; L3239: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3240: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
    ; L3241: retornar;
    jmp .Lret_1685
.L1712:
    jmp .L1704
.L1705:
.L1704:
    jmp .L1693
.L1694:
.L1693:
    jmp .L1690
.L1691:
.L1690:
    ; L3242: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3243: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    ; L3244: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    ; L3245: esperar(op_tok);
    mov rdi, r13
    call hu_esperar
    ; L3246: salto_comparando(op_tok, ti, vi, etq_falso);
    mov rax, r13
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r12
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_salto_comparando
    ; L3247: retornar;
    jmp .Lret_1685
.L1689:
    jmp .L1686
.L1687:
.L1686:
    ; L3248: parse_expr();
    call hu_parse_expr
    ; L3249: exigir_entero();
    call hu_exigir_entero
    ; L3250: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_525]
    call hu_em_texto
    ; L3251: em_ent(etq_falso);
    mov rdi, r12
    call hu_em_ent
    ; L3252: em_nl();
    call hu_em_nl
.Lret_1685:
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
    ; L3256: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L3257: variable par: ent64 = 0;
    mov r13, 0
    ; L3258: variable op_tok: ent64 = 0;
    mov r14, 0
    ; L3259: mientras tok_tipo[p] != 50 && tok_tipo[p] != 0:
.L1719:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1721
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1720
    ; L3260: variable pt: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3261: si pt == 52 || pt == 54:
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1724
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1724:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1723
    ; L3262: par += 1;
    add r13, 1
    jmp .L1722
.L1723:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1726
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1725
    ; L3264: par -= 1;
    sub r13, 1
    jmp .L1722
.L1725:
    cmp r13, 0
    jne .L1727
    ; L3266: variable pr: ent64 = precedencia(pt);
    mov rdi, r15
    call hu_precedencia
    mov [rbp - 8], rax
    ; L3267: si pr >= 1 && pr <= 5:
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1730
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1730:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1729
    ; L3268: retornar 0;
    mov rax, 0
    jmp .Lret_1718
.L1729:
    ; L3269: si pr == 6 || pr == 7:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1733
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1733:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1732
    ; L3270: si op_tok != 0:
    cmp r14, 0
    je .L1735
    ; L3271: retornar 0;
    mov rax, 0
    jmp .Lret_1718
.L1735:
    ; L3272: op_tok = pt;
    mov rax, r15
    mov r14, rax
    jmp .L1731
.L1732:
.L1731:
    jmp .L1722
.L1727:
.L1722:
    ; L3273: p += 1;
    add r12, 1
    jmp .L1719
.L1720:
    ; L3274: retornar op_tok;
    mov rax, r14
.Lret_1718:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3277: em_texto("    j");
    lea rdi, [rel str_526]
    call hu_em_texto
    ; L3278: si t == 9:
    cmp r13, 9
    jne .L1738
    ; L3279: em_cc(negar_comparacion(op), 1);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1737
.L1738:
    ; L3281: em_cc(negar_comparacion(op), 0);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1737:
    ; L3282: em_texto(" .L");
    lea rdi, [rel str_527]
    call hu_em_texto
    ; L3283: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L3284: em_nl();
    call hu_em_nl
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L3287: variable k: ent64 = operando_simple(7);
    mov rdi, 7
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L3288: si k == 1 && es_flotante(ti) == 0 && tok_tipo[idx_tok] == 4 && tok_val[idx_tok] >= 0 && tok_val[idx_
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1742
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1742:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1743
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1743:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1744
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1745
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1745:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1741
    ; L3289: variable r: ent64 = unir(ti, vi, 2, tok_val[idx_tok]);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, 2
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 16], rax
    ; L3290: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_528]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3291: em_salto_si_falso(op, r, etq);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
    ; L3292: retornar;
    jmp .Lret_1739
.L1741:
    ; L3293: si k == 2 && es_flotante(ti) == 0:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1748
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1748:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1747
    ; L3294: variable tb: ent64 = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3295: si es_flotante(tb) == 0:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 0
    jne .L1750
    ; L3296: variable r2: ent64 = unir(ti, vi, tb, 0);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 32], rax
    ; L3297: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_529]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3298: em_salto_si_falso(op, r2, etq);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
    ; L3299: retornar;
    jmp .Lret_1739
.L1750:
    jmp .L1746
.L1747:
.L1746:
    ; L3300: em_push(ti);
    mov rdi, r13
    call hu_em_push
    ; L3301: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3302: variable rg: ent64 = unir(ti, vi, tipo_expr, lit_val);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 40], rax
    ; L3303: si es_flotante(rg) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L1752
    ; L3304: si rg == 11:
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1754
    ; L3305: rg = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1753
.L1754:
.L1753:
    ; L3306: convertir_a(rg);
    mov rdi, [rbp - 40]
    call hu_convertir_a
    ; L3307: em_pop_flotante(ti, rg);
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L3308: em_salto_flotante(op, rg, etq);
    mov rax, r12
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_flotante
    ; L3309: retornar;
    jmp .Lret_1739
.L1752:
    ; L3310: em_texto("    pop rcx\n    cmp rcx, rax\n");
    lea rdi, [rel str_530]
    call hu_em_texto
    ; L3311: em_salto_si_falso(op, rg, etq);
    mov rax, r12
    push rax
    mov rax, [rbp - 40]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_salto_si_falso
.Lret_1739:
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
    ; L3314: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L3315: variable base: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r12, rax
    ; L3316: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3317: mientras tt() != 2 && tt() != 0:
.L1756:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1758
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1758:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1757
    ; L3318: parse_sentencia();
    call hu_parse_sentencia
    jmp .L1756
.L1757:
    ; L3319: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L3321: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1760
    ; L3322: emitir_diferidos(base);
    mov rdi, r12
    call hu_emitir_diferidos
    jmp .L1759
.L1760:
.L1759:
    ; L3323: num_dif = base;
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    ; L3324: ult_salta = 0;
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
    mov r12, rdi
    ; L3328: variable k: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r13, rax
    ; L3329: mientras k > hasta:
.L1762:
    cmp r13, r12
    jle .L1763
    ; L3330: k -= 1;
    sub r13, 1
    ; L3331: variable vuelve: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L3332: variable nl: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r15, rax
    ; L3333: idx_tok = dif_tok[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L3334: num_loc = dif_nloc[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    ; L3335: en_diferido = 1;
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    ; L3336: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1765
    ; L3337: parse_bloque();
    call hu_parse_bloque
    jmp .L1764
.L1765:
    ; L3339: parse_sentencia();
    call hu_parse_sentencia
.L1764:
    ; L3340: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L3341: idx_tok = vuelve;
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    ; L3342: num_loc = nl;
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1762
.L1763:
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
    ; L3345: si num_dif >= 64:
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1768
    ; L3346: error_tok("demasiados al_salir");
    lea rdi, [rel str_531]
    call hu_error_tok
    jmp .L1767
.L1768:
.L1767:
    ; L3347: avanzar();
    call hu_avanzar
    ; L3348: variable es_bloque: ent64 = 0;
    mov r12, 0
    ; L3349: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L1770
    ; L3350: avanzar();
    call hu_avanzar
    ; L3351: es_bloque = 1;
    mov rax, 1
    mov r12, rax
    ; L3352: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L1772
    ; L3353: error_tok("se esperaba un bloque con sangría de espacios después de 'al_salir:'");
    lea rdi, [rel str_532]
    call hu_error_tok
    jmp .L1771
.L1772:
.L1771:
    jmp .L1769
.L1770:
.L1769:
    ; L3354: dif_tok[num_dif] = idx_tok;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3355: dif_nloc[num_dif] = num_loc;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3356: num_dif += 1;
    add qword [rel glob_num_dif], 1
    ; L3358: variable prof: ent64 = 0;
    mov r13, 0
    ; L3359: variable sigue: ent64 = 1;
    mov r14, 1
    ; L3360: mientras sigue == 1:
.L1773:
    cmp r14, 1
    jne .L1774
    ; L3361: si tt() == 0:
    call hu_tt
    cmp rax, 0
    jne .L1776
    ; L3362: error_tok("'al_salir' sin terminar");
    lea rdi, [rel str_533]
    call hu_error_tok
    jmp .L1775
.L1776:
.L1775:
    ; L3363: validar_diferido();
    call hu_validar_diferido
    ; L3364: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1778
    ; L3365: prof += 1;
    add r13, 1
    jmp .L1777
.L1778:
    call hu_tt
    cmp rax, 2
    jne .L1779
    ; L3367: prof -= 1;
    sub r13, 1
    ; L3368: si prof == 0:
    cmp r13, 0
    jne .L1781
    ; L3369: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1780
.L1781:
.L1780:
    jmp .L1777
.L1779:
    call hu_tt
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1783
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1783:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1782
    ; L3371: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1777
.L1782:
.L1777:
    ; L3372: avanzar();
    call hu_avanzar
    jmp .L1773
.L1774:
    pop r14
    pop r13
    pop r12
    ret

global hu_validar_diferido
hu_validar_diferido:
    push r12
    ; L3375: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L3376: si t == 12 || t == 13 || t == 38:
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1787
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1787:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1788
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1788:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1786
    ; L3377: error_tok("dentro de al_salir no se declaran variables ni ciclos 'para'");
    lea rdi, [rel str_534]
    call hu_error_tok
    jmp .L1785
.L1786:
.L1785:
    ; L3378: si t == 22 || t == 23 || t == 24:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1791
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1791:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1792
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1792:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1790
    ; L3379: error_tok("dentro de al_salir no se puede salir del bloque");
    lea rdi, [rel str_535]
    call hu_error_tok
    jmp .L1789
.L1790:
.L1789:
    ; L3380: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1795
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_536]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L1795:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1794
    ; L3381: error_tok("un al_salir no puede ir dentro de otro");
    lea rdi, [rel str_537]
    call hu_error_tok
    jmp .L1793
.L1794:
.L1793:
    pop r12
    ret

global hu_parse_si
hu_parse_si:
    push r12
    push r13
    push r14
    ; L3384: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3385: variable seguir: ent64 = 1;
    mov r13, 1
    ; L3386: mientras seguir == 1:
.L1797:
    cmp r13, 1
    jne .L1798
    ; L3387: avanzar();
    call hu_avanzar
    ; L3388: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L3389: parse_cond_y_salto(l_sig);
    mov rdi, rax
    call hu_parse_cond_y_salto
    ; L3390: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3391: parse_bloque();
    call hu_parse_bloque
    ; L3392: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1800
    ; L3393: em_texto("    jmp .L");
    lea rdi, [rel str_538]
    call hu_em_texto
    ; L3394: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3395: em_nl();
    call hu_em_nl
    jmp .L1799
.L1800:
.L1799:
    ; L3396: em_texto(".L");
    lea rdi, [rel str_539]
    call hu_em_texto
    ; L3397: em_ent(l_sig);
    mov rdi, r14
    call hu_em_ent
    ; L3398: em_texto(":\n");
    lea rdi, [rel str_540]
    call hu_em_texto
    ; L3399: si tt() == 19:
    call hu_tt
    cmp rax, 19
    jne .L1802
    ; L3400: seguir = 1;
    mov rax, 1
    mov r13, rax
    jmp .L1801
.L1802:
    ; L3402: seguir = 0;
    mov rax, 0
    mov r13, rax
.L1801:
    jmp .L1797
.L1798:
    ; L3403: si tt() == 20:
    call hu_tt
    cmp rax, 20
    jne .L1804
    ; L3404: avanzar();
    call hu_avanzar
    ; L3405: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3406: parse_bloque();
    call hu_parse_bloque
    jmp .L1803
.L1804:
.L1803:
    ; L3407: em_texto(".L");
    lea rdi, [rel str_541]
    call hu_em_texto
    ; L3408: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3409: em_texto(":\n");
    lea rdi, [rel str_542]
    call hu_em_texto
    pop r14
    pop r13
    pop r12
    ret

global hu_em_etiqueta
hu_em_etiqueta:
    push r12
    mov r12, rdi
    ; L3412: em_texto(".L");
    lea rdi, [rel str_543]
    call hu_em_texto
    ; L3413: em_ent(e);
    mov rdi, r12
    call hu_em_ent
    ; L3414: em_texto(":\n");
    lea rdi, [rel str_544]
    call hu_em_texto
    pop r12
    ret

global hu_em_salto
hu_em_salto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L3417: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L3418: em_texto(" .L");
    lea rdi, [rel str_545]
    call hu_em_texto
    ; L3419: em_ent(e);
    mov rdi, r13
    call hu_em_ent
    ; L3420: em_nl();
    call hu_em_nl
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_mientras
hu_parse_mientras:
    push r12
    push r13
    sub rsp, 8
    ; L3423: avanzar();
    call hu_avanzar
    ; L3424: variable l_ini: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3425: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L3426: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1809
    ; L3427: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_546]
    call hu_error_tok
    jmp .L1808
.L1809:
.L1808:
    ; L3428: bucle_ini[prof_bucle] = l_ini;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3429: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3430: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3431: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3432: em_etiqueta(l_ini);
    mov rdi, r12
    call hu_em_etiqueta
    ; L3433: parse_cond_y_salto(l_fin);
    mov rdi, r13
    call hu_parse_cond_y_salto
    ; L3434: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3435: parse_bloque();
    call hu_parse_bloque
    ; L3436: em_salto("    jmp", l_ini);
    lea rax, [rel str_547]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L3437: em_etiqueta(l_fin);
    mov rdi, r13
    call hu_em_etiqueta
    ; L3438: prof_bucle -= 1;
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3442: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1812
    ; L3443: em_texto("    cmp ");
    lea rdi, [rel str_548]
    call hu_em_texto
    ; L3444: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3445: em_texto(", ");
    lea rdi, [rel str_549]
    call hu_em_texto
    jmp .L1811
.L1812:
    ; L3447: em_texto("    mov rax, [rbp - ");
    lea rdi, [rel str_550]
    call hu_em_texto
    ; L3448: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3449: em_texto("]\n    cmp rax, ");
    lea rdi, [rel str_551]
    call hu_em_texto
.L1811:
    ; L3450: si lim == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1814
    ; L3451: em_ent(valor);
    mov rdi, r14
    call hu_em_ent
    jmp .L1813
.L1814:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1815
    ; L3453: em_reg(loc_reg[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1813
.L1815:
    ; L3455: em_texto("[rbp - ");
    lea rdi, [rel str_552]
    call hu_em_texto
    ; L3456: em_ent(loc_off[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3457: em_texto("]");
    lea rdi, [rel str_553]
    call hu_em_texto
.L1813:
    ; L3458: em_nl();
    call hu_em_nl
    pop r14
    pop r13
    pop r12
    ret

global hu_em_guarda_local
hu_em_guarda_local:
    push r12
    mov r12, rdi
    ; L3461: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1818
    ; L3462: em_texto("    mov ");
    lea rdi, [rel str_554]
    call hu_em_texto
    ; L3463: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3464: em_texto(", rax\n");
    lea rdi, [rel str_555]
    call hu_em_texto
    jmp .L1817
.L1818:
    ; L3466: em_texto("    mov [rbp - ");
    lea rdi, [rel str_556]
    call hu_em_texto
    ; L3467: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3468: em_texto("], rax\n");
    lea rdi, [rel str_557]
    call hu_em_texto
.L1817:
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
    ; L3472: avanzar();
    call hu_avanzar
    ; L3473: esperar_nombre();
    call hu_esperar_nombre
    ; L3474: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3475: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3476: avanzar();
    call hu_avanzar
    ; L3477: si tt() != 3 || !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "en"):
    call hu_tt
    cmp rax, 3
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1822
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_558]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    sete al
    movzx rax, al
.L1822:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1821
    ; L3478: error_tok("se esperaba 'en'");
    lea rdi, [rel str_559]
    call hu_error_tok
    jmp .L1820
.L1821:
.L1820:
    ; L3479: avanzar();
    call hu_avanzar
    ; L3480: parse_expr();
    call hu_parse_expr
    ; L3481: exigir_entero();
    call hu_exigir_entero
    ; L3482: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L3483: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L3484: variable sa: ent64 = sucio;
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    ; L3485: variable incl: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L3486: si tt() == 95:
    call hu_tt
    cmp rax, 95
    jne .L1824
    ; L3487: incl = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1823
.L1824:
    call hu_tt
    cmp rax, 94
    je .L1825
    ; L3489: error_tok("se esperaba '..' o '..='");
    lea rdi, [rel str_560]
    call hu_error_tok
    jmp .L1823
.L1825:
.L1823:
    ; L3490: avanzar();
    call hu_avanzar
    ; L3491: em_texto("    push rax\n");
    lea rdi, [rel str_561]
    call hu_em_texto
    ; L3492: variable es_cte: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3493: variable valor: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3494: si opt_activo == 1 && tt() == 4 && tt_sig() == 50 && tok_val[idx_tok] >= 0 && tok_val[idx_tok] <= 21
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1828
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1828:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1829
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1829:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1830
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1830:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1831
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1831:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1827
    ; L3495: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3496: valor = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1826
.L1827:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1833
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
.L1833:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1834
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1834:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1832
    ; L3498: variable cg_lim: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 40], rax
    ; L3499: si cg_lim != -1 && cglob_val[cg_lim] >= 0 && cglob_val[cg_lim] <= 2147483647:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1837
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1837:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1838
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1838:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1836
    ; L3500: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3501: valor = cglob_val[cg_lim];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1835
.L1836:
.L1835:
    jmp .L1826
.L1832:
.L1826:
    ; L3502: parse_expr();
    call hu_parse_expr
    ; L3503: exigir_entero();
    call hu_exigir_entero
    ; L3504: variable tipo: ent64 = unir(ta, va, tipo_expr, lit_val);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    mov rax, [rel glob_tipo_expr]
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_unir
    mov [rbp - 48], rax
    ; L3505: si tipo == 2 || sa == 1 || sucio == 1:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1841
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1841:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1842
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1842:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1840
    ; L3506: tipo = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1839
.L1840:
.L1839:
    ; L3507: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3508: tp_tipo = tipo;
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    ; L3509: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3510: agregar_local_tam(v_ini, v_len, 8, 0);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    ; L3511: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    ; L3512: variable lim: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    ; L3513: si es_cte == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1844
    ; L3514: agregar_local_tam(0, 0, 8, 0);
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    ; L3515: lim = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    ; L3516: em_guarda_local(lim);
    mov rdi, [rbp - 64]
    call hu_em_guarda_local
    jmp .L1843
.L1844:
.L1843:
    ; L3517: em_texto("    pop rax\n");
    lea rdi, [rel str_562]
    call hu_em_texto
    ; L3518: em_guarda_local(v);
    mov rdi, [rbp - 56]
    call hu_em_guarda_local
    ; L3519: cuerpo_para(v, lim, valor, incl);
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_cuerpo_para
    ; L3520: loc_len[v] = 0;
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L3523: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 8], rax
    ; L3524: variable l_sigue: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 16], rax
    ; L3525: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 24], rax
    ; L3526: variable unsig: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3527: si loc_tipo[v] == 9:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1847
    ; L3528: unsig = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1846
.L1847:
.L1846:
    ; L3529: em_cmp_limite(v, lim, valor);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_cmp_limite
    ; L3530: si incl == 1:
    cmp r15, 1
    jne .L1849
    ; L3531: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1851
    ; L3532: em_salto("    ja", l_fin);
    lea rax, [rel str_563]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1850
.L1851:
    ; L3534: em_salto("    jg", l_fin);
    lea rax, [rel str_564]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1850:
    jmp .L1848
.L1849:
    ; L3536: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1853
    ; L3537: em_salto("    jae", l_fin);
    lea rax, [rel str_565]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1852
.L1853:
    ; L3539: em_salto("    jge", l_fin);
    lea rax, [rel str_566]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1852:
.L1848:
    ; L3540: em_etiqueta(l_cuerpo);
    mov rdi, [rbp - 8]
    call hu_em_etiqueta
    ; L3541: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1855
    ; L3542: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_567]
    call hu_error_tok
    jmp .L1854
.L1855:
.L1854:
    ; L3543: bucle_ini[prof_bucle] = l_sigue;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3544: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3545: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3546: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3547: parse_bloque();
    call hu_parse_bloque
    ; L3548: prof_bucle -= 1;
    sub qword [rel glob_prof_bucle], 1
    ; L3549: em_etiqueta(l_sigue);
    mov rdi, [rbp - 16]
    call hu_em_etiqueta
    ; L3550: si incl == 1:
    cmp r15, 1
    jne .L1857
    ; L3552: em_cmp_limite(v, lim, valor);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_cmp_limite
    ; L3553: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1859
    ; L3554: em_salto("    jae", l_fin);
    lea rax, [rel str_568]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1858
.L1859:
    ; L3556: em_salto("    jge", l_fin);
    lea rax, [rel str_569]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1858:
    ; L3557: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3558: em_salto("    jmp", l_cuerpo);
    lea rax, [rel str_570]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1856
.L1857:
    ; L3560: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3561: em_cmp_limite(v, lim, valor);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_cmp_limite
    ; L3562: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1861
    ; L3563: em_salto("    jb", l_cuerpo);
    lea rax, [rel str_571]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1860
.L1861:
    ; L3565: em_salto("    jl", l_cuerpo);
    lea rax, [rel str_572]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1860:
.L1856:
    ; L3566: em_etiqueta(l_fin);
    mov rdi, [rbp - 24]
    call hu_em_etiqueta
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
    mov r12, rdi
    ; L3569: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1864
    ; L3570: em_texto("    inc ");
    lea rdi, [rel str_573]
    call hu_em_texto
    ; L3571: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3572: em_nl();
    call hu_em_nl
    jmp .L1863
.L1864:
    ; L3574: em_texto("    inc qword [rbp - ");
    lea rdi, [rel str_574]
    call hu_em_texto
    ; L3575: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3576: em_texto("]\n");
    lea rdi, [rel str_575]
    call hu_em_texto
.L1863:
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
    ; L3579: variable es_fija: ent64 = 0;
    mov r12, 0
    ; L3580: si tt() == 13:
    call hu_tt
    cmp rax, 13
    jne .L1867
    ; L3581: es_fija = 1;
    mov rax, 1
    mov r12, rax
    jmp .L1866
.L1867:
.L1866:
    ; L3582: avanzar();
    call hu_avanzar
    ; L3583: esperar_nombre();
    call hu_esperar_nombre
    ; L3584: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3585: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3586: avanzar();
    call hu_avanzar
    ; L3587: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3588: saltar_tipo();
    call hu_saltar_tipo
    ; L3589: variable es_arr: ent64 = tp_es_arr;
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    ; L3590: variable tipo: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    ; L3591: agregar_local_tam(v_ini, v_len, tp_count * tam_tipo(tipo), es_arr);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    mov rax, [rel glob_tp_count]
    push rax
    mov rdi, [rbp - 8]
    call hu_tam_tipo
    pop rcx
    imul rax, rcx
    push rax
    mov rax, r15
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    ; L3592: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    ; L3593: loc_fija[v] = es_fija;
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3594: si es_fija == 1 && es_arr == 0 && tt() != 66:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1870
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1870:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1871
    call hu_tt
    cmp rax, 66
    setne al
    movzx rax, al
.L1871:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1869
    ; L3595: error_tok("una constante necesita su valor");
    lea rdi, [rel str_576]
    call hu_error_tok
    jmp .L1868
.L1869:
.L1868:
    ; L3596: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1873
    ; L3597: si es_arr == 1:
    cmp r15, 1
    jne .L1875
    ; L3598: error_tok("los arreglos aun no aceptan valor inicial");
    lea rdi, [rel str_577]
    call hu_error_tok
    jmp .L1874
.L1875:
.L1874:
    ; L3599: avanzar();
    call hu_avanzar
    ; L3600: si tipo >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1877
    ; L3601: parse_init_estructura(tipo - 100, v, -1);
    mov rax, [rbp - 8]
    sub rax, 100
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_init_estructura
    ; L3602: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3603: retornar;
    jmp .Lret_1865
.L1877:
    ; L3604: si opt_activo == 1 && es_arr == 0 && es_flotante(tipo) == 0 && loc_reg[v] > 0 && tt() == 4 && tt_sig
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1880
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1880:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1881
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1881:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1882
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1882:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1883
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1883:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1884
    call hu_tt_sig
    cmp rax, 51
    sete al
    movzx rax, al
.L1884:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1885
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1885:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1886
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1887
    mov rax, [rbp - 8]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 1
    sete al
    movzx rax, al
.L1887:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1879
    ; L3605: em_texto("    mov ");
    lea rdi, [rel str_578]
    call hu_em_texto
    ; L3606: em_reg(loc_reg[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3607: em_texto(", ");
    lea rdi, [rel str_579]
    call hu_em_texto
    ; L3608: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3609: em_nl();
    call hu_em_nl
    ; L3610: avanzar();
    call hu_avanzar
    ; L3611: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3612: retornar;
    jmp .Lret_1865
.L1879:
    ; L3613: parse_expr();
    call hu_parse_expr
    ; L3614: convertir_a(tipo);
    mov rdi, [rbp - 8]
    call hu_convertir_a
    ; L3615: si es_flotante(tipo) == 1:
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 1
    jne .L1889
    ; L3616: si tipo == 10:
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1891
    ; L3617: em_texto("    movss ");
    lea rdi, [rel str_580]
    call hu_em_texto
    jmp .L1890
.L1891:
    ; L3619: em_texto("    movsd ");
    lea rdi, [rel str_581]
    call hu_em_texto
.L1890:
    ; L3620: em_texto("[rbp - ");
    lea rdi, [rel str_582]
    call hu_em_texto
    ; L3621: em_ent(loc_off[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3622: em_texto("], xmm0\n");
    lea rdi, [rel str_583]
    call hu_em_texto
    jmp .L1888
.L1889:
    ; L3624: em_guarda_local(v);
    mov rdi, [rbp - 16]
    call hu_em_guarda_local
.L1888:
    jmp .L1872
.L1873:
.L1872:
    ; L3625: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_1865:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3628: esperar_nombre();
    call hu_esperar_nombre
    ; L3629: variable t_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3630: variable t_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3631: si buscar_estructura(t_ini, t_len) != s_idx:
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    cmp rax, r12
    je .L1894
    ; L3632: error_tok("el tipo del inicializador no coincide con la estructura");
    lea rdi, [rel str_584]
    call hu_error_tok
    jmp .L1893
.L1894:
.L1893:
    ; L3633: avanzar();
    call hu_avanzar
    ; L3634: esperar(56);
    mov rdi, 56
    call hu_esperar
    ; L3635: variable tam_z: ent64 = redondear8(est_tam[s_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rdi, [rcx]
    call hu_redondear8
    mov [rbp - 16], rax
    ; L3636: variable z_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3637: mientras z_off < tam_z:
.L1895:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1896
    ; L3638: si li >= 0:
    cmp r13, 0
    jl .L1898
    ; L3639: em_texto("    mov qword [rbp - ");
    lea rdi, [rel str_585]
    call hu_em_texto
    ; L3640: em_ent(loc_off[li] - z_off);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    sub rax, [rbp - 24]
    mov rdi, rax
    call hu_em_ent
    ; L3641: em_texto("], 0\n");
    lea rdi, [rel str_586]
    call hu_em_texto
    jmp .L1897
.L1898:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1899
    ; L3643: em_texto("    mov rcx, [rsp]\n    mov qword [rcx + ");
    lea rdi, [rel str_587]
    call hu_em_texto
    ; L3644: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L3645: em_texto("], 0\n");
    lea rdi, [rel str_588]
    call hu_em_texto
    jmp .L1897
.L1899:
    ; L3647: em_texto("    mov qword [rel ");
    lea rdi, [rel str_589]
    call hu_em_texto
    ; L3648: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3649: si z_off > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1901
    ; L3650: em_texto(" + ");
    lea rdi, [rel str_590]
    call hu_em_texto
    ; L3651: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    jmp .L1900
.L1901:
.L1900:
    ; L3652: em_texto("], 0\n");
    lea rdi, [rel str_591]
    call hu_em_texto
.L1897:
    ; L3653: z_off += 8;
    add qword [rbp - 24], 8
    jmp .L1895
.L1896:
    ; L3654: variable pos_c: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3655: mientras tt() != 57 && tt() != 0:
.L1902:
    call hu_tt
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L1904
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1904:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1903
    ; L3656: variable c_idx: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    ; L3657: si tt() == 3 && tt_sig() == 50:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1907
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1907:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1906
    ; L3658: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3659: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L3660: avanzar();
    call hu_avanzar
    ; L3661: avanzar();
    call hu_avanzar
    ; L3662: c_idx = buscar_campo(s_idx, f_ini, f_len);
    mov rax, r12
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_campo
    mov qword [rbp - 40], rax
    ; L3663: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1909
    ; L3664: error_prev("campo desconocido en estructura", f_ini, f_len);
    lea rax, [rel str_592]
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1908
.L1909:
.L1908:
    jmp .L1905
.L1906:
    ; L3666: si pos_c >= est_cam_num[s_idx]:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L1911
    ; L3667: error_tok("demasiados valores en inicializador de estructura");
    lea rdi, [rel str_593]
    call hu_error_tok
    jmp .L1910
.L1911:
.L1910:
    ; L3668: c_idx = est_cam_ini[s_idx] + pos_c;
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1905:
    ; L3669: pos_c += 1;
    add qword [rbp - 32], 1
    ; L3670: parse_expr();
    call hu_parse_expr
    ; L3671: convertir_a(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3672: si li >= 0:
    cmp r13, 0
    jl .L1913
    ; L3673: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_594]
    call hu_em_texto
    ; L3674: em_ent(loc_off[li]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3675: em_texto("]\n");
    lea rdi, [rel str_595]
    call hu_em_texto
    jmp .L1912
.L1913:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1914
    ; L3677: em_texto("    mov rcx, [rsp]\n");
    lea rdi, [rel str_596]
    call hu_em_texto
    jmp .L1912
.L1914:
    ; L3679: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_597]
    call hu_em_texto
    ; L3680: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3681: em_texto("]\n");
    lea rdi, [rel str_598]
    call hu_em_texto
.L1912:
    ; L3682: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1916
    ; L3683: em_texto("    add rcx, ");
    lea rdi, [rel str_599]
    call hu_em_texto
    ; L3684: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3685: em_nl();
    call hu_em_nl
    jmp .L1915
.L1916:
.L1915:
    ; L3686: em_escribir_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_escribir_campo
    ; L3687: si tt() != 57:
    call hu_tt
    cmp rax, 57
    je .L1918
    ; L3688: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1917
.L1918:
.L1917:
    jmp .L1902
.L1903:
    ; L3689: esperar(57);
    mov rdi, 57
    call hu_esperar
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
    sub rsp, 64
    ; L3692: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3693: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3694: avanzar();
    call hu_avanzar
    ; L3695: avanzar();
    call hu_avanzar
    ; L3696: esperar_nombre();
    call hu_esperar_nombre
    ; L3697: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3698: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3699: avanzar();
    call hu_avanzar
    ; L3700: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 8], rax
    ; L3701: variable gi: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3702: variable te: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    ; L3703: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1921
    ; L3704: si loc_es_arr[li] == 0:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1923
    ; L3705: te = loc_tipo[li];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L1922
.L1923:
.L1922:
    jmp .L1920
.L1921:
    ; L3707: gi = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3708: si gi != -1 && glob_es_arr[gi] == 0:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1926
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1926:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1925
    ; L3709: te = glob_tipo[gi];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L1924
.L1925:
.L1924:
.L1920:
    ; L3710: si te < 100:
    mov rax, [rbp - 24]
    cmp rax, 100
    jge .L1928
    ; L3711: error_prev("no es una estructura", n_ini, n_len);
    lea rax, [rel str_600]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1927
.L1928:
.L1927:
    ; L3712: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
    mov rax, [rbp - 24]
    sub rax, 100
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_campo
    mov [rbp - 32], rax
    ; L3713: si c_idx == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1930
    ; L3714: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_601]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1929
.L1930:
.L1929:
    ; L3715: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L3716: variable tiene_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L3717: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1932
    ; L3718: tiene_idx = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L3719: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3720: parse_expr();
    call hu_parse_expr
    ; L3721: exigir_entero();
    call hu_exigir_entero
    ; L3722: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3723: em_texto("    push rax\n");
    lea rdi, [rel str_602]
    call hu_em_texto
    jmp .L1931
.L1932:
.L1931:
    ; L3724: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 56], rax
    ; L3725: si es_asignacion(op) == 0:
    mov rdi, [rbp - 56]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1934
    ; L3726: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1933
.L1934:
.L1933:
    ; L3727: avanzar();
    call hu_avanzar
    ; L3728: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1937
    mov rax, [rbp - 56]
    cmp rax, 66
    setne al
    movzx rax, al
.L1937:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1938
    mov rax, [rbp - 56]
    cmp rax, 67
    setne al
    movzx rax, al
.L1938:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1939
    mov rax, [rbp - 56]
    cmp rax, 68
    setne al
    movzx rax, al
.L1939:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1940
    mov rax, [rbp - 56]
    cmp rax, 84
    setne al
    movzx rax, al
.L1940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1941
    mov rax, [rbp - 56]
    cmp rax, 85
    setne al
    movzx rax, al
.L1941:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1936
    ; L3729: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_603]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1935
.L1936:
.L1935:
    ; L3730: parse_expr();
    call hu_parse_expr
    ; L3731: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3732: si op == 90 || op == 91:
    mov rax, [rbp - 56]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1944
    mov rax, [rbp - 56]
    cmp rax, 91
    sete al
    movzx rax, al
.L1944:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1943
    ; L3733: exigir_entero();
    call hu_exigir_entero
    jmp .L1942
.L1943:
    ; L3735: convertir_a(tc);
    mov rdi, [rbp - 40]
    call hu_convertir_a
.L1942:
    ; L3736: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3737: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L1946
    ; L3738: si es_flotante(tc) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L1948
    ; L3739: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_604]
    call hu_em_texto
    jmp .L1947
.L1948:
    ; L3741: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_605]
    call hu_em_texto
.L1947:
    jmp .L1945
.L1946:
.L1945:
    ; L3742: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L1950
    ; L3743: em_texto("    pop rdx\n");
    lea rdi, [rel str_606]
    call hu_em_texto
    ; L3744: em_escala("rdx", tc);
    lea rax, [rel str_607]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    jmp .L1949
.L1950:
.L1949:
    ; L3745: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1952
    ; L3746: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_608]
    call hu_em_texto
    ; L3747: em_ent(loc_off[li]);
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3748: em_texto("]\n");
    lea rdi, [rel str_609]
    call hu_em_texto
    jmp .L1951
.L1952:
    ; L3750: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_610]
    call hu_em_texto
    ; L3751: em_nombre_glob(gi);
    mov rdi, [rbp - 16]
    call hu_em_nombre_glob
    ; L3752: em_texto("]\n");
    lea rdi, [rel str_611]
    call hu_em_texto
.L1951:
    ; L3753: si cam_off[c_idx] > 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1954
    ; L3754: em_texto("    add rcx, ");
    lea rdi, [rel str_612]
    call hu_em_texto
    ; L3755: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3756: em_nl();
    call hu_em_nl
    jmp .L1953
.L1954:
.L1953:
    ; L3757: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L1956
    ; L3758: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_613]
    call hu_em_texto
    jmp .L1955
.L1956:
.L1955:
    ; L3759: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L1958
    ; L3760: operar_elemento(op, tc);
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L1957
.L1958:
.L1957:
    ; L3761: em_escribir_campo(c_idx);
    mov rdi, [rbp - 32]
    call hu_em_escribir_campo
    add rsp, 64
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
    ; L3764: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3765: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3766: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L3767: avanzar();
    call hu_avanzar
    ; L3768: avanzar();
    call hu_avanzar
    ; L3769: parse_expr();
    call hu_parse_expr
    ; L3770: exigir_entero();
    call hu_exigir_entero
    ; L3771: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3772: si te >= 100:
    cmp r14, 100
    jl .L1961
    ; L3773: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1963
    ; L3774: avanzar();
    call hu_avanzar
    ; L3775: em_escala("rax", te);
    lea rax, [rel str_614]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3776: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3777: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_615]
    call hu_em_texto
    ; L3778: parse_init_estructura(te - 100, -2, -1);
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, 2
    neg rax
    push rax
    mov rax, 1
    neg rax
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_init_estructura
    ; L3779: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_616]
    call hu_em_texto
    ; L3780: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3781: retornar;
    jmp .Lret_1959
.L1963:
    ; L3782: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3783: esperar_nombre();
    call hu_esperar_nombre
    ; L3784: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3785: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3786: avanzar();
    call hu_avanzar
    ; L3787: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1965
    ; L3788: em_escala("rax", te);
    lea rax, [rel str_617]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3789: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3790: em_texto("    add rcx, rax\n    mov rax, rcx\n");
    lea rdi, [rel str_618]
    call hu_em_texto
    ; L3791: parse_llamada_metodo(te - 100, c_ini, c_len);
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_llamada_metodo
    ; L3792: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3793: retornar;
    jmp .Lret_1959
.L1965:
    ; L3794: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
    mov rax, r14
    sub rax, 100
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_campo
    mov [rbp - 16], rax
    ; L3795: si c_idx == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1967
    ; L3796: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_619]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1966
.L1967:
.L1966:
    ; L3797: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3798: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 32], rax
    ; L3799: si es_asignacion(op) == 0:
    mov rdi, [rbp - 32]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1969
    ; L3800: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1968
.L1969:
.L1968:
    ; L3801: avanzar();
    call hu_avanzar
    ; L3802: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1972
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L1972:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1973
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L1973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1974
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L1974:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1975
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L1975:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1976
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L1976:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1971
    ; L3803: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_620]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1970
.L1971:
.L1970:
    ; L3804: em_texto("    push rax\n");
    lea rdi, [rel str_621]
    call hu_em_texto
    ; L3805: parse_expr();
    call hu_parse_expr
    ; L3806: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3807: si op == 90 || op == 91:
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1979
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L1979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1978
    ; L3808: exigir_entero();
    call hu_exigir_entero
    jmp .L1977
.L1978:
    ; L3810: convertir_a(tc);
    mov rdi, [rbp - 24]
    call hu_convertir_a
.L1977:
    ; L3811: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3812: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1981
    ; L3813: si es_flotante(tc) == 1:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    jne .L1983
    ; L3814: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_622]
    call hu_em_texto
    jmp .L1982
.L1983:
    ; L3816: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_623]
    call hu_em_texto
.L1982:
    jmp .L1980
.L1981:
.L1980:
    ; L3817: em_texto("    pop rdx\n");
    lea rdi, [rel str_624]
    call hu_em_texto
    ; L3818: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3819: em_escala("rdx", te);
    lea rax, [rel str_625]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3820: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_626]
    call hu_em_texto
    ; L3821: si cam_off[c_idx] > 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1985
    ; L3822: em_texto("    add rcx, ");
    lea rdi, [rel str_627]
    call hu_em_texto
    ; L3823: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3824: em_nl();
    call hu_em_nl
    jmp .L1984
.L1985:
.L1984:
    ; L3825: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1987
    ; L3826: operar_elemento(op, tc);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L1986
.L1987:
.L1986:
    ; L3827: em_guarda_en_rcx(tc);
    mov rdi, [rbp - 24]
    call hu_em_guarda_en_rcx
    ; L3828: retornar;
    jmp .Lret_1959
.L1961:
    ; L3829: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 40], rax
    ; L3830: si es_asignacion(op) == 0:
    mov rdi, [rbp - 40]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1989
    ; L3831: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1988
.L1989:
.L1988:
    ; L3832: avanzar();
    call hu_avanzar
    ; L3833: si es_flotante(te) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1992
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L1992:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1993
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L1993:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1994
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L1994:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1995
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L1995:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1996
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L1996:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1991
    ; L3834: error_prev("operador de asignación no válido para un real", n_ini, n_len);
    lea rax, [rel str_628]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1990
.L1991:
.L1990:
    ; L3835: em_texto("    push rax\n");
    lea rdi, [rel str_629]
    call hu_em_texto
    ; L3836: parse_expr();
    call hu_parse_expr
    ; L3838: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3839: si op == 90 || op == 91:
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1999
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L1999:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1998
    ; L3840: exigir_entero();
    call hu_exigir_entero
    jmp .L1997
.L1998:
    ; L3842: convertir_a(te);
    mov rdi, r14
    call hu_convertir_a
.L1997:
    ; L3843: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3844: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2001
    ; L3845: si es_flotante(te) == 1:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    jne .L2003
    ; L3846: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_630]
    call hu_em_texto
    jmp .L2002
.L2003:
    ; L3848: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_631]
    call hu_em_texto
.L2002:
    jmp .L2000
.L2001:
.L2000:
    ; L3849: em_texto("    pop rdx\n");
    lea rdi, [rel str_632]
    call hu_em_texto
    ; L3850: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3851: em_escala("rdx", te);
    lea rax, [rel str_633]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3852: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_634]
    call hu_em_texto
    ; L3853: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2005
    ; L3854: operar_elemento(op, te);
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L2004
.L2005:
.L2004:
    ; L3855: em_guarda_en_rcx(te);
    mov rdi, r14
    call hu_em_guarda_en_rcx
.Lret_1959:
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
    mov r12, rdi
    mov r13, rsi
    ; L3859: variable bop: ent64 = operador_de(op);
    mov rdi, r12
    call hu_operador_de
    mov r14, rax
    ; L3860: em_carga(te);
    mov rdi, r13
    call hu_em_carga
    ; L3861: em_texto("[rcx]\n");
    lea rdi, [rel str_635]
    call hu_em_texto
    ; L3862: si es_flotante(te) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L2008
    ; L3863: si bop == 69:
    cmp r14, 69
    jne .L2010
    ; L3864: em_con_sufijo("    add", te);
    lea rax, [rel str_636]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2009
.L2010:
    cmp r14, 70
    jne .L2011
    ; L3866: em_con_sufijo("    sub", te);
    lea rax, [rel str_637]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2009
.L2011:
    cmp r14, 71
    jne .L2012
    ; L3868: em_con_sufijo("    mul", te);
    lea rax, [rel str_638]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2009
.L2012:
    ; L3870: em_con_sufijo("    div", te);
    lea rax, [rel str_639]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2009:
    ; L3871: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_640]
    call hu_em_texto
    ; L3872: retornar;
    jmp .Lret_2006
.L2008:
    ; L3873: em_texto("    push rcx\n    mov rcx, r8\n");
    lea rdi, [rel str_641]
    call hu_em_texto
    ; L3874: si bop == 72 || bop == 73:
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2015
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L2015:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2014
    ; L3875: em_division(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L2013
.L2014:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2017
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L2017:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2016
    ; L3877: em_desplaza(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L3878: em_texto("cl\n");
    lea rdi, [rel str_642]
    call hu_em_texto
    jmp .L2013
.L2016:
    ; L3880: em_mnemonico(bop);
    mov rdi, r14
    call hu_em_mnemonico
    ; L3881: em_texto("rcx\n");
    lea rdi, [rel str_643]
    call hu_em_texto
.L2013:
    ; L3882: normalizar(te);
    mov rdi, r13
    call hu_normalizar
    ; L3883: em_texto("    pop rcx\n");
    lea rdi, [rel str_644]
    call hu_em_texto
.Lret_2006:
    pop r14
    pop r13
    pop r12
    ret

global hu_es_asignacion
hu_es_asignacion:
    push r12
    mov r12, rdi
    ; L3886: si t == 66 || t == 67 || t == 68:
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2021
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L2021:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2022
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L2022:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2020
    ; L3887: retornar 1;
    mov rax, 1
    jmp .Lret_2018
.L2020:
    ; L3888: si t >= 84 && t <= 91:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2025
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L2025:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2024
    ; L3889: retornar 1;
    mov rax, 1
    jmp .Lret_2018
.L2024:
    ; L3890: retornar 0;
    mov rax, 0
.Lret_2018:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rdi
    ; L3894: si op == 67:
    cmp r12, 67
    jne .L2028
    ; L3895: retornar 69;
    mov rax, 69
    jmp .Lret_2026
.L2028:
    ; L3896: si op == 68:
    cmp r12, 68
    jne .L2030
    ; L3897: retornar 70;
    mov rax, 70
    jmp .Lret_2026
.L2030:
    ; L3898: si op >= 84 && op <= 86:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2033
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    ; L3899: retornar 71 + (op - 84);
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_2026
.L2032:
    ; L3900: si op >= 87 && op <= 89:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2036
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L2036:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2035
    ; L3901: retornar 77 + (op - 87);
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_2026
.L2035:
    ; L3902: retornar 81 + (op - 90);
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
.Lret_2026:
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
    ; L3905: variable ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3906: variable len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3907: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3908: variable tipo: ent64 = 0;
    mov r15, 0
    ; L3909: variable es_arr: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3910: variable gi_a: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3911: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2039
    ; L3912: si loc_fija[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2041
    ; L3913: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_645]
    call hu_error_tok
    jmp .L2040
.L2041:
.L2040:
    ; L3914: tipo = loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3915: es_arr = loc_es_arr[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L2038
.L2039:
    ; L3917: gi_a = buscar_global(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3918: si gi_a == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2043
    ; L3919: si buscar_cglob(ini, len) != -1:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2045
    ; L3920: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_646]
    call hu_error_tok
    jmp .L2044
.L2045:
.L2044:
    ; L3921: error_tok("identificador no declarado");
    lea rdi, [rel str_647]
    call hu_error_tok
    jmp .L2042
.L2043:
.L2042:
    ; L3922: tipo = glob_tipo[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3923: es_arr = glob_es_arr[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L2038:
    ; L3924: si es_arr == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2047
    ; L3925: error_tok("no se puede asignar a un arreglo completo:");
    lea rdi, [rel str_648]
    call hu_error_tok
    jmp .L2046
.L2047:
.L2046:
    ; L3926: avanzar();
    call hu_avanzar
    ; L3927: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 24], rax
    ; L3928: avanzar();
    call hu_avanzar
    ; L3929: si tipo >= 100:
    cmp r15, 100
    jl .L2049
    ; L3930: si op != 66:
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L2051
    ; L3931: error_prev("las estructuras solo aceptan '='", ini, len);
    lea rax, [rel str_649]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2050
.L2051:
.L2050:
    ; L3932: parse_init_estructura(tipo - 100, li, gi_a);
    mov rax, r15
    sub rax, 100
    push rax
    mov rax, r14
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_parse_init_estructura
    ; L3933: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3934: retornar;
    jmp .Lret_2037
.L2049:
    ; L3935: si es_flotante(tipo) == 1:
    mov rdi, r15
    call hu_es_flotante
    cmp rax, 1
    jne .L2053
    ; L3936: asignar_flotante(ini, len, op, tipo);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, r15
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_asignar_flotante
    jmp .L2052
.L2053:
    ; L3938: asignar_entero(ini, len, op, tipo);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, [rbp - 24]
    push rax
    mov rax, r15
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_asignar_entero
.L2052:
.Lret_2037:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3942: si op == 66:
    cmp r14, 66
    jne .L2056
    ; L3943: em_texto("    mov ");
    lea rdi, [rel str_650]
    call hu_em_texto
    jmp .L2055
.L2056:
    cmp r14, 67
    jne .L2057
    ; L3945: em_texto("    add ");
    lea rdi, [rel str_651]
    call hu_em_texto
    jmp .L2055
.L2057:
    cmp r14, 68
    jne .L2058
    ; L3947: em_texto("    sub ");
    lea rdi, [rel str_652]
    call hu_em_texto
    jmp .L2055
.L2058:
    cmp r14, 87
    jne .L2059
    ; L3949: em_texto("    and ");
    lea rdi, [rel str_653]
    call hu_em_texto
    jmp .L2055
.L2059:
    cmp r14, 88
    jne .L2060
    ; L3951: em_texto("    or  ");
    lea rdi, [rel str_654]
    call hu_em_texto
    jmp .L2055
.L2060:
    ; L3953: em_texto("    xor ");
    lea rdi, [rel str_655]
    call hu_em_texto
.L2055:
    ; L3954: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3955: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2062
    ; L3956: em_texto("qword ");
    lea rdi, [rel str_656]
    call hu_em_texto
    jmp .L2061
.L2062:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2063
    ; L3958: em_texto("qword ");
    lea rdi, [rel str_657]
    call hu_em_texto
    jmp .L2061
.L2063:
.L2061:
    ; L3959: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3960: em_texto(", ");
    lea rdi, [rel str_658]
    call hu_em_texto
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L3963: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3964: variable en_reg: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3965: si li != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2066
    ; L3966: si loc_reg[li] > 0:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2068
    ; L3967: en_reg = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2067
.L2068:
.L2067:
    jmp .L2065
.L2066:
.L2065:
    ; L3968: si en_reg == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2070
    ; L3969: em_texto("    mov rax, ");
    lea rdi, [rel str_659]
    call hu_em_texto
    jmp .L2069
.L2070:
    ; L3971: em_carga(tipo);
    mov rdi, r14
    call hu_em_carga
.L2069:
    ; L3972: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3973: em_nl();
    call hu_em_nl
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L3977: variable directo: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3978: si (tipo == 0 || tipo == 9) && (op == 67 || op == 68 || (op >= 87 && op <= 89)):
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2074
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L2074:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2075
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2076
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L2076:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2077
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2078
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L2078:
    test rax, rax
    setne al
    movzx rax, al
.L2077:
    test rax, rax
    setne al
    movzx rax, al
.L2075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2073
    ; L3979: directo = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2072
.L2073:
.L2072:
    ; L3980: si opt_activo == 1 && directo == 1 && tok_tipo[idx_tok] == 4 && tok_tipo[idx_tok + 1] == 51 && tok_v
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2081
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2081:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2082
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2082:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2083
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L2083:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2084
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2085
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2085:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2080
    ; L3981: em_sobre_destino(ini, len, op);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_sobre_destino
    ; L3982: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3983: em_nl();
    call hu_em_nl
    ; L3984: avanzar();
    call hu_avanzar
    ; L3985: avanzar();
    call hu_avanzar
    ; L3986: retornar;
    jmp .Lret_2071
.L2080:
    ; L3987: parse_expr();
    call hu_parse_expr
    ; L3988: si op != 66:
    cmp r14, 66
    je .L2087
    ; L3989: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L2086
.L2087:
.L2086:
    ; L3990: si op == 90 || op == 91:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2090
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L2090:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2089
    ; L3991: exigir_entero();
    call hu_exigir_entero
    jmp .L2088
.L2089:
    ; L3993: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
.L2088:
    ; L3994: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3995: si op == 66 || directo == 1:
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2093
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2093:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2092
    ; L3996: em_sobre_destino(ini, len, op);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_sobre_destino
    ; L3997: em_texto("rax\n");
    lea rdi, [rel str_660]
    call hu_em_texto
    ; L3998: retornar;
    jmp .Lret_2071
.L2092:
    ; L3999: variable bop: ent64 = operador_de(op);
    mov rdi, r14
    call hu_operador_de
    mov [rbp - 16], rax
    ; L4000: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_661]
    call hu_em_texto
    ; L4001: em_lee_destino(ini, len, tipo);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_lee_destino
    ; L4002: si bop == 72 || bop == 73:
    mov rax, [rbp - 16]
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2096
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L2096:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2095
    ; L4003: em_division(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L2094
.L2095:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2098
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L2098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2097
    ; L4005: em_desplaza(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L4006: em_texto("cl\n");
    lea rdi, [rel str_662]
    call hu_em_texto
    jmp .L2094
.L2097:
    ; L4008: em_mnemonico(bop);
    mov rdi, [rbp - 16]
    call hu_em_mnemonico
    ; L4009: em_texto("rcx\n");
    lea rdi, [rel str_663]
    call hu_em_texto
.L2094:
    ; L4010: normalizar(tipo);
    mov rdi, r15
    call hu_normalizar
    ; L4011: em_sobre_destino(ini, len, 66);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, 66
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_sobre_destino
    ; L4012: em_texto("rax\n");
    lea rdi, [rel str_664]
    call hu_em_texto
.Lret_2071:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L4015: si op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, r14
    cmp rax, 66
    setne al
    movzx rax, al
    test rax, rax
    jz .L2102
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L2102:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2103
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L2103:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2104
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L2104:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2105
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L2105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2101
    ; L4016: error_prev("operador de asignación no válido para un real", ini, len);
    lea rax, [rel str_665]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2100
.L2101:
.L2100:
    ; L4017: parse_expr();
    call hu_parse_expr
    ; L4018: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
    ; L4019: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4020: si op == 67 || op == 84:
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2108
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L2108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2107
    ; L4021: si op == 67:
    cmp r14, 67
    jne .L2110
    ; L4022: em_con_sufijo("    add", tipo);
    lea rax, [rel str_666]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2109
.L2110:
    ; L4024: em_con_sufijo("    mul", tipo);
    lea rax, [rel str_667]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2109:
    ; L4025: em_texto("xmm0, ");
    lea rdi, [rel str_668]
    call hu_em_texto
    ; L4026: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4027: em_nl();
    call hu_em_nl
    jmp .L2106
.L2107:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2112
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L2112:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2111
    ; L4029: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_669]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L4030: em_texto("xmm1, ");
    lea rdi, [rel str_670]
    call hu_em_texto
    ; L4031: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4032: em_nl();
    call hu_em_nl
    ; L4033: si op == 68:
    cmp r14, 68
    jne .L2114
    ; L4034: em_con_sufijo("    sub", tipo);
    lea rax, [rel str_671]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2113
.L2114:
    ; L4036: em_con_sufijo("    div", tipo);
    lea rax, [rel str_672]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2113:
    ; L4037: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_673]
    call hu_em_texto
    jmp .L2106
.L2111:
.L2106:
    ; L4038: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_674]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L4039: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4040: em_texto(", xmm0\n");
    lea rdi, [rel str_675]
    call hu_em_texto
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_retorno
hu_parse_retorno:
    sub rsp, 8
    ; L4043: avanzar();
    call hu_avanzar
    ; L4044: si tt() != 51:
    call hu_tt
    cmp rax, 51
    je .L2117
    ; L4045: parse_expr();
    call hu_parse_expr
    ; L4046: convertir_a(fun_tipo);
    mov rdi, [rel glob_fun_tipo]
    call hu_convertir_a
    jmp .L2116
.L2117:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2118
    ; L4048: error_tok("esta función debe retornar un valor real");
    lea rdi, [rel str_676]
    call hu_error_tok
    jmp .L2116
.L2118:
.L2116:
    ; L4049: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4050: si num_dif > 0:
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L2120
    ; L4051: diferidos_al_retornar();
    call hu_diferidos_al_retornar
    jmp .L2119
.L2120:
.L2119:
    ; L4052: em_texto("    jmp .Lret_");
    lea rdi, [rel str_677]
    call hu_em_texto
    ; L4053: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L4054: em_nl();
    call hu_em_nl
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    ; L4058: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2123
    ; L4059: em_texto("    sub rsp, 16\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_678]
    call hu_em_texto
    jmp .L2122
.L2123:
    ; L4061: em_texto("    sub rsp, 16\n    mov [rsp], rax\n");
    lea rdi, [rel str_679]
    call hu_em_texto
.L2122:
    ; L4062: emitir_diferidos(0);
    mov rdi, 0
    call hu_emitir_diferidos
    ; L4063: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2125
    ; L4064: em_texto("    movsd xmm0, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_680]
    call hu_em_texto
    jmp .L2124
.L2125:
    ; L4066: em_texto("    mov rax, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_681]
    call hu_em_texto
.L2124:
    add rsp, 8
    ret

global hu_em_comentario_linea
hu_em_comentario_linea:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rdi
    ; L4069: si pos < 0 || fuente_src[0] == '\0':
    mov rax, r12
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L2129
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2128
    ; L4070: retornar;
    jmp .Lret_2126
.L2128:
    ; L4071: variable ln: ent64 = linea_de(pos);
    mov rdi, r12
    call hu_linea_de
    mov r13, rax
    ; L4072: si ln == ult_linea_asm:
    push rax
    mov rax, [rel glob_ult_linea_asm]
    pop rcx
    cmp rcx, rax
    jne .L2131
    ; L4073: retornar;
    jmp .Lret_2126
.L2131:
    ; L4074: ult_linea_asm = ln;
    mov rax, r13
    mov qword [rel glob_ult_linea_asm], rax
    ; L4075: variable l_ini: ent64 = pos;
    mov rax, r12
    mov r14, rax
    ; L4076: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L2132:
    mov rax, r14
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2134
    mov rax, r14
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2134:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2133
    ; L4077: l_ini -= 1;
    sub r14, 1
    jmp .L2132
.L2133:
    ; L4078: variable l_fin: ent64 = pos;
    mov rax, r12
    mov r15, rax
    ; L4079: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L2135:
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L2137
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2137:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2138
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L2138:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2136
    ; L4080: l_fin += 1;
    add r15, 1
    jmp .L2135
.L2136:
    ; L4081: mientras l_ini < l_fin && (fuente_src[l_ini] == ' ' || fuente_src[l_ini] == '\t'):
.L2139:
    mov rax, r14
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L2141
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2142
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
.L2142:
    test rax, rax
    setne al
    movzx rax, al
.L2141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2140
    ; L4082: l_ini += 1;
    add r14, 1
    jmp .L2139
.L2140:
    ; L4083: si l_fin <= l_ini:
    cmp r15, r14
    jg .L2144
    ; L4084: retornar;
    jmp .Lret_2126
.L2144:
    ; L4085: variable l_len: ent64 = l_fin - l_ini;
    mov rax, r15
    sub rax, r14
    mov [rbp - 8], rax
    ; L4086: si l_len > 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jle .L2146
    ; L4087: l_len = 100;
    mov rax, 100
    mov qword [rbp - 8], rax
    jmp .L2145
.L2146:
.L2145:
    ; L4088: mientras l_len > 0 && fuente_src[l_ini + l_len - 1] == '\\':
.L2147:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2149
    mov rax, r14
    add rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L2149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2148
    ; L4089: l_len -= 1;
    sub qword [rbp - 8], 1
    jmp .L2147
.L2148:
    ; L4090: si l_len <= 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jg .L2151
    ; L4091: retornar;
    jmp .Lret_2126
.L2151:
    ; L4092: em_texto("    ; L");
    lea rdi, [rel str_682]
    call hu_em_texto
    ; L4093: em_ent(ln);
    mov rdi, r13
    call hu_em_ent
    ; L4094: em_texto(": ");
    lea rdi, [rel str_683]
    call hu_em_texto
    ; L4095: em_rango(l_ini, l_len);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L4096: em_nl();
    call hu_em_nl
.Lret_2126:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_segun
hu_parse_segun:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    ; L4099: avanzar();
    call hu_avanzar
    ; L4100: parse_expr();
    call hu_parse_expr
    ; L4101: exigir_entero();
    call hu_exigir_entero
    ; L4102: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4103: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L4104: tp_tipo = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov qword [rel glob_tp_tipo], rax
    ; L4105: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L4106: si tp_tipo == 2 || tp_tipo == 12:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2155
    mov rax, [rel glob_tp_tipo]
    cmp rax, 12
    sete al
    movzx rax, al
.L2155:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2154
    ; L4107: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    jmp .L2153
.L2154:
.L2153:
    ; L4108: variable tmp_off: ent64 = agregar_local_tam(0, 0, 8, 2);
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, 8
    push rax
    mov rax, 2
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    mov r12, rax
    ; L4109: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L4110: em_texto("    mov [rbp - ");
    lea rdi, [rel str_684]
    call hu_em_texto
    ; L4111: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L4112: em_texto("], rax\n");
    lea rdi, [rel str_685]
    call hu_em_texto
    ; L4113: mientras tt() != 2 && tt() != 0:
.L2156:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2158
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2158:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2157
    ; L4114: si tt() == 98:
    call hu_tt
    cmp rax, 98
    jne .L2160
    ; L4115: avanzar();
    call hu_avanzar
    ; L4116: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L4117: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L4118: variable mas: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L4119: mientras mas == 1:
.L2161:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2162
    ; L4120: parse_expr();
    call hu_parse_expr
    ; L4121: exigir_entero();
    call hu_exigir_entero
    ; L4122: em_texto("    mov rcx, [rbp - ");
    lea rdi, [rel str_686]
    call hu_em_texto
    ; L4123: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L4124: em_texto("]\n    cmp rcx, rax\n    je .L");
    lea rdi, [rel str_687]
    call hu_em_texto
    ; L4125: em_ent(l_cuerpo);
    mov rdi, r14
    call hu_em_ent
    ; L4126: em_nl();
    call hu_em_nl
    ; L4127: si tt() == 58:
    call hu_tt
    cmp rax, 58
    jne .L2164
    ; L4128: avanzar();
    call hu_avanzar
    jmp .L2163
.L2164:
    ; L4130: mas = 0;
    mov rax, 0
    mov qword [rbp - 8], rax
.L2163:
    jmp .L2161
.L2162:
    ; L4131: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4132: em_salto("    jmp", l_sig);
    lea rax, [rel str_688]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L4133: em_etiqueta(l_cuerpo);
    mov rdi, r14
    call hu_em_etiqueta
    ; L4134: parse_bloque();
    call hu_parse_bloque
    ; L4135: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2166
    ; L4136: em_salto("    jmp", l_fin);
    lea rax, [rel str_689]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2165
.L2166:
.L2165:
    ; L4137: em_etiqueta(l_sig);
    mov rdi, r15
    call hu_em_etiqueta
    jmp .L2159
.L2160:
    call hu_tt
    cmp rax, 99
    jne .L2167
    ; L4139: avanzar();
    call hu_avanzar
    ; L4140: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4141: parse_bloque();
    call hu_parse_bloque
    ; L4142: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2169
    ; L4143: em_salto("    jmp", l_fin);
    lea rax, [rel str_690]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2168
.L2169:
.L2168:
    jmp .L2159
.L2167:
    ; L4145: error_tok("se esperaba 'caso' o 'defecto' dentro de 'segun'");
    lea rdi, [rel str_691]
    call hu_error_tok
.L2159:
    jmp .L2156
.L2157:
    ; L4146: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L4147: em_etiqueta(l_fin);
    mov rdi, r13
    call hu_em_etiqueta
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_sentencia
hu_parse_sentencia:
    push r12
    ; L4150: em_comentario_linea(tok_ini[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_comentario_linea
    ; L4151: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L4152: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L4153: si t == 97:
    cmp r12, 97
    jne .L2172
    ; L4154: parse_segun();
    call hu_parse_segun
    ; L4155: retornar;
    jmp .Lret_2170
.L2172:
    ; L4156: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2175
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_692]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2175:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2174
    ; L4157: parse_al_salir();
    call hu_parse_al_salir
    ; L4158: retornar;
    jmp .Lret_2170
.L2174:
    ; L4159: si t == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2178
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_es_pendiente
.L2178:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2177
    ; L4160: si buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]) == -1 && buscar_global(tok_ini[idx_tok], tok
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2181
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2181:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2180
    ; L4161: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_693]
    call hu_error_tok
    jmp .L2179
.L2180:
.L2179:
    jmp .L2176
.L2177:
.L2176:
    ; L4162: si t == 12 || t == 13:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2184
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2184:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2183
    ; L4163: parse_declaracion();
    call hu_parse_declaracion
    ; L4164: retornar;
    jmp .Lret_2170
.L2183:
    ; L4165: si t == 18:
    cmp r12, 18
    jne .L2186
    ; L4166: parse_si();
    call hu_parse_si
    ; L4167: retornar;
    jmp .Lret_2170
.L2186:
    ; L4168: si t == 21:
    cmp r12, 21
    jne .L2188
    ; L4169: parse_mientras();
    call hu_parse_mientras
    ; L4170: retornar;
    jmp .Lret_2170
.L2188:
    ; L4171: si t == 38:
    cmp r12, 38
    jne .L2190
    ; L4172: parse_para();
    call hu_parse_para
    ; L4173: retornar;
    jmp .Lret_2170
.L2190:
    ; L4174: si t == 22 || t == 23:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2193
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2193:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2192
    ; L4175: si prof_bucle == 0:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2195
    ; L4176: si t == 22:
    cmp r12, 22
    jne .L2197
    ; L4177: error_tok("'romper' fuera de un ciclo");
    lea rdi, [rel str_694]
    call hu_error_tok
    jmp .L2196
.L2197:
.L2196:
    ; L4178: error_tok("'continuar' fuera de un ciclo");
    lea rdi, [rel str_695]
    call hu_error_tok
    jmp .L2194
.L2195:
.L2194:
    ; L4179: avanzar();
    call hu_avanzar
    ; L4180: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4181: emitir_diferidos(bucle_dif[prof_bucle - 1]);
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_dif]
    add rcx, rax
    mov rdi, [rcx]
    call hu_emitir_diferidos
    ; L4182: si t == 22:
    cmp r12, 22
    jne .L2199
    ; L4183: em_salto("    jmp", bucle_fin[prof_bucle - 1]);
    lea rax, [rel str_696]
    push rax
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_fin]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2198
.L2199:
    ; L4185: em_salto("    jmp", bucle_ini[prof_bucle - 1]);
    lea rax, [rel str_697]
    push rax
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L2198:
    ; L4186: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4187: retornar;
    jmp .Lret_2170
.L2192:
    ; L4188: si t == 24:
    cmp r12, 24
    jne .L2201
    ; L4189: parse_retorno();
    call hu_parse_retorno
    ; L4190: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4191: retornar;
    jmp .Lret_2170
.L2201:
    ; L4192: si t == 3 && tt_sig() == 54:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2204
    call hu_tt_sig
    cmp rax, 54
    sete al
    movzx rax, al
.L2204:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2203
    ; L4193: parse_asigna_elemento();
    call hu_parse_asigna_elemento
    ; L4194: retornar;
    jmp .Lret_2170
.L2203:
    ; L4195: si t == 3 && tt_sig() == 59 && tok_tipo[idx_tok + 2] == 3 && (es_asignacion(tok_tipo[idx_tok + 3]) =
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2207
    call hu_tt_sig
    cmp rax, 59
    sete al
    movzx rax, al
.L2207:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2208
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2208:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2209
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_asignacion
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2210
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2210:
    test rax, rax
    setne al
    movzx rax, al
.L2209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2206
    ; L4196: parse_asigna_campo();
    call hu_parse_asigna_campo
    ; L4197: retornar;
    jmp .Lret_2170
.L2206:
    ; L4198: si t == 3 && es_asignacion(tt_sig()) == 1:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2213
    call hu_tt_sig
    mov rdi, rax
    call hu_es_asignacion
    cmp rax, 1
    sete al
    movzx rax, al
.L2213:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2212
    ; L4199: parse_asignacion();
    call hu_parse_asignacion
    ; L4200: retornar;
    jmp .Lret_2170
.L2212:
    ; L4201: parse_expr();
    call hu_parse_expr
    ; L4202: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_2170:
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
    sub rsp, 80
    mov r12, rdi
    mov r13, rsi
    ; L4206: num_dir = 0;
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    ; L4207: func_hace_call = 0;
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    ; L4208: variable bytes_pila: ent64 = 0;
    mov r14, 0
    ; L4209: variable n_regs_cand: ent64 = 0;
    mov r15, 0
    ; L4210: variable i: ent64 = pos_ini;
    mov rax, r12
    mov [rbp - 8], rax
    ; L4213: mientras i < pos_fin:
.L2215:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2216
    ; L4214: si tok_tipo[i] == 36 && tok_tipo[i + 1] == 52 && tok_tipo[i + 2] == 3:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2219
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2220
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2220:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2218
    ; L4215: si num_dir < 512:
    mov rax, [rel glob_num_dir]
    cmp rax, 512
    jge .L2222
    ; L4216: dir_ini[num_dir] = tok_ini[i + 2];
    mov rax, [rel glob_num_dir]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    pop rdx
    lea rcx, [rel glob_dir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4217: dir_len[num_dir] = tok_len[i + 2];
    mov rax, [rel glob_num_dir]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    pop rdx
    lea rcx, [rel glob_dir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4218: num_dir += 1;
    add qword [rel glob_num_dir], 1
    jmp .L2221
.L2222:
.L2221:
    jmp .L2217
.L2218:
.L2217:
    ; L4219: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2225
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2225:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2224
    ; L4220: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2223
.L2224:
.L2223:
    ; L4221: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 59:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2228
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2228:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2227
    ; L4222: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2226
.L2227:
.L2226:
    ; L4223: i += 1;
    add qword [rbp - 8], 1
    jmp .L2215
.L2216:
    ; L4227: i = pos_ini;
    mov rax, r12
    mov qword [rbp - 8], rax
    ; L4228: mientras i < pos_fin && tok_tipo[i] != 52:
.L2229:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2231
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2231:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2230
    ; L4229: i += 1;
    add qword [rbp - 8], 1
    jmp .L2229
.L2230:
    ; L4230: variable par_p1: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L4231: i += 1;
    add qword [rbp - 8], 1
    ; L4232: mientras i < pos_fin && par_p1 > 0:
.L2232:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2234
    mov rax, [rbp - 16]
    cmp rax, 0
    setg al
    movzx rax, al
.L2234:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2233
    ; L4233: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2236
    ; L4234: par_p1 += 1;
    add qword [rbp - 16], 1
    jmp .L2235
.L2236:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2237
    ; L4236: par_p1 -= 1;
    sub qword [rbp - 16], 1
    jmp .L2235
.L2237:
    mov rax, [rbp - 16]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2239
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2240
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2240:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2238
    ; L4238: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_token
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_cabe_en_registro
    cmp rax, 1
    jne .L2242
    ; L4239: n_regs_cand += 1;
    add r15, 1
    jmp .L2241
.L2242:
    ; L4241: bytes_pila += 8;
    add r14, 8
.L2241:
    jmp .L2235
.L2238:
.L2235:
    ; L4242: i += 1;
    add qword [rbp - 8], 1
    jmp .L2232
.L2233:
    ; L4243: si tok_tipo[pos_ini + 1] == 52:
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2244
    ; L4244: mientras i < pos_fin && tok_tipo[i] != 52:
.L2245:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2247
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2247:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2246
    ; L4245: i += 1;
    add qword [rbp - 8], 1
    jmp .L2245
.L2246:
    ; L4246: variable par_p2: ent64 = 1;
    mov rax, 1
    mov [rbp - 24], rax
    ; L4247: i += 1;
    add qword [rbp - 8], 1
    ; L4248: mientras i < pos_fin && par_p2 > 0:
.L2248:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2250
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L2250:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2249
    ; L4249: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2252
    ; L4250: par_p2 += 1;
    add qword [rbp - 24], 1
    jmp .L2251
.L2252:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2253
    ; L4252: par_p2 -= 1;
    sub qword [rbp - 24], 1
    jmp .L2251
.L2253:
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2255
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2255:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2256
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2256:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2254
    ; L4254: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_token
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_cabe_en_registro
    cmp rax, 1
    jne .L2258
    ; L4255: n_regs_cand += 1;
    add r15, 1
    jmp .L2257
.L2258:
    ; L4257: bytes_pila += 8;
    add r14, 8
.L2257:
    jmp .L2251
.L2254:
.L2251:
    ; L4258: i += 1;
    add qword [rbp - 8], 1
    jmp .L2248
.L2249:
    jmp .L2243
.L2244:
.L2243:
    ; L4261: mientras i < pos_fin:
.L2259:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2260
    ; L4262: si tok_tipo[i] == 12 || tok_tipo[i] == 13:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2263
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2262
    ; L4263: variable j: ent64 = i + 3;
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 32], rax
    ; L4264: variable es_ptr: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4265: mientras j < pos_fin && tok_tipo[j] == 33:
.L2264:
    mov rax, [rbp - 32]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2266
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2266:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2265
    ; L4266: es_ptr = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4267: j += 1;
    add qword [rbp - 32], 1
    jmp .L2264
.L2265:
    ; L4268: variable el: ent64 = tipo_de_token(tok_tipo[j]);
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_token
    mov [rbp - 48], rax
    ; L4269: si el == -1 && tok_tipo[j] == 3:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2269
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2268
    ; L4270: variable se_idx: ent64 = buscar_estructura(tok_ini[j], tok_len[j]);
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    mov [rbp - 56], rax
    ; L4271: si se_idx != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2271
    ; L4272: el = 100 + se_idx;
    mov rax, 100
    add rax, [rbp - 56]
    mov qword [rbp - 48], rax
    jmp .L2270
.L2271:
    ; L4274: variable ee_idx: ent64 = buscar_enum(tok_ini[j], tok_len[j]);
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov [rbp - 64], rax
    ; L4275: si ee_idx != -1:
    mov rax, [rbp - 64]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2273
    ; L4276: el = enum_base[ee_idx];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2272
.L2273:
.L2272:
.L2270:
    jmp .L2267
.L2268:
.L2267:
    ; L4277: si es_ptr == 1:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2275
    ; L4278: el = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L2274
.L2275:
.L2274:
    ; L4279: si es_ptr == 0 && tok_tipo[j + 1] == 54:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2278
    mov rax, [rbp - 32]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2278:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2277
    ; L4280: variable cnt_arr: ent64 = tok_val[j + 2];
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4281: si tok_tipo[j + 2] == 3:
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2280
    ; L4282: variable cg_a: ent64 = buscar_cglob(tok_ini[j + 2], tok_len[j + 2]);
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 80], rax
    ; L4283: si cg_a != -1:
    mov rax, [rbp - 80]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2282
    ; L4284: cnt_arr = cglob_val[cg_a];
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 72], rax
    jmp .L2281
.L2282:
.L2281:
    jmp .L2279
.L2280:
.L2279:
    ; L4285: bytes_pila += redondear8(cnt_arr * tam_tipo(el));
    mov rax, [rbp - 72]
    push rax
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    pop rcx
    imul rax, rcx
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2276
.L2277:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2284
    mov rax, [rbp - 48]
    cmp rax, 100
    setge al
    movzx rax, al
.L2284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2283
    ; L4287: bytes_pila += redondear8(tam_tipo(el));
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2276
.L2283:
    mov rax, [rbp - 8]
    add rax, 1
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_cabe_en_registro
    cmp rax, 1
    jne .L2285
    ; L4289: n_regs_cand += 1;
    add r15, 1
    jmp .L2276
.L2285:
    ; L4291: bytes_pila += 8;
    add r14, 8
.L2276:
    jmp .L2261
.L2262:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 97
    jne .L2286
    ; L4293: bytes_pila += 8;
    add r14, 8
    jmp .L2261
.L2286:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2287
    ; L4295: si cabe_en_registro(i + 1, 0, n_regs_cand) == 1:
    mov rax, [rbp - 8]
    add rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_cabe_en_registro
    cmp rax, 1
    jne .L2289
    ; L4296: n_regs_cand += 1;
    add r15, 1
    jmp .L2288
.L2289:
    ; L4298: bytes_pila += 8;
    add r14, 8
.L2288:
    ; L4299: si limite_es_constante(i, pos_fin) == 0:
    mov rax, [rbp - 8]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_limite_es_constante
    cmp rax, 0
    jne .L2291
    ; L4300: si opt_activo == 1 && n_regs_cand < 4:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2294
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2294:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2293
    ; L4301: n_regs_cand += 1;
    add r15, 1
    jmp .L2292
.L2293:
    ; L4303: bytes_pila += 8;
    add r14, 8
.L2292:
    jmp .L2290
.L2291:
.L2290:
    jmp .L2261
.L2287:
.L2261:
    ; L4304: i += 1;
    add qword [rbp - 8], 1
    jmp .L2259
.L2260:
    ; L4306: est_regs_usados = n_regs_cand;
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    ; L4307: retornar bytes_pila;
    mov rax, r14
    add rsp, 80
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_redondear8
hu_redondear8:
    push r12
    mov r12, rdi
    ; L4310: si b < 8:
    cmp r12, 8
    jge .L2297
    ; L4311: retornar 8;
    mov rax, 8
    jmp .Lret_2295
.L2297:
    ; L4312: retornar ((b + 7) / 8) * 8;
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
.Lret_2295:
    pop r12
    ret

global hu_cabe_en_registro
hu_cabe_en_registro:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L4316: si opt_activo == 0 || usados >= 4 || es_flotante(tipo) == 1 || tipo >= 100:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2301
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2301:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2302
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L2302:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2303
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2303:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2300
    ; L4317: retornar 0;
    mov rax, 0
    jmp .Lret_2298
.L2300:
    ; L4318: si tiene_dir_tomado(tok_ini[p], tok_len[p]):
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_tiene_dir_tomado
    test rax, rax
    jz .L2305
    ; L4319: retornar 0;
    mov rax, 0
    jmp .Lret_2298
.L2305:
    ; L4320: retornar 1;
    mov rax, 1
.Lret_2298:
    pop r14
    pop r13
    pop r12
    ret

global hu_limite_es_constante
hu_limite_es_constante:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L4324: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2308
    ; L4325: retornar 0;
    mov rax, 0
    jmp .Lret_2306
.L2308:
    ; L4326: mientras p < pos_fin && tok_tipo[p] != 94 && tok_tipo[p] != 95:
.L2309:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2311
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2311:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2312
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2310
    ; L4327: p += 1;
    add r12, 1
    jmp .L2309
.L2310:
    ; L4328: si tok_tipo[p + 1] == 4 && tok_tipo[p + 2] == 50 && tok_val[p + 1] >= 0 && tok_val[p + 1] <= 2147483
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L2315
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2315:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2316
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2316:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2317
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2317:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2314
    ; L4329: retornar 1;
    mov rax, 1
    jmp .Lret_2306
.L2314:
    ; L4330: si tok_tipo[p + 1] == 3 && tok_tipo[p + 2] == 50:
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2320
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2320:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2319
    ; L4331: variable cg_l: ent64 = buscar_cglob(tok_ini[p + 1], tok_len[p + 1]);
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov r14, rax
    ; L4332: si cg_l != -1 && cglob_val[cg_l] >= 0 && cglob_val[cg_l] <= 2147483647:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2323
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2324
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2324:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2322
    ; L4333: retornar 1;
    mov rax, 1
    jmp .Lret_2306
.L2322:
    jmp .L2318
.L2319:
.L2318:
    ; L4334: retornar 0;
    mov rax, 0
.Lret_2306:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L4337: variable i: ent64 = 0;
    mov r15, 0
    ; L4338: mientras pref[i] != '\0':
.L2326:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2327
    ; L4339: si i >= len || buf_ir[ini + i] != pref[i]:
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2330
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
.L2330:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2329
    ; L4340: retornar falso;
    xor rax, rax
    jmp .Lret_2325
.L2329:
    ; L4341: i += 1;
    add r15, 1
    jmp .L2326
.L2327:
    ; L4342: retornar verdadero;
    mov rax, 1
.Lret_2325:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L4345: variable i: ent64 = 0;
    mov r15, 0
    ; L4346: mientras i < len:
.L2332:
    cmp r15, r13
    jge .L2333
    ; L4347: si s[i] == '\0' || buf_ir[ini + i] != s[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2336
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
.L2336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2335
    ; L4348: retornar falso;
    xor rax, rax
    jmp .Lret_2331
.L2335:
    ; L4349: i += 1;
    add r15, 1
    jmp .L2332
.L2333:
    ; L4350: retornar s[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2331:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L4353: variable v: ent64 = 0;
    mov r15, 0
    ; L4354: variable i: ent64 = off;
    mov rax, r14
    mov [rbp - 8], rax
    ; L4355: mientras i < len && buf_ir[ini + i] >= '0' && buf_ir[ini + i] <= '9':
.L2338:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2340
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2340:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2341
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2339
    ; L4356: v = v * 10 + (ent64(buf_ir[ini + i]) - 48);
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
    ; L4357: i += 1;
    add qword [rbp - 8], 1
    jmp .L2338
.L2339:
    ; L4358: retornar v;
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
    mov r12, rdi
    mov r13, rsi
    ; L4361: variable i: ent64 = 0;
    mov r14, 0
    ; L4362: mientras (i + 1) < len:
.L2343:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2344
    ; L4363: si buf_ir[ini + i] == '.' && buf_ir[ini + i + 1] == 'L':
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2347
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2346
    ; L4364: si (i + 6) < len && buf_ir[ini + i + 2] == 'r' && buf_ir[ini + i + 3] == 'e' && buf_ir[ini + i + 4] 
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2350
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2350:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2351
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2351:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2352
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2352:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2353
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2353:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2349
    ; L4365: retornar -ir_parse_num(ini, len, i + 6);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    add rax, 6
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_parse_num
    neg rax
    jmp .Lret_2342
.L2349:
    ; L4366: si buf_ir[ini + i + 2] >= '0' && buf_ir[ini + i + 2] <= '9':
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
    jz .L2356
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2356:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2355
    ; L4367: retornar ir_parse_num(ini, len, i + 2);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    add rax, 2
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_parse_num
    jmp .Lret_2342
.L2355:
    jmp .L2345
.L2346:
.L2345:
    ; L4368: i += 1;
    add r14, 1
    jmp .L2343
.L2344:
    ; L4369: retornar 0;
    mov rax, 0
.Lret_2342:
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
    sub rsp, 192
    mov r12, rdi
    ; L4372: variable fn_len: ent64 = emisor_asm.pos() - fn_ini;
    call hu_m4_pos
    sub rax, r12
    mov r13, rax
    ; L4373: si fn_len <= 0 || fn_len >= 2097140 || (opt_activo == 0 && ver_ir == 0):
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2360
    mov rax, r13
    cmp rax, 2097140
    setge al
    movzx rax, al
.L2360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2361
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2362
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2362:
    test rax, rax
    setne al
    movzx rax, al
.L2361:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2359
    ; L4374: retornar;
    jmp .Lret_2357
.L2359:
    ; L4375: variable asm_ptr: puntero carac = emisor_asm.datos();
    call hu_m4_datos
    mov r14, rax
    ; L4376: variable k: ent64 = 0;
    mov r15, 0
    ; L4377: mientras k < fn_len:
.L2363:
    cmp r15, r13
    jge .L2364
    ; L4378: buf_ir[k] = asm_ptr[fn_ini + k];
    mov rax, r15
    push rax
    mov rax, r12
    add rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    ; L4379: k += 1;
    add r15, 1
    jmp .L2363
.L2364:
    ; L4380: num_ir = 0;
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    ; L4381: variable pos: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4382: mientras pos < fn_len:
.L2365:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2366
    ; L4383: variable l_ini: ent64 = pos;
    mov rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L4384: mientras pos < fn_len && buf_ir[pos] != '\n':
.L2367:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2369
    mov rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2369:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2368
    ; L4385: pos += 1;
    add qword [rbp - 8], 1
    jmp .L2367
.L2368:
    ; L4386: variable l_len: ent64 = pos - l_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 16]
    mov [rbp - 24], rax
    ; L4387: si pos < fn_len && buf_ir[pos] == '\n':
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2372
    mov rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2372:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2371
    ; L4388: pos += 1;
    add qword [rbp - 8], 1
    jmp .L2370
.L2371:
.L2370:
    ; L4389: si l_len > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L2374
    ; L4390: si num_ir >= 32760:
    mov rax, [rel glob_num_ir]
    cmp rax, 32760
    jl .L2376
    ; L4391: retornar;
    jmp .Lret_2357
.L2376:
    ; L4392: variable op: ent64 = 5;
    mov rax, 5
    mov [rbp - 32], rax
    ; L4393: variable etq: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4394: si ir_es_prefijo(l_ini, l_len, ";") || ir_es_prefijo(l_ini, l_len, "    ;"):
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_698]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2379
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_699]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2379:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2378
    ; L4395: op = 7;
    mov rax, 7
    mov qword [rbp - 32], rax
    jmp .L2377
.L2378:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_700]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2381
    mov rax, [rbp - 16]
    add rax, [rbp - 24]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2381:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2380
    ; L4397: op = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    ; L4398: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    jmp .L2377
.L2380:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_701]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2382
    ; L4400: op = 2;
    mov rax, 2
    mov qword [rbp - 32], rax
    ; L4401: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    jmp .L2377
.L2382:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_702]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2383
    ; L4403: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    ; L4404: si etq != 0:
    mov rax, [rbp - 40]
    cmp rax, 0
    je .L2385
    ; L4405: op = 3;
    mov rax, 3
    mov qword [rbp - 32], rax
    jmp .L2384
.L2385:
.L2384:
    jmp .L2377
.L2383:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_703]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jz .L2386
    ; L4407: op = 4;
    mov rax, 4
    mov qword [rbp - 32], rax
    jmp .L2377
.L2386:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_704]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2388
    mov rax, [rbp - 16]
    add rax, [rbp - 24]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2388:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2387
    ; L4409: op = 6;
    mov rax, 6
    mov qword [rbp - 32], rax
    jmp .L2377
.L2387:
.L2377:
    ; L4410: ir_op[num_ir] = op;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4411: ir_ini[num_ir] = l_ini;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4412: ir_len[num_ir] = l_len;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4413: ir_etq[num_ir] = etq;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4414: ir_vivo[num_ir] = 1;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4415: num_ir += 1;
    add qword [rel glob_num_ir], 1
    jmp .L2373
.L2374:
.L2373:
    jmp .L2365
.L2366:
    ; L4417: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2390
    ; L4418: variable cambio: ent64 = 1;
    mov rax, 1
    mov [rbp - 48], rax
    ; L4419: mientras cambio == 1:
.L2391:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2392
    ; L4420: cambio = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4422: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4423: mientras i < num_ir:
.L2393:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2394
    ; L4424: si ir_vivo[i] == 1 && ir_op[i] == 2:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2397
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2396
    ; L4425: variable j: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 64], rax
    ; L4426: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2398:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2400
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2401
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2401:
    test rax, rax
    setne al
    movzx rax, al
.L2400:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2399
    ; L4427: j += 1;
    add qword [rbp - 64], 1
    jmp .L2398
.L2399:
    ; L4428: si j < num_ir && ir_op[j] == 1 && ir_etq[j] == ir_etq[i]:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2404
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2404:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2405
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2405:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2403
    ; L4429: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4430: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2402
.L2403:
.L2402:
    jmp .L2395
.L2396:
.L2395:
    ; L4431: i += 1;
    add qword [rbp - 56], 1
    jmp .L2393
.L2394:
    ; L4433: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4434: mientras i < num_ir:
.L2406:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2407
    ; L4435: si ir_vivo[i] == 1 && (ir_op[i] == 2 || ir_op[i] == 4):
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2410
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2411
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2411:
    test rax, rax
    setne al
    movzx rax, al
.L2410:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2409
    ; L4436: variable d: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 72], rax
    ; L4437: mientras d < num_ir:
.L2412:
    mov rax, [rbp - 72]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2413
    ; L4438: si ir_vivo[d] == 1:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2415
    ; L4439: si ir_op[d] == 1 || ir_op[d] == 6:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2418
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2418:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2417
    ; L4440: romper;
    jmp .L2413
.L2417:
    ; L4441: ir_vivo[d] = 0;
    mov rax, [rbp - 72]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4442: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2414
.L2415:
.L2414:
    ; L4443: d += 1;
    add qword [rbp - 72], 1
    jmp .L2412
.L2413:
    jmp .L2408
.L2409:
.L2408:
    ; L4444: i += 1;
    add qword [rbp - 56], 1
    jmp .L2406
.L2407:
    ; L4446: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4447: mientras i < num_ir:
.L2419:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2420
    ; L4448: si ir_vivo[i] == 1 && ir_op[i] == 1:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2423
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2423:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2422
    ; L4449: variable usada: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4450: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 88], rax
    ; L4451: mientras r < num_ir:
.L2424:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2425
    ; L4452: si ir_vivo[r] == 1 && (ir_op[r] == 2 || ir_op[r] == 3) && ir_etq[r] == ir_etq[i]:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2428
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2429
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2429:
    test rax, rax
    setne al
    movzx rax, al
.L2428:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2430
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_etq]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2430:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2427
    ; L4453: usada = 1;
    mov rax, 1
    mov qword [rbp - 80], rax
    ; L4454: romper;
    jmp .L2425
.L2427:
    ; L4455: r += 1;
    add qword [rbp - 88], 1
    jmp .L2424
.L2425:
    ; L4456: si usada == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L2432
    ; L4457: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4458: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2431
.L2432:
.L2431:
    jmp .L2421
.L2422:
.L2421:
    ; L4459: i += 1;
    add qword [rbp - 56], 1
    jmp .L2419
.L2420:
    ; L4461: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4462: mientras i < num_ir:
.L2433:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2434
    ; L4463: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2437
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2437:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2436
    ; L4464: variable j: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 96], rax
    ; L4465: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2438:
    mov rax, [rbp - 96]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2440
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2441
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2441:
    test rax, rax
    setne al
    movzx rax, al
.L2440:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2439
    ; L4466: j += 1;
    add qword [rbp - 96], 1
    jmp .L2438
.L2439:
    ; L4467: si j < num_ir && ir_op[j] == 5:
    mov rax, [rbp - 96]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2444
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2444:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2443
    ; L4468: variable li: ent64 = ir_ini[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4469: variable ll: ent64 = ir_len[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4470: variable ji: ent64 = ir_ini[j];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L4471: variable jl: ent64 = ir_len[j];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 128], rax
    ; L4473: si ir_igual(li, ll, "    push rax") && ir_igual(ji, jl, "    pop rax"):
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_705]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jz .L2447
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_706]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2447:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2446
    ; L4474: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4475: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4476: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L4477: i += 1;
    add qword [rbp - 56], 1
    ; L4478: continuar;
    jmp .L2433
.L2446:
    ; L4480: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov rax, r1") && ir_es_prefijo(ji, jl, "    mo
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2450
    mov rax, [rbp - 128]
    cmp rax, 16
    sete al
    movzx rax, al
.L2450:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2451
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_707]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2451:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2452
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_708]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2452:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2449
    ; L4481: si buf_ir[li + 15] == buf_ir[ji + 10] && buf_ir[ji + 11] == ',' && buf_ir[ji + 13] == 'r' && buf_ir[
    mov rax, [rbp - 104]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, [rbp - 120]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2455
    mov rax, [rbp - 120]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2456
    mov rax, [rbp - 120]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2457
    mov rax, [rbp - 120]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2457:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2458
    mov rax, [rbp - 120]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2458:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2454
    ; L4482: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4483: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L4484: i += 1;
    add qword [rbp - 56], 1
    ; L4485: continuar;
    jmp .L2433
.L2454:
    jmp .L2448
.L2449:
.L2448:
    ; L4487: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov r1") && ir_es_prefijo(ji, jl, "    mov rax
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2461
    mov rax, [rbp - 128]
    cmp rax, 16
    sete al
    movzx rax, al
.L2461:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2462
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_709]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2462:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2463
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_710]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2463:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2460
    ; L4488: si buf_ir[li + 10] == buf_ir[ji + 15] && buf_ir[li + 11] == ',' && buf_ir[li + 13] == 'r' && buf_ir[
    mov rax, [rbp - 104]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, [rbp - 120]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2466
    mov rax, [rbp - 104]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2466:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2467
    mov rax, [rbp - 104]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2467:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2468
    mov rax, [rbp - 104]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2468:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2469
    mov rax, [rbp - 104]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2469:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2465
    ; L4489: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4490: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L4491: i += 1;
    add qword [rbp - 56], 1
    ; L4492: continuar;
    jmp .L2433
.L2465:
    jmp .L2459
.L2460:
.L2459:
    ; L4494: si (ir_igual(ji, jl, "    mov rdi, rax") || ir_igual(ji, jl, "    mov rcx, rax")) && (ir_es_prefijo(
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_711]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jnz .L2472
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_712]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2472:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2473
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_713]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2474
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_714]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2474:
    test rax, rax
    setne al
    movzx rax, al
.L2473:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2471
    ; L4495: variable c: ent64 = j + 1;
    mov rax, [rbp - 96]
    add rax, 1
    mov [rbp - 136], rax
    ; L4496: mientras c < num_ir && (ir_vivo[c] == 0 || ir_op[c] == 7):
.L2475:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2477
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2478
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2478:
    test rax, rax
    setne al
    movzx rax, al
.L2477:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2476
    ; L4497: c += 1;
    add qword [rbp - 136], 1
    jmp .L2475
.L2476:
    ; L4498: si c < num_ir && ir_op[c] == 5 && ir_es_prefijo(ir_ini[c], ir_len[c], "    call "):
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2481
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2481:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2482
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_715]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2482:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2480
    ; L4499: buf_ir[li + 8] = buf_ir[ji + 8];
    mov rax, [rbp - 104]
    add rax, 8
    push rax
    mov rax, [rbp - 120]
    add rax, 8
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    ; L4500: buf_ir[li + 9] = buf_ir[ji + 9];
    mov rax, [rbp - 104]
    add rax, 9
    push rax
    mov rax, [rbp - 120]
    add rax, 9
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    ; L4501: buf_ir[li + 10] = buf_ir[ji + 10];
    mov rax, [rbp - 104]
    add rax, 10
    push rax
    mov rax, [rbp - 120]
    add rax, 10
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    ; L4502: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4503: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2479
.L2480:
.L2479:
    jmp .L2470
.L2471:
.L2470:
    jmp .L2442
.L2443:
.L2442:
    jmp .L2435
.L2436:
.L2435:
    ; L4505: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2485
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2485:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2484
    ; L4506: variable ni: ent64 = ir_ini[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L4507: variable nl: ent64 = ir_len[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 152], rax
    ; L4508: si ir_igual(ni, nl, "    add rax, 0") || ir_igual(ni, nl, "    sub rax, 0") || ir_igual(ni, nl, "   
    mov rax, [rbp - 144]
    push rax
    mov rax, [rbp - 152]
    push rax
    lea rax, [rel str_716]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jnz .L2488
    mov rax, [rbp - 144]
    push rax
    mov rax, [rbp - 152]
    push rax
    lea rax, [rel str_717]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2488:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2489
    mov rax, [rbp - 144]
    push rax
    mov rax, [rbp - 152]
    push rax
    lea rax, [rel str_718]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2489:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2487
    ; L4509: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4510: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2486
.L2487:
.L2486:
    jmp .L2483
.L2484:
.L2483:
    ; L4511: i += 1;
    add qword [rbp - 56], 1
    jmp .L2433
.L2434:
    jmp .L2391
.L2392:
    jmp .L2389
.L2390:
.L2389:
    ; L4513: si ver_ir == 1:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2491
    ; L4514: consola.escribir("; === IR ===\n");
    lea rdi, [rel str_719]
    call rt_consola_escribir
    ; L4515: variable vi: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L4516: mientras vi < num_ir:
.L2492:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2493
    ; L4517: si ir_vivo[vi] == 1:
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2495
    ; L4518: variable vo: ent64 = ir_op[vi];
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 168], rax
    ; L4519: si vo == 6:
    mov rax, [rbp - 168]
    cmp rax, 6
    jne .L2497
    ; L4520: consola.escribir("[HDR] ");
    lea rdi, [rel str_720]
    call rt_consola_escribir
    jmp .L2496
.L2497:
    mov rax, [rbp - 168]
    cmp rax, 1
    jne .L2498
    ; L4522: consola.escribir("[LAB] ");
    lea rdi, [rel str_721]
    call rt_consola_escribir
    jmp .L2496
.L2498:
    mov rax, [rbp - 168]
    cmp rax, 2
    jne .L2499
    ; L4524: consola.escribir("[JMP] ");
    lea rdi, [rel str_722]
    call rt_consola_escribir
    jmp .L2496
.L2499:
    mov rax, [rbp - 168]
    cmp rax, 3
    jne .L2500
    ; L4526: consola.escribir("[JCC] ");
    lea rdi, [rel str_723]
    call rt_consola_escribir
    jmp .L2496
.L2500:
    mov rax, [rbp - 168]
    cmp rax, 4
    jne .L2501
    ; L4528: consola.escribir("[RET] ");
    lea rdi, [rel str_724]
    call rt_consola_escribir
    jmp .L2496
.L2501:
    mov rax, [rbp - 168]
    cmp rax, 7
    jne .L2502
    ; L4530: consola.escribir("[COM] ");
    lea rdi, [rel str_725]
    call rt_consola_escribir
    jmp .L2496
.L2502:
    ; L4532: consola.escribir("[INS] ");
    lea rdi, [rel str_726]
    call rt_consola_escribir
.L2496:
    ; L4533: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 176], rax
    ; L4534: mientras p < ir_len[vi] && p < 254:
.L2503:
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2505
    mov rax, [rbp - 176]
    cmp rax, 254
    setl al
    movzx rax, al
.L2505:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2504
    ; L4535: msg_buf[p] = buf_ir[ir_ini[vi] + p];
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 176]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4536: p += 1;
    add qword [rbp - 176], 1
    jmp .L2503
.L2504:
    ; L4537: msg_buf[p] = '\0';
    mov rax, [rbp - 176]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4538: consola.escribir(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_consola_escribir
    ; L4539: consola.escribir("\n");
    lea rdi, [rel str_727]
    call rt_consola_escribir
    jmp .L2494
.L2495:
.L2494:
    ; L4540: vi += 1;
    add qword [rbp - 160], 1
    jmp .L2492
.L2493:
    jmp .L2490
.L2491:
.L2490:
    ; L4542: emisor_asm.poner_pos(fn_ini);
    mov rdi, r12
    call hu_m4_poner_pos
    ; L4543: variable oi: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L4544: mientras oi < num_ir:
.L2506:
    mov rax, [rbp - 184]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2507
    ; L4545: si ir_vivo[oi] == 1:
    mov rax, [rbp - 184]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2509
    ; L4546: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 192], rax
    ; L4547: mientras p < ir_len[oi]:
.L2510:
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 184]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2511
    ; L4548: em_carac(buf_ir[ir_ini[oi] + p]);
    mov rax, [rbp - 184]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 192]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    ; L4549: p += 1;
    add qword [rbp - 192], 1
    jmp .L2510
.L2511:
    ; L4550: em_nl();
    call hu_em_nl
    jmp .L2508
.L2509:
.L2508:
    ; L4551: oi += 1;
    add qword [rbp - 184], 1
    jmp .L2506
.L2507:
    ; L4552: em_nl();
    call hu_em_nl
.Lret_2357:
    add rsp, 192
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
    sub rsp, 144
    mov r12, rdi
    ; L4555: variable fn_ini_asm: ent64 = emisor_asm.pos();
    call hu_m4_pos
    mov r13, rax
    ; L4556: cur_mod = func_mod[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4557: idx_tok = func_tok_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L4558: avanzar();
    call hu_avanzar
    ; L4559: variable rec_s: ent64 = func_rec_est[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L4560: variable f_ini: ent64 = func_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4561: variable f_len: ent64 = func_len[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4562: si rec_s == -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2514
    ; L4563: avanzar();
    call hu_avanzar
    jmp .L2513
.L2514:
.L2513:
    ; L4565: fun_tipo = func_rtipo[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    ; L4566: num_loc = 0;
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    ; L4567: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4568: tam_pila = 0;
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    ; L4569: regs_usados = 0;
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    ; L4570: ult_linea_asm = 0;
    mov rax, 0
    mov qword [rel glob_ult_linea_asm], rax
    ; L4571: func_etq = nueva_etq();
    call hu_nueva_etq
    mov qword [rel glob_func_etq], rax
    ; L4574: variable est_pila: ent64 = preescanear_funcion(func_tok_ini[f_idx], func_tok_fin[f_idx]);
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
    pop rsi
    pop rdi
    call hu_preescanear_funcion
    mov [rbp - 16], rax
    ; L4575: variable n_regs_pres: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4576: variable usa_rbp: ent64 = 1;
    mov rax, 1
    mov [rbp - 32], rax
    ; L4577: variable reg_max_f: ent64 = 6;
    mov rax, 6
    mov [rbp - 40], rax
    ; L4578: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2516
    ; L4579: reg_max_f = 4;
    mov rax, 4
    mov qword [rbp - 40], rax
    jmp .L2515
.L2516:
.L2515:
    ; L4580: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2518
    ; L4581: n_regs_pres = est_regs_usados;
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    ; L4582: si est_pila == 0 && func_npar[f_idx] <= reg_max_f:
    mov rax, [rbp - 16]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2521
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, [rbp - 40]
    setle al
    movzx rax, al
.L2521:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2520
    ; L4583: usa_rbp = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2519
.L2520:
.L2519:
    jmp .L2517
.L2518:
.L2517:
    ; L4586: variable total_pushes: ent64 = usa_rbp + n_regs_pres;
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 48], rax
    ; L4587: variable pila_sub: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4588: si est_pila > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2523
    ; L4589: pila_sub = ((est_pila + 15) / 16) * 16;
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
    mov qword [rbp - 56], rax
    ; L4590: si (total_pushes % 2) == 0:
    mov rax, [rbp - 48]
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
    jne .L2525
    ; L4591: pila_sub += 8;
    add qword [rbp - 56], 8
    jmp .L2524
.L2525:
.L2524:
    jmp .L2522
.L2523:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2527
    mov rax, [rbp - 48]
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
.L2527:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2526
    ; L4593: pila_sub = 8;
    mov rax, 8
    mov qword [rbp - 56], rax
    jmp .L2522
.L2526:
.L2522:
    ; L4595: em_texto("global ");
    lea rdi, [rel str_728]
    call hu_em_texto
    ; L4596: si rec_s >= 0:
    cmp r14, 0
    jl .L2529
    ; L4597: em_texto("hu_");
    lea rdi, [rel str_729]
    call hu_em_texto
    ; L4598: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    ; L4599: em_texto("__");
    lea rdi, [rel str_730]
    call hu_em_texto
    ; L4600: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2528
.L2529:
    ; L4602: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2528:
    ; L4603: em_nl();
    call hu_em_nl
    ; L4604: si rec_s >= 0:
    cmp r14, 0
    jl .L2531
    ; L4605: em_texto("hu_");
    lea rdi, [rel str_731]
    call hu_em_texto
    ; L4606: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    ; L4607: em_texto("__");
    lea rdi, [rel str_732]
    call hu_em_texto
    ; L4608: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2530
.L2531:
    ; L4610: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2530:
    ; L4611: em_texto(":\n");
    lea rdi, [rel str_733]
    call hu_em_texto
    ; L4612: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2533
    ; L4613: em_texto("    push rbp\n");
    lea rdi, [rel str_734]
    call hu_em_texto
    jmp .L2532
.L2533:
.L2532:
    ; L4614: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2535
    ; L4615: em_texto("    push r12\n");
    lea rdi, [rel str_735]
    call hu_em_texto
    jmp .L2534
.L2535:
.L2534:
    ; L4616: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2537
    ; L4617: em_texto("    push r13\n");
    lea rdi, [rel str_736]
    call hu_em_texto
    jmp .L2536
.L2537:
.L2536:
    ; L4618: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2539
    ; L4619: em_texto("    push r14\n");
    lea rdi, [rel str_737]
    call hu_em_texto
    jmp .L2538
.L2539:
.L2538:
    ; L4620: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2541
    ; L4621: em_texto("    push r15\n");
    lea rdi, [rel str_738]
    call hu_em_texto
    jmp .L2540
.L2541:
.L2540:
    ; L4622: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2543
    ; L4623: em_texto("    mov rbp, rsp\n");
    lea rdi, [rel str_739]
    call hu_em_texto
    jmp .L2542
.L2543:
.L2542:
    ; L4624: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2545
    ; L4625: em_texto("    sub rsp, ");
    lea rdi, [rel str_740]
    call hu_em_texto
    ; L4626: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4627: em_nl();
    call hu_em_nl
    jmp .L2544
.L2545:
.L2544:
    ; L4629: variable p_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4630: si rec_s >= 0:
    cmp r14, 0
    jl .L2547
    ; L4631: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4632: esperar_nombre();
    call hu_esperar_nombre
    ; L4633: variable r_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4634: variable r_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L4635: avanzar();
    call hu_avanzar
    ; L4636: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4637: saltar_tipo();
    call hu_saltar_tipo
    ; L4638: variable r_off: ent64 = agregar_local_tam(r_ini, r_len, 8, 0);
    mov rax, [rbp - 72]
    push rax
    mov rax, [rbp - 80]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    mov [rbp - 88], rax
    ; L4639: variable r_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 96], rax
    ; L4640: si loc_reg[r_loc_i] > 0:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2549
    ; L4641: em_texto("    mov ");
    lea rdi, [rel str_741]
    call hu_em_texto
    ; L4642: em_reg(loc_reg[r_loc_i]);
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4643: em_texto(", ");
    lea rdi, [rel str_742]
    call hu_em_texto
    jmp .L2548
.L2549:
    ; L4645: em_texto("    mov [rbp - ");
    lea rdi, [rel str_743]
    call hu_em_texto
    ; L4646: em_ent(r_off);
    mov rdi, [rbp - 88]
    call hu_em_ent
    ; L4647: em_texto("], ");
    lea rdi, [rel str_744]
    call hu_em_texto
.L2548:
    ; L4648: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2551
    ; L4649: em_texto("rcx\n");
    lea rdi, [rel str_745]
    call hu_em_texto
    jmp .L2550
.L2551:
    ; L4651: em_texto("rdi\n");
    lea rdi, [rel str_746]
    call hu_em_texto
.L2550:
    ; L4652: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4653: avanzar();
    call hu_avanzar
    ; L4654: p_idx = 1;
    mov rax, 1
    mov qword [rbp - 64], rax
    jmp .L2546
.L2547:
.L2546:
    ; L4656: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4657: mientras tt() != 53 && tt() != 0:
.L2552:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2554
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2554:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2553
    ; L4658: esperar_nombre();
    call hu_esperar_nombre
    ; L4659: variable p_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4660: variable p_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4661: avanzar();
    call hu_avanzar
    ; L4662: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4663: saltar_tipo();
    call hu_saltar_tipo
    ; L4664: variable p_off: ent64 = agregar_local_tam(p_ini, p_len, 8, 0);
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    mov rax, 8
    push rax
    mov rax, 0
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_agregar_local_tam
    mov [rbp - 120], rax
    ; L4665: variable p_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 128], rax
    ; L4666: si p_idx >= reg_max_f:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 40]
    jl .L2556
    ; L4667: variable off_arg: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4668: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2558
    ; L4669: off_arg = (6 + n_regs_pres + (p_idx - 4)) * 8;
    mov rax, 6
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 4
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
    jmp .L2557
.L2558:
    ; L4671: off_arg = (2 + n_regs_pres + (p_idx - 6)) * 8;
    mov rax, 2
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 6
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
.L2557:
    ; L4672: em_texto("    mov rax, [rbp + ");
    lea rdi, [rel str_747]
    call hu_em_texto
    ; L4673: em_ent(off_arg);
    mov rdi, [rbp - 136]
    call hu_em_ent
    ; L4674: em_texto("]\n");
    lea rdi, [rel str_748]
    call hu_em_texto
    ; L4675: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2560
    ; L4676: em_texto("    mov ");
    lea rdi, [rel str_749]
    call hu_em_texto
    ; L4677: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4678: em_texto(", rax\n");
    lea rdi, [rel str_750]
    call hu_em_texto
    jmp .L2559
.L2560:
    ; L4680: em_texto("    mov [rbp - ");
    lea rdi, [rel str_751]
    call hu_em_texto
    ; L4681: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4682: em_texto("], rax\n");
    lea rdi, [rel str_752]
    call hu_em_texto
.L2559:
    jmp .L2555
.L2556:
    ; L4684: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2562
    ; L4685: em_texto("    mov ");
    lea rdi, [rel str_753]
    call hu_em_texto
    ; L4686: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4687: em_texto(", ");
    lea rdi, [rel str_754]
    call hu_em_texto
    jmp .L2561
.L2562:
    ; L4689: em_texto("    mov [rbp - ");
    lea rdi, [rel str_755]
    call hu_em_texto
    ; L4690: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4691: em_texto("], ");
    lea rdi, [rel str_756]
    call hu_em_texto
.L2561:
    ; L4692: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2564
    ; L4693: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2566
    ; L4694: em_texto("rcx\n");
    lea rdi, [rel str_757]
    call hu_em_texto
    jmp .L2565
.L2566:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2567
    ; L4696: em_texto("rdx\n");
    lea rdi, [rel str_758]
    call hu_em_texto
    jmp .L2565
.L2567:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2568
    ; L4698: em_texto("r8\n");
    lea rdi, [rel str_759]
    call hu_em_texto
    jmp .L2565
.L2568:
    ; L4700: em_texto("r9\n");
    lea rdi, [rel str_760]
    call hu_em_texto
.L2565:
    jmp .L2563
.L2564:
    ; L4702: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2570
    ; L4703: em_texto("rdi\n");
    lea rdi, [rel str_761]
    call hu_em_texto
    jmp .L2569
.L2570:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2571
    ; L4705: em_texto("rsi\n");
    lea rdi, [rel str_762]
    call hu_em_texto
    jmp .L2569
.L2571:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2572
    ; L4707: em_texto("rdx\n");
    lea rdi, [rel str_763]
    call hu_em_texto
    jmp .L2569
.L2572:
    mov rax, [rbp - 64]
    cmp rax, 3
    jne .L2573
    ; L4709: em_texto("rcx\n");
    lea rdi, [rel str_764]
    call hu_em_texto
    jmp .L2569
.L2573:
    mov rax, [rbp - 64]
    cmp rax, 4
    jne .L2574
    ; L4711: em_texto("r8\n");
    lea rdi, [rel str_765]
    call hu_em_texto
    jmp .L2569
.L2574:
    ; L4713: em_texto("r9\n");
    lea rdi, [rel str_766]
    call hu_em_texto
.L2569:
.L2563:
.L2555:
    ; L4714: p_idx += 1;
    add qword [rbp - 64], 1
    ; L4715: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L2576
    ; L4716: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L2575
.L2576:
.L2575:
    jmp .L2552
.L2553:
    ; L4717: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4719: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L2578
    ; L4720: avanzar();
    call hu_avanzar
    ; L4721: saltar_tipo();
    call hu_saltar_tipo
    jmp .L2577
.L2578:
.L2577:
    ; L4722: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4723: parse_bloque();
    call hu_parse_bloque
    ; L4725: em_texto(".Lret_");
    lea rdi, [rel str_767]
    call hu_em_texto
    ; L4726: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L4727: em_texto(":\n");
    lea rdi, [rel str_768]
    call hu_em_texto
    ; L4728: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2580
    ; L4729: em_texto("    add rsp, ");
    lea rdi, [rel str_769]
    call hu_em_texto
    ; L4730: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4731: em_nl();
    call hu_em_nl
    jmp .L2579
.L2580:
.L2579:
    ; L4732: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2582
    ; L4733: em_texto("    pop r15\n");
    lea rdi, [rel str_770]
    call hu_em_texto
    jmp .L2581
.L2582:
.L2581:
    ; L4734: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2584
    ; L4735: em_texto("    pop r14\n");
    lea rdi, [rel str_771]
    call hu_em_texto
    jmp .L2583
.L2584:
.L2583:
    ; L4736: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2586
    ; L4737: em_texto("    pop r13\n");
    lea rdi, [rel str_772]
    call hu_em_texto
    jmp .L2585
.L2586:
.L2585:
    ; L4738: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2588
    ; L4739: em_texto("    pop r12\n");
    lea rdi, [rel str_773]
    call hu_em_texto
    jmp .L2587
.L2588:
.L2587:
    ; L4740: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2590
    ; L4741: em_texto("    pop rbp\n");
    lea rdi, [rel str_774]
    call hu_em_texto
    jmp .L2589
.L2590:
.L2589:
    ; L4742: em_texto("    ret\n\n");
    lea rdi, [rel str_775]
    call hu_em_texto
    ; L4743: optimizar_funcion_ir(fn_ini_asm);
    mov rdi, r13
    call hu_optimizar_funcion_ir
    ; L4744: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    add rsp, 144
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_emitir_runtime_mate
hu_emitir_runtime_mate:
    sub rsp, 8
    ; L4748: si usa_pot_ent == 1:
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2593
    ; L4749: em_texto("rt_mate_potencia_ent:\n    mov rdx, rax\n    mov rax, 1\n    test rcx, rcx\n    js .neg_pe
    lea rdi, [rel str_776]
    call hu_em_texto
    jmp .L2592
.L2593:
.L2592:
    ; L4750: si usa_pot == 1:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2595
    ; L4751: em_texto("rt_mate_potencia:\n    sub rsp, 40\n    xor ecx, ecx\n    xorpd xmm2, xmm2\n    ucomisd xm
    lea rdi, [rel str_777]
    call hu_em_texto
    jmp .L2594
.L2595:
.L2594:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    ; L4754: si (usa_mem & 9) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2598
    ; L4755: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2600
    ; L4756: em_texto("extern VirtualAlloc\nrt_mem_pide:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    s
    lea rdi, [rel str_778]
    call hu_em_texto
    jmp .L2599
.L2600:
    ; L4758: em_texto("rt_mem_pide:\n    push rdi\n    push rsi\n    mov rsi, rax\n    xor edi, edi\n    mov edx,
    lea rdi, [rel str_779]
    call hu_em_texto
.L2599:
    jmp .L2597
.L2598:
.L2597:
    ; L4759: si (usa_mem & 20) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2602
    ; L4760: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2604
    ; L4761: em_texto("extern VirtualFree\nrt_mem_suelta:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    
    lea rdi, [rel str_780]
    call hu_em_texto
    jmp .L2603
.L2604:
    ; L4763: em_texto("rt_mem_suelta:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov ea
    lea rdi, [rel str_781]
    call hu_em_texto
.L2603:
    jmp .L2601
.L2602:
.L2601:
    ; L4764: si (usa_mem & 1) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2606
    ; L4765: em_texto("rt_mem_creaarena:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_ca\n    add r
    lea rdi, [rel str_782]
    call hu_em_texto
    jmp .L2605
.L2606:
.L2605:
    ; L4766: si (usa_mem & 2) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2608
    ; L4767: em_texto("rt_mem_damebytes:\n    test rax, rax\n    jz .fin_db\n    mov rdx, [rax]\n    mov r8, [rax
    lea rdi, [rel str_783]
    call hu_em_texto
    jmp .L2607
.L2608:
.L2607:
    ; L4768: si (usa_mem & 4) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2610
    ; L4769: em_texto("rt_mem_terminaarena:\n    test rax, rax\n    jz .fin_ta\n    mov rcx, [rax + 8]\n    jmp r
    lea rdi, [rel str_784]
    call hu_em_texto
    jmp .L2609
.L2610:
.L2609:
    ; L4770: si (usa_mem & 8) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2612
    ; L4771: em_texto("rt_mem_damebloque:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_dq\n    add 
    lea rdi, [rel str_785]
    call hu_em_texto
    jmp .L2611
.L2612:
.L2611:
    ; L4772: si (usa_mem & 16) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2614
    ; L4773: em_texto("rt_mem_adiosbloque:\n    test rax, rax\n    jz .fin_ab\n    sub rax, 16\n    mov rcx, [rax
    lea rdi, [rel str_786]
    call hu_em_texto
    jmp .L2613
.L2614:
.L2613:
    ; L4774: si (usa_mem & 24) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2616
    ; L4775: em_texto("section .bss\n    alignb 8\n    rt_libres: resq 8\n    rt_trozo_pos: resq 1\n    rt_trozo_
    lea rdi, [rel str_787]
    call hu_em_texto
    jmp .L2615
.L2616:
.L2615:
    ; L4776: si (usa_mem & 32) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2618
    ; L4777: em_texto("rt_mem_copialoya:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov
    lea rdi, [rel str_788]
    call hu_em_texto
    jmp .L2617
.L2618:
.L2617:
    ; L4778: si (usa_mem & 64) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2620
    ; L4779: em_texto("rt_mem_llenaloya:\n    push rdi\n    mov rdi, rax\n    mov rax, rcx\n    mov rcx, rdx\n   
    lea rdi, [rel str_789]
    call hu_em_texto
    jmp .L2619
.L2620:
.L2619:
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
    ; L4782: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2623
    ; L4783: variable usa_win_out: ent64 = 0;
    mov r12, 0
    ; L4784: variable usa_win_in: ent64 = 0;
    mov r13, 0
    ; L4785: si usa_esc == 1 || usa_esc_ent == 1 || usa_esc_nat == 1 || usa_esc_real == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2626
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2626:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2627
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2627:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2628
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2628:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2625
    ; L4786: usa_win_out = 1;
    mov rax, 1
    mov r12, rax
    ; L4787: em_texto("extern SetConsoleOutputCP\n");
    lea rdi, [rel str_790]
    call hu_em_texto
    jmp .L2624
.L2625:
.L2624:
    ; L4788: si usa_llin == 1 || usa_lcar == 1 || usa_lent == 1 || usa_lreal == 1 || usa_tecla == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2631
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2631:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2632
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2633
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2633:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2634
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2634:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2630
    ; L4789: usa_win_in = 1;
    mov rax, 1
    mov r13, rax
    ; L4790: em_texto("extern SetConsoleCP\n");
    lea rdi, [rel str_791]
    call hu_em_texto
    jmp .L2629
.L2630:
.L2629:
    ; L4791: em_texto("global mainCRTStartup\nmainCRTStartup:\n    sub rsp, 40\n");
    lea rdi, [rel str_792]
    call hu_em_texto
    ; L4792: si usa_win_out == 1:
    cmp r12, 1
    jne .L2636
    ; L4793: em_texto("    mov ecx, 65001\n    call SetConsoleOutputCP\n");
    lea rdi, [rel str_793]
    call hu_em_texto
    jmp .L2635
.L2636:
.L2635:
    ; L4794: si usa_win_in == 1:
    cmp r13, 1
    jne .L2638
    ; L4795: em_texto("    mov ecx, 65001\n    call SetConsoleCP\n");
    lea rdi, [rel str_794]
    call hu_em_texto
    jmp .L2637
.L2638:
.L2637:
    ; L4796: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2640
    ; L4797: em_texto("    call rt_init_args_win\n");
    lea rdi, [rel str_795]
    call hu_em_texto
    jmp .L2639
.L2640:
.L2639:
    ; L4798: em_texto("    call hu_principal\n    mov ecx, eax\n    call ExitProcess\n\n");
    lea rdi, [rel str_796]
    call hu_em_texto
    jmp .L2622
.L2623:
    ; L4800: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2642
    ; L4801: em_texto("global _start\n_start:\n    mov rax, [rsp]\n    mov [rel rt_argc], rax\n    lea rax, [rsp 
    lea rdi, [rel str_797]
    call hu_em_texto
    ; L4802: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2644
    ; L4803: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_798]
    call hu_em_texto
    jmp .L2643
.L2644:
.L2643:
    ; L4804: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_799]
    call hu_em_texto
    jmp .L2641
.L2642:
    ; L4806: em_texto("global _start\n_start:\n    call hu_principal\n");
    lea rdi, [rel str_800]
    call hu_em_texto
    ; L4807: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2646
    ; L4808: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_801]
    call hu_em_texto
    jmp .L2645
.L2646:
.L2645:
    ; L4809: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_802]
    call hu_em_texto
.L2641:
.L2622:
    ; L4811: emitir_runtime_mate();
    call hu_emitir_runtime_mate
    ; L4812: emitir_runtime_memoria();
    call hu_emitir_runtime_memoria
    ; L4814: si usa_esc == 1 || usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2649
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2649:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2648
    ; L4815: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2651
    ; L4816: em_texto("rt_consola_escribir:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n 
    lea rdi, [rel str_803]
    call hu_em_texto
    jmp .L2650
.L2651:
    ; L4818: em_texto("rt_consola_escribir:\n    xor rdx, rdx\n.ll:\n    cmp byte [rdi + rdx], 0\n    je .el\n   
    lea rdi, [rel str_804]
    call hu_em_texto
.L2650:
    jmp .L2647
.L2648:
.L2647:
    ; L4820: si usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2653
    ; L4821: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2655
    ; L4822: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_805]
    call hu_em_texto
    jmp .L2654
.L2655:
    ; L4824: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_806]
    call hu_em_texto
.L2654:
    jmp .L2652
.L2653:
.L2652:
    ; L4826: si usa_esc_nat == 1:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2657
    ; L4827: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2659
    ; L4828: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_807]
    call hu_em_texto
    jmp .L2658
.L2659:
    ; L4830: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_808]
    call hu_em_texto
.L2658:
    jmp .L2656
.L2657:
.L2656:
    ; L4832: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2661
    ; L4833: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2663
    ; L4834: em_texto("rt_init_args_win:\n    push rbx\n    push r12\n    sub rsp, 40\n    call GetCommandLineA\n
    lea rdi, [rel str_809]
    call hu_em_texto
    ; L4835: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_810]
    call hu_em_texto
    jmp .L2662
.L2663:
    ; L4837: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_811]
    call hu_em_texto
.L2662:
    jmp .L2660
.L2661:
.L2660:
    ; L4839: si usa_arch_leelo == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2665
    ; L4840: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2667
    ; L4841: em_texto("rt_arch_leelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n    cal
    lea rdi, [rel str_812]
    call hu_em_texto
    jmp .L2666
.L2667:
    ; L4843: em_texto("rt_arch_leelo:\n    push rbx\n    mov rax, 2\n    xor rsi, rsi\n    xor rdx, rdx\n    sysc
    lea rdi, [rel str_813]
    call hu_em_texto
.L2666:
    jmp .L2664
.L2665:
.L2664:
    ; L4845: si usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2669
    ; L4846: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2671
    ; L4847: em_texto("rt_arch_escribelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n   
    lea rdi, [rel str_814]
    call hu_em_texto
    jmp .L2670
.L2671:
    ; L4849: em_texto("rt_arch_escribelo:\n    push rbx\n    push r12\n    mov r12, rsi\n    mov rax, 2\n    mov 
    lea rdi, [rel str_815]
    call hu_em_texto
.L2670:
    jmp .L2668
.L2669:
.L2668:
    ; L4851: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2673
    ; L4852: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2675
    ; L4853: em_texto("extern GetFileType\nextern PeekNamedPipe\nextern GetNumberOfConsoleInputEvents\nextern Rea
    lea rdi, [rel str_816]
    call hu_em_texto
    jmp .L2674
.L2675:
    ; L4855: em_texto("rt_consola_tecla:\n    cmp qword [rel rt_tty_estado], 0\n    jne .listo_tl\n    call rt_tt
    lea rdi, [rel str_817]
    call hu_em_texto
.L2674:
    jmp .L2672
.L2673:
.L2672:
    ; L4857: si usa_dormir == 1:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2677
    ; L4858: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2679
    ; L4859: em_texto("extern Sleep\nrt_sis_dormir_ms:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub
    lea rdi, [rel str_818]
    call hu_em_texto
    jmp .L2678
.L2679:
    ; L4861: em_texto("rt_sis_dormir_ms:\n    test rdi, rdi\n    jle .fin_dl\n    mov rax, rdi\n    xor rdx, rdx
    lea rdi, [rel str_819]
    call hu_em_texto
.L2678:
    jmp .L2676
.L2677:
.L2676:
    ; L4863: si usa_quees == 1:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2681
    ; L4864: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2683
    ; L4865: em_texto("extern GetEnvironmentVariableA\nrt_sis_quees:\n    push rbp\n    mov rbp, rsp\n    push rb
    lea rdi, [rel str_820]
    call hu_em_texto
    jmp .L2682
.L2683:
    ; L4867: em_texto("rt_sis_quees:\n    mov rax, [rel rt_argc]\n    mov rsi, [rel rt_argv]\n    lea rsi, [rsi +
    lea rdi, [rel str_821]
    call hu_em_texto
.L2682:
    jmp .L2680
.L2681:
.L2680:
    ; L4869: si usa_term == 1:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2685
    ; L4870: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2687
    ; L4871: em_texto("rt_sis_terminalo:\n    and rsp, -16\n    sub rsp, 32\n    call ExitProcess\n\n");
    lea rdi, [rel str_822]
    call hu_em_texto
    jmp .L2686
.L2687:
    ; L4873: em_texto("rt_sis_terminalo:\n");
    lea rdi, [rel str_823]
    call hu_em_texto
    ; L4874: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2689
    ; L4875: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_824]
    call hu_em_texto
    jmp .L2688
.L2689:
.L2688:
    ; L4876: em_texto("    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_825]
    call hu_em_texto
.L2686:
    jmp .L2684
.L2685:
.L2684:
    ; L4878: si usa_esc_real == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2691
    ; L4879: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2693
    ; L4880: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_826]
    call hu_em_texto
    jmp .L2692
.L2693:
    ; L4882: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_827]
    call hu_em_texto
.L2692:
    jmp .L2690
.L2691:
.L2690:
    ; L4884: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2695
    ; L4885: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2697
    ; L4886: em_texto("rt_consola_leer_linea:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_828]
    call hu_em_texto
    jmp .L2696
.L2697:
    ; L4889: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2699
    ; L4890: em_texto("rt_consola_leer_linea:\n    call rt_tty_restaurar\n    jmp rt_consola_leer_linea_i\n\nrt_c
    lea rdi, [rel str_829]
    call hu_em_texto
    jmp .L2698
.L2699:
    ; L4892: em_texto("rt_consola_leer_linea:\n");
    lea rdi, [rel str_830]
    call hu_em_texto
.L2698:
    ; L4893: em_texto("    push rbx\n    push r12\n    sub rsp, 16\n    mov rbx, [rel rt_pos_in]\n    cmp rbx, 76
    lea rdi, [rel str_831]
    call hu_em_texto
.L2696:
    jmp .L2694
.L2695:
.L2694:
    ; L4895: si usa_lcar == 1:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2701
    ; L4896: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2703
    ; L4897: em_texto("rt_consola_leer_carac:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_832]
    call hu_em_texto
    jmp .L2702
.L2703:
    ; L4899: em_texto("rt_consola_leer_carac:\n");
    lea rdi, [rel str_833]
    call hu_em_texto
    ; L4900: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2705
    ; L4901: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_834]
    call hu_em_texto
    jmp .L2704
.L2705:
.L2704:
    ; L4902: em_texto("    sub rsp, 16\n    xor rax, rax\n    xor rdi, rdi\n    mov rsi, rsp\n    mov rdx, 1\n   
    lea rdi, [rel str_835]
    call hu_em_texto
.L2702:
    jmp .L2700
.L2701:
.L2700:
    ; L4904: si usa_lent == 1:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2707
    ; L4905: em_texto("rt_consola_leer_ent:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n 
    lea rdi, [rel str_836]
    call hu_em_texto
    jmp .L2706
.L2707:
.L2706:
    ; L4906: si usa_lreal == 1:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2709
    ; L4907: em_texto("rt_consola_leer_real:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n
    lea rdi, [rel str_837]
    call hu_em_texto
    jmp .L2708
.L2709:
.L2708:
    ; L4909: si usa_esc_real == 1 || usa_lreal == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2712
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2712:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2711
    ; L4910: em_texto("\nsection .rodata\n    align 16\n    rt_f_neg_mask: dq 0x8000000000000000, 0\n    rt_f_1e6
    lea rdi, [rel str_838]
    call hu_em_texto
    jmp .L2710
.L2711:
.L2710:
    ; L4912: si num_cte > 0:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2714
    ; L4913: em_texto("\nsection .rodata\n    align 8\n");
    lea rdi, [rel str_839]
    call hu_em_texto
    ; L4914: variable c: ent64 = 0;
    mov r14, 0
    ; L4915: mientras c < num_cte:
.L2715:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2716
    ; L4916: em_texto("    flt_");
    lea rdi, [rel str_840]
    call hu_em_texto
    ; L4917: em_ent(c);
    mov rdi, r14
    call hu_em_ent
    ; L4918: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2718
    ; L4919: em_texto(": dd ");
    lea rdi, [rel str_841]
    call hu_em_texto
    jmp .L2717
.L2718:
    ; L4921: em_texto(": dq ");
    lea rdi, [rel str_842]
    call hu_em_texto
.L2717:
    ; L4922: si cte_len[c] > 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2720
    ; L4923: em_rango(cte_ini[c], cte_len[c]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2719
.L2720:
    ; L4925: em_ent(cte_val[c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4926: em_texto(".0");
    lea rdi, [rel str_843]
    call hu_em_texto
.L2719:
    ; L4927: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2722
    ; L4928: em_texto(", 0");
    lea rdi, [rel str_844]
    call hu_em_texto
    jmp .L2721
.L2722:
.L2721:
    ; L4929: em_nl();
    call hu_em_nl
    ; L4930: c += 1;
    add r14, 1
    jmp .L2715
.L2716:
    jmp .L2713
.L2714:
.L2713:
    ; L4932: si num_cad > 0:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2724
    ; L4933: em_texto("\nsection .rodata\n");
    lea rdi, [rel str_845]
    call hu_em_texto
    ; L4934: variable i: ent64 = 0;
    mov r15, 0
    ; L4935: mientras i < num_cad:
.L2725:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2726
    ; L4936: em_texto("    str_");
    lea rdi, [rel str_846]
    call hu_em_texto
    ; L4937: em_ent(i);
    mov rdi, r15
    call hu_em_ent
    ; L4938: em_texto(": db ");
    lea rdi, [rel str_847]
    call hu_em_texto
    ; L4939: variable j: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4940: variable ini: ent64 = cad_ini[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L4941: variable len: ent64 = cad_len[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L4942: mientras j < len:
.L2727:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2728
    ; L4943: variable b: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L4944: si b == '\\' && (j + 1) < len:
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2731
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2730
    ; L4945: j += 1;
    add qword [rbp - 8], 1
    ; L4946: variable esc: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    ; L4947: si esc == 'n':
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2733
    ; L4948: em_ent(10);
    mov rdi, 10
    call hu_em_ent
    jmp .L2732
.L2733:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2734
    ; L4950: em_ent(9);
    mov rdi, 9
    call hu_em_ent
    jmp .L2732
.L2734:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2735
    ; L4952: em_ent(0);
    mov rdi, 0
    call hu_em_ent
    jmp .L2732
.L2735:
    ; L4954: em_ent(ent64(esc));
    movzx eax, byte [rbp - 40]
    mov rdi, rax
    call hu_em_ent
.L2732:
    jmp .L2729
.L2730:
    ; L4956: em_ent(ent64(b));
    movzx eax, byte [rbp - 32]
    mov rdi, rax
    call hu_em_ent
.L2729:
    ; L4957: em_texto(", ");
    lea rdi, [rel str_848]
    call hu_em_texto
    ; L4958: j += 1;
    add qword [rbp - 8], 1
    jmp .L2727
.L2728:
    ; L4959: em_texto("0\n");
    lea rdi, [rel str_849]
    call hu_em_texto
    ; L4960: i += 1;
    add r15, 1
    jmp .L2725
.L2726:
    jmp .L2723
.L2724:
.L2723:
    ; L4962: variable hay_data: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4963: variable hay_bss: ent64 = usa_sis_args + usa_arch_leelo + usa_arch_esc + usa_llin;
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
    ; L4964: variable g: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4965: mientras g < num_glob:
.L2736:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2737
    ; L4966: si glob_usada[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2739
    ; L4967: si glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2742
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2742:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2741
    ; L4968: hay_data = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2740
.L2741:
    ; L4970: hay_bss += 1;
    add qword [rbp - 56], 1
.L2740:
    jmp .L2738
.L2739:
.L2738:
    ; L4971: g += 1;
    add qword [rbp - 64], 1
    jmp .L2736
.L2737:
    ; L4973: si hay_data == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2744
    ; L4974: em_texto("\nsection .data\n");
    lea rdi, [rel str_850]
    call hu_em_texto
    ; L4975: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4976: mientras g < num_glob:
.L2745:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2746
    ; L4977: si glob_usada[g] == 1 && glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2749
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2750
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2750:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2748
    ; L4978: em_texto("    ");
    lea rdi, [rel str_851]
    call hu_em_texto
    ; L4979: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L4980: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2752
    ; L4981: em_texto(": dd ");
    lea rdi, [rel str_852]
    call hu_em_texto
    jmp .L2751
.L2752:
    ; L4983: em_texto(": dq ");
    lea rdi, [rel str_853]
    call hu_em_texto
.L2751:
    ; L4984: si es_flotante(glob_tipo[g]) == 0:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    jne .L2754
    ; L4985: em_ent(glob_val[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L2753
.L2754:
    ; L4987: si glob_fneg[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2756
    ; L4988: em_texto("-");
    lea rdi, [rel str_854]
    call hu_em_texto
    jmp .L2755
.L2756:
.L2755:
    ; L4989: variable ft: ent64 = glob_ftok[g];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4990: si ft == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2758
    ; L4991: em_texto("0.0");
    lea rdi, [rel str_855]
    call hu_em_texto
    jmp .L2757
.L2758:
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2759
    ; L4993: em_rango(tok_ini[ft], tok_len[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2757
.L2759:
    ; L4995: em_ent(tok_val[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4996: em_texto(".0");
    lea rdi, [rel str_856]
    call hu_em_texto
.L2757:
.L2753:
    ; L4997: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2761
    ; L4998: em_texto(", 0");
    lea rdi, [rel str_857]
    call hu_em_texto
    jmp .L2760
.L2761:
.L2760:
    ; L4999: em_nl();
    call hu_em_nl
    jmp .L2747
.L2748:
.L2747:
    ; L5000: g += 1;
    add qword [rbp - 64], 1
    jmp .L2745
.L2746:
    jmp .L2743
.L2744:
.L2743:
    ; L5002: si hay_bss > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2763
    ; L5003: em_texto("\nsection .bss\n");
    lea rdi, [rel str_858]
    call hu_em_texto
    ; L5004: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2765
    ; L5005: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2767
    ; L5006: em_texto("    rt_argc: resq 1\n    rt_argv: resq 64\n    rt_cmd_buf: resb 4096\n    rt_arg_vacio: re
    lea rdi, [rel str_859]
    call hu_em_texto
    jmp .L2766
.L2767:
    ; L5008: em_texto("    rt_argc: resq 1\n    rt_argv: resq 1\n    rt_arg_vacio: resb 1\n");
    lea rdi, [rel str_860]
    call hu_em_texto
.L2766:
    jmp .L2764
.L2765:
.L2764:
    ; L5009: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2769
    ; L5010: em_texto("    rt_buf_in: resb 8192\n    rt_pos_in: resq 1\n");
    lea rdi, [rel str_861]
    call hu_em_texto
    jmp .L2768
.L2769:
.L2768:
    ; L5011: si usa_arch_leelo == 1 || usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2772
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2772:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2771
    ; L5012: em_texto("    rt_buf_arch: resb 524288\n    rt_arch_io: resd 1\n");
    lea rdi, [rel str_862]
    call hu_em_texto
    jmp .L2770
.L2771:
.L2770:
    ; L5013: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L5014: mientras g < num_glob:
.L2773:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2774
    ; L5015: si glob_usada[g] == 1 && (glob_es_arr[g] == 1 || glob_tipo[g] >= 100):
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2777
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2778
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2778:
    test rax, rax
    setne al
    movzx rax, al
.L2777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2776
    ; L5016: em_texto("    alignb 8\n    ");
    lea rdi, [rel str_863]
    call hu_em_texto
    ; L5017: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L5018: em_texto(": resb ");
    lea rdi, [rel str_864]
    call hu_em_texto
    ; L5019: em_ent(glob_bytes[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L5020: em_nl();
    call hu_em_nl
    jmp .L2775
.L2776:
.L2775:
    ; L5021: g += 1;
    add qword [rbp - 64], 1
    jmp .L2773
.L2774:
    jmp .L2762
.L2763:
.L2762:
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
    sub rsp, 48
    ; L5025: variable i: ent64 = 0;
    mov r12, 0
    ; L5026: mientras i < num_func:
.L2780:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2781
    ; L5027: si func_exp[i] == 1 || (func_mod[i] == 0 && rango_igual_cstr(func_ini[i], func_len[i], "principal"))
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2784
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2785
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
    lea rax, [rel str_865]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2785:
    test rax, rax
    setne al
    movzx rax, al
.L2784:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2786
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2786:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2783
    ; L5028: func_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2782
.L2783:
.L2782:
    ; L5029: i += 1;
    add r12, 1
    jmp .L2780
.L2781:
    ; L5031: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2788
    ; L5032: i = 0;
    mov rax, 0
    mov r12, rax
    ; L5033: mientras i < num_glob:
.L2789:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2790
    ; L5034: glob_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5035: i += 1;
    add r12, 1
    jmp .L2789
.L2790:
    ; L5036: retornar;
    jmp .Lret_2779
.L2788:
    ; L5039: variable cambio: ent64 = 1;
    mov r13, 1
    ; L5040: mientras cambio == 1:
.L2791:
    cmp r13, 1
    jne .L2792
    ; L5041: cambio = 0;
    mov rax, 0
    mov r13, rax
    ; L5042: variable fi: ent64 = 0;
    mov r14, 0
    ; L5043: mientras fi < num_func:
.L2793:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2794
    ; L5044: si func_usada[fi] == 1 && func_ext[fi] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2797
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2797:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2796
    ; L5045: cur_mod = func_mod[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L5046: variable p: ent64 = func_tok_ini[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L5047: variable fin_p: ent64 = func_tok_fin[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L5048: mientras p < fin_p:
.L2798:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2799
    ; L5049: si tok_tipo[p] == 3:
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2801
    ; L5050: si (p + 2) < fin_p && tok_tipo[p + 1] == 59 && tok_tipo[p + 2] == 3:
    mov rax, r15
    add rax, 2
    cmp rax, [rbp - 8]
    setl al
    movzx rax, al
    test rax, rax
    jz .L2804
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2804:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2805
    mov rax, r15
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2805:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2803
    ; L5051: variable um: ent64 = buscar_umod(tok_ini[p], tok_len[p]);
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_umod
    mov [rbp - 16], rax
    ; L5052: si um != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2807
    ; L5053: variable fm: ent64 = buscar_func_en_mod(um, tok_ini[p + 2], tok_len[p + 2]);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_func_en_mod
    mov [rbp - 24], rax
    ; L5054: si fm != -1 && func_usada[fm] == 0:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2810
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2810:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2809
    ; L5055: func_usada[fm] = 1;
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5056: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2808
.L2809:
.L2808:
    jmp .L2806
.L2807:
.L2806:
    jmp .L2802
.L2803:
.L2802:
    ; L5057: variable fj: ent64 = buscar_func(tok_ini[p], tok_len[p]);
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov [rbp - 32], rax
    ; L5058: si fj != -1 && func_usada[fj] == 0:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2813
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2813:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2812
    ; L5059: func_usada[fj] = 1;
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5060: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2811
.L2812:
.L2811:
    ; L5061: si p > 0 && tok_tipo[p - 1] == 59 && tok_tipo[p + 1] == 52:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2816
    mov rax, r15
    sub rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2816:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2817
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2817:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2815
    ; L5062: variable mk: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L5063: mientras mk < num_func:
.L2818:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2819
    ; L5064: si func_rec_est[mk] >= 0 && func_usada[mk] == 0 && rangos_iguales(func_ini[mk], func_len[mk], tok_in
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2822
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2822:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2823
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_rangos_iguales
.L2823:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2821
    ; L5065: func_usada[mk] = 1;
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5066: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2820
.L2821:
.L2820:
    ; L5067: mk += 1;
    add qword [rbp - 40], 1
    jmp .L2818
.L2819:
    jmp .L2814
.L2815:
.L2814:
    ; L5068: variable gi: ent64 = buscar_global(tok_ini[p], tok_len[p]);
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov [rbp - 48], rax
    ; L5069: si gi != -1 && glob_usada[gi] == 0:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2826
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2826:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2825
    ; L5070: glob_usada[gi] = 1;
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5071: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2824
.L2825:
.L2824:
    jmp .L2800
.L2801:
.L2800:
    ; L5072: p += 1;
    add r15, 1
    jmp .L2798
.L2799:
    jmp .L2795
.L2796:
.L2795:
    ; L5073: fi += 1;
    add r14, 1
    jmp .L2793
.L2794:
    jmp .L2791
.L2792:
    ; L5074: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
.Lret_2779:
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_revisar_funcion
hu_revisar_funcion:
    push r12
    mov r12, rdi
    ; L5080: copia[0] = emisor_asm.pos();
    mov rax, 0
    push rax
    call hu_m4_pos
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5081: copia[1] = num_cad;
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5082: copia[2] = cont_etq;
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5083: copia[3] = usa_esc;
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5084: copia[4] = usa_esc_ent;
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5085: copia[5] = usa_sis_args;
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5086: copia[6] = usa_arch_leelo;
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5087: copia[7] = usa_arch_esc;
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5088: copia[8] = usa_tecla;
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5089: copia[9] = usa_dormir;
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5090: copia[10] = usa_quees;
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5091: copia[11] = usa_term;
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5092: copia[12] = usa_esc_real;
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5093: copia[13] = usa_lent;
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5094: copia[14] = usa_lreal;
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5095: copia[15] = usa_llin;
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5096: copia[16] = usa_lcar;
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5097: copia[17] = num_cte;
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5098: copia[18] = usa_esc_nat;
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5099: copia[19] = usa_pot;
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5100: copia[20] = usa_pot_ent;
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5101: copia[21] = usa_mem;
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5102: parse_funcion(f_idx);
    mov rdi, r12
    call hu_parse_funcion
    ; L5103: emisor_asm.poner_pos(copia[0]);
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rdi, [rcx]
    call hu_m4_poner_pos
    ; L5104: num_cad = copia[1];
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    ; L5105: cont_etq = copia[2];
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    ; L5106: usa_esc = copia[3];
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    ; L5107: usa_esc_ent = copia[4];
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    ; L5108: usa_sis_args = copia[5];
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    ; L5109: usa_arch_leelo = copia[6];
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    ; L5110: usa_arch_esc = copia[7];
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    ; L5111: usa_tecla = copia[8];
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    ; L5112: usa_dormir = copia[9];
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    ; L5113: usa_quees = copia[10];
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    ; L5114: usa_term = copia[11];
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    ; L5115: usa_esc_real = copia[12];
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    ; L5116: usa_lent = copia[13];
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    ; L5117: usa_lreal = copia[14];
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    ; L5118: usa_llin = copia[15];
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    ; L5119: usa_lcar = copia[16];
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    ; L5120: num_cte = copia[17];
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    ; L5121: usa_esc_nat = copia[18];
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    ; L5122: usa_pot = copia[19];
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    ; L5123: usa_pot_ent = copia[20];
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    ; L5124: usa_mem = copia[21];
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
    mov r12, rdi
    ; L5128: variable r: ent64 = tipo_de_token(tk);
    mov rdi, r12
    call hu_tipo_de_token
    mov r13, rax
    ; L5129: si r == -1 || tk == 32:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2831
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2831:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2830
    ; L5130: retornar 0;
    mov rax, 0
    jmp .Lret_2828
.L2830:
    ; L5131: retornar r;
    mov rax, r13
.Lret_2828:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_tipo_de_firma_en
hu_tipo_de_firma_en:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L5134: si tok_tipo[p] == 3:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2834
    ; L5135: variable ei: ent64 = buscar_enum(tok_ini[p], tok_len[p]);
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov r13, rax
    ; L5136: si ei != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2836
    ; L5137: retornar enum_base[ei];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_2832
.L2836:
    jmp .L2833
.L2834:
.L2833:
    ; L5138: retornar tipo_de_firma(tok_tipo[p]);
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_firma
.Lret_2832:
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
    sub rsp, 464
    ; L5141: emisor_asm.poner_pos(0);
    mov rdi, 0
    call hu_m4_poner_pos
    ; L5142: idx_tok = 0;
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    ; L5143: num_cad = 0;
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    ; L5144: num_glob = 0;
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    ; L5145: num_cglob = 0;
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    ; L5146: num_func = 0;
    mov rax, 0
    mov qword [rel glob_num_func], rax
    ; L5147: num_est = 0;
    mov rax, 0
    mov qword [rel glob_num_est], rax
    ; L5148: num_cam = 0;
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    ; L5149: num_enum = 0;
    mov rax, 0
    mov qword [rel glob_num_enum], rax
    ; L5150: num_eval = 0;
    mov rax, 0
    mov qword [rel glob_num_eval], rax
    ; L5151: cont_etq = 1;
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    ; L5152: usa_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    ; L5153: usa_esc_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    ; L5154: usa_sis_args = 0;
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    ; L5155: usa_arch_leelo = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    ; L5156: usa_arch_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    ; L5157: usa_tecla = 0;
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    ; L5158: usa_dormir = 0;
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    ; L5159: usa_quees = 0;
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    ; L5160: usa_term = 0;
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    ; L5161: usa_esc_real = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    ; L5162: usa_lent = 0;
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    ; L5163: usa_lreal = 0;
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    ; L5164: usa_llin = 0;
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    ; L5165: usa_lcar = 0;
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    ; L5166: num_cte = 0;
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    ; L5167: usa_esc_nat = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    ; L5168: usa_pot = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    ; L5169: usa_pot_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    ; L5170: usa_mem = 0;
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    ; L5171: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L5172: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L5173: fun_tipo = 0;
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    ; L5174: cod_mods = 0;
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    ; L5175: prof_bucle = 0;
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    ; L5176: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5177: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5179: em_texto("; Generado por Xochiquetzal v0.6 (optimizador en .hu)\nbits 64\ndefault rel\n\n");
    lea rdi, [rel str_866]
    call hu_em_texto
    ; L5180: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2839
    ; L5181: em_texto("extern GetStdHandle\nextern WriteFile\nextern ReadFile\nextern GetCommandLineA\nextern Cre
    lea rdi, [rel str_867]
    call hu_em_texto
    jmp .L2838
.L2839:
.L2838:
    ; L5182: em_texto("section .text\n");
    lea rdi, [rel str_868]
    call hu_em_texto
    ; L5185: variable prox_exp: ent64 = 0;
    mov r12, 0
    ; L5186: mientras tt() != 0:
.L2840:
    call hu_tt
    cmp rax, 0
    je .L2841
    ; L5187: si tt() == 48:
    call hu_tt
    cmp rax, 48
    jne .L2843
    ; L5188: cur_mod = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L5189: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5190: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5191: avanzar();
    call hu_avanzar
    jmp .L2842
.L2843:
    call hu_tt
    cmp rax, 49
    jne .L2844
    ; L5193: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5194: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5195: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5196: avanzar();
    call hu_avanzar
    jmp .L2842
.L2844:
    call hu_tt
    cmp rax, 10
    jne .L2845
    ; L5198: avanzar();
    call hu_avanzar
    ; L5199: esperar(60);
    mov rdi, 60
    call hu_esperar
    ; L5200: si rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "tenoch"):
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_869]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L2847
    ; L5201: avanzar();
    call hu_avanzar
    ; L5202: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L2849
    ; L5203: avanzar();
    call hu_avanzar
    ; L5204: variable mb: ent64 = bit_modulo(tok_ini[idx_tok], tok_len[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_bit_modulo
    mov r13, rax
    ; L5205: si mb == 0:
    cmp r13, 0
    jne .L2851
    ; L5206: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rdi, [rel str_870]
    call hu_error_tok
    jmp .L2850
.L2851:
.L2850:
    ; L5207: si (cod_mods / mb) % 2 == 0:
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
    jne .L2853
    ; L5208: cod_mods += mb;
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2852
.L2853:
.L2852:
    ; L5209: avanzar();
    call hu_avanzar
    jmp .L2848
.L2849:
    ; L5211: cod_mods = 63;
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2848:
    jmp .L2846
.L2847:
    ; L5213: mientras tt() != 61 && tt() != 0:
.L2854:
    call hu_tt
    cmp rax, 61
    setne al
    movzx rax, al
    test rax, rax
    jz .L2856
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2856:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2855
    ; L5214: avanzar();
    call hu_avanzar
    jmp .L2854
.L2855:
.L2846:
    ; L5215: esperar(61);
    mov rdi, 61
    call hu_esperar
    ; L5216: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2842
.L2845:
    call hu_tt
    cmp rax, 15
    jne .L2857
    ; L5218: prox_pub = 1;
    mov rax, 1
    mov qword [rel glob_prox_pub], rax
    ; L5219: avanzar();
    call hu_avanzar
    jmp .L2842
.L2857:
    call hu_tt
    cmp rax, 16
    jne .L2858
    ; L5221: prox_exp = 1;
    mov rax, 1
    mov r12, rax
    ; L5222: avanzar();
    call hu_avanzar
    jmp .L2842
.L2858:
    call hu_tt
    cmp rax, 96
    jne .L2859
    ; L5224: avanzar();
    call hu_avanzar
    ; L5225: esperar_nombre();
    call hu_esperar_nombre
    ; L5226: variable en_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L5227: variable en_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L5228: si buscar_enum(en_ini, en_len) != -1:
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2861
    ; L5229: error_tok("enumeración declarada dos veces");
    lea rdi, [rel str_871]
    call hu_error_tok
    jmp .L2860
.L2861:
.L2860:
    ; L5230: si num_enum >= 512:
    mov rax, [rel glob_num_enum]
    cmp rax, 512
    jl .L2863
    ; L5231: error_tok("demasiadas enumeraciones");
    lea rdi, [rel str_872]
    call hu_error_tok
    jmp .L2862
.L2863:
.L2862:
    ; L5232: avanzar();
    call hu_avanzar
    ; L5233: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5234: variable base_t: ent64 = 5;
    mov rax, 5
    mov [rbp - 8], rax
    ; L5235: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L2865
    ; L5236: saltar_tipo();
    call hu_saltar_tipo
    ; L5237: base_t = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rbp - 8], rax
    ; L5238: esperar(50);
    mov rdi, 50
    call hu_esperar
    jmp .L2864
.L2865:
.L2864:
    ; L5239: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5240: variable next_v: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L5241: mientras tt() != 2 && tt() != 0:
.L2866:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2868
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2868:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2867
    ; L5242: esperar_nombre();
    call hu_esperar_nombre
    ; L5243: variable vi_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L5244: variable vi_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L5245: avanzar();
    call hu_avanzar
    ; L5246: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2870
    ; L5247: avanzar();
    call hu_avanzar
    ; L5248: variable v_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L5249: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2872
    ; L5250: v_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 40], rax
    ; L5251: avanzar();
    call hu_avanzar
    jmp .L2871
.L2872:
.L2871:
    ; L5252: si tt() != 4:
    call hu_tt
    cmp rax, 4
    je .L2874
    ; L5253: error_tok("el valor de una variante debe ser un número entero");
    lea rdi, [rel str_873]
    call hu_error_tok
    jmp .L2873
.L2874:
.L2873:
    ; L5254: next_v = tok_val[idx_tok] * v_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 40]
    mov qword [rbp - 16], rax
    ; L5255: avanzar();
    call hu_avanzar
    jmp .L2869
.L2870:
.L2869:
    ; L5256: si num_eval >= 4096:
    mov rax, [rel glob_num_eval]
    cmp rax, 4096
    jl .L2876
    ; L5257: error_tok("demasiadas variantes de enumeración");
    lea rdi, [rel str_874]
    call hu_error_tok
    jmp .L2875
.L2876:
.L2875:
    ; L5258: eval_enum[num_eval] = num_enum;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rel glob_num_enum]
    pop rdx
    lea rcx, [rel glob_eval_enum]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5259: eval_ini[num_eval] = vi_ini;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_eval_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5260: eval_len[num_eval] = vi_len;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_eval_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5261: eval_val[num_eval] = next_v;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_eval_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5262: num_eval += 1;
    add qword [rel glob_num_eval], 1
    ; L5263: next_v += 1;
    add qword [rbp - 16], 1
    ; L5264: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2866
.L2867:
    ; L5265: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5266: enum_ini[num_enum] = en_ini;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_enum_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5267: enum_len[num_enum] = en_len;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_enum_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5268: enum_base[num_enum] = base_t;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_enum_base]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5269: num_enum += 1;
    add qword [rel glob_num_enum], 1
    ; L5270: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5271: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2842
.L2859:
    call hu_tt
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2878
    call hu_tt
    cmp rax, 100
    sete al
    movzx rax, al
.L2878:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2877
    ; L5273: variable e_modo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L5274: si tt() == 100:
    call hu_tt
    cmp rax, 100
    jne .L2880
    ; L5275: e_modo = 3;
    mov rax, 3
    mov qword [rbp - 48], rax
    jmp .L2879
.L2880:
.L2879:
    ; L5276: avanzar();
    call hu_avanzar
    ; L5277: si e_modo == 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L2882
    ; L5278: si tt() == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "fija"):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2885
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_875]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2885:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2884
    ; L5279: e_modo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L5280: avanzar();
    call hu_avanzar
    jmp .L2883
.L2884:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2887
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_876]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2887:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2886
    ; L5282: e_modo = 2;
    mov rax, 2
    mov qword [rbp - 48], rax
    ; L5283: avanzar();
    call hu_avanzar
    jmp .L2883
.L2886:
.L2883:
    jmp .L2881
.L2882:
.L2881:
    ; L5284: esperar_nombre();
    call hu_esperar_nombre
    ; L5285: variable e_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L5286: variable e_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L5287: si buscar_estructura(e_ini, e_len) != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2889
    ; L5288: error_tok("estructura declarada dos veces");
    lea rdi, [rel str_877]
    call hu_error_tok
    jmp .L2888
.L2889:
.L2888:
    ; L5289: si num_est >= 1024:
    mov rax, [rel glob_num_est]
    cmp rax, 1024
    jl .L2891
    ; L5290: error_tok("demasiadas estructuras");
    lea rdi, [rel str_878]
    call hu_error_tok
    jmp .L2890
.L2891:
.L2890:
    ; L5291: avanzar();
    call hu_avanzar
    ; L5292: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5293: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5294: variable c_ini: ent64 = num_cam;
    mov rax, [rel glob_num_cam]
    mov [rbp - 72], rax
    ; L5295: variable c_num: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L5296: mientras tt() != 2 && tt() != 0:
.L2892:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2894
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2893
    ; L5297: esperar_nombre();
    call hu_esperar_nombre
    ; L5298: variable fn_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 88], rax
    ; L5299: variable fn_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L5300: avanzar();
    call hu_avanzar
    ; L5301: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5302: saltar_tipo();
    call hu_saltar_tipo
    ; L5303: variable bw: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L5304: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L2896
    ; L5305: avanzar();
    call hu_avanzar
    ; L5306: si tt() != 4 || tok_val[idx_tok] <= 0 || tok_val[idx_tok] > tam_tipo(tp_tipo) * 8:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2899
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setle al
    movzx rax, al
.L2899:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2900
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rdi, [rel glob_tp_tipo]
    call hu_tam_tipo
    shl rax, 3
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L2900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2898
    ; L5307: error_tok("ancho de campo de bits inválido");
    lea rdi, [rel str_879]
    call hu_error_tok
    jmp .L2897
.L2898:
.L2897:
    ; L5308: bw = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 104], rax
    ; L5309: avanzar();
    call hu_avanzar
    jmp .L2895
.L2896:
.L2895:
    ; L5310: si num_cam >= 8192:
    mov rax, [rel glob_num_cam]
    cmp rax, 8192
    jl .L2902
    ; L5311: error_tok("demasiados campos de estructura");
    lea rdi, [rel str_880]
    call hu_error_tok
    jmp .L2901
.L2902:
.L2901:
    ; L5312: cam_ini[num_cam] = fn_ini;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 88]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5313: cam_len[num_cam] = fn_len;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 96]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5314: cam_tipo[num_cam] = tp_tipo;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5315: cam_apunta[num_cam] = tp_apunta;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5316: cam_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5317: cam_es_arr[num_cam] = tp_es_arr;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_cam_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5318: cam_count[num_cam] = tp_count;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_count]
    pop rdx
    lea rcx, [rel glob_cam_count]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5319: cam_bit_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5320: cam_bit_w[num_cam] = bw;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 104]
    pop rdx
    lea rcx, [rel glob_cam_bit_w]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5321: num_cam += 1;
    add qword [rel glob_num_cam], 1
    ; L5322: c_num += 1;
    add qword [rbp - 80], 1
    ; L5323: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2892
.L2893:
    ; L5324: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5325: variable max_al: ent64 = 1;
    mov rax, 1
    mov [rbp - 112], rax
    ; L5326: variable off_cur: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L5327: si e_modo == 3:
    mov rax, [rbp - 48]
    cmp rax, 3
    jne .L2904
    ; L5328: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L5329: mientras ci < c_num:
.L2905:
    mov rax, [rbp - 128]
    cmp rax, [rbp - 80]
    jge .L2906
    ; L5330: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 128]
    mov [rbp - 136], rax
    ; L5331: cam_off[idx_c] = 0;
    mov rax, [rbp - 136]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5332: variable tc_u: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 144], rax
    ; L5333: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2908
    ; L5334: tc_u = tc_u * cam_count[idx_c];
    mov rax, [rbp - 144]
    push rax
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_count]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    imul rax, rcx
    mov qword [rbp - 144], rax
    jmp .L2907
.L2908:
.L2907:
    ; L5335: variable al_u: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 152], rax
    ; L5336: si al_u > max_al:
    mov rax, [rbp - 152]
    cmp rax, [rbp - 112]
    jle .L2910
    ; L5337: max_al = al_u;
    mov rax, [rbp - 152]
    mov qword [rbp - 112], rax
    jmp .L2909
.L2910:
.L2909:
    ; L5338: si tc_u > off_cur:
    mov rax, [rbp - 144]
    cmp rax, [rbp - 120]
    jle .L2912
    ; L5339: off_cur = tc_u;
    mov rax, [rbp - 144]
    mov qword [rbp - 120], rax
    jmp .L2911
.L2912:
.L2911:
    ; L5340: ci += 1;
    add qword [rbp - 128], 1
    jmp .L2905
.L2906:
    ; L5341: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L2903
.L2904:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2914
    mov rax, [rbp - 48]
    cmp rax, 1
    sete al
    movzx rax, al
.L2914:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2913
    ; L5343: variable bf_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L5344: variable bf_bits: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L5345: variable bf_utam: ent64 = 0;
    mov rax, 0
    mov [rbp - 176], rax
    ; L5346: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L5347: mientras ci < c_num:
.L2915:
    mov rax, [rbp - 184]
    cmp rax, [rbp - 80]
    jge .L2916
    ; L5348: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 184]
    mov [rbp - 192], rax
    ; L5349: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 200], rax
    ; L5350: si e_modo == 2:
    mov rax, [rbp - 48]
    cmp rax, 2
    jne .L2918
    ; L5351: al_c = 1;
    mov rax, 1
    mov qword [rbp - 200], rax
    jmp .L2917
.L2918:
.L2917:
    ; L5352: si al_c > max_al:
    mov rax, [rbp - 200]
    cmp rax, [rbp - 112]
    jle .L2920
    ; L5353: max_al = al_c;
    mov rax, [rbp - 200]
    mov qword [rbp - 112], rax
    jmp .L2919
.L2920:
.L2919:
    ; L5354: si cam_bit_w[idx_c] > 0:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2922
    ; L5355: variable ut: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 208], rax
    ; L5356: si bf_utam != ut || (bf_bits + cam_bit_w[idx_c]) > ut * 8:
    mov rax, [rbp - 176]
    cmp rax, [rbp - 208]
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2925
    mov rax, [rbp - 168]
    push rax
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    push rax
    mov rax, [rbp - 208]
    shl rax, 3
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L2925:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2924
    ; L5357: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2927
    ; L5358: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L2926
.L2927:
.L2926:
    ; L5359: bf_off = off_cur;
    mov rax, [rbp - 120]
    mov qword [rbp - 160], rax
    ; L5360: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5361: bf_utam = ut;
    mov rax, [rbp - 208]
    mov qword [rbp - 176], rax
    ; L5362: off_cur += ut;
    mov rax, [rbp - 208]
    add qword [rbp - 120], rax
    jmp .L2923
.L2924:
.L2923:
    ; L5363: cam_off[idx_c] = bf_off;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 160]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5364: cam_bit_off[idx_c] = bf_bits;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5365: bf_bits += cam_bit_w[idx_c];
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    add qword [rbp - 168], rax
    jmp .L2921
.L2922:
    ; L5367: bf_utam = 0;
    mov rax, 0
    mov qword [rbp - 176], rax
    ; L5368: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5369: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2929
    ; L5370: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L2928
.L2929:
.L2928:
    ; L5371: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5372: variable tc_s: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 216], rax
    ; L5373: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2931
    ; L5374: tc_s = tc_s * cam_count[idx_c];
    mov rax, [rbp - 216]
    push rax
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_count]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    imul rax, rcx
    mov qword [rbp - 216], rax
    jmp .L2930
.L2931:
.L2930:
    ; L5375: off_cur += tc_s;
    mov rax, [rbp - 216]
    add qword [rbp - 120], rax
.L2921:
    ; L5376: ci += 1;
    add qword [rbp - 184], 1
    jmp .L2915
.L2916:
    ; L5377: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2933
    ; L5378: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L2932
.L2933:
.L2932:
    jmp .L2903
.L2913:
    ; L5380: variable p_al: ent64 = 8;
    mov rax, 8
    mov [rbp - 224], rax
    ; L5381: mientras p_al >= 1:
.L2934:
    mov rax, [rbp - 224]
    cmp rax, 1
    jl .L2935
    ; L5382: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 232], rax
    ; L5383: mientras ci < c_num:
.L2936:
    mov rax, [rbp - 232]
    cmp rax, [rbp - 80]
    jge .L2937
    ; L5384: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 232]
    mov [rbp - 240], rax
    ; L5385: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 248], rax
    ; L5386: si (p_al == 8 && al_c >= 8) || al_c == p_al:
    mov rax, [rbp - 224]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2940
    mov rax, [rbp - 248]
    cmp rax, 8
    setge al
    movzx rax, al
.L2940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2941
    mov rax, [rbp - 248]
    cmp rax, [rbp - 224]
    sete al
    movzx rax, al
.L2941:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2939
    ; L5387: si al_c > max_al:
    mov rax, [rbp - 248]
    cmp rax, [rbp - 112]
    jle .L2943
    ; L5388: max_al = al_c;
    mov rax, [rbp - 248]
    mov qword [rbp - 112], rax
    jmp .L2942
.L2943:
.L2942:
    ; L5389: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 248]
    sub rax, 1
    mov rcx, [rbp - 248]
    cqo
    idiv rcx
    imul rax, [rbp - 248]
    mov qword [rbp - 120], rax
    ; L5390: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 240]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5391: variable tc_r: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 256], rax
    ; L5392: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2945
    ; L5393: tc_r = tc_r * cam_count[idx_c];
    mov rax, [rbp - 256]
    push rax
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_count]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    imul rax, rcx
    mov qword [rbp - 256], rax
    jmp .L2944
.L2945:
.L2944:
    ; L5394: off_cur += tc_r;
    mov rax, [rbp - 256]
    add qword [rbp - 120], rax
    jmp .L2938
.L2939:
.L2938:
    ; L5395: ci += 1;
    add qword [rbp - 232], 1
    jmp .L2936
.L2937:
    ; L5396: p_al /= 2;
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 224]
    cqo
    idiv rcx
    mov qword [rbp - 224], rax
    jmp .L2934
.L2935:
    ; L5397: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
.L2903:
    ; L5398: si off_cur == 0:
    mov rax, [rbp - 120]
    cmp rax, 0
    jne .L2947
    ; L5399: off_cur = 1;
    mov rax, 1
    mov qword [rbp - 120], rax
    jmp .L2946
.L2947:
.L2946:
    ; L5400: est_ini[num_est] = e_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5401: est_len[num_est] = e_len;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 64]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5402: est_tam[num_est] = off_cur;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5403: est_alin[num_est] = max_al;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 112]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5404: est_cam_ini[num_est] = c_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 72]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5405: est_cam_num[num_est] = c_num;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 80]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5406: num_est += 1;
    add qword [rel glob_num_est], 1
    ; L5407: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2842
.L2877:
    call hu_tt
    cmp rax, 14
    jne .L2948
    ; L5409: avanzar();
    call hu_avanzar
    ; L5410: esperar_nombre();
    call hu_esperar_nombre
    ; L5411: variable g_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 264], rax
    ; L5412: variable g_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 272], rax
    ; L5413: si buscar_global(g_ini, g_len) != -1:
    mov rax, [rbp - 264]
    push rax
    mov rax, [rbp - 272]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2950
    ; L5414: error_tok("global declarada dos veces");
    lea rdi, [rel str_881]
    call hu_error_tok
    jmp .L2949
.L2950:
.L2949:
    ; L5415: si num_glob >= 4096:
    mov rax, [rel glob_num_glob]
    cmp rax, 4096
    jl .L2952
    ; L5416: error_tok("demasiadas globales");
    lea rdi, [rel str_882]
    call hu_error_tok
    jmp .L2951
.L2952:
.L2951:
    ; L5417: avanzar();
    call hu_avanzar
    ; L5418: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5419: saltar_tipo();
    call hu_saltar_tipo
    ; L5420: glob_ini[num_glob] = g_ini;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 264]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5421: glob_len[num_glob] = g_len;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 272]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5422: glob_es_arr[num_glob] = tp_es_arr;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5423: glob_bytes[num_glob] = tp_count * tam_tipo(tp_tipo);
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_count]
    push rax
    mov rdi, [rel glob_tp_tipo]
    call hu_tam_tipo
    pop rcx
    imul rax, rcx
    pop rdx
    lea rcx, [rel glob_glob_bytes]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5424: glob_tipo[num_glob] = tp_tipo;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5425: glob_apunta[num_glob] = tp_apunta;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5426: glob_usada[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5427: variable gv: ent64 = 0;
    mov rax, 0
    mov [rbp - 280], rax
    ; L5428: glob_ftok[num_glob] = -1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5429: glob_fneg[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5430: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2954
    ; L5431: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2956
    ; L5432: error_tok("los arreglos aún no aceptan valor inicial");
    lea rdi, [rel str_883]
    call hu_error_tok
    jmp .L2955
.L2956:
.L2955:
    ; L5433: avanzar();
    call hu_avanzar
    ; L5434: variable sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 288], rax
    ; L5435: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L5436: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2958
    ; L5437: sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 288], rax
    ; L5438: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    ; L5439: glob_fneg[num_glob] = 1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5440: avanzar();
    call hu_avanzar
    jmp .L2957
.L2958:
.L2957:
    ; L5441: si es_flotante(tp_tipo) == 1:
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2960
    ; L5442: si tt() != 4 && tt() != 7:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2963
    call hu_tt
    cmp rax, 7
    setne al
    movzx rax, al
.L2963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2962
    ; L5443: error_tok("el valor inicial de una global real debe ser un número");
    lea rdi, [rel str_884]
    call hu_error_tok
    jmp .L2961
.L2962:
.L2961:
    ; L5444: glob_ftok[num_glob] = idx_tok;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2959
.L2960:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2965
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L2965:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2964
    ; L5446: gv = tok_val[idx_tok] * sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 288]
    mov qword [rbp - 280], rax
    ; L5447: si cabe_literal(tp_tipo, gv) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 280]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L2967
    ; L5448: error_no_cabe(gv, tp_tipo);
    mov rax, [rbp - 280]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L2966
.L2967:
.L2966:
    jmp .L2959
.L2964:
    call hu_tt
    cmp rax, 25
    jne .L2968
    ; L5450: gv = 1;
    mov rax, 1
    mov qword [rbp - 280], rax
    jmp .L2959
.L2968:
    call hu_tt
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2970
    call hu_tt
    cmp rax, 27
    setne al
    movzx rax, al
.L2970:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2969
    ; L5452: error_tok("el valor inicial de una global debe ser una constante entera");
    lea rdi, [rel str_885]
    call hu_error_tok
    jmp .L2959
.L2969:
.L2959:
    ; L5453: avanzar();
    call hu_avanzar
    jmp .L2953
.L2954:
.L2953:
    ; L5454: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5455: glob_val[num_glob] = gv;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 280]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5456: glob_mod[num_glob] = cur_mod;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_glob_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5457: num_glob += 1;
    add qword [rel glob_num_glob], 1
    ; L5458: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5459: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2842
.L2948:
    call hu_tt
    cmp rax, 11
    jne .L2971
    ; L5461: variable f_tok_ini: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov [rbp - 296], rax
    ; L5462: avanzar();
    call hu_avanzar
    ; L5463: variable rec_est: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 304], rax
    ; L5464: variable np: ent64 = 0;
    mov rax, 0
    mov [rbp - 312], rax
    ; L5465: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L2973
    ; L5466: avanzar();
    call hu_avanzar
    ; L5467: esperar_nombre();
    call hu_esperar_nombre
    ; L5468: avanzar();
    call hu_avanzar
    ; L5469: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5470: saltar_tipo();
    call hu_saltar_tipo
    ; L5471: si tp_tipo != 0 || tp_apunta < 100:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2976
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2976:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2975
    ; L5472: error_tok("el receptor de un método debe ser puntero a una estructura (ejemplo: puntero Vector2D)")
    lea rdi, [rel str_886]
    call hu_error_tok
    jmp .L2974
.L2975:
.L2974:
    ; L5473: rec_est = tp_apunta - 100;
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 304], rax
    ; L5474: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5475: func_ptipo[num_func * 12] = 0;
    mov rax, [rel glob_num_func]
    imul rax, 12
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5476: np = 1;
    mov rax, 1
    mov qword [rbp - 312], rax
    jmp .L2972
.L2973:
.L2972:
    ; L5477: esperar_nombre();
    call hu_esperar_nombre
    ; L5478: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 320], rax
    ; L5479: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 328], rax
    ; L5480: si rec_est == -1 && buscar_func(f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2979
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2978
    ; L5481: error_tok("función declarada dos veces");
    lea rdi, [rel str_887]
    call hu_error_tok
    jmp .L2977
.L2978:
.L2977:
    ; L5482: si rec_est >= 0 && buscar_metodo(rec_est, f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2982
    mov rax, [rbp - 304]
    push rax
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_buscar_metodo
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L2982:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2981
    ; L5483: error_tok("método declarado dos veces en la estructura");
    lea rdi, [rel str_888]
    call hu_error_tok
    jmp .L2980
.L2981:
.L2980:
    ; L5484: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L2984
    ; L5485: error_tok("demasiadas funciones");
    lea rdi, [rel str_889]
    call hu_error_tok
    jmp .L2983
.L2984:
.L2983:
    ; L5486: avanzar();
    call hu_avanzar
    ; L5487: si tt() != 52:
    call hu_tt
    cmp rax, 52
    je .L2986
    ; L5488: error_tok("falta '('");
    lea rdi, [rel str_890]
    call hu_error_tok
    jmp .L2985
.L2986:
.L2985:
    ; L5489: avanzar();
    call hu_avanzar
    ; L5490: variable par_f1: ent64 = 1;
    mov rax, 1
    mov [rbp - 336], rax
    ; L5491: mientras par_f1 > 0 && tt() != 0 && tt() != 1:
.L2987:
    mov rax, [rbp - 336]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2989
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2989:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2990
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
.L2990:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2988
    ; L5492: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L2992
    ; L5493: par_f1 += 1;
    add qword [rbp - 336], 1
    jmp .L2991
.L2992:
    call hu_tt
    cmp rax, 53
    jne .L2993
    ; L5495: par_f1 -= 1;
    sub qword [rbp - 336], 1
    ; L5496: si par_f1 == 0:
    mov rax, [rbp - 336]
    cmp rax, 0
    jne .L2995
    ; L5497: romper;
    jmp .L2988
.L2995:
    jmp .L2991
.L2993:
    mov rax, [rbp - 336]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2997
    call hu_tt
    cmp rax, 50
    sete al
    movzx rax, al
.L2997:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2996
    ; L5499: si np < 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jge .L2999
    ; L5500: func_ptipo[num_func * 12 + np] = tipo_de_firma_en(idx_tok + 1);
    mov rax, [rel glob_num_func]
    imul rax, 12
    add rax, [rbp - 312]
    push rax
    mov rax, [rel glob_idx_tok]
    add rax, 1
    mov rdi, rax
    call hu_tipo_de_firma_en
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2998
.L2999:
.L2998:
    ; L5501: np += 1;
    add qword [rbp - 312], 1
    jmp .L2991
.L2996:
.L2991:
    ; L5502: avanzar();
    call hu_avanzar
    jmp .L2987
.L2988:
    ; L5503: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5504: si tt() == 53 && tok_tipo[idx_tok + 1] == 83:
    call hu_tt
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L3002
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L3002:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3001
    ; L5505: variable rt: ent64 = tipo_de_firma_en(idx_tok + 2);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    mov rdi, rax
    call hu_tipo_de_firma_en
    mov [rbp - 344], rax
    ; L5506: si es_flotante(rt) == 1 && rec_est == -1 && rango_igual_cstr(f_ini, f_len, "principal"):
    mov rdi, [rbp - 344]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L3005
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L3005:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3006
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    lea rax, [rel str_891]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L3006:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3004
    ; L5507: error_tok("'principal' debe retornar un entero (ejemplo: funcion principal() -> ent64:)");
    lea rdi, [rel str_892]
    call hu_error_tok
    jmp .L3003
.L3004:
.L3003:
    ; L5508: func_rtipo[num_func] = rt;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 344]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3000
.L3001:
.L3000:
    ; L5509: si np > 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jle .L3008
    ; L5510: error_prev("máximo 12 parámetros en", f_ini, f_len);
    lea rax, [rel str_893]
    push rax
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3007
.L3008:
.L3007:
    ; L5511: func_npar[num_func] = np;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 312]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5512: func_rec_est[num_func] = rec_est;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 304]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5514: mientras tt() != 1 && tt() != 0:
.L3009:
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L3011
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3010
    ; L5515: avanzar();
    call hu_avanzar
    jmp .L3009
.L3010:
    ; L5516: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L3013
    ; L5517: variable prof: ent64 = 1;
    mov rax, 1
    mov [rbp - 352], rax
    ; L5518: avanzar();
    call hu_avanzar
    ; L5519: mientras prof > 0 && tt() != 0:
.L3014:
    mov rax, [rbp - 352]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L3016
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3015
    ; L5520: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L3018
    ; L5521: prof += 1;
    add qword [rbp - 352], 1
    jmp .L3017
.L3018:
    call hu_tt
    cmp rax, 2
    jne .L3019
    ; L5523: prof -= 1;
    sub qword [rbp - 352], 1
    jmp .L3017
.L3019:
.L3017:
    ; L5524: avanzar();
    call hu_avanzar
    jmp .L3014
.L3015:
    jmp .L3012
.L3013:
.L3012:
    ; L5525: func_ini[num_func] = f_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 320]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5526: func_len[num_func] = f_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 328]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5527: func_tok_ini[num_func] = f_tok_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 296]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5528: func_tok_fin[num_func] = idx_tok;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5529: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5530: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5531: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5532: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5533: func_ext[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5534: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5535: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5536: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2842
.L2971:
    call hu_tt
    cmp rax, 17
    jne .L3020
    ; L5538: avanzar();
    call hu_avanzar
    ; L5539: si tt() != 11:
    call hu_tt
    cmp rax, 11
    je .L3022
    ; L5540: error_tok("se esperaba 'funcion' después de 'externa'");
    lea rdi, [rel str_894]
    call hu_error_tok
    jmp .L3021
.L3022:
.L3021:
    ; L5541: avanzar();
    call hu_avanzar
    ; L5542: esperar_nombre();
    call hu_esperar_nombre
    ; L5543: variable ef_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 360], rax
    ; L5544: variable ef_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 368], rax
    ; L5545: si buscar_func(ef_ini, ef_len) != -1:
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L3024
    ; L5546: error_tok("función declarada dos veces");
    lea rdi, [rel str_895]
    call hu_error_tok
    jmp .L3023
.L3024:
.L3023:
    ; L5547: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L3026
    ; L5548: error_tok("demasiadas funciones");
    lea rdi, [rel str_896]
    call hu_error_tok
    jmp .L3025
.L3026:
.L3025:
    ; L5549: avanzar();
    call hu_avanzar
    ; L5550: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L5551: variable enp: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L5552: mientras tt() != 53 && tt() != 0:
.L3027:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L3029
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3029:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3028
    ; L5553: esperar_nombre();
    call hu_esperar_nombre
    ; L5554: avanzar();
    call hu_avanzar
    ; L5555: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5556: saltar_tipo();
    call hu_saltar_tipo
    ; L5557: si enp < 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jge .L3031
    ; L5558: variable eft: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 384], rax
    ; L5559: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3034
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L3034:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3033
    ; L5560: eft = 0;
    mov rax, 0
    mov qword [rbp - 384], rax
    jmp .L3032
.L3033:
.L3032:
    ; L5561: func_ptipo[num_func * 12 + enp] = eft;
    mov rax, [rel glob_num_func]
    imul rax, 12
    add rax, [rbp - 376]
    push rax
    mov rax, [rbp - 384]
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3030
.L3031:
.L3030:
    ; L5562: enp += 1;
    add qword [rbp - 376], 1
    ; L5563: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L3036
    ; L5564: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L3035
.L3036:
.L3035:
    jmp .L3027
.L3028:
    ; L5565: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5566: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5567: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L3038
    ; L5568: avanzar();
    call hu_avanzar
    ; L5569: saltar_tipo();
    call hu_saltar_tipo
    ; L5570: variable ert: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 392], rax
    ; L5571: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3041
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L3041:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3040
    ; L5572: ert = 0;
    mov rax, 0
    mov qword [rbp - 392], rax
    jmp .L3039
.L3040:
.L3039:
    ; L5573: func_rtipo[num_func] = ert;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 392]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3037
.L3038:
.L3037:
    ; L5574: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5575: si enp > 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jle .L3043
    ; L5576: error_prev("máximo 12 parámetros en", ef_ini, ef_len);
    lea rax, [rel str_897]
    push rax
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3042
.L3043:
.L3042:
    ; L5577: func_ini[num_func] = ef_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5578: func_len[num_func] = ef_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5579: func_tok_ini[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5580: func_tok_fin[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5581: func_npar[num_func] = enp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 376]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5582: func_rec_est[num_func] = -1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5583: func_ext[num_func] = 1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5584: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5585: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5586: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5587: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5588: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5589: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5590: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2842
.L3020:
    call hu_tt
    cmp rax, 13
    jne .L3044
    ; L5592: avanzar();
    call hu_avanzar
    ; L5593: esperar_nombre();
    call hu_esperar_nombre
    ; L5594: variable cg_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 400], rax
    ; L5595: variable cg_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 408], rax
    ; L5596: si buscar_global(cg_ini, cg_len) != -1 || buscar_cglob(cg_ini, cg_len) != -1:
    mov rax, [rbp - 400]
    push rax
    mov rax, [rbp - 408]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3047
    mov rax, [rbp - 400]
    push rax
    mov rax, [rbp - 408]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L3047:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3046
    ; L5597: error_tok("constante declarada dos veces");
    lea rdi, [rel str_898]
    call hu_error_tok
    jmp .L3045
.L3046:
.L3045:
    ; L5598: si num_cglob >= 4096:
    mov rax, [rel glob_num_cglob]
    cmp rax, 4096
    jl .L3049
    ; L5599: error_tok("demasiadas constantes globales");
    lea rdi, [rel str_899]
    call hu_error_tok
    jmp .L3048
.L3049:
.L3048:
    ; L5600: avanzar();
    call hu_avanzar
    ; L5601: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5602: saltar_tipo();
    call hu_saltar_tipo
    ; L5603: si tp_es_arr == 1 || tp_tipo >= 100:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3052
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L3052:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3051
    ; L5604: error_tok("una constante global debe ser de tipo entero, real, carac o logico");
    lea rdi, [rel str_900]
    call hu_error_tok
    jmp .L3050
.L3051:
.L3050:
    ; L5605: esperar(66);
    mov rdi, 66
    call hu_esperar
    ; L5606: variable cg_val: ent64 = 0;
    mov rax, 0
    mov [rbp - 416], rax
    ; L5607: variable cg_ftok: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 424], rax
    ; L5608: variable cg_fneg: ent64 = 0;
    mov rax, 0
    mov [rbp - 432], rax
    ; L5609: si es_flotante(tp_tipo) == 1:
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L3054
    ; L5610: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L3056
    ; L5611: cg_fneg = 1;
    mov rax, 1
    mov qword [rbp - 432], rax
    ; L5612: avanzar();
    call hu_avanzar
    jmp .L3055
.L3056:
.L3055:
    ; L5613: si tt() != 4 && tt() != 7:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L3059
    call hu_tt
    cmp rax, 7
    setne al
    movzx rax, al
.L3059:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3058
    ; L5614: error_tok("el valor de una constante global real debe ser un número");
    lea rdi, [rel str_901]
    call hu_error_tok
    jmp .L3057
.L3058:
.L3057:
    ; L5615: cg_ftok = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov qword [rbp - 424], rax
    ; L5616: avanzar();
    call hu_avanzar
    jmp .L3053
.L3054:
    ; L5618: cg_val = eval_cglob_expr();
    call hu_eval_cglob_expr
    mov qword [rbp - 416], rax
    ; L5619: si cabe_literal(tp_tipo, cg_val) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 416]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L3061
    ; L5620: error_no_cabe(cg_val, tp_tipo);
    mov rax, [rbp - 416]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L3060
.L3061:
.L3060:
.L3053:
    ; L5621: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5622: cglob_ini[num_cglob] = cg_ini;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 400]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5623: cglob_len[num_cglob] = cg_len;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 408]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5624: cglob_val[num_cglob] = cg_val;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 416]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5625: cglob_tipo[num_cglob] = tp_tipo;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5626: cglob_ftok[num_cglob] = cg_ftok;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 424]
    pop rdx
    lea rcx, [rel glob_cglob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5627: cglob_fneg[num_cglob] = cg_fneg;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 432]
    pop rdx
    lea rcx, [rel glob_cglob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5628: num_cglob += 1;
    add qword [rel glob_num_cglob], 1
    ; L5629: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2842
.L3044:
    ; L5631: si tt() == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L3064
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_es_pendiente
.L3064:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3063
    ; L5632: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_902]
    call hu_error_tok
    jmp .L3062
.L3063:
.L3062:
    ; L5633: error_tok("error de sintaxis");
    lea rdi, [rel str_903]
    call hu_error_tok
.L2842:
    jmp .L2840
.L2841:
    ; L5635: variable hay_principal: ent64 = 0;
    mov rax, 0
    mov [rbp - 440], rax
    ; L5636: variable h: ent64 = 0;
    mov rax, 0
    mov [rbp - 448], rax
    ; L5637: mientras h < num_func:
.L3065:
    mov rax, [rbp - 448]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3066
    ; L5638: si rango_igual_cstr(func_ini[h], func_len[h], "principal"):
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_904]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L3068
    ; L5639: hay_principal = 1;
    mov rax, 1
    mov qword [rbp - 440], rax
    jmp .L3067
.L3068:
.L3067:
    ; L5640: h += 1;
    add qword [rbp - 448], 1
    jmp .L3065
.L3066:
    ; L5641: si hay_principal == 0:
    mov rax, [rbp - 440]
    cmp rax, 0
    jne .L3070
    ; L5642: error_prev("falta la función 'principal' (ejemplo: funcion principal() -> ent64:)", 0, 0);
    lea rax, [rel str_905]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3069
.L3070:
.L3069:
    ; L5645: ejecutar_purga();
    call hu_ejecutar_purga
    ; L5648: variable fi: ent64 = 0;
    mov rax, 0
    mov [rbp - 456], rax
    ; L5649: mientras fi < num_func:
.L3071:
    mov rax, [rbp - 456]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3072
    ; L5650: si func_usada[fi] == 0 && func_ext[fi] == 0:
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L3075
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L3075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3074
    ; L5651: revisar_funcion(fi);
    mov rdi, [rbp - 456]
    call hu_revisar_funcion
    jmp .L3073
.L3074:
.L3073:
    ; L5652: fi += 1;
    add qword [rbp - 456], 1
    jmp .L3071
.L3072:
    ; L5655: fi = 0;
    mov rax, 0
    mov qword [rbp - 456], rax
    ; L5656: mientras fi < num_func:
.L3076:
    mov rax, [rbp - 456]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3077
    ; L5657: si func_usada[fi] == 1:
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3079
    ; L5658: si func_ext[fi] == 1:
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3081
    ; L5659: em_texto("extern ");
    lea rdi, [rel str_906]
    call hu_em_texto
    ; L5660: em_rango(func_ini[fi], func_len[fi]);
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 456]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L5661: em_nl();
    call hu_em_nl
    jmp .L3080
.L3081:
    ; L5663: parse_funcion(fi);
    mov rdi, [rbp - 456]
    call hu_parse_funcion
.L3080:
    jmp .L3078
.L3079:
.L3078:
    ; L5664: fi += 1;
    add qword [rbp - 456], 1
    jmp .L3076
.L3077:
    ; L5666: emitir_runtime_y_datos();
    call hu_emitir_runtime_y_datos
    add rsp, 464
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
    ; L5672: variable nargs: ent64 = sistema.queargumentos();
    call rt_sis_queargumentos
    mov r12, rax
    ; L5673: si nargs < 3:
    cmp r12, 3
    jge .L3084
    ; L5674: consola.escribir("Xochiquetzal v0.6 (.hu)\nUso: xochiquetzal <entrada.hu> <salida.asm> [windows-x64]
    lea rdi, [rel str_907]
    call rt_consola_escribir
    ; L5675: retornar 1;
    mov rax, 1
    jmp .Lret_3082
.L3084:
    ; L5677: variable ruta_in: texto = sistema.cualargumento(1);
    mov rdi, 1
    call rt_sis_cualargumento
    mov r13, rax
    ; L5678: variable ruta_out: texto = sistema.cualargumento(2);
    mov rdi, 2
    call rt_sis_cualargumento
    mov r14, rax
    ; L5679: destino_win = 0;
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    ; L5680: opt_activo = 1;
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    ; L5681: ver_ir = 0;
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    ; L5683: variable ai: ent64 = 3;
    mov r15, 3
    ; L5684: mientras ai < nargs:
.L3085:
    cmp r15, r12
    jge .L3086
    ; L5685: variable arg: texto = sistema.cualargumento(ai);
    mov rdi, r15
    call rt_sis_cualargumento
    mov [rbp - 8], rax
    ; L5686: si util_texto.texto_igual(arg, "windows-x64"):
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_908]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L3088
    ; L5687: destino_win = 1;
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L3087
.L3088:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_909]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L3089
    ; L5689: opt_activo = 0;
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L3087
.L3089:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_910]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L3090
    ; L5691: ver_ir = 1;
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L3087
.L3090:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_911]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3091
    ; L5693: consola.escribir("Error: opcion no reconocida: ");
    lea rdi, [rel str_912]
    call rt_consola_escribir
    ; L5694: consola.escribir(arg);
    mov rdi, [rbp - 8]
    call rt_consola_escribir
    ; L5695: consola.escribir("\n");
    lea rdi, [rel str_913]
    call rt_consola_escribir
    ; L5696: retornar 1;
    mov rax, 1
    jmp .Lret_3082
.L3091:
.L3087:
    ; L5697: ai += 1;
    add r15, 1
    jmp .L3085
.L3086:
    ; L5699: ruta_fuente = ruta_in;
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    ; L5700: init_tablas();
    call hu_init_tablas
    ; L5701: cargar_fuente_y_modulos(ruta_in);
    mov rdi, r13
    call hu_cargar_fuente_y_modulos
    ; L5702: compilar_programa();
    call hu_compilar_programa
    ; L5704: si emisor_asm.cerrar_y_guardar(ruta_out) != 0:
    mov rdi, r14
    call hu_m4_cerrar_y_guardar
    cmp rax, 0
    je .L3093
    ; L5705: consola.escribir("Error: no se pudo escribir salida\n");
    lea rdi, [rel str_914]
    call rt_consola_escribir
    ; L5706: retornar 1;
    mov rax, 1
    jmp .Lret_3082
.L3093:
    ; L5708: retornar 0;
    mov rax, 0
.Lret_3082:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_m1_crecer_carac
hu_m1_crecer_carac:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L8: variable np: puntero carac = memoria.damebloque(nuevo);
    mov rax, r14
    call rt_mem_damebloque
    mov r15, rax
    ; L9: si np == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L3096
    ; L10: consola.escribir("Error: sin memoria al ampliar búfer\n");
    lea rdi, [rel str_915]
    call rt_consola_escribir
    ; L11: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3095
.L3096:
.L3095:
    ; L12: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3099
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3099:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3098
    ; L13: memoria.copialoya(np, p, viejo);
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    mov rdx, rax
    pop rcx
    pop rax
    call rt_mem_copialoya
    ; L14: memoria.adiosbloque(p);
    mov rax, r12
    call rt_mem_adiosbloque
    jmp .L3097
.L3098:
.L3097:
    ; L15: retornar np;
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_m1_crecer_ent64
hu_m1_crecer_ent64:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L18: variable np: puntero ent64 = memoria.damebloque(nuevo * 8);
    mov rax, r14
    shl rax, 3
    call rt_mem_damebloque
    mov r15, rax
    ; L19: si np == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L3102
    ; L20: consola.escribir("Error: sin memoria al ampliar tabla\n");
    lea rdi, [rel str_916]
    call rt_consola_escribir
    ; L21: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3101
.L3102:
.L3101:
    ; L22: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3105
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3104
    ; L23: memoria.copialoya(np, p, viejo * 8);
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    shl rax, 3
    mov rdx, rax
    pop rcx
    pop rax
    call rt_mem_copialoya
    ; L24: memoria.adiosbloque(p);
    mov rax, r12
    call rt_mem_adiosbloque
    jmp .L3103
.L3104:
.L3103:
    ; L25: retornar np;
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_m1_longitud_texto
hu_m1_longitud_texto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L28: variable i: ent64 = 0;
    mov r13, 0
    ; L29: mientras s[i] != '\0':
.L3107:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L3108
    ; L30: i += 1;
    add r13, 1
    jmp .L3107
.L3108:
    ; L31: retornar i;
    mov rax, r13
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_m1_texto_igual
hu_m1_texto_igual:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L34: variable i: ent64 = 0;
    mov r14, 0
    ; L35: mientras a[i] != '\0' && b[i] != '\0':
.L3110:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L3112
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L3112:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3111
    ; L36: si a[i] != b[i]:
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
    je .L3114
    ; L37: retornar falso;
    xor rax, rax
    jmp .Lret_3109
.L3114:
    ; L38: i += 1;
    add r14, 1
    jmp .L3110
.L3111:
    ; L39: retornar a[i] == b[i];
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
.Lret_3109:
    pop r14
    pop r13
    pop r12
    ret

global hu_m1_es_digito
hu_m1_es_digito:
    push r12
    mov r12, rdi
    ; L42: retornar c >= '0' && c <= '9';
    mov rax, r12
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L3116
    mov rax, r12
    cmp rax, 57
    setle al
    movzx rax, al
.L3116:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_m1_es_letra
hu_m1_es_letra:
    push r12
    mov r12, rdi
    ; L45: retornar (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
    mov rax, r12
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L3118
    mov rax, r12
    cmp rax, 122
    setle al
    movzx rax, al
.L3118:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3119
    mov rax, r12
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L3120
    mov rax, r12
    cmp rax, 90
    setle al
    movzx rax, al
.L3120:
    test rax, rax
    setne al
    movzx rax, al
.L3119:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3121
    mov rax, r12
    cmp rax, 95
    sete al
    movzx rax, al
.L3121:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_m1_len_letra_utf8
hu_m1_len_letra_utf8:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L51: si es_letra(src[i]):
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_letra
    test rax, rax
    jz .L3124
    ; L52: retornar 1;
    mov rax, 1
    jmp .Lret_3122
.L3124:
    ; L53: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L54: si b0 == 195 && (i + 1) < n:
    cmp rax, 195
    sete al
    movzx rax, al
    test rax, rax
    jz .L3127
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3127:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3126
    ; L55: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 8], rax
    ; L56: si b1 >= 128 && b1 <= 191 && b1 != 151 && b1 != 183:
    mov rax, [rbp - 8]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L3130
    mov rax, [rbp - 8]
    cmp rax, 191
    setle al
    movzx rax, al
.L3130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3131
    mov rax, [rbp - 8]
    cmp rax, 151
    setne al
    movzx rax, al
.L3131:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3132
    mov rax, [rbp - 8]
    cmp rax, 183
    setne al
    movzx rax, al
.L3132:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3129
    ; L57: retornar 2;
    mov rax, 2
    jmp .Lret_3122
.L3129:
    jmp .L3125
.L3126:
.L3125:
    ; L58: si (b0 == 196 || b0 == 197) && (i + 1) < n:
    mov rax, r15
    cmp rax, 196
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3135
    mov rax, r15
    cmp rax, 197
    sete al
    movzx rax, al
.L3135:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3136
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3134
    ; L59: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 16], rax
    ; L60: si b1 >= 128 && b1 <= 191:
    mov rax, [rbp - 16]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L3139
    mov rax, [rbp - 16]
    cmp rax, 191
    setle al
    movzx rax, al
.L3139:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3138
    ; L61: retornar 2;
    mov rax, 2
    jmp .Lret_3122
.L3138:
    jmp .L3133
.L3134:
.L3133:
    ; L62: retornar 0;
    mov rax, 0
.Lret_3122:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_m1_len_utf8_car
hu_m1_len_utf8_car:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L65: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L66: si b0 >= 240 && (i + 3) < n:
    cmp rax, 240
    setge al
    movzx rax, al
    test rax, rax
    jz .L3143
    mov rax, r13
    add rax, 3
    cmp rax, r14
    setl al
    movzx rax, al
.L3143:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3142
    ; L67: retornar 4;
    mov rax, 4
    jmp .Lret_3140
.L3142:
    ; L68: si b0 >= 224 && (i + 2) < n:
    mov rax, r15
    cmp rax, 224
    setge al
    movzx rax, al
    test rax, rax
    jz .L3146
    mov rax, r13
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
.L3146:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3145
    ; L69: retornar 3;
    mov rax, 3
    jmp .Lret_3140
.L3145:
    ; L70: si b0 >= 192 && (i + 1) < n:
    mov rax, r15
    cmp rax, 192
    setge al
    movzx rax, al
    test rax, rax
    jz .L3149
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3148
    ; L71: retornar 2;
    mov rax, 2
    jmp .Lret_3140
.L3148:
    ; L72: retornar 1;
    mov rax, 1
.Lret_3140:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_m1_valor_digito
hu_m1_valor_digito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L75: variable v: ent64 = ent64(c);
    mov rax, r12
    mov r13, rax
    ; L76: si v >= 48 && v <= 57:
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L3153
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L3153:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3152
    ; L77: retornar v - 48;
    mov rax, r13
    sub rax, 48
    jmp .Lret_3150
.L3152:
    ; L78: si v >= 65 && v <= 70:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L3156
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L3156:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3155
    ; L79: retornar v - 55;
    mov rax, r13
    sub rax, 55
    jmp .Lret_3150
.L3155:
    ; L80: si v >= 97 && v <= 102:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L3159
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L3159:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3158
    ; L81: retornar v - 87;
    mov rax, r13
    sub rax, 87
    jmp .Lret_3150
.L3158:
    ; L82: retornar -1;
    mov rax, 1
    neg rax
.Lret_3150:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_m2_kw_igual
hu_m2_kw_igual:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 16
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L4: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L5: mientras i < len:
.L3161:
    mov rax, [rbp - 8]
    cmp rax, r14
    jge .L3162
    ; L6: si b[i] == '\0' || src[ini + i] != b[i]:
    mov rax, [rbp - 8]
    mov rcx, r15
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3165
    mov rax, r13
    add rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, [rbp - 8]
    mov rcx, r15
    add rcx, rax
    movzx eax, byte [rcx]
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
.L3165:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3164
    ; L7: retornar falso;
    xor rax, rax
    jmp .Lret_3160
.L3164:
    ; L8: i += 1;
    add qword [rbp - 8], 1
    jmp .L3161
.L3162:
    ; L9: retornar b[i] == '\0';
    mov rax, [rbp - 8]
    mov rcx, r15
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_3160:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_m2_buscar_kw
hu_m2_buscar_kw:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L12: si kw_igual(src, ini, len, "codice") || kw_igual(src, ini, len, "códice"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_917]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3169
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_918]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3168
    ; L13: retornar 10;
    mov rax, 10
    jmp .Lret_3166
.L3168:
    ; L14: si kw_igual(src, ini, len, "funcion") || kw_igual(src, ini, len, "función"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_919]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3172
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_920]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3172:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3171
    ; L15: retornar 11;
    mov rax, 11
    jmp .Lret_3166
.L3171:
    ; L16: si kw_igual(src, ini, len, "variable"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_921]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3174
    ; L17: retornar 12;
    mov rax, 12
    jmp .Lret_3166
.L3174:
    ; L18: si kw_igual(src, ini, len, "constante"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_922]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3176
    ; L19: retornar 13;
    mov rax, 13
    jmp .Lret_3166
.L3176:
    ; L20: si kw_igual(src, ini, len, "global"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_923]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3178
    ; L21: retornar 14;
    mov rax, 14
    jmp .Lret_3166
.L3178:
    ; L22: si kw_igual(src, ini, len, "publico") || kw_igual(src, ini, len, "público"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_924]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3181
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_925]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3181:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3180
    ; L23: retornar 15;
    mov rax, 15
    jmp .Lret_3166
.L3180:
    ; L24: si kw_igual(src, ini, len, "exportar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_926]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3183
    ; L25: retornar 16;
    mov rax, 16
    jmp .Lret_3166
.L3183:
    ; L26: si kw_igual(src, ini, len, "externa"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_927]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3185
    ; L27: retornar 17;
    mov rax, 17
    jmp .Lret_3166
.L3185:
    ; L28: si kw_igual(src, ini, len, "si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_928]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3187
    ; L29: retornar 18;
    mov rax, 18
    jmp .Lret_3166
.L3187:
    ; L30: si kw_igual(src, ini, len, "sino_si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_929]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3189
    ; L31: retornar 19;
    mov rax, 19
    jmp .Lret_3166
.L3189:
    ; L32: si kw_igual(src, ini, len, "sino"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_930]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3191
    ; L33: retornar 20;
    mov rax, 20
    jmp .Lret_3166
.L3191:
    ; L34: si kw_igual(src, ini, len, "mientras"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_931]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3193
    ; L35: retornar 21;
    mov rax, 21
    jmp .Lret_3166
.L3193:
    ; L36: si kw_igual(src, ini, len, "romper"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_932]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3195
    ; L37: retornar 22;
    mov rax, 22
    jmp .Lret_3166
.L3195:
    ; L38: si kw_igual(src, ini, len, "continuar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_933]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3197
    ; L39: retornar 23;
    mov rax, 23
    jmp .Lret_3166
.L3197:
    ; L40: si kw_igual(src, ini, len, "retornar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_934]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3199
    ; L41: retornar 24;
    mov rax, 24
    jmp .Lret_3166
.L3199:
    ; L42: si kw_igual(src, ini, len, "verdadero"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_935]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3201
    ; L43: retornar 25;
    mov rax, 25
    jmp .Lret_3166
.L3201:
    ; L44: si kw_igual(src, ini, len, "falso"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_936]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3203
    ; L45: retornar 26;
    mov rax, 26
    jmp .Lret_3166
.L3203:
    ; L46: si kw_igual(src, ini, len, "nulo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_937]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3205
    ; L47: retornar 27;
    mov rax, 27
    jmp .Lret_3166
.L3205:
    ; L48: si kw_igual(src, ini, len, "ent64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_938]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3207
    ; L49: retornar 28;
    mov rax, 28
    jmp .Lret_3166
.L3207:
    ; L50: si kw_igual(src, ini, len, "nat8"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_939]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3209
    ; L51: retornar 29;
    mov rax, 29
    jmp .Lret_3166
.L3209:
    ; L52: si kw_igual(src, ini, len, "carac"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_940]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3211
    ; L53: retornar 30;
    mov rax, 30
    jmp .Lret_3166
.L3211:
    ; L54: si kw_igual(src, ini, len, "logico") || kw_igual(src, ini, len, "lógico"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_941]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3214
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_942]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3214:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3213
    ; L55: retornar 31;
    mov rax, 31
    jmp .Lret_3166
.L3213:
    ; L56: si kw_igual(src, ini, len, "texto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_943]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3216
    ; L57: retornar 32;
    mov rax, 32
    jmp .Lret_3166
.L3216:
    ; L58: si kw_igual(src, ini, len, "puntero"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_944]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3218
    ; L59: retornar 33;
    mov rax, 33
    jmp .Lret_3166
.L3218:
    ; L60: si kw_igual(src, ini, len, "dir"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_945]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3220
    ; L61: retornar 36;
    mov rax, 36
    jmp .Lret_3166
.L3220:
    ; L62: si kw_igual(src, ini, len, "real64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_946]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3222
    ; L63: retornar 37;
    mov rax, 37
    jmp .Lret_3166
.L3222:
    ; L64: si kw_igual(src, ini, len, "para"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_947]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3224
    ; L65: retornar 38;
    mov rax, 38
    jmp .Lret_3166
.L3224:
    ; L66: si kw_igual(src, ini, len, "ent8"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_948]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3226
    ; L67: retornar 40;
    mov rax, 40
    jmp .Lret_3166
.L3226:
    ; L68: si kw_igual(src, ini, len, "ent16"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_949]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3228
    ; L69: retornar 41;
    mov rax, 41
    jmp .Lret_3166
.L3228:
    ; L70: si kw_igual(src, ini, len, "ent32"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_950]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3230
    ; L71: retornar 42;
    mov rax, 42
    jmp .Lret_3166
.L3230:
    ; L72: si kw_igual(src, ini, len, "nat16"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_951]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3232
    ; L73: retornar 43;
    mov rax, 43
    jmp .Lret_3166
.L3232:
    ; L74: si kw_igual(src, ini, len, "nat32"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_952]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3234
    ; L75: retornar 44;
    mov rax, 44
    jmp .Lret_3166
.L3234:
    ; L76: si kw_igual(src, ini, len, "nat64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_953]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3236
    ; L77: retornar 45;
    mov rax, 45
    jmp .Lret_3166
.L3236:
    ; L78: si kw_igual(src, ini, len, "real32"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_954]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3238
    ; L79: retornar 46;
    mov rax, 46
    jmp .Lret_3166
.L3238:
    ; L80: si kw_igual(src, ini, len, "estructura"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_955]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3240
    ; L81: retornar 47;
    mov rax, 47
    jmp .Lret_3166
.L3240:
    ; L82: si kw_igual(src, ini, len, "enumeracion") || kw_igual(src, ini, len, "enumeración"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_956]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3243
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_957]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3243:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3242
    ; L83: retornar 96;
    mov rax, 96
    jmp .Lret_3166
.L3242:
    ; L84: si kw_igual(src, ini, len, "segun") || kw_igual(src, ini, len, "según"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_958]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3246
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_959]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3245
    ; L85: retornar 97;
    mov rax, 97
    jmp .Lret_3166
.L3245:
    ; L86: si kw_igual(src, ini, len, "caso"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_960]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3248
    ; L87: retornar 98;
    mov rax, 98
    jmp .Lret_3166
.L3248:
    ; L88: si kw_igual(src, ini, len, "defecto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_961]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3250
    ; L89: retornar 99;
    mov rax, 99
    jmp .Lret_3166
.L3250:
    ; L90: si kw_igual(src, ini, len, "union") || kw_igual(src, ini, len, "unión"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_962]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3253
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_963]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3253:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3252
    ; L91: retornar 100;
    mov rax, 100
    jmp .Lret_3166
.L3252:
    ; L92: retornar 3;
    mov rax, 3
.Lret_3166:
    pop r14
    pop r13
    pop r12
    ret

global hu_m3_calcular
hu_m3_calcular:
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsp
    sub rsp, 64
    mov r12, rdi
    ; L8: variable two63: nat64 = nat64(1) << 63;
    mov rax, 1
    shl rax, 63
    mov r13, rax
    ; L9: variable dn: nat64 = nat64(d);
    mov rax, r12
    mov r14, rax
    ; L10: variable anc: nat64 = two63 - nat64(1) - (two63 % dn);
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
    ; L11: variable p: ent64 = 63;
    mov rax, 63
    mov [rbp - 8], rax
    ; L12: variable q1: nat64 = two63 / anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov [rbp - 16], rax
    ; L13: variable r1: nat64 = two63 % anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 24], rax
    ; L14: variable q2: nat64 = two63 / dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov [rbp - 32], rax
    ; L15: variable r2: nat64 = two63 % dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 40], rax
    ; L16: variable listo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L17: mientras listo == 0:
.L3255:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L3256
    ; L18: p += 1;
    add qword [rbp - 8], 1
    ; L19: q1 = q1 + q1;
    mov rax, [rbp - 16]
    add rax, [rbp - 16]
    mov qword [rbp - 16], rax
    ; L20: r1 = r1 + r1;
    mov rax, [rbp - 24]
    add rax, [rbp - 24]
    mov qword [rbp - 24], rax
    ; L21: si r1 >= anc:
    mov rax, [rbp - 24]
    cmp rax, r15
    jb .L3258
    ; L22: q1 += nat64(1);
    mov rax, 1
    add qword [rbp - 16], rax
    ; L23: r1 -= anc;
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L3257
.L3258:
.L3257:
    ; L24: q2 = q2 + q2;
    mov rax, [rbp - 32]
    add rax, [rbp - 32]
    mov qword [rbp - 32], rax
    ; L25: r2 = r2 + r2;
    mov rax, [rbp - 40]
    add rax, [rbp - 40]
    mov qword [rbp - 40], rax
    ; L26: si r2 >= dn:
    mov rax, [rbp - 40]
    cmp rax, r14
    jb .L3260
    ; L27: q2 += nat64(1);
    mov rax, 1
    add qword [rbp - 32], rax
    ; L28: r2 -= dn;
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L3259
.L3260:
.L3259:
    ; L29: variable delta: nat64 = dn - r2;
    mov rax, r14
    sub rax, [rbp - 40]
    mov [rbp - 56], rax
    ; L30: si !(q1 < delta || (q1 == delta && r1 == nat64(0))):
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    setb al
    movzx rax, al
    test rax, rax
    jnz .L3263
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    sete al
    movzx rax, al
    test rax, rax
    jz .L3264
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L3264:
    test rax, rax
    setne al
    movzx rax, al
.L3263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3262
    ; L31: listo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L3261
.L3262:
.L3261:
    jmp .L3255
.L3256:
    ; L32: variable m_u: nat64 = q2 + nat64(1);
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rcx
    add rax, rcx
    mov [rbp - 64], rax
    ; L33: mag_M = ent64(m_u);
    mov rax, [rbp - 64]
    mov qword [rel glob_m3_mag_M], rax
    ; L34: mag_s = p - 64;
    mov rax, [rbp - 8]
    sub rax, 64
    mov qword [rel glob_m3_mag_s], rax
    ; L35: si m_u >= two63:
    mov rax, [rbp - 64]
    cmp rax, r13
    jb .L3266
    ; L36: mag_add = 1;
    mov rax, 1
    mov qword [rel glob_m3_mag_add], rax
    jmp .L3265
.L3266:
    ; L38: mag_add = 0;
    mov rax, 0
    mov qword [rel glob_m3_mag_add], rax
.L3265:
    add rsp, 64
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_m3_magico
hu_m3_magico:
    sub rsp, 8
    ; L41: retornar mag_M;
    mov rax, [rel glob_m3_mag_M]
    add rsp, 8
    ret

global hu_m3_desp
hu_m3_desp:
    sub rsp, 8
    ; L44: retornar mag_s;
    mov rax, [rel glob_m3_mag_s]
    add rsp, 8
    ret

global hu_m3_sumar
hu_m3_sumar:
    sub rsp, 8
    ; L47: retornar mag_add;
    mov rax, [rel glob_m3_mag_add]
    add rsp, 8
    ret

global hu_m4_crecer_asm
hu_m4_crecer_asm:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L13: variable np: puntero carac = memoria.damebloque(nuevo);
    mov rax, r14
    call rt_mem_damebloque
    mov r15, rax
    ; L14: si np == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L3272
    ; L15: consola.escribir("Error: sin memoria al ampliar búfer ASM\n");
    lea rdi, [rel str_964]
    call rt_consola_escribir
    ; L16: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3271
.L3272:
.L3271:
    ; L17: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3275
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3275:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3274
    ; L18: memoria.copialoya(np, p, viejo);
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    mov rdx, rax
    pop rcx
    pop rax
    call rt_mem_copialoya
    ; L19: memoria.adiosbloque(p);
    mov rax, r12
    call rt_mem_adiosbloque
    jmp .L3273
.L3274:
.L3273:
    ; L20: retornar np;
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_m4_iniciar
hu_m4_iniciar:
    sub rsp, 8
    ; L23: cap_asm = 2097152;
    mov rax, 2097152
    mov qword [rel glob_m4_cap_asm], rax
    ; L24: buf_asm = crecer_asm(nulo, 0, cap_asm);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_m4_cap_asm]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m4_crecer_asm
    mov qword [rel glob_m4_buf_asm], rax
    ; L25: pos_asm = 0;
    mov rax, 0
    mov qword [rel glob_m4_pos_asm], rax
    add rsp, 8
    ret

global hu_m4_carac_em
hu_m4_carac_em:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L28: si (pos_asm + 16) >= cap_asm:
    mov rax, [rel glob_m4_pos_asm]
    add rax, 16
    push rax
    mov rax, [rel glob_m4_cap_asm]
    pop rcx
    cmp rcx, rax
    jl .L3279
    ; L29: variable nuevo_asm: ent64 = cap_asm * 2;
    mov rax, [rel glob_m4_cap_asm]
    shl rax, 1
    mov r13, rax
    ; L30: buf_asm = crecer_asm(buf_asm, cap_asm, nuevo_asm);
    mov rax, [rel glob_m4_buf_asm]
    push rax
    mov rax, [rel glob_m4_cap_asm]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_m4_crecer_asm
    mov qword [rel glob_m4_buf_asm], rax
    ; L31: cap_asm = nuevo_asm;
    mov rax, r13
    mov qword [rel glob_m4_cap_asm], rax
    jmp .L3278
.L3279:
.L3278:
    ; L32: buf_asm[pos_asm] = c;
    mov rax, [rel glob_m4_pos_asm]
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_m4_buf_asm]
    add rcx, rdx
    mov [rcx], al
    ; L33: pos_asm += 1;
    add qword [rel glob_m4_pos_asm], 1
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_m4_nl
hu_m4_nl:
    sub rsp, 8
    ; L36: carac_em('\n');
    mov rdi, 10
    call hu_m4_carac_em
    add rsp, 8
    ret

global hu_m4_texto_em
hu_m4_texto_em:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L39: variable i: ent64 = 0;
    mov r13, 0
    ; L40: mientras s[i] != '\0':
.L3282:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L3283
    ; L41: carac_em(s[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m4_carac_em
    ; L42: i += 1;
    add r13, 1
    jmp .L3282
.L3283:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_m4_rango
hu_m4_rango:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L45: variable i: ent64 = 0;
    mov r15, 0
    ; L46: mientras i < len:
.L3285:
    cmp r15, r14
    jge .L3286
    ; L47: carac_em(src[ini + i]);
    mov rax, r13
    add rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m4_carac_em
    ; L48: i += 1;
    add r15, 1
    jmp .L3285
.L3286:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_m4_ent
hu_m4_ent:
    push rbp
    push r12
    push r13
    mov rbp, rsp
    sub rsp, 32
    mov r12, rdi
    ; L51: si n < 0:
    cmp r12, 0
    jge .L3289
    ; L52: carac_em('-');
    mov rdi, 45
    call hu_m4_carac_em
    ; L53: n = -n;
    mov rax, r12
    neg rax
    mov r12, rax
    ; L54: si n < 0:
    cmp r12, 0
    jge .L3291
    ; L55: texto_em("9223372036854775808");
    lea rdi, [rel str_965]
    call hu_m4_texto_em
    ; L56: retornar;
    jmp .Lret_3287
.L3291:
    jmp .L3288
.L3289:
.L3288:
    ; L57: si n == 0:
    cmp r12, 0
    jne .L3293
    ; L58: carac_em('0');
    mov rdi, 48
    call hu_m4_carac_em
    ; L59: retornar;
    jmp .Lret_3287
.L3293:
    ; L60: variable dig: carac[24];
    ; L61: variable k: ent64 = 0;
    mov r13, 0
    ; L62: mientras n > 0:
.L3294:
    cmp r12, 0
    jle .L3295
    ; L63: dig[k] = carac((n % 10) + 48);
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
    ; L64: n /= 10;
    mov rax, 10
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    ; L65: k += 1;
    add r13, 1
    jmp .L3294
.L3295:
    ; L66: mientras k > 0:
.L3296:
    cmp r13, 0
    jle .L3297
    ; L67: k -= 1;
    sub r13, 1
    ; L68: carac_em(dig[k]);
    mov rax, r13
    lea rcx, [rbp - 24]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m4_carac_em
    jmp .L3296
.L3297:
.Lret_3287:
    add rsp, 32
    pop r13
    pop r12
    pop rbp
    ret

global hu_m4_reg
hu_m4_reg:
    push r12
    mov r12, rdi
    ; L71: si r == 12:
    cmp r12, 12
    jne .L3300
    ; L72: texto_em("r12");
    lea rdi, [rel str_966]
    call hu_m4_texto_em
    jmp .L3299
.L3300:
    cmp r12, 13
    jne .L3301
    ; L74: texto_em("r13");
    lea rdi, [rel str_967]
    call hu_m4_texto_em
    jmp .L3299
.L3301:
    cmp r12, 14
    jne .L3302
    ; L76: texto_em("r14");
    lea rdi, [rel str_968]
    call hu_m4_texto_em
    jmp .L3299
.L3302:
    ; L78: texto_em("r15");
    lea rdi, [rel str_969]
    call hu_m4_texto_em
.L3299:
    pop r12
    ret

global hu_m4_pos
hu_m4_pos:
    sub rsp, 8
    ; L81: retornar pos_asm;
    mov rax, [rel glob_m4_pos_asm]
    add rsp, 8
    ret

global hu_m4_poner_pos
hu_m4_poner_pos:
    push r12
    mov r12, rdi
    ; L84: pos_asm = p;
    mov rax, r12
    mov qword [rel glob_m4_pos_asm], rax
    pop r12
    ret

global hu_m4_datos
hu_m4_datos:
    sub rsp, 8
    ; L87: retornar buf_asm;
    mov rax, [rel glob_m4_buf_asm]
    add rsp, 8
    ret

global hu_m4_cerrar_y_guardar
hu_m4_cerrar_y_guardar:
    push r12
    mov r12, rdi
    ; L90: buf_asm[pos_asm] = '\0';
    mov rax, [rel glob_m4_pos_asm]
    push rax
    mov rax, 0
    pop rdx
    mov rcx, [rel glob_m4_buf_asm]
    add rcx, rdx
    mov [rcx], al
    ; L91: retornar archivo.escribelo(ruta, buf_asm);
    mov rax, r12
    push rax
    mov rax, [rel glob_m4_buf_asm]
    mov rsi, rax
    pop rdi
    call rt_arch_escribelo
    pop r12
    ret

global _start
_start:
    mov rax, [rsp]
    mov [rel rt_argc], rax
    lea rax, [rsp + 8]
    mov [rel rt_argv], rax
    call hu_principal
    mov rdi, rax
    mov rax, 60
    syscall

rt_mem_pide:
    push rdi
    push rsi
    mov rsi, rax
    xor edi, edi
    mov edx, 3
    mov r10d, 0x22
    mov r8, -1
    xor r9d, r9d
    mov eax, 9
    syscall
    cmp rax, -4095
    jb .ok_mp
    xor eax, eax
.ok_mp:
    pop rsi
    pop rdi
    ret

rt_mem_suelta:
    push rdi
    push rsi
    mov rdi, rax
    mov rsi, rcx
    mov eax, 11
    syscall
    xor eax, eax
    pop rsi
    pop rdi
    ret

rt_mem_damebloque:
    mov rcx, 0x7FFFFFFFFFFF
    cmp rax, rcx
    ja .no_dq
    add rax, 16
    cmp rax, 4096
    ja .grande_dq
    mov edx, 32
    xor r8d, r8d
.clase_dq:
    cmp rax, rdx
    jbe .hay_dq
    shl rdx, 1
    inc r8
    jmp .clase_dq
.hay_dq:
    lea r9, [rel rt_libres]
    mov rax, [r9 + r8 * 8]
    test rax, rax
    jz .corta_dq
    mov rcx, [rax + 16]
    mov [r9 + r8 * 8], rcx
    add rax, 16
    ret
.corta_dq:
    mov rax, [rel rt_trozo_fin]
    sub rax, [rel rt_trozo_pos]
    cmp rax, rdx
    jae .parte_dq
    push rdx
    push r8
    mov eax, 65536
    call rt_mem_pide
    pop r8
    pop rdx
    test rax, rax
    jz .no_dq
    mov [rel rt_trozo_pos], rax
    add rax, 65536
    mov [rel rt_trozo_fin], rax
.parte_dq:
    mov rax, [rel rt_trozo_pos]
    add [rel rt_trozo_pos], rdx
    inc r8
    mov [rax], r8
    add rax, 16
    ret
.grande_dq:
    push rax
    call rt_mem_pide
    pop rcx
    test rax, rax
    jz .no_dq
    mov qword [rax], 0
    mov [rax + 8], rcx
    add rax, 16
    ret
.no_dq:
    xor eax, eax
    ret

rt_mem_adiosbloque:
    test rax, rax
    jz .fin_ab
    sub rax, 16
    mov rcx, [rax]
    test rcx, rcx
    jz .grande_ab
    dec rcx
    lea r9, [rel rt_libres]
    mov rdx, [r9 + rcx * 8]
    mov [rax + 16], rdx
    mov [r9 + rcx * 8], rax
    xor eax, eax
.fin_ab:
    ret
.grande_ab:
    mov rcx, [rax + 8]
    jmp rt_mem_suelta

section .bss
    alignb 8
    rt_libres: resq 8
    rt_trozo_pos: resq 1
    rt_trozo_fin: resq 1
section .text

rt_mem_copialoya:
    push rdi
    push rsi
    mov rdi, rax
    mov rsi, rcx
    mov rcx, rdx
    test rcx, rcx
    jle .fin_cl
    cld
    rep movsb
.fin_cl:
    pop rsi
    pop rdi
    xor eax, eax
    ret

rt_consola_escribir:
    xor rdx, rdx
.ll:
    cmp byte [rdi + rdx], 0
    je .el
    inc rdx
    jmp .ll
.el:
    mov rsi, rdi
    mov rdi, 1
    mov rax, 1
    syscall
    ret

rt_consola_escribir_ent:
    push rbx
    sub rsp, 32
    mov rax, rdi
    lea rbx, [rsp + 31]
    mov byte [rbx], 0
    xor r8, r8
    test rax, rax
    jns .pl
    mov r8, 1
    neg rax
.pl:
    mov rcx, 10
.cl:
    xor rdx, rdx
    div rcx
    add dl, 48
    dec rbx
    mov [rbx], dl
    test rax, rax
    jnz .cl
    test r8, r8
    jz .fl
    dec rbx
    mov byte [rbx], 45
.fl:
    mov rdi, rbx
    call rt_consola_escribir
    add rsp, 32
    pop rbx
    ret

rt_sis_queargumentos:
    mov rax, [rel rt_argc]
    ret

rt_sis_cualargumento:
    cmp rdi, 0
    jl .vacio_al
    cmp rdi, [rel rt_argc]
    jge .vacio_al
    mov rax, [rel rt_argv]
    mov rax, [rax + rdi*8]
    ret
.vacio_al:
    lea rax, [rel rt_arg_vacio]
    ret

rt_arch_leelo:
    push rbx
    mov rax, 2
    xor rsi, rsi
    xor rdx, rdx
    syscall
    test rax, rax
    js .err_al
    mov rbx, rax
    xor rax, rax
    mov rdi, rbx
    lea rsi, [rel rt_buf_arch]
    mov rdx, 524287
    syscall
    push rax
    mov rax, 3
    mov rdi, rbx
    syscall
    pop rax
    test rax, rax
    js .err_al
    lea rcx, [rel rt_buf_arch]
    mov byte [rcx + rax], 0
    mov rax, rcx
    pop rbx
    ret
.err_al:
    xor rax, rax
    pop rbx
    ret

rt_arch_escribelo:
    push rbx
    push r12
    mov r12, rsi
    mov rax, 2
    mov rsi, 0x241
    mov rdx, 420
    syscall
    test rax, rax
    js .err_ewl
    mov rbx, rax
    xor rdx, rdx
.len_ewl:
    cmp byte [r12 + rdx], 0
    je .wr_ewl
    inc rdx
    jmp .len_ewl
.wr_ewl:
    mov rax, 1
    mov rdi, rbx
    mov rsi, r12
    syscall
    push rax
    mov rax, 3
    mov rdi, rbx
    syscall
    pop rax
    test rax, rax
    js .err_ewl
    xor rax, rax
    pop r12
    pop rbx
    ret
.err_ewl:
    mov rax, -1
    pop r12
    pop rbx
    ret

rt_sis_terminalo:
    mov rax, 60
    syscall


section .rodata
    str_0: db 58, 0
    str_1: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 0
    str_2: db 32, 39, 0
    str_3: db 39, 0
    str_4: db 10, 0
    str_5: db 32, 32, 0
    str_6: db 10, 32, 32, 0
    str_7: db 9, 0
    str_8: db 32, 0
    str_9: db 94, 10, 0
    str_10: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 35, 35, 35, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_11: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 47, 42, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_12: db 116, 97, 98, 117, 108, 97, 100, 111, 114, 32, 112, 114, 111, 104, 105, 98, 105, 100, 111, 32, 101, 110, 32, 108, 97, 32, 115, 97, 110, 103, 114, 195, 173, 97, 59, 32, 117, 115, 97, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 52, 32, 101, 115, 112, 97, 99, 105, 111, 115, 41, 0
    str_13: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 110, 105, 118, 101, 108, 101, 115, 32, 100, 101, 32, 115, 97, 110, 103, 114, 195, 173, 97, 0
    str_14: db 115, 97, 110, 103, 114, 195, 173, 97, 32, 105, 110, 99, 111, 110, 115, 105, 115, 116, 101, 110, 116, 101, 59, 32, 97, 108, 105, 110, 101, 97, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 101, 108, 32, 109, 105, 115, 109, 111, 32, 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 0
    str_15: db 99, 97, 100, 101, 110, 97, 32, 100, 101, 32, 116, 101, 120, 116, 111, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_16: db 108, 105, 116, 101, 114, 97, 108, 32, 100, 101, 32, 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 39, 97, 39, 32, 111, 32, 39, 92, 110, 39, 41, 0
    str_17: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_18: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_19: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_20: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_21: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_22: db 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 0
    str_23: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_24: db 116, 101, 110, 111, 99, 104, 0
    str_25: db 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_26: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 109, 195, 179, 100, 117, 108, 111, 115, 32, 105, 109, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_27: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 101, 110, 32, 117, 110, 97, 32, 102, 117, 110, 99, 105, 111, 110, 0
    str_28: db 104, 117, 95, 109, 0
    str_29: db 104, 117, 95, 0
    str_30: db 103, 108, 111, 98, 95, 109, 0
    str_31: db 103, 108, 111, 98, 95, 0
    str_32: db 102, 97, 108, 116, 97, 32, 39, 59, 39, 32, 97, 108, 32, 102, 105, 110, 97, 108, 32, 100, 101, 32, 108, 97, 32, 115, 101, 110, 116, 101, 110, 99, 105, 97, 0
    str_33: db 102, 97, 108, 116, 97, 32, 39, 58, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 115, 105, 32, 120, 32, 62, 32, 48, 58, 41, 0
    str_34: db 102, 97, 108, 116, 97, 32, 39, 41, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 108, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 111, 32, 108, 108, 97, 109, 97, 100, 97, 0
    str_35: db 102, 97, 108, 116, 97, 32, 39, 93, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 195, 173, 110, 100, 105, 99, 101, 32, 111, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 32, 97, 114, 114, 101, 103, 108, 111, 0
    str_36: db 102, 97, 108, 116, 97, 32, 39, 123, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_37: db 102, 97, 108, 116, 97, 32, 39, 125, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_38: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 58, 39, 0
    str_39: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_40: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 110, 111, 109, 98, 114, 101, 32, 100, 101, 32, 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 0
    str_41: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_42: db 100, 105, 118, 105, 115, 105, 195, 179, 110, 32, 101, 110, 116, 114, 101, 32, 99, 101, 114, 111, 32, 101, 110, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 0
    str_43: db 109, 195, 179, 100, 117, 108, 111, 32, 101, 110, 116, 114, 101, 32, 99, 101, 114, 111, 32, 101, 110, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 0
    str_44: db 97, 114, 101, 110, 97, 0
    str_45: db 97, 115, 109, 0
    str_46: db 99, 111, 110, 115, 111, 108, 97, 0
    str_47: db 115, 105, 115, 116, 101, 109, 97, 0
    str_48: db 97, 114, 99, 104, 105, 118, 111, 0
    str_49: db 109, 101, 109, 111, 114, 105, 97, 0
    str_50: db 109, 97, 116, 101, 0
    str_51: db 116, 101, 120, 116, 111, 0
    str_52: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_53: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_54: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_55: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_56: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_57: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_58: db 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 0
    str_59: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_60: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_61: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_62: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_63: db 113, 117, 101, 101, 115, 0
    str_64: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_65: db 108, 101, 101, 108, 111, 0
    str_66: db 101, 115, 99, 114, 105, 98, 101, 108, 111, 0
    str_67: db 118, 101, 114, 105, 102, 105, 99, 97, 108, 111, 0
    str_68: db 98, 111, 114, 114, 97, 108, 111, 0
    str_69: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_70: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_71: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_72: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_73: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_74: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_75: db 108, 108, 101, 110, 97, 108, 111, 121, 97, 0
    str_76: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_77: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_78: db 109, 105, 110, 105, 109, 111, 0
    str_79: db 109, 97, 120, 105, 109, 111, 0
    str_80: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_81: db 99, 117, 101, 110, 116, 97, 108, 101, 116, 114, 97, 0
    str_82: db 99, 111, 109, 112, 97, 114, 97, 108, 101, 116, 114, 97, 0
    str_83: db 98, 117, 115, 99, 97, 108, 101, 116, 114, 97, 0
    str_84: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 108, 101, 116, 114, 97, 0
    str_85: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 101, 110, 116, 0
    str_86: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_87: db 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 101, 115, 32, 112, 114, 105, 118, 97, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 59, 32, 109, 195, 161, 114, 99, 97, 108, 97, 32, 99, 111, 110, 32, 39, 112, 117, 98, 108, 105, 99, 111, 39, 0
    str_88: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_89: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_90: db 102, 97, 108, 116, 97, 32, 105, 109, 112, 111, 114, 116, 97, 114, 32, 101, 108, 32, 99, 195, 179, 100, 105, 99, 101, 32, 97, 114, 114, 105, 98, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 99, 111, 100, 105, 99, 101, 60, 116, 101, 110, 111, 99, 104, 46, 99, 111, 110, 115, 111, 108, 97, 62, 59, 41, 32, 112, 97, 114, 97, 32, 117, 115, 97, 114, 0
    str_91: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 0
    str_92: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_93: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_94: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 10, 0
    str_95: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_96: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 10, 0
    str_97: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_98: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 10, 0
    str_99: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_100: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 10, 0
    str_101: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_102: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 0
    str_103: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 10, 0
    str_104: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_105: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_106: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_107: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 10, 0
    str_108: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_109: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 10, 0
    str_110: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_111: db 108, 101, 101, 108, 111, 0
    str_112: db 113, 117, 101, 101, 115, 0
    str_113: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_114: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_115: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 0
    str_116: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 10, 0
    str_117: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_118: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 0
    str_119: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_120: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 10, 0
    str_121: db 108, 101, 101, 108, 111, 0
    str_122: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 10, 0
    str_123: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_124: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 10, 0
    str_125: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_126: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 10, 0
    str_127: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 10, 0
    str_128: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_129: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_130: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_131: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_132: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_133: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_134: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 115, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_135: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_136: db 109, 105, 110, 105, 109, 111, 0
    str_137: db 32, 32, 32, 32, 109, 105, 110, 0
    str_138: db 32, 32, 32, 32, 109, 97, 120, 0
    str_139: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_140: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_141: db 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_142: db 32, 32, 32, 32, 99, 109, 111, 118, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_143: db 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_144: db 32, 32, 32, 32, 99, 109, 111, 118, 108, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_145: db 99, 111, 110, 32, 101, 120, 112, 111, 110, 101, 110, 116, 101, 32, 110, 101, 103, 97, 116, 105, 118, 111, 32, 117, 115, 97, 32, 114, 101, 97, 108, 101, 115, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 112, 111, 116, 101, 110, 99, 105, 97, 40, 50, 46, 48, 44, 32, 45, 49, 41, 0
    str_146: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 10, 0
    str_147: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 10, 0
    str_148: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_149: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_150: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_151: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_152: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 97, 120, 10, 0
    str_153: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_154: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_155: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_156: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_157: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_158: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 10, 0
    str_159: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_160: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_161: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 10, 0
    str_162: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_163: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 10, 0
    str_164: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_165: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 10, 0
    str_166: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_167: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 10, 0
    str_168: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_169: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_170: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_171: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_172: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 10, 0
    str_173: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 10, 0
    str_174: db 116, 105, 112, 111, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 115, 58, 32, 101, 110, 116, 54, 52, 44, 32, 114, 101, 97, 108, 54, 52, 44, 32, 116, 101, 120, 116, 111, 44, 32, 108, 111, 103, 105, 99, 111, 44, 32, 112, 117, 110, 116, 101, 114, 111, 32, 101, 110, 116, 54, 52, 41, 0
    str_175: db 101, 108, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 108, 32, 97, 114, 114, 101, 103, 108, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 101, 110, 116, 54, 52, 91, 49, 48, 93, 41, 0
    str_176: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_177: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_178: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_179: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 0
    str_180: db 108, 111, 103, 105, 99, 111, 0
    str_181: db 114, 101, 97, 108, 54, 52, 0
    str_182: db 101, 110, 116, 56, 0
    str_183: db 101, 110, 116, 49, 54, 0
    str_184: db 101, 110, 116, 51, 50, 0
    str_185: db 110, 97, 116, 56, 0
    str_186: db 110, 97, 116, 49, 54, 0
    str_187: db 110, 97, 116, 51, 50, 0
    str_188: db 110, 97, 116, 54, 52, 0
    str_189: db 114, 101, 97, 108, 51, 50, 0
    str_190: db 101, 110, 116, 54, 52, 0
    str_191: db 58, 0
    str_192: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 115, 111, 108, 111, 32, 100, 101, 32, 0
    str_193: db 32, 97, 32, 0
    str_194: db 59, 32, 117, 115, 97, 32, 0
    str_195: db 40, 120, 41, 10, 0
    str_196: db 58, 0
    str_197: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 101, 108, 32, 110, 117, 109, 101, 114, 111, 32, 0
    str_198: db 32, 110, 111, 32, 99, 97, 98, 101, 32, 101, 110, 32, 0
    str_199: db 10, 0
    str_200: db 116, 105, 112, 111, 115, 32, 105, 110, 99, 111, 109, 112, 97, 116, 105, 98, 108, 101, 115, 59, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 117, 110, 111, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 99, 111, 110, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 111, 32, 114, 101, 97, 108, 54, 52, 40, 120, 41, 0
    str_201: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 59, 32, 117, 115, 97, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 112, 97, 114, 97, 32, 99, 111, 110, 118, 101, 114, 116, 105, 114, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_202: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 116, 101, 120, 116, 111, 0
    str_203: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_204: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 120, 10, 0
    str_205: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_206: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 108, 10, 0
    str_207: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 120, 10, 0
    str_208: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_209: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_210: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_211: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_212: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_213: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_214: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_215: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_216: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_217: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_218: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_219: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_220: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 108, 10, 0
    str_221: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 120, 10, 0
    str_222: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 101, 97, 120, 10, 0
    str_223: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 114, 97, 120, 10, 0
    str_224: db 32, 32, 32, 32, 115, 104, 108, 32, 0
    str_225: db 44, 32, 49, 10, 0
    str_226: db 44, 32, 50, 10, 0
    str_227: db 44, 32, 51, 10, 0
    str_228: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 0
    str_229: db 44, 32, 0
    str_230: db 44, 32, 0
    str_231: db 115, 115, 32, 0
    str_232: db 115, 100, 32, 0
    str_233: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_234: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_235: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_236: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_237: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_238: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_239: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_240: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_241: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_242: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_243: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_244: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_245: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_246: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_247: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_248: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_249: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_250: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_251: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 115, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_252: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_253: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 76, 0
    str_254: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_255: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_256: db 10, 46, 76, 0
    str_257: db 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_258: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_259: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_260: db 32, 32, 32, 32, 97, 100, 100, 0
    str_261: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 46, 76, 0
    str_262: db 58, 10, 0
    str_263: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 114, 101, 97, 108, 101, 115, 0
    str_264: db 91, 114, 101, 108, 32, 0
    str_265: db 93, 0
    str_266: db 91, 114, 98, 112, 32, 45, 32, 0
    str_267: db 93, 0
    str_268: db 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_269: db 93, 0
    str_270: db 101, 0
    str_271: db 110, 101, 0
    str_272: db 98, 0
    str_273: db 98, 101, 0
    str_274: db 97, 0
    str_275: db 97, 101, 0
    str_276: db 108, 0
    str_277: db 108, 101, 0
    str_278: db 103, 0
    str_279: db 103, 101, 0
    str_280: db 32, 32, 32, 32, 115, 101, 116, 0
    str_281: db 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_282: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 115, 32, 0
    str_283: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 0
    str_284: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_285: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_286: db 32, 32, 32, 32, 115, 101, 116, 97, 32, 97, 108, 10, 0
    str_287: db 32, 32, 32, 32, 115, 101, 116, 97, 101, 32, 97, 108, 10, 0
    str_288: db 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 110, 112, 32, 99, 108, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_289: db 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 112, 32, 99, 108, 10, 32, 32, 32, 32, 111, 114, 32, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_290: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_291: db 32, 32, 32, 32, 106, 98, 101, 32, 46, 76, 0
    str_292: db 32, 32, 32, 32, 106, 98, 32, 46, 76, 0
    str_293: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_294: db 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 76, 0
    str_295: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_296: db 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_297: db 10, 46, 76, 0
    str_298: db 58, 10, 0
    str_299: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 0
    str_300: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 0
    str_301: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 0
    str_302: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_303: db 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 0
    str_304: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 0
    str_305: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_306: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_307: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_308: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 97, 120, 44, 32, 0
    str_309: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_310: db 32, 32, 32, 32, 99, 113, 111, 10, 32, 32, 32, 32, 105, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_311: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_312: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_313: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_314: db 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 99, 120, 10, 0
    str_315: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 56, 10, 0
    str_316: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 100, 120, 44, 32, 0
    str_317: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 115, 97, 114, 32, 114, 99, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 100, 120, 44, 32, 114, 99, 120, 10, 0
    str_318: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_319: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 0
    str_320: db 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_321: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_322: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_323: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_324: db 99, 108, 10, 0
    str_325: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_326: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_327: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 50, 93, 10, 0
    str_328: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_329: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 52, 93, 10, 0
    str_330: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_331: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 56, 93, 10, 0
    str_332: db 0
    str_333: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_334: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_335: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_336: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_337: db 32, 32, 32, 32, 97, 100, 100, 0
    str_338: db 32, 32, 32, 32, 115, 117, 98, 0
    str_339: db 32, 32, 32, 32, 109, 117, 108, 0
    str_340: db 32, 32, 32, 32, 100, 105, 118, 0
    str_341: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_342: db 120, 109, 109, 48, 44, 32, 0
    str_343: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_344: db 99, 108, 10, 0
    str_345: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_346: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_347: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_348: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_349: db 114, 99, 120, 10, 0
    str_350: db 32, 32, 32, 32, 97, 100, 100, 0
    str_351: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_352: db 32, 32, 32, 32, 109, 117, 108, 0
    str_353: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_354: db 32, 32, 32, 32, 115, 117, 98, 0
    str_355: db 32, 32, 32, 32, 100, 105, 118, 0
    str_356: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_357: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_358: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_359: db 46, 76, 0
    str_360: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_361: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_362: db 46, 76, 0
    str_363: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_364: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_365: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_366: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_367: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_368: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_369: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_370: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_371: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_372: db 93, 10, 0
    str_373: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_374: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_375: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_376: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_377: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_378: db 93, 10, 0
    str_379: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_380: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_381: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_382: db 93, 10, 0
    str_383: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_384: db 93, 10, 0
    str_385: db 91, 114, 99, 120, 93, 10, 0
    str_386: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_387: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_388: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_389: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_390: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_391: db 91, 114, 99, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 44, 32, 0
    str_392: db 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 114, 57, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_393: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_394: db 93, 10, 0
    str_395: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_396: db 93, 10, 0
    str_397: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_398: db 114, 97, 120, 0
    str_399: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_400: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_401: db 93, 10, 0
    str_402: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_403: db 93, 10, 0
    str_404: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_405: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_406: db 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 108, 97, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_407: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_408: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_409: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_410: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_411: db 91, 114, 98, 112, 32, 45, 32, 0
    str_412: db 93, 10, 0
    str_413: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_414: db 91, 114, 101, 108, 32, 0
    str_415: db 93, 10, 0
    str_416: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_417: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_418: db 93, 10, 0
    str_419: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_420: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_421: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_422: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_423: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_424: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_425: db 93, 10, 0
    str_426: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_427: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_428: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_429: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_430: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_431: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_432: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_433: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_434: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_435: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_436: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_437: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_438: db 114, 99, 120, 0
    str_439: db 114, 100, 120, 0
    str_440: db 114, 56, 0
    str_441: db 114, 57, 0
    str_442: db 114, 100, 105, 0
    str_443: db 114, 115, 105, 0
    str_444: db 114, 100, 120, 0
    str_445: db 114, 99, 120, 0
    str_446: db 114, 56, 0
    str_447: db 114, 57, 0
    str_448: db 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_449: db 93, 10, 0
    str_450: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_451: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_452: db 93, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_453: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_454: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_455: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_456: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 48, 10, 0
    str_457: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_458: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 112, 10, 0
    str_459: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_460: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_461: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_462: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 48, 10, 0
    str_463: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_464: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 112, 10, 0
    str_465: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 0
    str_466: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_467: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 48, 10, 0
    str_468: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 49, 48, 32, 43, 32, 0
    str_469: db 93, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_470: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 0
    str_471: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 0
    str_472: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 0
    str_473: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 0
    str_474: db 44, 32, 91, 114, 49, 48, 32, 43, 32, 0
    str_475: db 93, 10, 0
    str_476: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_477: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_478: db 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_479: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_480: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_481: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_482: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_483: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_484: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_485: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 0
    str_486: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 91, 114, 101, 108, 32, 0
    str_487: db 93, 10, 0
    str_488: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 49, 48, 10, 0
    str_489: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_490: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_491: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_492: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_493: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_494: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_495: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_496: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_497: db 95, 95, 0
    str_498: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_499: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_500: db 93, 10, 0
    str_501: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_502: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_503: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_504: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_505: db 93, 10, 0
    str_506: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_507: db 114, 97, 120, 0
    str_508: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_509: db 114, 97, 120, 0
    str_510: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_511: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_512: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_513: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_514: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 0
    str_515: db 114, 97, 120, 0
    str_516: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_517: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_518: db 91, 114, 99, 120, 93, 10, 0
    str_519: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_520: db 44, 32, 0
    str_521: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_522: db 44, 32, 0
    str_523: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_524: db 44, 32, 0
    str_525: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_526: db 32, 32, 32, 32, 106, 0
    str_527: db 32, 46, 76, 0
    str_528: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_529: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_530: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_531: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_532: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_533: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_534: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_535: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_536: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_537: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_538: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_539: db 46, 76, 0
    str_540: db 58, 10, 0
    str_541: db 46, 76, 0
    str_542: db 58, 10, 0
    str_543: db 46, 76, 0
    str_544: db 58, 10, 0
    str_545: db 32, 46, 76, 0
    str_546: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_547: db 32, 32, 32, 32, 106, 109, 112, 0
    str_548: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_549: db 44, 32, 0
    str_550: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_551: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_552: db 91, 114, 98, 112, 32, 45, 32, 0
    str_553: db 93, 0
    str_554: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_555: db 44, 32, 114, 97, 120, 10, 0
    str_556: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_557: db 93, 44, 32, 114, 97, 120, 10, 0
    str_558: db 101, 110, 0
    str_559: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_560: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_561: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_562: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_563: db 32, 32, 32, 32, 106, 97, 0
    str_564: db 32, 32, 32, 32, 106, 103, 0
    str_565: db 32, 32, 32, 32, 106, 97, 101, 0
    str_566: db 32, 32, 32, 32, 106, 103, 101, 0
    str_567: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_568: db 32, 32, 32, 32, 106, 97, 101, 0
    str_569: db 32, 32, 32, 32, 106, 103, 101, 0
    str_570: db 32, 32, 32, 32, 106, 109, 112, 0
    str_571: db 32, 32, 32, 32, 106, 98, 0
    str_572: db 32, 32, 32, 32, 106, 108, 0
    str_573: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_574: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_575: db 93, 10, 0
    str_576: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_577: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_578: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_579: db 44, 32, 0
    str_580: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_581: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_582: db 91, 114, 98, 112, 32, 45, 32, 0
    str_583: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_584: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_585: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_586: db 93, 44, 32, 48, 10, 0
    str_587: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_588: db 93, 44, 32, 48, 10, 0
    str_589: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 0
    str_590: db 32, 43, 32, 0
    str_591: db 93, 44, 32, 48, 10, 0
    str_592: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_593: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_594: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_595: db 93, 10, 0
    str_596: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_597: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_598: db 93, 10, 0
    str_599: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_600: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_601: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_602: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_603: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_604: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_605: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_606: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_607: db 114, 100, 120, 0
    str_608: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_609: db 93, 10, 0
    str_610: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_611: db 93, 10, 0
    str_612: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_613: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_614: db 114, 97, 120, 0
    str_615: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_616: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_617: db 114, 97, 120, 0
    str_618: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_619: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_620: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_621: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_622: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_623: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_624: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_625: db 114, 100, 120, 0
    str_626: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_627: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_628: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_629: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_630: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_631: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_632: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_633: db 114, 100, 120, 0
    str_634: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_635: db 91, 114, 99, 120, 93, 10, 0
    str_636: db 32, 32, 32, 32, 97, 100, 100, 0
    str_637: db 32, 32, 32, 32, 115, 117, 98, 0
    str_638: db 32, 32, 32, 32, 109, 117, 108, 0
    str_639: db 32, 32, 32, 32, 100, 105, 118, 0
    str_640: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_641: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_642: db 99, 108, 10, 0
    str_643: db 114, 99, 120, 10, 0
    str_644: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_645: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_646: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_647: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_648: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_649: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_650: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_651: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_652: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_653: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_654: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_655: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_656: db 113, 119, 111, 114, 100, 32, 0
    str_657: db 113, 119, 111, 114, 100, 32, 0
    str_658: db 44, 32, 0
    str_659: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_660: db 114, 97, 120, 10, 0
    str_661: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_662: db 99, 108, 10, 0
    str_663: db 114, 99, 120, 10, 0
    str_664: db 114, 97, 120, 10, 0
    str_665: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_666: db 32, 32, 32, 32, 97, 100, 100, 0
    str_667: db 32, 32, 32, 32, 109, 117, 108, 0
    str_668: db 120, 109, 109, 48, 44, 32, 0
    str_669: db 32, 32, 32, 32, 109, 111, 118, 0
    str_670: db 120, 109, 109, 49, 44, 32, 0
    str_671: db 32, 32, 32, 32, 115, 117, 98, 0
    str_672: db 32, 32, 32, 32, 100, 105, 118, 0
    str_673: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_674: db 32, 32, 32, 32, 109, 111, 118, 0
    str_675: db 44, 32, 120, 109, 109, 48, 10, 0
    str_676: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_677: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_678: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_679: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_680: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_681: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_682: db 32, 32, 32, 32, 59, 32, 76, 0
    str_683: db 58, 32, 0
    str_684: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_685: db 93, 44, 32, 114, 97, 120, 10, 0
    str_686: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_687: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_688: db 32, 32, 32, 32, 106, 109, 112, 0
    str_689: db 32, 32, 32, 32, 106, 109, 112, 0
    str_690: db 32, 32, 32, 32, 106, 109, 112, 0
    str_691: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 99, 97, 115, 111, 39, 32, 111, 32, 39, 100, 101, 102, 101, 99, 116, 111, 39, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 39, 115, 101, 103, 117, 110, 39, 0
    str_692: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_693: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_694: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_695: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_696: db 32, 32, 32, 32, 106, 109, 112, 0
    str_697: db 32, 32, 32, 32, 106, 109, 112, 0
    str_698: db 59, 0
    str_699: db 32, 32, 32, 32, 59, 0
    str_700: db 46, 76, 0
    str_701: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_702: db 32, 32, 32, 32, 106, 0
    str_703: db 32, 32, 32, 32, 114, 101, 116, 0
    str_704: db 103, 108, 111, 98, 97, 108, 32, 0
    str_705: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 0
    str_706: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 0
    str_707: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_708: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_709: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_710: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_711: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_712: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_713: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_714: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_715: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_716: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 48, 0
    str_717: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 48, 0
    str_718: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 97, 120, 0
    str_719: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_720: db 91, 72, 68, 82, 93, 32, 0
    str_721: db 91, 76, 65, 66, 93, 32, 0
    str_722: db 91, 74, 77, 80, 93, 32, 0
    str_723: db 91, 74, 67, 67, 93, 32, 0
    str_724: db 91, 82, 69, 84, 93, 32, 0
    str_725: db 91, 67, 79, 77, 93, 32, 0
    str_726: db 91, 73, 78, 83, 93, 32, 0
    str_727: db 10, 0
    str_728: db 103, 108, 111, 98, 97, 108, 32, 0
    str_729: db 104, 117, 95, 0
    str_730: db 95, 95, 0
    str_731: db 104, 117, 95, 0
    str_732: db 95, 95, 0
    str_733: db 58, 10, 0
    str_734: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_735: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_736: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_737: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_738: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_739: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_740: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_741: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_742: db 44, 32, 0
    str_743: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_744: db 93, 44, 32, 0
    str_745: db 114, 99, 120, 10, 0
    str_746: db 114, 100, 105, 10, 0
    str_747: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 43, 32, 0
    str_748: db 93, 10, 0
    str_749: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_750: db 44, 32, 114, 97, 120, 10, 0
    str_751: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_752: db 93, 44, 32, 114, 97, 120, 10, 0
    str_753: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_754: db 44, 32, 0
    str_755: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_756: db 93, 44, 32, 0
    str_757: db 114, 99, 120, 10, 0
    str_758: db 114, 100, 120, 10, 0
    str_759: db 114, 56, 10, 0
    str_760: db 114, 57, 10, 0
    str_761: db 114, 100, 105, 10, 0
    str_762: db 114, 115, 105, 10, 0
    str_763: db 114, 100, 120, 10, 0
    str_764: db 114, 99, 120, 10, 0
    str_765: db 114, 56, 10, 0
    str_766: db 114, 57, 10, 0
    str_767: db 46, 76, 114, 101, 116, 95, 0
    str_768: db 58, 10, 0
    str_769: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_770: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_771: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_772: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_773: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_774: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_775: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_776: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_777: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_778: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_779: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_780: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_781: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_782: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_783: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_784: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_785: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_786: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_787: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_788: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_789: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_790: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_791: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_792: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_793: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_794: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_795: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_796: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_797: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_798: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_799: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_800: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_801: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_802: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_803: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_804: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_805: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_806: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_807: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_808: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_809: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_810: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_811: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_812: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_813: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_814: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_815: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_816: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_817: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_818: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_819: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_820: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_821: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_822: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_823: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_824: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_825: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_826: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_827: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_828: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_829: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_830: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_831: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_832: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_833: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_834: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_835: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_836: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_837: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_838: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_839: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_840: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_841: db 58, 32, 100, 100, 32, 0
    str_842: db 58, 32, 100, 113, 32, 0
    str_843: db 46, 48, 0
    str_844: db 44, 32, 48, 0
    str_845: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_846: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_847: db 58, 32, 100, 98, 32, 0
    str_848: db 44, 32, 0
    str_849: db 48, 10, 0
    str_850: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_851: db 32, 32, 32, 32, 0
    str_852: db 58, 32, 100, 100, 32, 0
    str_853: db 58, 32, 100, 113, 32, 0
    str_854: db 45, 0
    str_855: db 48, 46, 48, 0
    str_856: db 46, 48, 0
    str_857: db 44, 32, 48, 0
    str_858: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_859: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_860: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_861: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_862: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_863: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 0
    str_864: db 58, 32, 114, 101, 115, 98, 32, 0
    str_865: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_866: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_867: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_868: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_869: db 116, 101, 110, 111, 99, 104, 0
    str_870: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_871: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_872: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 101, 115, 0
    str_873: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 0
    str_874: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 110, 116, 101, 115, 32, 100, 101, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_875: db 102, 105, 106, 97, 0
    str_876: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_877: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_878: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_879: db 97, 110, 99, 104, 111, 32, 100, 101, 32, 99, 97, 109, 112, 111, 32, 100, 101, 32, 98, 105, 116, 115, 32, 105, 110, 118, 195, 161, 108, 105, 100, 111, 0
    str_880: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_881: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_882: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_883: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_884: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_885: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_886: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_887: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_888: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_889: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_890: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_891: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_892: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_893: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_894: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 102, 117, 110, 99, 105, 111, 110, 39, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 101, 120, 116, 101, 114, 110, 97, 39, 0
    str_895: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_896: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_897: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_898: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_899: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_900: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 114, 101, 97, 108, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_901: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_902: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_903: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_904: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_905: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_906: db 101, 120, 116, 101, 114, 110, 32, 0
    str_907: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_908: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_909: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_910: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_911: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_912: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_913: db 10, 0
    str_914: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0
    str_915: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 98, 195, 186, 102, 101, 114, 10, 0
    str_916: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 116, 97, 98, 108, 97, 10, 0
    str_917: db 99, 111, 100, 105, 99, 101, 0
    str_918: db 99, 195, 179, 100, 105, 99, 101, 0
    str_919: db 102, 117, 110, 99, 105, 111, 110, 0
    str_920: db 102, 117, 110, 99, 105, 195, 179, 110, 0
    str_921: db 118, 97, 114, 105, 97, 98, 108, 101, 0
    str_922: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 0
    str_923: db 103, 108, 111, 98, 97, 108, 0
    str_924: db 112, 117, 98, 108, 105, 99, 111, 0
    str_925: db 112, 195, 186, 98, 108, 105, 99, 111, 0
    str_926: db 101, 120, 112, 111, 114, 116, 97, 114, 0
    str_927: db 101, 120, 116, 101, 114, 110, 97, 0
    str_928: db 115, 105, 0
    str_929: db 115, 105, 110, 111, 95, 115, 105, 0
    str_930: db 115, 105, 110, 111, 0
    str_931: db 109, 105, 101, 110, 116, 114, 97, 115, 0
    str_932: db 114, 111, 109, 112, 101, 114, 0
    str_933: db 99, 111, 110, 116, 105, 110, 117, 97, 114, 0
    str_934: db 114, 101, 116, 111, 114, 110, 97, 114, 0
    str_935: db 118, 101, 114, 100, 97, 100, 101, 114, 111, 0
    str_936: db 102, 97, 108, 115, 111, 0
    str_937: db 110, 117, 108, 111, 0
    str_938: db 101, 110, 116, 54, 52, 0
    str_939: db 110, 97, 116, 56, 0
    str_940: db 99, 97, 114, 97, 99, 0
    str_941: db 108, 111, 103, 105, 99, 111, 0
    str_942: db 108, 195, 179, 103, 105, 99, 111, 0
    str_943: db 116, 101, 120, 116, 111, 0
    str_944: db 112, 117, 110, 116, 101, 114, 111, 0
    str_945: db 100, 105, 114, 0
    str_946: db 114, 101, 97, 108, 54, 52, 0
    str_947: db 112, 97, 114, 97, 0
    str_948: db 101, 110, 116, 56, 0
    str_949: db 101, 110, 116, 49, 54, 0
    str_950: db 101, 110, 116, 51, 50, 0
    str_951: db 110, 97, 116, 49, 54, 0
    str_952: db 110, 97, 116, 51, 50, 0
    str_953: db 110, 97, 116, 54, 52, 0
    str_954: db 114, 101, 97, 108, 51, 50, 0
    str_955: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_956: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_957: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_958: db 115, 101, 103, 117, 110, 0
    str_959: db 115, 101, 103, 195, 186, 110, 0
    str_960: db 99, 97, 115, 111, 0
    str_961: db 100, 101, 102, 101, 99, 116, 111, 0
    str_962: db 117, 110, 105, 111, 110, 0
    str_963: db 117, 110, 105, 195, 179, 110, 0
    str_964: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 98, 195, 186, 102, 101, 114, 32, 65, 83, 77, 10, 0
    str_965: db 57, 50, 50, 51, 51, 55, 50, 48, 51, 54, 56, 53, 52, 55, 55, 53, 56, 48, 56, 0
    str_966: db 114, 49, 50, 0
    str_967: db 114, 49, 51, 0
    str_968: db 114, 49, 52, 0
    str_969: db 114, 49, 53, 0

section .data
    glob_tok_tipo: dq 0
    glob_tok_ini: dq 0
    glob_tok_len: dq 0
    glob_tok_val: dq 0
    glob_cap_tok: dq 0
    glob_num_tok: dq 0
    glob_idx_tok: dq 0
    glob_cad_ini: dq 0
    glob_cad_len: dq 0
    glob_cap_cad: dq 0
    glob_num_cad: dq 0
    glob_num_loc: dq 0
    glob_tam_pila: dq 0
    glob_regs_usados: dq 0
    glob_func_hace_call: dq 0
    glob_num_dir: dq 0
    glob_num_glob: dq 0
    glob_num_cglob: dq 0
    glob_est_regs_usados: dq 0
    glob_cur_mod: dq 0
    glob_prox_pub: dq 0
    glob_buf_fuente_total: dq 0
    glob_cap_fuente_total: dq 0
    glob_pos_fuente_total: dq 0
    glob_umod_ruta_pos: dq 0
    glob_num_umod: dq 0
    glob_num_func: dq 0
    glob_num_est: dq 0
    glob_num_cam: dq 0
    glob_num_enum: dq 0
    glob_num_eval: dq 0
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
    glob_num_ir: dq 0
    glob_ult_linea_asm: dq 0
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
    glob_m3_mag_M: dq 0
    glob_m3_mag_s: dq 0
    glob_m3_mag_add: dq 0
    glob_m4_buf_asm: dq 0
    glob_m4_cap_asm: dq 0
    glob_m4_pos_asm: dq 0

section .bss
    rt_argc: resq 1
    rt_argv: resq 1
    rt_arg_vacio: resb 1
    rt_buf_arch: resb 524288
    rt_arch_io: resd 1
    alignb 8
    glob_pila_sangria: resb 512
    alignb 8
    glob_loc_ini: resb 16384
    alignb 8
    glob_loc_len: resb 16384
    alignb 8
    glob_loc_off: resb 16384
    alignb 8
    glob_loc_reg: resb 16384
    alignb 8
    glob_loc_es_arr: resb 16384
    alignb 8
    glob_loc_tipo: resb 16384
    alignb 8
    glob_loc_apunta: resb 16384
    alignb 8
    glob_loc_fija: resb 16384
    alignb 8
    glob_dir_ini: resb 4096
    alignb 8
    glob_dir_len: resb 4096
    alignb 8
    glob_glob_ini: resb 32768
    alignb 8
    glob_glob_len: resb 32768
    alignb 8
    glob_glob_val: resb 32768
    alignb 8
    glob_glob_es_arr: resb 32768
    alignb 8
    glob_glob_bytes: resb 32768
    alignb 8
    glob_glob_tipo: resb 32768
    alignb 8
    glob_glob_apunta: resb 32768
    alignb 8
    glob_glob_usada: resb 32768
    alignb 8
    glob_cglob_ini: resb 32768
    alignb 8
    glob_cglob_len: resb 32768
    alignb 8
    glob_cglob_val: resb 32768
    alignb 8
    glob_cglob_tipo: resb 32768
    alignb 8
    glob_cglob_ftok: resb 32768
    alignb 8
    glob_cglob_fneg: resb 32768
    alignb 8
    glob_func_ini: resb 32768
    alignb 8
    glob_func_len: resb 32768
    alignb 8
    glob_func_tok_ini: resb 32768
    alignb 8
    glob_func_tok_fin: resb 32768
    alignb 8
    glob_func_exp: resb 32768
    alignb 8
    glob_func_usada: resb 32768
    alignb 8
    glob_func_rec_est: resb 32768
    alignb 8
    glob_func_ext: resb 32768
    alignb 8
    glob_func_mod: resb 32768
    alignb 8
    glob_func_pub: resb 32768
    alignb 8
    glob_glob_mod: resb 32768
    alignb 8
    glob_umod_ini: resb 2048
    alignb 8
    glob_umod_len: resb 2048
    alignb 8
    glob_umod_src_ini: resb 2048
    alignb 8
    glob_umod_src_fin: resb 2048
    alignb 8
    glob_umod_ruta_ini: resb 2048
    alignb 8
    glob_umod_ruta_len: resb 2048
    alignb 8
    glob_umod_ruta_buf: resb 65536
    alignb 8
    glob_est_ini: resb 8192
    alignb 8
    glob_est_len: resb 8192
    alignb 8
    glob_est_tam: resb 8192
    alignb 8
    glob_est_alin: resb 8192
    alignb 8
    glob_est_cam_ini: resb 8192
    alignb 8
    glob_est_cam_num: resb 8192
    alignb 8
    glob_cam_ini: resb 65536
    alignb 8
    glob_cam_len: resb 65536
    alignb 8
    glob_cam_tipo: resb 65536
    alignb 8
    glob_cam_apunta: resb 65536
    alignb 8
    glob_cam_off: resb 65536
    alignb 8
    glob_cam_es_arr: resb 65536
    alignb 8
    glob_cam_count: resb 65536
    alignb 8
    glob_cam_bit_off: resb 65536
    alignb 8
    glob_cam_bit_w: resb 65536
    alignb 8
    glob_enum_ini: resb 4096
    alignb 8
    glob_enum_len: resb 4096
    alignb 8
    glob_enum_base: resb 4096
    alignb 8
    glob_eval_enum: resb 32768
    alignb 8
    glob_eval_ini: resb 32768
    alignb 8
    glob_eval_len: resb 32768
    alignb 8
    glob_eval_val: resb 32768
    alignb 8
    glob_bucle_ini: resb 256
    alignb 8
    glob_bucle_fin: resb 256
    alignb 8
    glob_glob_ftok: resb 32768
    alignb 8
    glob_glob_fneg: resb 32768
    alignb 8
    glob_func_ptipo: resb 393216
    alignb 8
    glob_func_rtipo: resb 32768
    alignb 8
    glob_cte_ini: resb 32768
    alignb 8
    glob_cte_len: resb 32768
    alignb 8
    glob_cte_val: resb 32768
    alignb 8
    glob_cte_32: resb 32768
    alignb 8
    glob_dif_tok: resb 512
    alignb 8
    glob_dif_nloc: resb 512
    alignb 8
    glob_bucle_dif: resb 256
    alignb 8
    glob_buf_ir: resb 2097152
    alignb 8
    glob_ir_op: resb 262144
    alignb 8
    glob_ir_ini: resb 262144
    alignb 8
    glob_ir_len: resb 262144
    alignb 8
    glob_ir_etq: resb 262144
    alignb 8
    glob_ir_vivo: resb 262144
    alignb 8
    glob_func_npar: resb 32768
    alignb 8
    glob_msg_buf: resb 256
    alignb 8
    glob_copia: resb 192
