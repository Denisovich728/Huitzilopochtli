; Generado por Xochiquetzal v0.6 (optimizador en .hu)
bits 64
default rel

section .text
global hu_init_tablas
hu_init_tablas:
    sub rsp, 8
    ; L201: emisor_asm.iniciar();
    call hu_m4_iniciar
    ; L202: cap_fuente_total = 2097152;
    mov rax, 2097152
    mov qword [rel glob_cap_fuente_total], rax
    ; L203: buf_fuente_total = util_texto.crecer_carac(nulo, 0, cap_fuente_total);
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
    ; L204: cap_tok = 131072;
    mov rax, 131072
    mov qword [rel glob_cap_tok], rax
    ; L205: tok_tipo = util_texto.crecer_ent64(nulo, 0, cap_tok);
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
    ; L206: tok_ini = util_texto.crecer_ent64(nulo, 0, cap_tok);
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
    ; L207: tok_len = util_texto.crecer_ent64(nulo, 0, cap_tok);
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
    ; L208: tok_val = util_texto.crecer_ent64(nulo, 0, cap_tok);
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
    ; L209: cap_cad = 2048;
    mov rax, 2048
    mov qword [rel glob_cap_cad], rax
    ; L210: cad_ini = util_texto.crecer_ent64(nulo, 0, cap_cad);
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
    ; L211: cad_len = util_texto.crecer_ent64(nulo, 0, cap_cad);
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
    ; L214: emisor_asm.carac_em(c);
    mov rdi, r12
    call hu_m4_carac_em
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    ; L217: emisor_asm.nl();
    call hu_m4_nl
    add rsp, 8
    ret

global hu_em_texto
hu_em_texto:
    push r12
    mov r12, rdi
    ; L220: emisor_asm.texto_em(s);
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
    ; L223: emisor_asm.rango(fuente_src, ini, len);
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
    ; L226: emisor_asm.ent(n);
    mov rdi, r12
    call hu_m4_ent
    pop r12
    ret

global hu_em_reg
hu_em_reg:
    push r12
    mov r12, rdi
    ; L229: emisor_asm.reg(r);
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
    ; L235: variable i: ent64 = 0;
    mov r14, 0
    ; L236: mientras i < len && i < 255:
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
    ; L237: msg_buf[i] = fuente_src[ini + i];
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
    ; L238: i += 1;
    add r14, 1
    jmp .L9
.L10:
    ; L239: msg_buf[i] = '\0';
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L240: consola.escribir(dir(msg_buf));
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
    ; L243: variable i: ent64 = 0;
    mov r13, 0
    ; L244: variable m: ent64 = 0;
    mov r14, 0
    ; L245: mientras m < num_umod:
.L13:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L14
    ; L246: si pos >= umod_src_ini[m] && pos < umod_src_fin[m]:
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
    ; L247: i = umod_src_ini[m];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L248: romper;
    jmp .L14
.L16:
    ; L249: m += 1;
    add r14, 1
    jmp .L13
.L14:
    ; L250: variable linea: ent64 = 1;
    mov r15, 1
    ; L251: mientras i < pos && fuente_src[i] != '\0':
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
    ; L252: si fuente_src[i] == '\n':
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L22
    ; L253: linea += 1;
    add r15, 1
    jmp .L21
.L22:
.L21:
    ; L254: i += 1;
    add r13, 1
    jmp .L18
.L19:
    ; L255: retornar linea;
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
    ; L258: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L259: consola.escribir(":");
    lea rdi, [rel str_0]
    call rt_consola_escribir
    ; L260: consola.escribir_ent(linea_de(pos));
    mov rdi, r12
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L261: consola.escribir(": error: ");
    lea rdi, [rel str_1]
    call rt_consola_escribir
    ; L262: consola.escribir(msg);
    mov rdi, r13
    call rt_consola_escribir
    ; L263: si len > 0:
    cmp r15, 0
    jle .L25
    ; L264: consola.escribir(" '");
    lea rdi, [rel str_2]
    call rt_consola_escribir
    ; L265: escribir_rango(ini, len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L266: consola.escribir("'");
    lea rdi, [rel str_3]
    call rt_consola_escribir
    jmp .L24
.L25:
.L24:
    ; L267: consola.escribir("\n");
    lea rdi, [rel str_4]
    call rt_consola_escribir
    ; L268: si pos >= 0 && fuente_src[0] != '\0':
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
    ; L269: variable l_ini: ent64 = pos;
    mov rax, r12
    mov [rbp - 8], rax
    ; L270: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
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
    ; L271: l_ini -= 1;
    sub qword [rbp - 8], 1
    jmp .L29
.L30:
    ; L272: variable l_fin: ent64 = pos;
    mov rax, r12
    mov [rbp - 16], rax
    ; L273: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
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
    ; L274: l_fin += 1;
    add qword [rbp - 16], 1
    jmp .L32
.L33:
    ; L275: si l_fin > l_ini:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L37
    ; L276: consola.escribir("  ");
    lea rdi, [rel str_5]
    call rt_consola_escribir
    ; L277: escribir_rango(l_ini, l_fin - l_ini);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    sub rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L278: consola.escribir("\n  ");
    lea rdi, [rel str_6]
    call rt_consola_escribir
    ; L279: variable k: ent64 = l_ini;
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
    ; L280: mientras k < pos:
.L38:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L39
    ; L281: variable ch: ent64 = ent64(fuente_src[k]);
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L282: si ch == 9:
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L41
    ; L283: consola.escribir("\t");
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
    ; L285: consola.escribir(" ");
    lea rdi, [rel str_8]
    call rt_consola_escribir
    jmp .L40
.L42:
.L40:
    ; L286: k += 1;
    add qword [rbp - 24], 1
    jmp .L38
.L39:
    ; L287: consola.escribir("^\n");
    lea rdi, [rel str_9]
    call rt_consola_escribir
    jmp .L36
.L37:
.L36:
    jmp .L26
.L27:
.L26:
    ; L288: sistema.terminalo(1);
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
    ; L291: si tok_tipo[idx_tok] == 3:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L46
    ; L292: error_en(tok_ini[idx_tok], msg, tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L293: error_en(tok_ini[idx_tok], msg, 0, 0);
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
    ; L296: variable k: ent64 = idx_tok - 1;
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    ; L297: si k < 0:
    cmp r15, 0
    jge .L49
    ; L298: k = 0;
    mov rax, 0
    mov r15, rax
    jmp .L48
.L49:
.L48:
    ; L299: error_en(tok_ini[k], msg, ini, len);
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
    ; L305: variable i: ent64 = 0;
    mov r15, 0
    ; L306: mientras i < len:
.L51:
    cmp r15, r13
    jge .L52
    ; L307: si b[i] == '\0' || fuente_src[ini + i] != b[i]:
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
    ; L308: retornar falso;
    xor rax, rax
    jmp .Lret_50
.L54:
    ; L309: i += 1;
    add r15, 1
    jmp .L51
.L52:
    ; L310: retornar b[i] == '\0';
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
    ; L313: si l1 != l2:
    cmp r13, r15
    je .L58
    ; L314: retornar falso;
    xor rax, rax
    jmp .Lret_56
.L58:
    ; L315: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L316: mientras i < l1:
.L59:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L60
    ; L317: si fuente_src[i1 + i] != fuente_src[i2 + i]:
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
    ; L318: retornar falso;
    xor rax, rax
    jmp .Lret_56
.L62:
    ; L319: i += 1;
    add qword [rbp - 8], 1
    jmp .L59
.L60:
    ; L320: retornar verdadero;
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
    ; L326: si (num_tok + 4) >= cap_tok:
    mov rax, [rel glob_num_tok]
    add rax, 4
    push rax
    mov rax, [rel glob_cap_tok]
    pop rcx
    cmp rcx, rax
    jl .L65
    ; L327: variable ncap: ent64 = cap_tok * 2;
    mov rax, [rel glob_cap_tok]
    shl rax, 1
    mov [rbp - 8], rax
    ; L328: tok_tipo = util_texto.crecer_ent64(tok_tipo, cap_tok, ncap);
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
    ; L329: tok_ini = util_texto.crecer_ent64(tok_ini, cap_tok, ncap);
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
    ; L330: tok_len = util_texto.crecer_ent64(tok_len, cap_tok, ncap);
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
    ; L331: tok_val = util_texto.crecer_ent64(tok_val, cap_tok, ncap);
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
    ; L332: cap_tok = ncap;
    mov rax, [rbp - 8]
    mov qword [rel glob_cap_tok], rax
    jmp .L64
.L65:
.L64:
    ; L333: tok_tipo[num_tok] = tipo;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L334: tok_ini[num_tok] = ini;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L335: tok_len[num_tok] = len;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    mov rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L336: tok_val[num_tok] = val;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    mov rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L337: num_tok += 1;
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
    ; L341: variable p: ent64 = i;
    mov rax, r13
    mov r15, rax
    ; L342: si src[p] == '#':
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L68
    ; L343: si (p + 2) < n && src[p + 1] == '#' && src[p + 2] == '#':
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
    ; L344: p += 3;
    add r15, 3
    ; L345: mientras (p + 2) < n:
.L73:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L74
    ; L346: si src[p] == '#' && src[p + 1] == '#' && src[p + 2] == '#':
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
    ; L347: retornar p + 3;
    mov rax, r15
    add rax, 3
    jmp .Lret_66
.L76:
    ; L348: p += 1;
    add r15, 1
    jmp .L73
.L74:
    ; L349: error_en(i, "comentario '###' sin cerrar", 0, 0);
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
    ; L350: mientras p < n && src[p] != '\n':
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
    ; L351: p += 1;
    add r15, 1
    jmp .L79
.L80:
    ; L352: retornar p;
    mov rax, r15
    jmp .Lret_66
.L68:
    ; L353: si src[p] == '/' && (p + 1) < n && src[p + 1] == '*':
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
    ; L354: p += 2;
    add r15, 2
    ; L355: mientras (p + 1) < n:
.L86:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L87
    ; L356: si src[p] == '*' && src[p + 1] == '/':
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
    ; L357: retornar p + 2;
    mov rax, r15
    add rax, 2
    jmp .Lret_66
.L89:
    ; L358: p += 1;
    add r15, 1
    jmp .L86
.L87:
    ; L359: error_en(i, "comentario '/*' sin cerrar", 0, 0);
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
    ; L360: retornar i;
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
    ; L364: variable src: texto = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov r14, rax
    ; L365: variable n: ent64 = base_off + len;
    mov rax, r12
    add rax, r13
    mov r15, rax
    ; L366: variable i: ent64 = base_off;
    mov rax, r12
    mov [rbp - 8], rax
    ; L367: variable al_inicio: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L368: variable tope: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L369: variable agrup: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L370: pila_sangria[0] = 0;
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L373: si len >= 3 && ent64(src[i]) == 239 && ent64(src[i + 1]) == 187 && ent64(src[i + 2]) == 191:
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
    ; L374: i += 3;
    add qword [rbp - 8], 3
    jmp .L92
.L93:
.L92:
    ; L376: mientras i < n:
.L97:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L98
    ; L377: si al_inicio == 1:
    mov rax, [rbp - 16]
    cmp rax, 1
    jne .L100
    ; L378: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L102
    ; L379: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L101
.L102:
    ; L381: variable esp: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L382: mientras i < n && src[i] == ' ':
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
    ; L383: esp += 1;
    add qword [rbp - 40], 1
    ; L384: i += 1;
    add qword [rbp - 8], 1
    jmp .L103
.L104:
    ; L385: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L107
    ; L386: romper;
    jmp .L98
.L107:
    ; L387: si src[i] == '\n' || src[i] == 13:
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
    ; L388: i += 1;
    add qword [rbp - 8], 1
    ; L389: continuar;
    jmp .L97
.L109:
    ; L390: si src[i] == '\t':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L112
    ; L391: error_en(i, "tabulador prohibido en la sangría; usa espacios (ejemplo: 4 espacios)", 0, 0);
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
    ; L392: variable tras: ent64 = saltar_comentario(src, i, n);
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
    ; L393: si tras != i:
    mov rax, [rbp - 48]
    cmp rax, [rbp - 8]
    je .L114
    ; L394: i = tras;
    mov rax, [rbp - 48]
    mov qword [rbp - 8], rax
    ; L395: continuar;
    jmp .L97
.L114:
    ; L396: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    ; L397: variable actual: ent64 = pila_sangria[tope];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L398: si esp > actual:
    mov rax, [rbp - 40]
    cmp rax, [rbp - 56]
    jle .L116
    ; L399: si tope >= 62:
    mov rax, [rbp - 24]
    cmp rax, 62
    jl .L118
    ; L400: error_en(i, "demasiados niveles de sangría", 0, 0);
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
    ; L401: tope += 1;
    add qword [rbp - 24], 1
    ; L402: pila_sangria[tope] = esp;
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L403: agregar_tok(1, i, 0, 0);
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
    ; L405: mientras esp < pila_sangria[tope] && tope > 0:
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
    ; L406: tope -= 1;
    sub qword [rbp - 24], 1
    ; L407: agregar_tok(2, i, 0, 0);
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
    ; L408: si esp != pila_sangria[tope]:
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
    ; L409: error_en(i, "sangría inconsistente; alinea el bloque con el mismo número de espacios", 0, 0);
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
    ; L411: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L125
    ; L412: romper;
    jmp .L98
.L125:
    ; L414: variable c: carac = src[i];
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 64], rax
    ; L415: si c == ' ' || c == '\t' || c == 13:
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
    ; L416: i += 1;
    add qword [rbp - 8], 1
    ; L417: continuar;
    jmp .L97
.L127:
    ; L418: si c == '\n':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L131
    ; L419: i += 1;
    add qword [rbp - 8], 1
    ; L420: al_inicio = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    ; L421: continuar;
    jmp .L97
.L131:
    ; L422: variable tras_c: ent64 = saltar_comentario(src, i, n);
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
    ; L423: si tras_c != i:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 8]
    je .L133
    ; L424: i = tras_c;
    mov rax, [rbp - 72]
    mov qword [rbp - 8], rax
    ; L425: continuar;
    jmp .L97
.L133:
    ; L427: si c == '"':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L135
    ; L428: i += 1;
    add qword [rbp - 8], 1
    ; L429: variable c_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 80], rax
    ; L430: mientras i < n && src[i] != '"' && src[i] != '\n':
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
    ; L431: si src[i] == '\\' && (i + 1) < n:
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
    ; L432: i += 2;
    add qword [rbp - 8], 2
    ; L433: continuar;
    jmp .L136
.L141:
    ; L434: i += 1;
    add qword [rbp - 8], 1
    jmp .L136
.L137:
    ; L435: variable c_len: ent64 = i - c_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L436: si i >= n || src[i] != '"':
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
    ; L437: error_en(c_ini, "cadena de texto sin cerrar", 0, 0);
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
    ; L438: i += 1;
    add qword [rbp - 8], 1
    ; L439: agregar_tok(5, c_ini, c_len, 0);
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
    ; L440: continuar;
    jmp .L97
.L135:
    ; L442: si c == '\'':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L147
    ; L443: i += 1;
    add qword [rbp - 8], 1
    ; L444: variable cv: ent64 = 0;
    mov rax, 0
    mov [rbp - 96], rax
    ; L445: si i < n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L149
    ; L446: si src[i] == '\\' && (i + 1) < n:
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
    ; L447: i += 1;
    add qword [rbp - 8], 1
    ; L448: si src[i] == 'n':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L154
    ; L449: cv = 10;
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
    ; L451: cv = 9;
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
    ; L453: cv = 0;
    mov rax, 0
    mov qword [rbp - 96], rax
    jmp .L153
.L156:
    ; L455: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L153:
    jmp .L150
.L151:
    ; L457: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L150:
    ; L458: i += 1;
    add qword [rbp - 8], 1
    jmp .L148
.L149:
.L148:
    ; L459: si i >= n || src[i] != '\'':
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
    ; L460: error_en(i - 1, "literal de carácter mal formado (ejemplo: 'a' o '\\n')", 0, 0);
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
    ; L461: i += 1;
    add qword [rbp - 8], 1
    ; L462: agregar_tok(6, i - 1, 0, cv);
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
    ; L463: continuar;
    jmp .L97
.L147:
    ; L465: si util_texto.es_digito(c):
    movzx eax, byte [rbp - 64]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jz .L161
    ; L466: variable val: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L467: variable base: ent64 = 10;
    mov rax, 10
    mov [rbp - 112], rax
    ; L468: si c == '0' && (i + 1) < n:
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
    ; L469: si src[i + 1] == 'x' || src[i + 1] == 'X':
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
    ; L470: base = 16;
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
    ; L472: base = 2;
    mov rax, 2
    mov qword [rbp - 112], rax
    jmp .L165
.L168:
.L165:
    jmp .L162
.L163:
.L162:
    ; L473: si base != 10:
    mov rax, [rbp - 112]
    cmp rax, 10
    je .L171
    ; L474: i += 2;
    add qword [rbp - 8], 2
    ; L475: variable digitos: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L476: variable significativos: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L477: mientras i < n && (src[i] == '_' || (util_texto.valor_digito(src[i]) >= 0 && util_texto.valor_digito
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
    ; L478: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L178
    ; L479: val = val * base + util_texto.valor_digito(src[i]);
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
    ; L480: digitos += 1;
    add qword [rbp - 120], 1
    ; L481: si val != 0:
    mov rax, [rbp - 104]
    cmp rax, 0
    je .L180
    ; L482: significativos += 1;
    add qword [rbp - 128], 1
    jmp .L179
.L180:
.L179:
    jmp .L177
.L178:
.L177:
    ; L483: i += 1;
    add qword [rbp - 8], 1
    jmp .L172
.L173:
    ; L484: si digitos == 0 || (base == 16 && significativos > 16) || (base == 2 && significativos > 64):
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
    ; L485: error_en(i - 1, "número mal formado", 0, 0);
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
    ; L486: si i < n && (util_texto.es_digito(src[i]) || util_texto.len_letra_utf8(src, i, n) > 0):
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
    ; L487: error_en(i, "número mal formado", 0, 0);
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
    ; L488: agregar_tok(4, i - 1, 0, val);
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
    ; L489: continuar;
    jmp .L97
.L171:
    ; L490: mientras i < n && (util_texto.es_digito(src[i]) || src[i] == '_'):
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
    ; L491: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L196
    ; L492: val = val * 10 + (ent64(src[i]) - 48);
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
    ; L493: i += 1;
    add qword [rbp - 8], 1
    jmp .L191
.L192:
    ; L494: si (i + 1) < n && src[i] == '.' && util_texto.es_digito(src[i + 1]):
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
    ; L496: variable r_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 136], rax
    ; L497: mientras r_ini > 0 && (util_texto.es_digito(src[r_ini - 1]) || src[r_ini - 1] == '_'):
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
    ; L498: r_ini -= 1;
    sub qword [rbp - 136], 1
    jmp .L201
.L202:
    ; L499: i += 1;
    add qword [rbp - 8], 1
    ; L500: mientras i < n && (util_texto.es_digito(src[i]) || src[i] == '_'):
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
    ; L501: i += 1;
    add qword [rbp - 8], 1
    jmp .L205
.L206:
    ; L502: si i < n && (src[i] == 'e' || src[i] == 'E'):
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
    ; L503: i += 1;
    add qword [rbp - 8], 1
    ; L504: si i < n && (src[i] == '+' || src[i] == '-'):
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
    ; L505: i += 1;
    add qword [rbp - 8], 1
    jmp .L213
.L214:
.L213:
    ; L506: si i >= n || !util_texto.es_digito(src[i]):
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
    ; L507: error_en(i - 1, "número mal formado", 0, 0);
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
    ; L508: mientras i < n && util_texto.es_digito(src[i]):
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
    ; L509: i += 1;
    add qword [rbp - 8], 1
    jmp .L220
.L221:
    jmp .L209
.L210:
.L209:
    ; L510: si i < n && (util_texto.es_digito(src[i]) || util_texto.len_letra_utf8(src, i, n) > 0):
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
    ; L511: error_en(i, "número mal formado", 0, 0);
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
    ; L512: agregar_tok(7, r_ini, i - r_ini, 0);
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
    ; L513: continuar;
    jmp .L97
.L198:
    ; L514: si i < n && util_texto.len_letra_utf8(src, i, n) > 0:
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
    ; L515: error_en(i, "número mal formado", 0, 0);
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
    ; L516: agregar_tok(4, i - 1, 0, val);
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
    ; L517: continuar;
    jmp .L97
.L161:
    ; L519: variable ll: ent64 = util_texto.len_letra_utf8(src, i, n);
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
    ; L520: si ll > 0:
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L231
    ; L521: variable p_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 152], rax
    ; L522: i += ll;
    mov rax, [rbp - 144]
    add qword [rbp - 8], rax
    ; L523: mientras i < n:
.L232:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L233
    ; L524: si util_texto.es_digito(src[i]):
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m1_es_digito
    test rax, rax
    jz .L235
    ; L525: i += 1;
    add qword [rbp - 8], 1
    jmp .L234
.L235:
    ; L527: variable l2: ent64 = util_texto.len_letra_utf8(src, i, n);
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
    ; L528: si l2 > 0:
    mov rax, [rbp - 160]
    cmp rax, 0
    jle .L237
    ; L529: i += l2;
    mov rax, [rbp - 160]
    add qword [rbp - 8], rax
    jmp .L236
.L237:
    ; L531: romper;
    jmp .L233
.L236:
.L234:
    jmp .L232
.L233:
    ; L532: variable p_len: ent64 = i - p_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 152]
    mov [rbp - 168], rax
    ; L533: variable kw: ent64 = palabras_clave.buscar_kw(fuente_src, p_ini, p_len);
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
    ; L534: agregar_tok(kw, p_ini, p_len, 0);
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
    ; L535: continuar;
    jmp .L97
.L231:
    ; L537: variable sig: carac = '\0';
    mov rax, 0
    mov [rbp - 184], rax
    ; L538: si (i + 1) < n:
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    jge .L239
    ; L539: sig = src[i + 1];
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 184], rax
    jmp .L238
.L239:
.L238:
    ; L541: variable ter: carac = '\0';
    mov rax, 0
    mov [rbp - 192], rax
    ; L542: si (i + 2) < n:
    mov rax, [rbp - 8]
    add rax, 2
    cmp rax, r15
    jge .L241
    ; L543: ter = src[i + 2];
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 192], rax
    jmp .L240
.L241:
.L240:
    ; L544: si c == '<' && sig == '<':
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
    ; L545: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L246
    ; L546: agregar_tok(90, i, 3, 0);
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
    ; L547: i += 3;
    add qword [rbp - 8], 3
    jmp .L245
.L246:
    ; L549: agregar_tok(81, i, 2, 0);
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
    ; L550: i += 2;
    add qword [rbp - 8], 2
.L245:
    ; L551: continuar;
    jmp .L97
.L243:
    ; L552: si c == '>' && sig == '>':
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
    ; L553: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L251
    ; L554: agregar_tok(91, i, 3, 0);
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
    ; L555: i += 3;
    add qword [rbp - 8], 3
    jmp .L250
.L251:
    ; L557: agregar_tok(82, i, 2, 0);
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
    ; L558: i += 2;
    add qword [rbp - 8], 2
.L250:
    ; L559: continuar;
    jmp .L97
.L248:
    ; L560: si c == '.' && sig == '.':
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
    ; L561: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L256
    ; L562: agregar_tok(95, i, 3, 0);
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
    ; L563: i += 3;
    add qword [rbp - 8], 3
    jmp .L255
.L256:
    ; L565: agregar_tok(94, i, 2, 0);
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
    ; L566: i += 2;
    add qword [rbp - 8], 2
.L255:
    ; L567: continuar;
    jmp .L97
.L253:
    ; L568: si c == '&' && sig == '=':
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
    ; L569: agregar_tok(87, i, 2, 0);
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
    ; L570: i += 2;
    add qword [rbp - 8], 2
    ; L571: continuar;
    jmp .L97
.L258:
    ; L572: si c == '|' && sig == '=':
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
    ; L573: agregar_tok(88, i, 2, 0);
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
    ; L574: i += 2;
    add qword [rbp - 8], 2
    ; L575: continuar;
    jmp .L97
.L261:
    ; L576: si c == '^' && sig == '=':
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
    ; L577: agregar_tok(89, i, 2, 0);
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
    ; L578: i += 2;
    add qword [rbp - 8], 2
    ; L579: continuar;
    jmp .L97
.L264:
    ; L580: si c == '-' && sig == '>':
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
    ; L581: agregar_tok(83, i, 2, 0);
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
    ; L582: i += 2;
    add qword [rbp - 8], 2
    ; L583: continuar;
    jmp .L97
.L267:
    ; L584: si c == '<' && sig == '=':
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
    ; L585: agregar_tok(62, i, 2, 0);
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
    ; L586: i += 2;
    add qword [rbp - 8], 2
    ; L587: continuar;
    jmp .L97
.L270:
    ; L588: si c == '>' && sig == '=':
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
    ; L589: agregar_tok(63, i, 2, 0);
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
    ; L590: i += 2;
    add qword [rbp - 8], 2
    ; L591: continuar;
    jmp .L97
.L273:
    ; L592: si c == '=' && sig == '=':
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
    ; L593: agregar_tok(64, i, 2, 0);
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
    ; L594: i += 2;
    add qword [rbp - 8], 2
    ; L595: continuar;
    jmp .L97
.L276:
    ; L596: si c == '!' && sig == '=':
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
    ; L597: agregar_tok(65, i, 2, 0);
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
    ; L598: i += 2;
    add qword [rbp - 8], 2
    ; L599: continuar;
    jmp .L97
.L279:
    ; L600: si c == '+' && sig == '=':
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
    ; L601: agregar_tok(67, i, 2, 0);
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
    ; L602: i += 2;
    add qword [rbp - 8], 2
    ; L603: continuar;
    jmp .L97
.L282:
    ; L604: si c == '-' && sig == '=':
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
    ; L605: agregar_tok(68, i, 2, 0);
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
    ; L606: i += 2;
    add qword [rbp - 8], 2
    ; L607: continuar;
    jmp .L97
.L285:
    ; L608: si c == '*' && sig == '=':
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
    ; L609: agregar_tok(84, i, 2, 0);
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
    ; L610: i += 2;
    add qword [rbp - 8], 2
    ; L611: continuar;
    jmp .L97
.L288:
    ; L612: si c == '/' && sig == '=':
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
    ; L613: agregar_tok(85, i, 2, 0);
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
    ; L614: i += 2;
    add qword [rbp - 8], 2
    ; L615: continuar;
    jmp .L97
.L291:
    ; L616: si c == '%' && sig == '=':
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
    ; L617: agregar_tok(86, i, 2, 0);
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
    ; L618: i += 2;
    add qword [rbp - 8], 2
    ; L619: continuar;
    jmp .L97
.L294:
    ; L620: si c == '&' && sig == '&':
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
    ; L621: agregar_tok(74, i, 2, 0);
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
    ; L622: i += 2;
    add qword [rbp - 8], 2
    ; L623: continuar;
    jmp .L97
.L297:
    ; L624: si c == '|' && sig == '|':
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
    ; L625: agregar_tok(75, i, 2, 0);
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
    ; L626: i += 2;
    add qword [rbp - 8], 2
    ; L627: continuar;
    jmp .L97
.L300:
    ; L629: i += 1;
    add qword [rbp - 8], 1
    ; L630: si c == ':':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L303
    ; L631: agregar_tok(50, i - 1, 1, 0);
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
    ; L633: agregar_tok(51, i - 1, 1, 0);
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
    ; L635: agrup += 1;
    add qword [rbp - 32], 1
    ; L636: agregar_tok(52, i - 1, 1, 0);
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
    ; L638: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L308
    ; L639: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L307
.L308:
.L307:
    ; L640: agregar_tok(53, i - 1, 1, 0);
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
    ; L642: agrup += 1;
    add qword [rbp - 32], 1
    ; L643: agregar_tok(54, i - 1, 1, 0);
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
    ; L645: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L312
    ; L646: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L311
.L312:
.L311:
    ; L647: agregar_tok(55, i - 1, 1, 0);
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
    ; L649: agrup += 1;
    add qword [rbp - 32], 1
    ; L650: agregar_tok(56, i - 1, 1, 0);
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
    ; L652: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L316
    ; L653: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L315
.L316:
.L315:
    ; L654: agregar_tok(57, i - 1, 1, 0);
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
    ; L656: agregar_tok(58, i - 1, 1, 0);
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
    ; L658: agregar_tok(59, i - 1, 1, 0);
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
    ; L660: agregar_tok(60, i - 1, 1, 0);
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
    ; L662: agregar_tok(61, i - 1, 1, 0);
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
    ; L664: agregar_tok(66, i - 1, 1, 0);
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
    ; L666: agregar_tok(69, i - 1, 1, 0);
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
    ; L668: agregar_tok(70, i - 1, 1, 0);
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
    ; L670: agregar_tok(71, i - 1, 1, 0);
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
    ; L672: agregar_tok(72, i - 1, 1, 0);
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
    ; L674: agregar_tok(73, i - 1, 1, 0);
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
    ; L676: agregar_tok(76, i - 1, 1, 0);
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
    ; L678: agregar_tok(77, i - 1, 1, 0);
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
    ; L680: agregar_tok(78, i - 1, 1, 0);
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
    ; L682: agregar_tok(79, i - 1, 1, 0);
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
    ; L684: agregar_tok(80, i - 1, 1, 0);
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
    ; L686: variable clen: ent64 = util_texto.len_utf8_car(src, i - 1, n);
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
    ; L687: error_en(i - 1, "carácter no reconocido", i - 1, clen);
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
    ; L689: mientras tope > 0:
.L332:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L333
    ; L690: tope -= 1;
    sub qword [rbp - 24], 1
    ; L691: agregar_tok(2, i, 0, 0);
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
    ; L692: retornar num_tok;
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
    ; L695: variable m: ent64 = 0;
    mov r13, 0
    ; L696: mientras m < num_umod:
.L335:
    mov rax, r13
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L336
    ; L697: si umod_ruta_len[m] == r_len:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_umod_ruta_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    jne .L338
    ; L698: variable k: ent64 = 0;
    mov r14, 0
    ; L699: variable ig: ent64 = 1;
    mov r15, 1
    ; L700: mientras k < r_len:
.L339:
    cmp r14, r12
    jge .L340
    ; L701: si umod_ruta_buf[umod_ruta_ini[m] + k] != msg_buf[k]:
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
    ; L702: ig = 0;
    mov rax, 0
    mov r15, rax
    ; L703: romper;
    jmp .L340
.L342:
    ; L704: k += 1;
    add r14, 1
    jmp .L339
.L340:
    ; L705: si ig == 1:
    cmp r15, 1
    jne .L344
    ; L706: retornar m;
    mov rax, r13
    jmp .Lret_334
.L344:
    jmp .L337
.L338:
.L337:
    ; L707: m += 1;
    add r13, 1
    jmp .L335
.L336:
    ; L708: retornar -1;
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
    ; L711: variable ini: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov r13, rax
    ; L712: variable k: ent64 = 0;
    mov r14, 0
    ; L713: mientras src[k] != '\0':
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
    ; L714: si (pos_fuente_total + 16) >= cap_fuente_total:
    mov rax, [rel glob_pos_fuente_total]
    add rax, 16
    push rax
    mov rax, [rel glob_cap_fuente_total]
    pop rcx
    cmp rcx, rax
    jl .L349
    ; L715: variable ncap: ent64 = cap_fuente_total * 2;
    mov rax, [rel glob_cap_fuente_total]
    shl rax, 1
    mov r15, rax
    ; L716: buf_fuente_total = util_texto.crecer_carac(buf_fuente_total, cap_fuente_total, ncap);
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
    ; L717: cap_fuente_total = ncap;
    mov rax, r15
    mov qword [rel glob_cap_fuente_total], rax
    ; L718: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    jmp .L348
.L349:
.L348:
    ; L719: buf_fuente_total[pos_fuente_total] = src[k];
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
    ; L720: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L721: k += 1;
    add r14, 1
    jmp .L346
.L347:
    ; L722: buf_fuente_total[pos_fuente_total] = '\0';
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, 0
    pop rdx
    mov rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L723: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L724: retornar ini;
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
    ; L727: variable src0: texto = archivo.leelo(ruta_in);
    mov rdi, r12
    call rt_arch_leelo
    mov r13, rax
    ; L728: si src0 == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L352
    ; L729: consola.escribir("Error: no se pudo leer entrada\n");
    lea rdi, [rel str_23]
    call rt_consola_escribir
    ; L730: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L351
.L352:
.L351:
    ; L731: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    ; L732: pos_fuente_total = 0;
    mov rax, 0
    mov qword [rel glob_pos_fuente_total], rax
    ; L733: num_tok = 0;
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    ; L734: num_umod = 0;
    mov rax, 0
    mov qword [rel glob_num_umod], rax
    ; L735: umod_ruta_pos = 0;
    mov rax, 0
    mov qword [rel glob_umod_ruta_pos], rax
    ; L737: variable len0: ent64 = util_texto.longitud_texto(src0);
    mov rdi, r13
    call hu_m1_longitud_texto
    mov r14, rax
    ; L738: copiar_a_fuente_total(src0);
    mov rdi, r13
    call hu_copiar_a_fuente_total
    ; L739: tokenizar_desde(0, len0);
    mov rax, 0
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L741: variable dir_len: ent64 = 0;
    mov r15, 0
    ; L742: variable ri: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L743: mientras ruta_in[ri] != '\0':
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
    ; L744: si ruta_in[ri] == '/' || ruta_in[ri] == '\\':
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
    ; L745: dir_len = ri + 1;
    mov rax, [rbp - 8]
    add rax, 1
    mov r15, rax
    jmp .L355
.L356:
.L355:
    ; L746: ri += 1;
    add qword [rbp - 8], 1
    jmp .L353
.L354:
    ; L748: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L749: mientras p < num_tok:
.L358:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    jge .L359
    ; L750: si tok_tipo[p] == 10 && (p + 3) < num_tok && tok_tipo[p + 1] == 60 && tok_tipo[p + 2] == 3:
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
    ; L751: si !rango_igual_cstr(tok_ini[p + 2], tok_len[p + 2], "tenoch"):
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
    ; L752: variable q: ent64 = p + 2;
    mov rax, [rbp - 16]
    add rax, 2
    mov [rbp - 24], rax
    ; L753: variable seg_ini: ent64 = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L754: variable seg_len: ent64 = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L755: variable rp: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L756: variable d: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L757: mientras d < dir_len && rp < 240:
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
    ; L758: msg_buf[rp] = ruta_in[d];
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
    ; L759: rp += 1;
    add qword [rbp - 48], 1
    ; L760: d += 1;
    add qword [rbp - 56], 1
    jmp .L367
.L368:
    ; L761: variable rel_ini: ent64 = rp;
    mov rax, [rbp - 48]
    mov [rbp - 64], rax
    ; L762: mientras q < num_tok && tok_tipo[q] == 3:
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
    ; L763: seg_ini = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    ; L764: seg_len = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 40], rax
    ; L765: variable s: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L766: mientras s < seg_len && rp < 240:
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
    ; L767: msg_buf[rp] = buf_fuente_total[seg_ini + s];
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
    ; L768: rp += 1;
    add qword [rbp - 48], 1
    ; L769: s += 1;
    add qword [rbp - 72], 1
    jmp .L373
.L374:
    ; L770: q += 1;
    add qword [rbp - 24], 1
    ; L771: si q < num_tok && tok_tipo[q] == 59:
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
    ; L772: msg_buf[rp] = '/';
    mov rax, [rbp - 48]
    push rax
    mov rax, 47
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L773: rp += 1;
    add qword [rbp - 48], 1
    ; L774: q += 1;
    add qword [rbp - 24], 1
    jmp .L376
.L377:
    ; L776: romper;
    jmp .L371
.L376:
    jmp .L370
.L371:
    ; L777: msg_buf[rp] = '.';
    mov rax, [rbp - 48]
    push rax
    mov rax, 46
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L778: msg_buf[rp + 1] = 'h';
    mov rax, [rbp - 48]
    add rax, 1
    push rax
    mov rax, 104
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L779: msg_buf[rp + 2] = 'u';
    mov rax, [rbp - 48]
    add rax, 2
    push rax
    mov rax, 117
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L780: msg_buf[rp + 3] = '\0';
    mov rax, [rbp - 48]
    add rax, 3
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L781: rp += 3;
    add qword [rbp - 48], 3
    ; L782: si buscar_umod_ruta(rp) == -1:
    mov rdi, [rbp - 48]
    call hu_buscar_umod_ruta
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L380
    ; L783: variable m_src: texto = archivo.leelo(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_arch_leelo
    mov [rbp - 80], rax
    ; L784: si m_src == nulo && dir_len > 0:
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
    ; L785: variable alt: carac[256];
    ; L786: variable ak: ent64 = 0;
    mov rax, 0
    mov [rbp - 344], rax
    ; L787: mientras (rel_ini + ak) <= rp && ak < 255:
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
    ; L788: alt[ak] = msg_buf[rel_ini + ak];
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
    ; L789: ak += 1;
    add qword [rbp - 344], 1
    jmp .L384
.L385:
    ; L790: m_src = archivo.leelo(dir(alt));
    lea rdi, [rbp - 336]
    call rt_arch_leelo
    mov qword [rbp - 80], rax
    jmp .L381
.L382:
.L381:
    ; L791: si m_src == nulo:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L388
    ; L792: error_en(tok_ini[p + 2], "no se pudo abrir el módulo", seg_ini, seg_len);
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
    ; L793: si num_umod >= 255:
    mov rax, [rel glob_num_umod]
    cmp rax, 255
    jl .L390
    ; L794: error_en(tok_ini[p + 2], "demasiados módulos importados", 0, 0);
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
    ; L795: variable m_id: ent64 = num_umod + 1;
    mov rax, [rel glob_num_umod]
    add rax, 1
    mov [rbp - 352], rax
    ; L796: variable m_base: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov [rbp - 360], rax
    ; L797: variable m_len: ent64 = util_texto.longitud_texto(m_src);
    mov rdi, [rbp - 80]
    call hu_m1_longitud_texto
    mov [rbp - 368], rax
    ; L798: copiar_a_fuente_total(m_src);
    mov rdi, [rbp - 80]
    call hu_copiar_a_fuente_total
    ; L799: umod_ini[num_umod] = seg_ini;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_umod_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L800: umod_len[num_umod] = seg_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_umod_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L801: umod_src_ini[num_umod] = m_base;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_umod_src_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L802: umod_src_fin[num_umod] = m_base + m_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    add rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_umod_src_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L803: umod_ruta_ini[num_umod] = umod_ruta_pos;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rel glob_umod_ruta_pos]
    pop rdx
    lea rcx, [rel glob_umod_ruta_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L804: umod_ruta_len[num_umod] = rp;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_umod_ruta_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L805: variable rc: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L806: mientras rc < rp && umod_ruta_pos < 16380:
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
    ; L807: umod_ruta_buf[umod_ruta_pos] = msg_buf[rc];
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
    ; L808: umod_ruta_pos += 1;
    add qword [rel glob_umod_ruta_pos], 1
    ; L809: rc += 1;
    add qword [rbp - 376], 1
    jmp .L391
.L392:
    ; L810: num_umod += 1;
    add qword [rel glob_num_umod], 1
    ; L811: agregar_tok(48, 0, 0, m_id);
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
    ; L812: tokenizar_desde(m_base, m_len);
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L813: agregar_tok(49, 0, 0, 0);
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
    ; L814: p = q;
    mov rax, [rbp - 24]
    mov qword [rbp - 16], rax
    jmp .L365
.L366:
.L365:
    jmp .L360
.L361:
.L360:
    ; L815: p += 1;
    add qword [rbp - 16], 1
    jmp .L358
.L359:
    ; L816: agregar_tok(0, pos_fuente_total, 0, 0);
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
    ; L822: variable r: ent64 = cont_etq;
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    ; L823: cont_etq += 1;
    add qword [rel glob_cont_etq], 1
    ; L824: retornar r;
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
    ; L827: variable i: ent64 = 0;
    mov r14, 0
    ; L828: mientras i < num_dir:
.L396:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L397
    ; L829: si rangos_iguales(dir_ini[i], dir_len[i], ini, len):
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
    ; L830: retornar verdadero;
    mov rax, 1
    jmp .Lret_395
.L399:
    ; L831: i += 1;
    add r14, 1
    jmp .L396
.L397:
    ; L832: retornar falso;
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
    ; L835: si num_loc >= 2048:
    mov rax, [rel glob_num_loc]
    cmp rax, 2048
    jl .L402
    ; L836: error_tok("demasiadas variables en una funcion");
    lea rdi, [rel str_27]
    call hu_error_tok
    jmp .L401
.L402:
.L401:
    ; L837: si opt_activo == 1 && es_arr == 0 && tp_tipo < 100 && es_flotante(tp_tipo) == 0 && regs_usados < 4 &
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
    ; L838: variable reg: ent64 = 12 + regs_usados;
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L839: regs_usados += 1;
    add qword [rel glob_regs_usados], 1
    ; L840: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L841: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L842: loc_off[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L843: loc_reg[num_loc] = reg;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L844: loc_es_arr[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L845: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L846: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L847: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L848: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L849: retornar 0;
    mov rax, 0
    jmp .Lret_400
.L404:
    ; L851: variable alin: ent64 = ((bytes + 7) / 8) * 8;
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
    ; L852: si alin < 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L411
    ; L853: alin = 8;
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L410
.L411:
.L410:
    ; L854: tam_pila += alin;
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    ; L855: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L856: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L857: loc_off[num_loc] = tam_pila;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L858: loc_reg[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L859: loc_es_arr[num_loc] = es_arr;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L860: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L861: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L862: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L863: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L864: retornar tam_pila;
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
    ; L867: variable i: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r14, rax
    ; L868: mientras i > 0:
.L413:
    cmp r14, 0
    jle .L414
    ; L869: i -= 1;
    sub r14, 1
    ; L870: si rangos_iguales(loc_ini[i], loc_len[i], ini, len):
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
    ; L871: retornar i;
    mov rax, r14
    jmp .Lret_412
.L416:
    jmp .L413
.L414:
    ; L872: retornar -1;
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
    ; L875: variable i: ent64 = 0;
    mov r14, 0
    ; L876: mientras i < num_glob:
.L418:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L419
    ; L877: si glob_mod[i] == cur_mod && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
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
    ; L878: retornar i;
    mov rax, r14
    jmp .Lret_417
.L421:
    ; L879: i += 1;
    add r14, 1
    jmp .L418
.L419:
    ; L880: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L424
    ; L881: i = 0;
    mov rax, 0
    mov r14, rax
    ; L882: mientras i < num_glob:
.L425:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L426
    ; L883: si glob_mod[i] == 0 && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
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
    ; L884: retornar i;
    mov rax, r14
    jmp .Lret_417
.L428:
    ; L885: i += 1;
    add r14, 1
    jmp .L425
.L426:
    jmp .L423
.L424:
.L423:
    ; L886: retornar -1;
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
    ; L889: variable i: ent64 = 0;
    mov r14, 0
    ; L890: mientras i < num_cglob:
.L431:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L432
    ; L891: si rangos_iguales(cglob_ini[i], cglob_len[i], ini, len):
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
    ; L892: retornar i;
    mov rax, r14
    jmp .Lret_430
.L434:
    ; L893: i += 1;
    add r14, 1
    jmp .L431
.L432:
    ; L894: retornar -1;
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
    ; L897: variable i: ent64 = 0;
    mov r14, 0
    ; L898: mientras i < num_func:
.L436:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L437
    ; L899: si func_rec_est[i] == -1 && func_mod[i] == cur_mod && rangos_iguales(func_ini[i], func_len[i], ini, 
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
    ; L900: retornar i;
    mov rax, r14
    jmp .Lret_435
.L439:
    ; L901: i += 1;
    add r14, 1
    jmp .L436
.L437:
    ; L902: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L443
    ; L903: i = 0;
    mov rax, 0
    mov r14, rax
    ; L904: mientras i < num_func:
.L444:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L445
    ; L905: si func_rec_est[i] == -1 && func_mod[i] == 0 && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    ; L906: retornar i;
    mov rax, r14
    jmp .Lret_435
.L447:
    ; L907: i += 1;
    add r14, 1
    jmp .L444
.L445:
    jmp .L442
.L443:
.L442:
    ; L908: retornar -1;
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
    ; L911: variable m: ent64 = 0;
    mov r14, 0
    ; L912: mientras m < num_umod:
.L451:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L452
    ; L913: si rangos_iguales(umod_ini[m], umod_len[m], ini, len):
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
    ; L914: retornar m + 1;
    mov rax, r14
    add rax, 1
    jmp .Lret_450
.L454:
    ; L915: m += 1;
    add r14, 1
    jmp .L451
.L452:
    ; L916: retornar -1;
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
    ; L919: variable i: ent64 = 0;
    mov r15, 0
    ; L920: mientras i < num_func:
.L456:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L457
    ; L921: si func_rec_est[i] == -1 && func_mod[i] == m_id && rangos_iguales(func_ini[i], func_len[i], ini, len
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
    ; L922: retornar i;
    mov rax, r15
    jmp .Lret_455
.L459:
    ; L923: i += 1;
    add r15, 1
    jmp .L456
.L457:
    ; L924: retornar -1;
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
    ; L927: si func_ext[fi] == 1:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L464
    ; L928: em_rango(func_ini[fi], func_len[fi]);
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
    ; L930: em_texto("hu_m");
    lea rdi, [rel str_28]
    call hu_em_texto
    ; L931: em_ent(func_mod[fi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L932: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L933: em_rango(func_ini[fi], func_len[fi]);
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
    ; L935: em_texto("hu_");
    lea rdi, [rel str_29]
    call hu_em_texto
    ; L936: em_rango(func_ini[fi], func_len[fi]);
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
    ; L939: si glob_mod[gi] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L468
    ; L940: em_texto("glob_m");
    lea rdi, [rel str_30]
    call hu_em_texto
    ; L941: em_ent(glob_mod[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L942: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L943: em_rango(glob_ini[gi], glob_len[gi]);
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
    ; L945: em_texto("glob_");
    lea rdi, [rel str_31]
    call hu_em_texto
    ; L946: em_rango(glob_ini[gi], glob_len[gi]);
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
    ; L949: variable i: ent64 = 0;
    mov r14, 0
    ; L950: mientras i < num_est:
.L470:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L471
    ; L951: si rangos_iguales(est_ini[i], est_len[i], ini, len):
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
    ; L952: retornar i;
    mov rax, r14
    jmp .Lret_469
.L473:
    ; L953: i += 1;
    add r14, 1
    jmp .L470
.L471:
    ; L954: retornar -1;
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
    ; L957: variable c: ent64 = est_cam_ini[s_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L958: variable fin_c: ent64 = c + est_cam_num[s_idx];
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L959: mientras c < fin_c:
.L475:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L476
    ; L960: si rangos_iguales(cam_ini[c], cam_len[c], ini, len):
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
    ; L961: retornar c;
    mov rax, r15
    jmp .Lret_474
.L478:
    ; L962: c += 1;
    add r15, 1
    jmp .L475
.L476:
    ; L963: retornar -1;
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
    ; L966: variable i: ent64 = 0;
    mov r15, 0
    ; L967: mientras i < num_func:
.L480:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L481
    ; L968: si func_rec_est[i] == s_idx && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    ; L969: retornar i;
    mov rax, r15
    jmp .Lret_479
.L483:
    ; L970: i += 1;
    add r15, 1
    jmp .L480
.L481:
    ; L971: retornar -1;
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
    ; L974: variable i: ent64 = 0;
    mov r14, 0
    ; L975: mientras i < num_enum:
.L486:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_enum]
    pop rcx
    cmp rcx, rax
    jge .L487
    ; L976: si rangos_iguales(enum_ini[i], enum_len[i], ini, len):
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
    ; L977: retornar i;
    mov rax, r14
    jmp .Lret_485
.L489:
    ; L978: i += 1;
    add r14, 1
    jmp .L486
.L487:
    ; L979: retornar -1;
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
    ; L982: variable i: ent64 = 0;
    mov r15, 0
    ; L983: mientras i < num_eval:
.L491:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_eval]
    pop rcx
    cmp rcx, rax
    jge .L492
    ; L984: si eval_enum[i] == e_idx && rangos_iguales(eval_ini[i], eval_len[i], ini, len):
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
    ; L985: retornar i;
    mov rax, r15
    jmp .Lret_490
.L494:
    ; L986: i += 1;
    add r15, 1
    jmp .L491
.L492:
    ; L987: retornar -1;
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
    ; L990: variable id: ent64 = num_cad;
    mov rax, [rel glob_num_cad]
    mov r14, rax
    ; L991: si id >= cap_cad:
    push rax
    mov rax, [rel glob_cap_cad]
    pop rcx
    cmp rcx, rax
    jl .L498
    ; L992: variable ncap: ent64 = cap_cad * 2;
    mov rax, [rel glob_cap_cad]
    shl rax, 1
    mov r15, rax
    ; L993: cad_ini = util_texto.crecer_ent64(cad_ini, cap_cad, ncap);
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
    ; L994: cad_len = util_texto.crecer_ent64(cad_len, cap_cad, ncap);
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
    ; L995: cap_cad = ncap;
    mov rax, r15
    mov qword [rel glob_cap_cad], rax
    jmp .L497
.L498:
.L497:
    ; L996: cad_ini[id] = ini;
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L997: cad_len[id] = len;
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L998: num_cad += 1;
    add qword [rel glob_num_cad], 1
    ; L999: retornar id;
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
    ; L1005: retornar tok_tipo[idx_tok];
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
    ; L1008: retornar tok_tipo[idx_tok + 1];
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
    ; L1011: idx_tok += 1;
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rdi
    ; L1014: si tt() == t:
    call hu_tt
    cmp rax, r12
    jne .L504
    ; L1015: avanzar();
    call hu_avanzar
    ; L1016: retornar;
    jmp .Lret_502
.L504:
    ; L1017: si t == 51:
    cmp r12, 51
    jne .L506
    ; L1018: error_prev("falta ';' al final de la sentencia", 0, 0);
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
    ; L1019: si t == 50:
    cmp r12, 50
    jne .L508
    ; L1020: error_prev("falta ':' para abrir el bloque (ejemplo: si x > 0:)", 0, 0);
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
    ; L1021: si t == 53:
    cmp r12, 53
    jne .L510
    ; L1022: error_prev("falta ')' para cerrar la expresión o llamada", 0, 0);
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
    ; L1023: si t == 55:
    cmp r12, 55
    jne .L512
    ; L1024: error_prev("falta ']' para cerrar el índice o tamaño de arreglo", 0, 0);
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
    ; L1025: si t == 56:
    cmp r12, 56
    jne .L514
    ; L1026: error_prev("falta '{' para abrir el inicializador de estructura", 0, 0);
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
    ; L1027: si t == 57:
    cmp r12, 57
    jne .L516
    ; L1028: error_prev("falta '}' para cerrar el inicializador de estructura", 0, 0);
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
    ; L1029: si t == 1:
    cmp r12, 1
    jne .L518
    ; L1030: error_tok("se esperaba un bloque con sangría de espacios después de ':'");
    lea rdi, [rel str_38]
    call hu_error_tok
    jmp .L517
.L518:
.L517:
    ; L1031: error_tok("error de sintaxis");
    lea rdi, [rel str_39]
    call hu_error_tok
.Lret_502:
    pop r12
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    sub rsp, 8
    ; L1034: si tt() != 3:
    call hu_tt
    cmp rax, 3
    je .L521
    ; L1035: error_tok("se esperaba un nombre de identificador");
    lea rdi, [rel str_40]
    call hu_error_tok
    jmp .L520
.L521:
.L520:
    add rsp, 8
    ret

global hu_es_pendiente
hu_es_pendiente:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1039: retornar rango_igual_cstr(ini, len, "arena") || rango_igual_cstr(ini, len, "asm");
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_41]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L523
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_42]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L523:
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
    ; L1043: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L1044: variable prof: ent64 = 0;
    mov r13, 0
    ; L1045: variable comas: ent64 = 0;
    mov r14, 0
    ; L1046: variable algo: ent64 = 0;
    mov r15, 0
    ; L1047: mientras tok_tipo[p] != 0 && tok_tipo[p] != 51:
.L525:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L527
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L527:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L526
    ; L1048: variable k: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L1049: si k == 52 || k == 54:
    mov rax, [rbp - 8]
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L530
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L530:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L529
    ; L1050: prof += 1;
    add r13, 1
    jmp .L528
.L529:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L531
    ; L1052: prof -= 1;
    sub r13, 1
    jmp .L528
.L531:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L532
    ; L1054: si prof == 0:
    cmp r13, 0
    jne .L534
    ; L1055: romper;
    jmp .L526
.L534:
    ; L1056: prof -= 1;
    sub r13, 1
    jmp .L528
.L532:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L536
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L535
    ; L1058: comas += 1;
    add r14, 1
    jmp .L528
.L535:
.L528:
    ; L1059: algo = 1;
    mov rax, 1
    mov r15, rax
    ; L1060: p += 1;
    add r12, 1
    jmp .L525
.L526:
    ; L1061: si algo == 0:
    cmp r15, 0
    jne .L538
    ; L1062: retornar 0;
    mov rax, 0
    jmp .Lret_524
.L538:
    ; L1063: retornar comas + 1;
    mov rax, r14
    add rax, 1
.Lret_524:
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
    ; L1066: si rango_igual_cstr(ini, len, "consola"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_43]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L541
    ; L1067: retornar 1;
    mov rax, 1
    jmp .Lret_539
.L541:
    ; L1068: si rango_igual_cstr(ini, len, "sistema"):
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
    jz .L543
    ; L1069: retornar 2;
    mov rax, 2
    jmp .Lret_539
.L543:
    ; L1070: si rango_igual_cstr(ini, len, "archivo"):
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
    test rax, rax
    jz .L545
    ; L1071: retornar 4;
    mov rax, 4
    jmp .Lret_539
.L545:
    ; L1072: si rango_igual_cstr(ini, len, "memoria"):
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
    jz .L547
    ; L1073: retornar 8;
    mov rax, 8
    jmp .Lret_539
.L547:
    ; L1074: si rango_igual_cstr(ini, len, "mate"):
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
    jz .L549
    ; L1075: retornar 16;
    mov rax, 16
    jmp .Lret_539
.L549:
    ; L1076: si rango_igual_cstr(ini, len, "texto"):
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
    jz .L551
    ; L1077: retornar 32;
    mov rax, 32
    jmp .Lret_539
.L551:
    ; L1078: retornar 0;
    mov rax, 0
.Lret_539:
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
    ; L1082: si mb == 1:
    cmp r12, 1
    jne .L554
    ; L1083: si rango_igual_cstr(ini, len, "escribir") || rango_igual_cstr(ini, len, "escribir_ent"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_49]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L557
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_50]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L556
    ; L1084: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L556:
    ; L1085: si rango_igual_cstr(ini, len, "tecla_sin_espera") || rango_igual_cstr(ini, len, "leer_ent") || rango
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_51]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L560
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
.L560:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L561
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
.L561:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L562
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
.L562:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L563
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
.L563:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L559
    ; L1086: retornar 0;
    mov rax, 0
    jmp .Lret_552
.L559:
    ; L1087: si rango_igual_cstr(ini, len, "escribir_real"):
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
    test rax, rax
    jz .L565
    ; L1088: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L565:
    jmp .L553
.L554:
.L553:
    ; L1089: si mb == 2:
    cmp r12, 2
    jne .L567
    ; L1090: si rango_igual_cstr(ini, len, "queargumentos"):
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
    test rax, rax
    jz .L569
    ; L1091: retornar 0;
    mov rax, 0
    jmp .Lret_552
.L569:
    ; L1092: si rango_igual_cstr(ini, len, "cualargumento") || rango_igual_cstr(ini, len, "terminalo") || rango_i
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
    test rax, rax
    jnz .L572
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
.L572:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L573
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
.L573:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L574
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
.L574:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L571
    ; L1093: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L571:
    jmp .L566
.L567:
.L566:
    ; L1094: si mb == 4:
    cmp r12, 4
    jne .L576
    ; L1095: si rango_igual_cstr(ini, len, "leelo"):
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
    test rax, rax
    jz .L578
    ; L1096: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L578:
    ; L1097: si rango_igual_cstr(ini, len, "escribelo"):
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
    test rax, rax
    jz .L580
    ; L1098: retornar 2;
    mov rax, 2
    jmp .Lret_552
.L580:
    ; L1099: si rango_igual_cstr(ini, len, "verificalo") || rango_igual_cstr(ini, len, "borralo"):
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
    test rax, rax
    jnz .L583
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
.L583:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L582
    ; L1100: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_552
.L582:
    jmp .L575
.L576:
.L575:
    ; L1101: si mb == 8:
    cmp r12, 8
    jne .L585
    ; L1102: si rango_igual_cstr(ini, len, "creaarena") || rango_igual_cstr(ini, len, "terminaarena") || rango_ig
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
    jnz .L588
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
.L588:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L589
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
.L589:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L590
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
.L590:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L587
    ; L1103: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L587:
    ; L1104: si rango_igual_cstr(ini, len, "damebytes"):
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
    test rax, rax
    jz .L592
    ; L1105: retornar 2;
    mov rax, 2
    jmp .Lret_552
.L592:
    ; L1106: si rango_igual_cstr(ini, len, "copialoya") || rango_igual_cstr(ini, len, "llenaloya"):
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
    test rax, rax
    jnz .L595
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
.L595:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L594
    ; L1107: retornar 3;
    mov rax, 3
    jmp .Lret_552
.L594:
    jmp .L584
.L585:
.L584:
    ; L1108: si mb == 16:
    cmp r12, 16
    jne .L597
    ; L1109: si rango_igual_cstr(ini, len, "raizcuadrada") || rango_igual_cstr(ini, len, "leytlatoani"):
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
    jnz .L600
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
.L600:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L599
    ; L1110: retornar 1;
    mov rax, 1
    jmp .Lret_552
.L599:
    ; L1111: si rango_igual_cstr(ini, len, "minimo") || rango_igual_cstr(ini, len, "maximo"):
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
    test rax, rax
    jnz .L603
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
.L603:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L602
    ; L1112: retornar 2;
    mov rax, 2
    jmp .Lret_552
.L602:
    ; L1113: si rango_igual_cstr(ini, len, "potencia"):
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
    test rax, rax
    jz .L605
    ; L1114: retornar 2;
    mov rax, 2
    jmp .Lret_552
.L605:
    jmp .L596
.L597:
.L596:
    ; L1115: si mb == 32:
    cmp r12, 32
    jne .L607
    ; L1116: si rango_igual_cstr(ini, len, "cuentaletra") || rango_igual_cstr(ini, len, "comparaletra") || rango_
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
    jnz .L610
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
    lea rax, [rel str_80]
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
    lea rax, [rel str_81]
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
    jnz .L613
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
.L613:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L609
    ; L1117: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_552
.L609:
    jmp .L606
.L607:
.L606:
    ; L1118: retornar -2;
    mov rax, 2
    neg rax
.Lret_552:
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
    ; L1122: avanzar();
    call hu_avanzar
    ; L1123: esperar_nombre();
    call hu_esperar_nombre
    ; L1124: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1125: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1126: avanzar();
    call hu_avanzar
    ; L1127: variable todo: ent64 = (m_ini + m_len) - n_ini;
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    ; L1128: variable mb: ent64 = bit_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_bit_modulo
    mov [rbp - 16], rax
    ; L1129: si mb == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L616
    ; L1130: variable um: ent64 = buscar_umod(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_umod
    mov [rbp - 24], rax
    ; L1131: si um != -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L618
    ; L1132: variable fm: ent64 = buscar_func_en_mod(um, m_ini, m_len);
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
    ; L1133: si fm == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L620
    ; L1134: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_83]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L619
.L620:
.L619:
    ; L1135: si func_pub[fm] == 0 && func_exp[fm] == 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_pub]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L623
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L623:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L622
    ; L1136: error_prev("la función es privada en el módulo; márcala con 'publico'", n_ini, todo);
    lea rax, [rel str_84]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L621
.L622:
.L621:
    ; L1137: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1138: parse_llamada_func_idx(fm, m_ini, m_len);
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
    ; L1139: retornar;
    jmp .Lret_614
.L618:
    ; L1140: error_prev("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)", n_ini, n_l
    lea rax, [rel str_85]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L615
.L616:
.L615:
    ; L1141: variable ar: ent64 = aridad_modulo(mb, m_ini, m_len);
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
    ; L1142: si ar == -2:
    mov rax, [rbp - 40]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L625
    ; L1143: error_prev("función desconocida en el módulo", n_ini, todo);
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
    jmp .L624
.L625:
.L624:
    ; L1144: si (cod_mods / mb) % 2 == 0:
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
    jne .L627
    ; L1145: error_prev("falta importar el códice arriba (ejemplo: codice<tenoch.consola>;) para usar", n_ini, t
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
    jmp .L626
.L627:
.L626:
    ; L1146: si ar == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L629
    ; L1147: error_prev("esta función aún no está implementada en Xochiquetzal", n_ini, todo);
    lea rax, [rel str_88]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L628
.L629:
.L628:
    ; L1148: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1149: si contar_args() != ar:
    call hu_contar_args
    cmp rax, [rbp - 40]
    je .L631
    ; L1150: error_prev("número de argumentos incorrecto en", n_ini, todo);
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
    jmp .L630
.L631:
.L630:
    ; L1151: si mb == 16:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L633
    ; L1152: llamada_mate(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_mate
    ; L1153: retornar;
    jmp .Lret_614
.L633:
    ; L1154: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1155: si mb == 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L635
    ; L1156: llamada_memoria(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_memoria
    jmp .L634
.L635:
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L636
    ; L1158: llamada_sin_args(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_sin_args
    jmp .L634
.L636:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L637
    ; L1160: llamada_escribelo();
    call hu_llamada_escribelo
    jmp .L634
.L637:
    ; L1162: llamada_un_arg(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_un_arg
.L634:
.Lret_614:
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
    ; L1165: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1166: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1167: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1168: si rango_igual_cstr(m_ini, m_len, "queargumentos"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_90]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L640
    ; L1169: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1170: em_texto("    call rt_sis_queargumentos\n");
    lea rdi, [rel str_91]
    call hu_em_texto
    jmp .L639
.L640:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_92]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L641
    ; L1172: usa_tecla = 1;
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    ; L1173: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1174: em_texto("    call rt_consola_tecla\n");
    lea rdi, [rel str_93]
    call hu_em_texto
    jmp .L639
.L641:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_94]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L642
    ; L1176: usa_lent = 1;
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    ; L1177: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1178: em_texto("    call rt_consola_leer_ent\n");
    lea rdi, [rel str_95]
    call hu_em_texto
    jmp .L639
.L642:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_96]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L643
    ; L1180: usa_lreal = 1;
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    ; L1181: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1182: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1183: em_texto("    call rt_consola_leer_real\n");
    lea rdi, [rel str_97]
    call hu_em_texto
    jmp .L639
.L643:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_98]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L644
    ; L1185: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1186: em_texto("    call rt_consola_leer_linea\n");
    lea rdi, [rel str_99]
    call hu_em_texto
    jmp .L639
.L644:
    ; L1188: usa_lcar = 1;
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    ; L1189: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1190: em_texto("    call rt_consola_leer_carac\n");
    lea rdi, [rel str_100]
    call hu_em_texto
.L639:
    ; L1191: em_shadow_post();
    call hu_em_shadow_post
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_llamada_escribelo
hu_llamada_escribelo:
    sub rsp, 8
    ; L1194: parse_expr();
    call hu_parse_expr
    ; L1195: exigir_puntero();
    call hu_exigir_puntero
    ; L1196: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1197: em_texto("    push rax\n");
    lea rdi, [rel str_101]
    call hu_em_texto
    ; L1198: parse_expr();
    call hu_parse_expr
    ; L1199: exigir_puntero();
    call hu_exigir_puntero
    ; L1200: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1201: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L647
    ; L1202: em_texto("    mov rdx, rax\n    pop rcx\n");
    lea rdi, [rel str_102]
    call hu_em_texto
    jmp .L646
.L647:
    ; L1204: em_texto("    mov rsi, rax\n    pop rdi\n");
    lea rdi, [rel str_103]
    call hu_em_texto
.L646:
    ; L1205: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1206: usa_arch_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    ; L1207: em_texto("    call rt_arch_escribelo\n");
    lea rdi, [rel str_104]
    call hu_em_texto
    ; L1208: em_shadow_post();
    call hu_em_shadow_post
    ; L1209: tipo_expr = 0;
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
    ; L1212: parse_expr();
    call hu_parse_expr
    ; L1213: si rango_igual_cstr(m_ini, m_len, "escribir_real"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_105]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L650
    ; L1214: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    ; L1215: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1216: usa_esc_real = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    ; L1217: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1218: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1219: em_texto("    call rt_consola_escribir_real\n");
    lea rdi, [rel str_106]
    call hu_em_texto
    ; L1220: em_shadow_post();
    call hu_em_shadow_post
    ; L1221: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1222: retornar;
    jmp .Lret_648
.L650:
    ; L1223: variable es_nat: ent64 = 0;
    mov r14, 0
    ; L1224: si rango_igual_cstr(m_ini, m_len, "escribir") || rango_igual_cstr(m_ini, m_len, "leelo") || rango_ig
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_107]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L653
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
.L653:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L654
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_109]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L654:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L652
    ; L1225: exigir_puntero();
    call hu_exigir_puntero
    jmp .L651
.L652:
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
    jz .L656
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L656:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L655
    ; L1227: es_nat = 1;
    mov rax, 1
    mov r14, rax
    jmp .L651
.L655:
    ; L1229: convertir_a(0);
    mov rdi, 0
    call hu_convertir_a
.L651:
    ; L1230: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1231: em_poner_arg0();
    call hu_em_poner_arg0
    ; L1232: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1233: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1234: si rango_igual_cstr(m_ini, m_len, "escribir"):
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
    test rax, rax
    jz .L658
    ; L1235: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1236: em_texto("    call rt_consola_escribir\n");
    lea rdi, [rel str_112]
    call hu_em_texto
    jmp .L657
.L658:
    cmp r14, 1
    jne .L659
    ; L1238: usa_esc_nat = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    ; L1239: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1240: em_texto("    call rt_consola_escribir_nat\n");
    lea rdi, [rel str_113]
    call hu_em_texto
    jmp .L657
.L659:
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
    jz .L660
    ; L1242: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1243: em_texto("    call rt_consola_escribir_ent\n");
    lea rdi, [rel str_115]
    call hu_em_texto
    jmp .L657
.L660:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_116]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L661
    ; L1245: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1246: em_texto("    call rt_sis_cualargumento\n");
    lea rdi, [rel str_117]
    call hu_em_texto
    jmp .L657
.L661:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_118]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L662
    ; L1248: usa_arch_leelo = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    ; L1249: em_texto("    call rt_arch_leelo\n");
    lea rdi, [rel str_119]
    call hu_em_texto
    jmp .L657
.L662:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L663
    ; L1251: usa_dormir = 1;
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    ; L1252: em_texto("    call rt_sis_dormir_ms\n");
    lea rdi, [rel str_121]
    call hu_em_texto
    jmp .L657
.L663:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_122]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L664
    ; L1254: usa_term = 1;
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    ; L1255: em_texto("    call rt_sis_terminalo\n");
    lea rdi, [rel str_123]
    call hu_em_texto
    jmp .L657
.L664:
    ; L1257: usa_quees = 1;
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    ; L1258: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1259: em_texto("    call rt_sis_quees\n");
    lea rdi, [rel str_124]
    call hu_em_texto
.L657:
    ; L1260: em_shadow_post();
    call hu_em_shadow_post
.Lret_648:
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
    ; L1264: parse_expr();
    call hu_parse_expr
    ; L1265: si rango_igual_cstr(m_ini, m_len, "raizcuadrada"):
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
    jz .L667
    ; L1266: si es_flotante(tipo_expr) == 0:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 0
    jne .L669
    ; L1267: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    jmp .L668
.L669:
.L668:
    ; L1268: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L671
    ; L1269: em_texto("    sqrtss xmm0, xmm0\n");
    lea rdi, [rel str_126]
    call hu_em_texto
    jmp .L670
.L671:
    ; L1271: em_texto("    sqrtsd xmm0, xmm0\n");
    lea rdi, [rel str_127]
    call hu_em_texto
    ; L1272: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L670:
    ; L1273: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1274: retornar;
    jmp .Lret_665
.L667:
    ; L1275: si rango_igual_cstr(m_ini, m_len, "leytlatoani"):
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
    jz .L673
    ; L1276: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L675
    ; L1277: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L677
    ; L1278: em_texto("    movd eax, xmm0\n    btr eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_129]
    call hu_em_texto
    jmp .L676
.L677:
    ; L1280: em_texto("    movq rax, xmm0\n    btr rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_130]
    call hu_em_texto
    ; L1281: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L676:
    jmp .L674
.L675:
    ; L1283: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L679
    ; L1284: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L678
.L679:
.L678:
    ; L1285: si tipo_expr != 9:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L681
    ; L1286: em_texto("    mov rcx, rax\n    neg rax\n    cmovs rax, rcx\n");
    lea rdi, [rel str_131]
    call hu_em_texto
    ; L1287: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    jmp .L680
.L681:
.L680:
.L674:
    ; L1288: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1289: retornar;
    jmp .Lret_665
.L673:
    ; L1290: si rango_igual_cstr(m_ini, m_len, "potencia"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_132]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L683
    ; L1291: llamada_potencia();
    call hu_llamada_potencia
    ; L1292: retornar;
    jmp .Lret_665
.L683:
    ; L1294: variable es_min: ent64 = 0;
    mov r14, 0
    ; L1295: si rango_igual_cstr(m_ini, m_len, "minimo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_133]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L685
    ; L1296: es_min = 1;
    mov rax, 1
    mov r14, rax
    jmp .L684
.L685:
.L684:
    ; L1297: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L1298: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L1299: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1300: em_push(ta);
    mov rdi, r15
    call hu_em_push
    ; L1301: parse_expr();
    call hu_parse_expr
    ; L1302: variable r: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L1303: si r == 2:
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L687
    ; L1304: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L686
.L687:
.L686:
    ; L1305: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L689
    ; L1306: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L688
.L689:
.L688:
    ; L1307: si es_flotante(r) == 0:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 0
    jne .L691
    ; L1308: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L690
.L691:
.L690:
    ; L1309: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L1310: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1311: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L693
    ; L1312: em_pop_flotante(ta, r);
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L1313: si es_min == 1:
    cmp r14, 1
    jne .L695
    ; L1314: em_con_sufijo("    min", r);
    lea rax, [rel str_134]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L694
.L695:
    ; L1316: em_con_sufijo("    max", r);
    lea rax, [rel str_135]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L694:
    ; L1317: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_136]
    call hu_em_texto
    jmp .L692
.L693:
    ; L1319: em_texto("    pop rcx\n    cmp rax, rcx\n");
    lea rdi, [rel str_137]
    call hu_em_texto
    ; L1320: si r == 9:
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L697
    ; L1321: si es_min == 1:
    cmp r14, 1
    jne .L699
    ; L1322: em_texto("    cmova rax, rcx\n");
    lea rdi, [rel str_138]
    call hu_em_texto
    jmp .L698
.L699:
    ; L1324: em_texto("    cmovb rax, rcx\n");
    lea rdi, [rel str_139]
    call hu_em_texto
.L698:
    jmp .L696
.L697:
    ; L1326: si es_min == 1:
    cmp r14, 1
    jne .L701
    ; L1327: em_texto("    cmovg rax, rcx\n");
    lea rdi, [rel str_140]
    call hu_em_texto
    jmp .L700
.L701:
    ; L1329: em_texto("    cmovl rax, rcx\n");
    lea rdi, [rel str_141]
    call hu_em_texto
.L700:
.L696:
    ; L1330: marcar_sucio(r);
    mov rdi, [rbp - 16]
    call hu_marcar_sucio
.L692:
    ; L1331: tipo_expr = r;
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_665:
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
    ; L1335: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    ; L1336: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1337: em_push(ta);
    mov rdi, r12
    call hu_em_push
    ; L1338: parse_expr();
    call hu_parse_expr
    ; L1339: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1340: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1341: si es_flotante(ta) == 0 && es_flotante(tb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L705
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L704
    ; L1342: si tb == 2 && lit_val < 0:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L708
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L708:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L707
    ; L1343: error_prev("con exponente negativo usa reales, por ejemplo potencia(2.0, -1)", 0, 0);
    lea rax, [rel str_142]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L706
.L707:
.L706:
    ; L1344: usa_pot_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    ; L1345: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mate_potencia_ent\n");
    lea rdi, [rel str_143]
    call hu_em_texto
    ; L1346: si ta == 9:
    cmp r12, 9
    jne .L710
    ; L1347: tipo_expr = 9;
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L709
.L710:
    ; L1349: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L709:
    ; L1350: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1351: retornar;
    jmp .Lret_702
.L704:
    ; L1352: usa_pot = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    ; L1353: exponente_a_xmm1(tb);
    mov rdi, r13
    call hu_exponente_a_xmm1
    ; L1354: base_a_xmm0(ta);
    mov rdi, r12
    call hu_base_a_xmm0
    ; L1355: em_texto("    add rsp, 8\n    call rt_mate_potencia\n");
    lea rdi, [rel str_144]
    call hu_em_texto
    ; L1356: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1357: si es_simple32(ta) == 1 && es_simple32(tb) == 1 && (ta == 10 || tb == 10):
    mov rdi, r12
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L713
    mov rdi, r13
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
.L713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L714
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L715
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L715:
    test rax, rax
    setne al
    movzx rax, al
.L714:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L712
    ; L1358: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_145]
    call hu_em_texto
    ; L1359: tipo_expr = 10;
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L711
.L712:
.L711:
.Lret_702:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_es_simple32
hu_es_simple32:
    push r12
    mov r12, rdi
    ; L1362: si t == 2 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L719
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L719:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L720
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L720:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L718
    ; L1363: retornar 1;
    mov rax, 1
    jmp .Lret_716
.L718:
    ; L1364: retornar 0;
    mov rax, 0
.Lret_716:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rdi
    ; L1367: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L724
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L724:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L723
    ; L1368: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_146]
    call hu_em_texto
    jmp .L722
.L723:
    cmp r12, 10
    jne .L725
    ; L1370: em_texto("    cvtss2sd xmm1, xmm0\n");
    lea rdi, [rel str_147]
    call hu_em_texto
    jmp .L722
.L725:
    cmp r12, 9
    jne .L726
    ; L1372: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    ; L1373: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_148]
    call hu_em_texto
    jmp .L722
.L726:
    ; L1375: em_texto("    cvtsi2sd xmm1, rax\n");
    lea rdi, [rel str_149]
    call hu_em_texto
.L722:
    pop r12
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push r12
    mov r12, rdi
    ; L1378: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L730
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L730:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L729
    ; L1379: em_texto("    movsd xmm0, [rsp]\n");
    lea rdi, [rel str_150]
    call hu_em_texto
    jmp .L728
.L729:
    cmp r12, 10
    jne .L731
    ; L1381: em_texto("    cvtss2sd xmm0, dword [rsp]\n");
    lea rdi, [rel str_151]
    call hu_em_texto
    jmp .L728
.L731:
    cmp r12, 9
    jne .L732
    ; L1383: em_texto("    mov rax, [rsp]\n");
    lea rdi, [rel str_152]
    call hu_em_texto
    ; L1384: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    jmp .L728
.L732:
    ; L1386: em_texto("    cvtsi2sd xmm0, qword [rsp]\n");
    lea rdi, [rel str_153]
    call hu_em_texto
.L728:
    pop r12
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1390: si rango_igual_cstr(m_ini, m_len, "creaarena"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_154]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L735
    ; L1391: usa_mem = usa_mem | 1;
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    ; L1392: arg_entero();
    call hu_arg_entero
    ; L1393: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1394: em_texto("    call rt_mem_creaarena\n");
    lea rdi, [rel str_155]
    call hu_em_texto
    jmp .L734
.L735:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_156]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L736
    ; L1396: usa_mem = usa_mem | 2;
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    ; L1397: arg_puntero();
    call hu_arg_puntero
    ; L1398: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1399: em_texto("    push rax\n");
    lea rdi, [rel str_157]
    call hu_em_texto
    ; L1400: arg_entero();
    call hu_arg_entero
    ; L1401: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1402: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mem_damebytes\n");
    lea rdi, [rel str_158]
    call hu_em_texto
    jmp .L734
.L736:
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
    jz .L737
    ; L1404: usa_mem = usa_mem | 4;
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    ; L1405: arg_puntero();
    call hu_arg_puntero
    ; L1406: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1407: em_texto("    call rt_mem_terminaarena\n");
    lea rdi, [rel str_160]
    call hu_em_texto
    jmp .L734
.L737:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_161]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L738
    ; L1409: usa_mem = usa_mem | 8;
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    ; L1410: arg_entero();
    call hu_arg_entero
    ; L1411: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1412: em_texto("    call rt_mem_damebloque\n");
    lea rdi, [rel str_162]
    call hu_em_texto
    jmp .L734
.L738:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_163]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L739
    ; L1414: usa_mem = usa_mem | 16;
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    ; L1415: arg_puntero();
    call hu_arg_puntero
    ; L1416: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1417: em_texto("    call rt_mem_adiosbloque\n");
    lea rdi, [rel str_164]
    call hu_em_texto
    jmp .L734
.L739:
    ; L1419: variable es_copia: ent64 = 0;
    mov r14, 0
    ; L1420: si rango_igual_cstr(m_ini, m_len, "copialoya"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_165]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L741
    ; L1421: es_copia = 1;
    mov rax, 1
    mov r14, rax
    jmp .L740
.L741:
.L740:
    ; L1422: arg_puntero();
    call hu_arg_puntero
    ; L1423: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1424: em_texto("    push rax\n");
    lea rdi, [rel str_166]
    call hu_em_texto
    ; L1425: si es_copia == 1:
    cmp r14, 1
    jne .L743
    ; L1426: arg_puntero();
    call hu_arg_puntero
    jmp .L742
.L743:
    ; L1428: arg_entero();
    call hu_arg_entero
.L742:
    ; L1429: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1430: em_texto("    push rax\n");
    lea rdi, [rel str_167]
    call hu_em_texto
    ; L1431: arg_entero();
    call hu_arg_entero
    ; L1432: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1433: em_texto("    mov rdx, rax\n    pop rcx\n    pop rax\n");
    lea rdi, [rel str_168]
    call hu_em_texto
    ; L1434: si es_copia == 1:
    cmp r14, 1
    jne .L745
    ; L1435: usa_mem = usa_mem | 32;
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    ; L1436: em_texto("    call rt_mem_copialoya\n");
    lea rdi, [rel str_169]
    call hu_em_texto
    jmp .L744
.L745:
    ; L1438: usa_mem = usa_mem | 64;
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    ; L1439: em_texto("    call rt_mem_llenaloya\n");
    lea rdi, [rel str_170]
    call hu_em_texto
.L744:
.L734:
    ; L1440: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1441: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    ; L1444: parse_expr();
    call hu_parse_expr
    ; L1445: exigir_entero();
    call hu_exigir_entero
    ; L1446: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    ; L1449: parse_expr();
    call hu_parse_expr
    ; L1450: exigir_puntero();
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
    ; L1454: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L1455: si t == 11:
    cmp r12, 11
    jne .L750
    ; L1456: avanzar();
    call hu_avanzar
    ; L1457: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1458: variable par_f: ent64 = 1;
    mov r13, 1
    ; L1459: mientras par_f > 0 && tt() != 0:
.L751:
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L753
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L752
    ; L1460: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L755
    ; L1461: par_f += 1;
    add r13, 1
    jmp .L754
.L755:
    call hu_tt
    cmp rax, 53
    jne .L756
    ; L1463: par_f -= 1;
    sub r13, 1
    jmp .L754
.L756:
.L754:
    ; L1464: avanzar();
    call hu_avanzar
    jmp .L751
.L752:
    ; L1465: variable ret_f: ent64 = 0;
    mov r14, 0
    ; L1466: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L758
    ; L1467: avanzar();
    call hu_avanzar
    ; L1468: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1469: ret_f = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov r14, rax
    jmp .L757
.L758:
.L757:
    ; L1470: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1471: tp_apunta = 200 + ret_f;
    mov rax, 200
    add rax, r14
    mov qword [rel glob_tp_apunta], rax
    ; L1472: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1473: retornar;
    jmp .Lret_748
.L750:
    ; L1474: si t == 33:
    cmp r12, 33
    jne .L760
    ; L1475: avanzar();
    call hu_avanzar
    ; L1476: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1477: tp_apunta = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    ; L1478: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1479: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1480: retornar;
    jmp .Lret_748
.L760:
    ; L1481: variable tipo: ent64 = tipo_de_token(t);
    mov rdi, r12
    call hu_tipo_de_token
    mov r15, rax
    ; L1482: si tipo == -1 && t == 3:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L763
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L762
    ; L1483: variable si_est: ent64 = buscar_estructura(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1484: si si_est != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L765
    ; L1485: tipo = 100 + si_est;
    mov rax, 100
    add rax, [rbp - 8]
    mov r15, rax
    jmp .L764
.L765:
    ; L1487: variable ei_t: ent64 = buscar_enum(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1488: si ei_t != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L767
    ; L1489: tipo = enum_base[ei_t];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    jmp .L766
.L767:
.L766:
.L764:
    jmp .L761
.L762:
.L761:
    ; L1490: si tipo == -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L769
    ; L1491: error_tok("tipo no reconocido (ejemplos: ent64, real64, texto, logico, puntero ent64)");
    lea rdi, [rel str_171]
    call hu_error_tok
    jmp .L768
.L769:
.L768:
    ; L1492: tp_tipo = tipo;
    mov rax, r15
    mov qword [rel glob_tp_tipo], rax
    ; L1493: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1494: si t == 32:
    cmp r12, 32
    jne .L771
    ; L1495: tp_apunta = 6;
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L770
.L771:
.L770:
    ; L1496: avanzar();
    call hu_avanzar
    ; L1497: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L773
    ; L1498: avanzar();
    call hu_avanzar
    ; L1499: si tt() == 4:
    call hu_tt
    cmp rax, 4
    jne .L775
    ; L1500: tp_count = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L774
.L775:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L777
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
.L777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L776
    ; L1502: tp_count = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L774
.L776:
    ; L1504: error_tok("el tamaño del arreglo debe ser un número entero (ejemplo: ent64[10])");
    lea rdi, [rel str_172]
    call hu_error_tok
.L774:
    ; L1505: tp_es_arr = 1;
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    ; L1506: avanzar();
    call hu_avanzar
    ; L1507: esperar(55);
    mov rdi, 55
    call hu_esperar
    jmp .L772
.L773:
.L772:
.Lret_748:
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
    ; L1510: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1511: tp_count = 1;
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    ; L1512: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1513: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1514: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    ; L1517: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L781
    ; L1518: em_texto("    sub rsp, 32\n");
    lea rdi, [rel str_173]
    call hu_em_texto
    jmp .L780
.L781:
.L780:
    add rsp, 8
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    sub rsp, 8
    ; L1521: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L784
    ; L1522: em_texto("    add rsp, 32\n");
    lea rdi, [rel str_174]
    call hu_em_texto
    jmp .L783
.L784:
.L783:
    add rsp, 8
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    sub rsp, 8
    ; L1525: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L787
    ; L1526: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_175]
    call hu_em_texto
    jmp .L786
.L787:
    ; L1528: em_texto("    mov rdi, rax\n");
    lea rdi, [rel str_176]
    call hu_em_texto
.L786:
    add rsp, 8
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push r12
    mov r12, rdi
    ; L1541: si t == 28 || t == 32:
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L791
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L791:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L790
    ; L1542: retornar 0;
    mov rax, 0
    jmp .Lret_788
.L790:
    ; L1543: si t == 29 || t == 30 || t == 31:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L794
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L794:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L795
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L795:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L793
    ; L1544: retornar 6;
    mov rax, 6
    jmp .Lret_788
.L793:
    ; L1545: si t == 37:
    cmp r12, 37
    jne .L797
    ; L1546: retornar 1;
    mov rax, 1
    jmp .Lret_788
.L797:
    ; L1547: si t == 40:
    cmp r12, 40
    jne .L799
    ; L1548: retornar 3;
    mov rax, 3
    jmp .Lret_788
.L799:
    ; L1549: si t == 41:
    cmp r12, 41
    jne .L801
    ; L1550: retornar 4;
    mov rax, 4
    jmp .Lret_788
.L801:
    ; L1551: si t == 42:
    cmp r12, 42
    jne .L803
    ; L1552: retornar 5;
    mov rax, 5
    jmp .Lret_788
.L803:
    ; L1553: si t == 43:
    cmp r12, 43
    jne .L805
    ; L1554: retornar 7;
    mov rax, 7
    jmp .Lret_788
.L805:
    ; L1555: si t == 44:
    cmp r12, 44
    jne .L807
    ; L1556: retornar 8;
    mov rax, 8
    jmp .Lret_788
.L807:
    ; L1557: si t == 45:
    cmp r12, 45
    jne .L809
    ; L1558: retornar 9;
    mov rax, 9
    jmp .Lret_788
.L809:
    ; L1559: si t == 46:
    cmp r12, 46
    jne .L811
    ; L1560: retornar 10;
    mov rax, 10
    jmp .Lret_788
.L811:
    ; L1561: retornar -1;
    mov rax, 1
    neg rax
.Lret_788:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rdi
    ; L1564: si t == 12:
    cmp r12, 12
    jne .L814
    ; L1565: retornar "logico";
    lea rax, [rel str_177]
    jmp .Lret_812
.L814:
    ; L1566: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L817
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L817:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L816
    ; L1567: retornar "real64";
    lea rax, [rel str_178]
    jmp .Lret_812
.L816:
    ; L1568: si t == 3:
    cmp r12, 3
    jne .L819
    ; L1569: retornar "ent8";
    lea rax, [rel str_179]
    jmp .Lret_812
.L819:
    ; L1570: si t == 4:
    cmp r12, 4
    jne .L821
    ; L1571: retornar "ent16";
    lea rax, [rel str_180]
    jmp .Lret_812
.L821:
    ; L1572: si t == 5:
    cmp r12, 5
    jne .L823
    ; L1573: retornar "ent32";
    lea rax, [rel str_181]
    jmp .Lret_812
.L823:
    ; L1574: si t == 6:
    cmp r12, 6
    jne .L825
    ; L1575: retornar "nat8";
    lea rax, [rel str_182]
    jmp .Lret_812
.L825:
    ; L1576: si t == 7:
    cmp r12, 7
    jne .L827
    ; L1577: retornar "nat16";
    lea rax, [rel str_183]
    jmp .Lret_812
.L827:
    ; L1578: si t == 8:
    cmp r12, 8
    jne .L829
    ; L1579: retornar "nat32";
    lea rax, [rel str_184]
    jmp .Lret_812
.L829:
    ; L1580: si t == 9:
    cmp r12, 9
    jne .L831
    ; L1581: retornar "nat64";
    lea rax, [rel str_185]
    jmp .Lret_812
.L831:
    ; L1582: si t == 10:
    cmp r12, 10
    jne .L833
    ; L1583: retornar "real32";
    lea rax, [rel str_186]
    jmp .Lret_812
.L833:
    ; L1584: retornar "ent64";
    lea rax, [rel str_187]
.Lret_812:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rdi
    ; L1587: si t == 1 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L837
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L837:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L838
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L838:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L836
    ; L1588: retornar 1;
    mov rax, 1
    jmp .Lret_834
.L836:
    ; L1589: retornar 0;
    mov rax, 0
.Lret_834:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rdi
    ; L1592: si t >= 6 && t <= 9:
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L842
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L842:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L841
    ; L1593: retornar 1;
    mov rax, 1
    jmp .Lret_839
.L841:
    ; L1594: retornar 0;
    mov rax, 0
.Lret_839:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rdi
    ; L1597: si t >= 100:
    cmp r12, 100
    jl .L845
    ; L1598: retornar est_tam[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_843
.L845:
    ; L1599: si t == 3 || t == 6:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L848
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L847
    ; L1600: retornar 1;
    mov rax, 1
    jmp .Lret_843
.L847:
    ; L1601: si t == 4 || t == 7:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L851
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L851:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L850
    ; L1602: retornar 2;
    mov rax, 2
    jmp .Lret_843
.L850:
    ; L1603: si t == 5 || t == 8 || t == 10:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L854
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L854:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L855
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L855:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L853
    ; L1604: retornar 4;
    mov rax, 4
    jmp .Lret_843
.L853:
    ; L1605: retornar 8;
    mov rax, 8
.Lret_843:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rdi
    ; L1608: si t >= 100:
    cmp r12, 100
    jl .L858
    ; L1609: retornar est_alin[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_856
.L858:
    ; L1610: retornar tam_tipo(t);
    mov rdi, r12
    call hu_tam_tipo
.Lret_856:
    pop r12
    ret

global hu_cabe_literal
hu_cabe_literal:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1613: si t == 3 && (v < -128 || v > 127):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L862
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L863
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L863:
    test rax, rax
    setne al
    movzx rax, al
.L862:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L861
    ; L1614: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L861:
    ; L1615: si t == 4 && (v < -32768 || v > 32767):
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L866
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L867
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L867:
    test rax, rax
    setne al
    movzx rax, al
.L866:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L865
    ; L1616: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L865:
    ; L1617: si t == 5 && (v < -2147483648 || v > 2147483647):
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L870
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L871
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L871:
    test rax, rax
    setne al
    movzx rax, al
.L870:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L869
    ; L1618: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L869:
    ; L1619: si t == 6 && (v < 0 || v > 255):
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L874
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L875
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L875:
    test rax, rax
    setne al
    movzx rax, al
.L874:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L873
    ; L1620: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L873:
    ; L1621: si t == 7 && (v < 0 || v > 65535):
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L878
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L879
    mov rax, r13
    cmp rax, 65535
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
    ; L1622: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L877:
    ; L1623: si t == 8 && (v < 0 || v > 4294967295):
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L882
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L883
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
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
    ; L1624: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L881:
    ; L1625: si t == 9 && lit_neg == 1:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L886
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L885
    ; L1626: retornar 0;
    mov rax, 0
    jmp .Lret_859
.L885:
    ; L1627: retornar 1;
    mov rax, 1
.Lret_859:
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
    ; L1631: si s == d:
    cmp r12, r13
    jne .L889
    ; L1632: retornar 1;
    mov rax, 1
    jmp .Lret_887
.L889:
    ; L1633: si s == 12:
    cmp r12, 12
    jne .L891
    ; L1634: si es_flotante(d) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L893
    ; L1635: retornar 0;
    mov rax, 0
    jmp .Lret_887
.L893:
    ; L1636: retornar 1;
    mov rax, 1
    jmp .Lret_887
.L891:
    ; L1637: si s == 10 && d == 1:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L896
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L895
    ; L1638: retornar 1;
    mov rax, 1
    jmp .Lret_887
.L895:
    ; L1640: si d == 12:
    cmp r13, 12
    jne .L898
    ; L1641: retornar 0;
    mov rax, 0
    jmp .Lret_887
.L898:
    ; L1642: si es_flotante(s) == 1 || es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L901
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L901:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L900
    ; L1643: retornar 0;
    mov rax, 0
    jmp .Lret_887
.L900:
    ; L1644: si sin_signo(s) == sin_signo(d):
    mov rdi, r12
    call hu_sin_signo
    push rax
    mov rdi, r13
    call hu_sin_signo
    pop rcx
    cmp rcx, rax
    jne .L903
    ; L1645: si tam_tipo(s) <= tam_tipo(d):
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    jg .L905
    ; L1646: retornar 1;
    mov rax, 1
    jmp .Lret_887
.L905:
    ; L1647: retornar 0;
    mov rax, 0
    jmp .Lret_887
.L903:
    ; L1648: si sin_signo(s) == 1 && tam_tipo(s) < tam_tipo(d):
    mov rdi, r12
    call hu_sin_signo
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L908
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L908:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L907
    ; L1649: retornar 1;
    mov rax, 1
    jmp .Lret_887
.L907:
    ; L1650: retornar 0;
    mov rax, 0
.Lret_887:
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
    ; L1653: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1654: consola.escribir(":");
    lea rdi, [rel str_188]
    call rt_consola_escribir
    ; L1655: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1656: si p > 0:
    cmp r14, 0
    jle .L911
    ; L1657: p -= 1;
    sub r14, 1
    jmp .L910
.L911:
.L910:
    ; L1658: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1659: consola.escribir(": error: no se convierte solo de ");
    lea rdi, [rel str_189]
    call rt_consola_escribir
    ; L1660: consola.escribir(nombre_tipo(s));
    mov rdi, r12
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1661: consola.escribir(" a ");
    lea rdi, [rel str_190]
    call rt_consola_escribir
    ; L1662: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1663: consola.escribir("; usa ");
    lea rdi, [rel str_191]
    call rt_consola_escribir
    ; L1664: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1665: consola.escribir("(x)\n");
    lea rdi, [rel str_192]
    call rt_consola_escribir
    ; L1666: sistema.terminalo(1);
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
    ; L1669: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1670: consola.escribir(":");
    lea rdi, [rel str_193]
    call rt_consola_escribir
    ; L1671: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1672: si p > 0:
    cmp r14, 0
    jle .L914
    ; L1673: p -= 1;
    sub r14, 1
    jmp .L913
.L914:
.L913:
    ; L1674: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1675: consola.escribir(": error: el numero ");
    lea rdi, [rel str_194]
    call rt_consola_escribir
    ; L1676: consola.escribir_ent(v);
    mov rdi, r12
    call rt_consola_escribir_ent
    ; L1677: consola.escribir(" no cabe en ");
    lea rdi, [rel str_195]
    call rt_consola_escribir
    ; L1678: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1679: consola.escribir("\n");
    lea rdi, [rel str_196]
    call rt_consola_escribir
    ; L1680: sistema.terminalo(1);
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
    ; L1685: si a == 12 && b == 2:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L918
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L918:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L917
    ; L1686: si vb == 0 || vb == 1:
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L921
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L921:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L920
    ; L1687: retornar 12;
    mov rax, 12
    jmp .Lret_915
.L920:
    ; L1688: retornar 0;
    mov rax, 0
    jmp .Lret_915
.L917:
    ; L1689: si b == 12 && a == 2:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L924
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L924:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L923
    ; L1690: si va == 0 || va == 1:
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L927
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L926
    ; L1691: retornar 12;
    mov rax, 12
    jmp .Lret_915
.L926:
    ; L1692: retornar 0;
    mov rax, 0
    jmp .Lret_915
.L923:
    ; L1693: si a == 2:
    cmp r12, 2
    jne .L929
    ; L1694: si b == 2:
    cmp r14, 2
    jne .L931
    ; L1695: retornar 2;
    mov rax, 2
    jmp .Lret_915
.L931:
    ; L1696: si es_flotante(b) == 0 && b != 9 && cabe_literal(b, va) == 0:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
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
    jz .L935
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
.L935:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L933
    ; L1697: retornar 0;
    mov rax, 0
    jmp .Lret_915
.L933:
    ; L1698: retornar b;
    mov rax, r14
    jmp .Lret_915
.L929:
    ; L1699: si b == 2:
    cmp r14, 2
    jne .L937
    ; L1700: si es_flotante(a) == 0 && a != 9 && cabe_literal(a, vb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L940
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L941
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
.L941:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L939
    ; L1701: retornar 0;
    mov rax, 0
    jmp .Lret_915
.L939:
    ; L1702: retornar a;
    mov rax, r12
    jmp .Lret_915
.L937:
    ; L1703: si a == 11 && es_flotante(b) == 1:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L944
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L944:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L943
    ; L1704: retornar b;
    mov rax, r14
    jmp .Lret_915
.L943:
    ; L1705: si b == 11 && es_flotante(a) == 1:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L947
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L947:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L946
    ; L1706: retornar a;
    mov rax, r12
    jmp .Lret_915
.L946:
    ; L1707: si amplia(a, b) == 1:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L949
    ; L1708: retornar b;
    mov rax, r14
    jmp .Lret_915
.L949:
    ; L1709: si amplia(b, a) == 1:
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L951
    ; L1710: retornar a;
    mov rax, r12
    jmp .Lret_915
.L951:
    ; L1712: si es_flotante(a) == 0 && es_flotante(b) == 0 && a != 9 && b != 9:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L954
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L954:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L955
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L955:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L956
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L956:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L953
    ; L1713: retornar 0;
    mov rax, 0
    jmp .Lret_915
.L953:
    ; L1714: error_prev("tipos incompatibles; convierte uno, por ejemplo con ent64(x) o real64(x)", 0, 0);
    lea rax, [rel str_197]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    ; L1715: retornar 0;
    mov rax, 0
.Lret_915:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_exigir_entero
hu_exigir_entero:
    sub rsp, 8
    ; L1718: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L959
    ; L1719: error_prev("se esperaba un entero; usa ent64(x) para convertir un real", 0, 0);
    lea rax, [rel str_198]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L958
.L959:
.L958:
    add rsp, 8
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    sub rsp, 8
    ; L1722: si tipo_expr != 0 && tipo_expr != 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L963
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L962
    ; L1723: error_prev("se esperaba un texto", 0, 0);
    lea rax, [rel str_199]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L961
.L962:
.L961:
    add rsp, 8
    ret

global hu_normalizar
hu_normalizar:
    push r12
    mov r12, rdi
    ; L1727: si t == 3:
    cmp r12, 3
    jne .L966
    ; L1728: em_texto("    movsx rax, al\n");
    lea rdi, [rel str_200]
    call hu_em_texto
    jmp .L965
.L966:
    cmp r12, 4
    jne .L967
    ; L1730: em_texto("    movsx rax, ax\n");
    lea rdi, [rel str_201]
    call hu_em_texto
    jmp .L965
.L967:
    cmp r12, 5
    jne .L968
    ; L1732: em_texto("    movsxd rax, eax\n");
    lea rdi, [rel str_202]
    call hu_em_texto
    jmp .L965
.L968:
    cmp r12, 6
    jne .L969
    ; L1734: em_texto("    movzx eax, al\n");
    lea rdi, [rel str_203]
    call hu_em_texto
    jmp .L965
.L969:
    cmp r12, 7
    jne .L970
    ; L1736: em_texto("    movzx eax, ax\n");
    lea rdi, [rel str_204]
    call hu_em_texto
    jmp .L965
.L970:
    cmp r12, 8
    jne .L971
    ; L1738: em_texto("    mov eax, eax\n");
    lea rdi, [rel str_205]
    call hu_em_texto
    jmp .L965
.L971:
.L965:
    pop r12
    ret

global hu_em_carga
hu_em_carga:
    push r12
    mov r12, rdi
    ; L1742: si t == 1:
    cmp r12, 1
    jne .L974
    ; L1743: em_texto("    movsd xmm0, ");
    lea rdi, [rel str_206]
    call hu_em_texto
    jmp .L973
.L974:
    cmp r12, 10
    jne .L975
    ; L1745: em_texto("    movss xmm0, ");
    lea rdi, [rel str_207]
    call hu_em_texto
    jmp .L973
.L975:
    cmp r12, 3
    jne .L976
    ; L1747: em_texto("    movsx rax, byte ");
    lea rdi, [rel str_208]
    call hu_em_texto
    jmp .L973
.L976:
    cmp r12, 4
    jne .L977
    ; L1749: em_texto("    movsx rax, word ");
    lea rdi, [rel str_209]
    call hu_em_texto
    jmp .L973
.L977:
    cmp r12, 5
    jne .L978
    ; L1751: em_texto("    movsxd rax, dword ");
    lea rdi, [rel str_210]
    call hu_em_texto
    jmp .L973
.L978:
    cmp r12, 6
    jne .L979
    ; L1753: em_texto("    movzx eax, byte ");
    lea rdi, [rel str_211]
    call hu_em_texto
    jmp .L973
.L979:
    cmp r12, 7
    jne .L980
    ; L1755: em_texto("    movzx eax, word ");
    lea rdi, [rel str_212]
    call hu_em_texto
    jmp .L973
.L980:
    cmp r12, 8
    jne .L981
    ; L1757: em_texto("    mov eax, dword ");
    lea rdi, [rel str_213]
    call hu_em_texto
    jmp .L973
.L981:
    ; L1759: em_texto("    mov rax, ");
    lea rdi, [rel str_214]
    call hu_em_texto
.L973:
    pop r12
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push r12
    mov r12, rdi
    ; L1763: si t == 1:
    cmp r12, 1
    jne .L984
    ; L1764: em_texto("    movsd [rcx], xmm0\n");
    lea rdi, [rel str_215]
    call hu_em_texto
    jmp .L983
.L984:
    cmp r12, 10
    jne .L985
    ; L1766: em_texto("    movss [rcx], xmm0\n");
    lea rdi, [rel str_216]
    call hu_em_texto
    jmp .L983
.L985:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 1
    jne .L986
    ; L1768: em_texto("    mov [rcx], al\n");
    lea rdi, [rel str_217]
    call hu_em_texto
    jmp .L983
.L986:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 2
    jne .L987
    ; L1770: em_texto("    mov [rcx], ax\n");
    lea rdi, [rel str_218]
    call hu_em_texto
    jmp .L983
.L987:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 4
    jne .L988
    ; L1772: em_texto("    mov [rcx], eax\n");
    lea rdi, [rel str_219]
    call hu_em_texto
    jmp .L983
.L988:
    ; L1774: em_texto("    mov [rcx], rax\n");
    lea rdi, [rel str_220]
    call hu_em_texto
.L983:
    pop r12
    ret

global hu_em_escala
hu_em_escala:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1777: variable b: ent64 = tam_tipo(t);
    mov rdi, r13
    call hu_tam_tipo
    mov r14, rax
    ; L1778: si b == 1:
    cmp r14, 1
    jne .L991
    ; L1779: retornar;
    jmp .Lret_989
.L991:
    ; L1780: si b == 2 || b == 4 || b == 8:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L994
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L994:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L995
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L995:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L993
    ; L1781: em_texto("    shl ");
    lea rdi, [rel str_221]
    call hu_em_texto
    ; L1782: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1783: si b == 2:
    cmp r14, 2
    jne .L997
    ; L1784: em_texto(", 1\n");
    lea rdi, [rel str_222]
    call hu_em_texto
    jmp .L996
.L997:
    cmp r14, 4
    jne .L998
    ; L1786: em_texto(", 2\n");
    lea rdi, [rel str_223]
    call hu_em_texto
    jmp .L996
.L998:
    ; L1788: em_texto(", 3\n");
    lea rdi, [rel str_224]
    call hu_em_texto
.L996:
    jmp .L992
.L993:
    ; L1790: em_texto("    imul ");
    lea rdi, [rel str_225]
    call hu_em_texto
    ; L1791: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1792: em_texto(", ");
    lea rdi, [rel str_226]
    call hu_em_texto
    ; L1793: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1794: em_texto(", ");
    lea rdi, [rel str_227]
    call hu_em_texto
    ; L1795: em_ent(b);
    mov rdi, r14
    call hu_em_ent
    ; L1796: em_nl();
    call hu_em_nl
.L992:
.Lret_989:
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
    ; L1800: em_texto(mnem);
    mov rdi, r12
    call hu_em_texto
    ; L1801: si t == 10:
    cmp r13, 10
    jne .L1001
    ; L1802: em_texto("ss ");
    lea rdi, [rel str_228]
    call hu_em_texto
    jmp .L1000
.L1001:
    ; L1804: em_texto("sd ");
    lea rdi, [rel str_229]
    call hu_em_texto
.L1000:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_push
hu_em_push:
    push r12
    mov r12, rdi
    ; L1807: si es_flotante(t) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    jne .L1004
    ; L1808: em_texto("    push rax\n");
    lea rdi, [rel str_230]
    call hu_em_texto
    jmp .L1003
.L1004:
    cmp r12, 10
    jne .L1005
    ; L1810: em_texto("    sub rsp, 8\n    movss [rsp], xmm0\n");
    lea rdi, [rel str_231]
    call hu_em_texto
    jmp .L1003
.L1005:
    ; L1812: em_texto("    sub rsp, 8\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_232]
    call hu_em_texto
.L1003:
    pop r12
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1816: si r == 10:
    cmp r13, 10
    jne .L1008
    ; L1817: si a == 2:
    cmp r12, 2
    jne .L1010
    ; L1818: em_texto("    cvtsi2ss xmm1, qword [rsp]\n");
    lea rdi, [rel str_233]
    call hu_em_texto
    jmp .L1009
.L1010:
    cmp r12, 11
    jne .L1011
    ; L1820: em_texto("    cvtsd2ss xmm1, [rsp]\n");
    lea rdi, [rel str_234]
    call hu_em_texto
    jmp .L1009
.L1011:
    ; L1822: em_texto("    movss xmm1, [rsp]\n");
    lea rdi, [rel str_235]
    call hu_em_texto
.L1009:
    jmp .L1007
.L1008:
    ; L1824: si a == 2:
    cmp r12, 2
    jne .L1013
    ; L1825: em_texto("    cvtsi2sd xmm1, qword [rsp]\n");
    lea rdi, [rel str_236]
    call hu_em_texto
    jmp .L1012
.L1013:
    cmp r12, 10
    jne .L1014
    ; L1827: em_texto("    cvtss2sd xmm1, dword [rsp]\n");
    lea rdi, [rel str_237]
    call hu_em_texto
    jmp .L1012
.L1014:
    ; L1829: em_texto("    movsd xmm1, [rsp]\n");
    lea rdi, [rel str_238]
    call hu_em_texto
.L1012:
.L1007:
    ; L1830: em_texto("    add rsp, 8\n");
    lea rdi, [rel str_239]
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
    ; L1834: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1835: si s == d:
    cmp r13, r12
    jne .L1017
    ; L1836: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
    ; L1837: retornar;
    jmp .Lret_1015
.L1017:
    ; L1838: si s == 2:
    cmp r13, 2
    jne .L1019
    ; L1839: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1021
    ; L1840: si d == 10:
    cmp r12, 10
    jne .L1023
    ; L1841: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_240]
    call hu_em_texto
    jmp .L1022
.L1023:
    ; L1843: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_241]
    call hu_em_texto
.L1022:
    jmp .L1020
.L1021:
    mov rax, r12
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L1024
    ; L1845: error_no_cabe(lit_val, d);
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L1020
.L1024:
.L1020:
    jmp .L1018
.L1019:
    cmp r13, 11
    jne .L1025
    ; L1847: si d == 10:
    cmp r12, 10
    jne .L1027
    ; L1848: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_242]
    call hu_em_texto
    jmp .L1026
.L1027:
    cmp r12, 1
    je .L1028
    ; L1850: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1026
.L1028:
.L1026:
    jmp .L1018
.L1025:
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 0
    jne .L1029
    ; L1852: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1018
.L1029:
    cmp r13, 10
    jne .L1030
    ; L1854: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_243]
    call hu_em_texto
    jmp .L1018
.L1030:
    ; L1856: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
.L1018:
    ; L1857: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1015:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push r12
    mov r12, rdi
    ; L1860: si sucio == 1 && es_flotante(d) == 0 && tam_tipo(d) < 8:
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1034
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1034:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1035
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1035:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1033
    ; L1861: normalizar(d);
    mov rdi, r12
    call hu_normalizar
    ; L1862: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1032
.L1033:
.L1032:
    pop r12
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push r12
    mov r12, rdi
    ; L1866: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1867: si es_flotante(t) == 0 && tam_tipo(t) < 8:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1039
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1039:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1038
    ; L1868: sucio = 1;
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1037
.L1038:
.L1037:
    pop r12
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L1872: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1873: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1042
    ; L1874: si es_flotante(s) == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    jne .L1044
    ; L1875: si s == 9:
    cmp r13, 9
    jne .L1046
    ; L1876: em_nat64_a_real(d);
    mov rdi, r12
    call hu_em_nat64_a_real
    jmp .L1045
.L1046:
    cmp r12, 10
    jne .L1047
    ; L1878: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_244]
    call hu_em_texto
    jmp .L1045
.L1047:
    ; L1880: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_245]
    call hu_em_texto
.L1045:
    jmp .L1043
.L1044:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1049
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1049:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1048
    ; L1882: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_246]
    call hu_em_texto
    jmp .L1043
.L1048:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1051
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1051:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1050
    ; L1884: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_247]
    call hu_em_texto
    jmp .L1043
.L1050:
.L1043:
    jmp .L1041
.L1042:
    ; L1886: si s == 10:
    cmp r13, 10
    jne .L1053
    ; L1887: em_texto("    cvttss2si rax, xmm0\n");
    lea rdi, [rel str_248]
    call hu_em_texto
    jmp .L1052
.L1053:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L1054
    ; L1889: em_texto("    cvttsd2si rax, xmm0\n");
    lea rdi, [rel str_249]
    call hu_em_texto
    jmp .L1052
.L1054:
.L1052:
    ; L1890: normalizar(d);
    mov rdi, r12
    call hu_normalizar
.L1041:
    ; L1891: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    ; L1892: sucio = 0;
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
    ; L1896: variable l_grande: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L1897: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L1898: em_texto("    test rax, rax\n    js .L");
    lea rdi, [rel str_250]
    call hu_em_texto
    ; L1899: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L1900: em_nl();
    call hu_em_nl
    ; L1901: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_251]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1902: em_texto("xmm0, rax\n    jmp .L");
    lea rdi, [rel str_252]
    call hu_em_texto
    ; L1903: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L1904: em_texto("\n.L");
    lea rdi, [rel str_253]
    call hu_em_texto
    ; L1905: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L1906: em_texto(":\n    mov rcx, rax\n    and ecx, 1\n    shr rax, 1\n    or  rax, rcx\n");
    lea rdi, [rel str_254]
    call hu_em_texto
    ; L1907: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_255]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1908: em_texto("xmm0, rax\n");
    lea rdi, [rel str_256]
    call hu_em_texto
    ; L1909: em_con_sufijo("    add", d);
    lea rax, [rel str_257]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L1910: em_texto("xmm0, xmm0\n.L");
    lea rdi, [rel str_258]
    call hu_em_texto
    ; L1911: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L1912: em_texto(":\n");
    lea rdi, [rel str_259]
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
    ; L1915: si num_cte >= 4096:
    mov rax, [rel glob_num_cte]
    cmp rax, 4096
    jl .L1058
    ; L1916: error_tok("demasiadas constantes reales");
    lea rdi, [rel str_260]
    call hu_error_tok
    jmp .L1057
.L1058:
.L1057:
    ; L1917: cte_ini[num_cte] = ini;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1918: cte_len[num_cte] = len;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1919: cte_val[num_cte] = val;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1920: cte_32[num_cte] = 0;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1921: num_cte += 1;
    add qword [rel glob_num_cte], 1
    ; L1922: retornar num_cte - 1;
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
    ; L1926: si t == 75:
    cmp r12, 75
    jne .L1061
    ; L1927: retornar 1;
    mov rax, 1
    jmp .Lret_1059
.L1061:
    ; L1928: si t == 74:
    cmp r12, 74
    jne .L1063
    ; L1929: retornar 2;
    mov rax, 2
    jmp .Lret_1059
.L1063:
    ; L1930: si t == 78:
    cmp r12, 78
    jne .L1065
    ; L1931: retornar 3;
    mov rax, 3
    jmp .Lret_1059
.L1065:
    ; L1932: si t == 79:
    cmp r12, 79
    jne .L1067
    ; L1933: retornar 4;
    mov rax, 4
    jmp .Lret_1059
.L1067:
    ; L1934: si t == 77:
    cmp r12, 77
    jne .L1069
    ; L1935: retornar 5;
    mov rax, 5
    jmp .Lret_1059
.L1069:
    ; L1936: si t == 64 || t == 65:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1072
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1072:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1071
    ; L1937: retornar 6;
    mov rax, 6
    jmp .Lret_1059
.L1071:
    ; L1938: si t >= 60 && t <= 63:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1075
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1074
    ; L1939: retornar 7;
    mov rax, 7
    jmp .Lret_1059
.L1074:
    ; L1940: si t == 81 || t == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1078
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1078:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1077
    ; L1941: retornar 8;
    mov rax, 8
    jmp .Lret_1059
.L1077:
    ; L1942: si t == 69 || t == 70:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1081
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1081:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1080
    ; L1943: retornar 9;
    mov rax, 9
    jmp .Lret_1059
.L1080:
    ; L1944: si t >= 71 && t <= 73:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1084
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1083
    ; L1945: retornar 10;
    mov rax, 10
    jmp .Lret_1059
.L1083:
    ; L1946: retornar 0;
    mov rax, 0
.Lret_1059:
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
    ; L1950: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1087
    ; L1951: retornar 0;
    mov rax, 0
    jmp .Lret_1085
.L1087:
    ; L1952: variable t0: ent64 = tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L1953: variable t1: ent64 = tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1954: si precedencia(t1) > nivel:
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jle .L1089
    ; L1955: retornar 0;
    mov rax, 0
    jmp .Lret_1085
.L1089:
    ; L1956: si t0 == 4 || t0 == 6 || t0 == 7:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1092
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1092:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1093
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1093:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1091
    ; L1957: retornar 1;
    mov rax, 1
    jmp .Lret_1085
.L1091:
    ; L1958: si t0 == 3 && t1 != 52 && t1 != 54 && t1 != 59:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1096
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1096:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1097
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1097:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1098
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1095
    ; L1959: variable li: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1960: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1100
    ; L1961: si loc_es_arr[li] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1102
    ; L1962: retornar 0;
    mov rax, 0
    jmp .Lret_1085
.L1102:
    ; L1964: si loc_reg[li] > 0 || tam_tipo(loc_tipo[li]) == 8 || es_flotante(loc_tipo[li]) == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1105
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    cmp rax, 8
    sete al
    movzx rax, al
.L1105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1106
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1106:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1104
    ; L1965: retornar 2;
    mov rax, 2
    jmp .Lret_1085
.L1104:
    ; L1966: retornar 0;
    mov rax, 0
    jmp .Lret_1085
.L1100:
    ; L1967: variable gi: ent64 = buscar_global(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1968: si gi != -1 && glob_es_arr[gi] == 0 && es_flotante(glob_tipo[gi]) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1109
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1109:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1110
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1110:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1108
    ; L1969: retornar 3;
    mov rax, 3
    jmp .Lret_1085
.L1108:
    jmp .L1094
.L1095:
.L1094:
    ; L1970: retornar 0;
    mov rax, 0
.Lret_1085:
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
    ; L1974: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L1975: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1113
    ; L1976: em_texto("[rel ");
    lea rdi, [rel str_261]
    call hu_em_texto
    ; L1977: em_nombre_glob(buscar_global(ini, len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L1978: em_texto("]");
    lea rdi, [rel str_262]
    call hu_em_texto
    jmp .L1112
.L1113:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1114
    ; L1980: em_reg(loc_reg[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1112
.L1114:
    ; L1982: em_texto("[rbp - ");
    lea rdi, [rel str_263]
    call hu_em_texto
    ; L1983: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L1984: em_texto("]");
    lea rdi, [rel str_264]
    call hu_em_texto
.L1112:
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
    ; L1988: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L1989: si k == 1 && es_flotante(t) == 1:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1118
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1118:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1117
    ; L1990: variable cid: ent64 = 0;
    mov r15, 0
    ; L1991: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1120
    ; L1992: cid = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    jmp .L1119
.L1120:
    ; L1994: cid = registrar_cte(0, 0, tok_val[idx_tok]);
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
.L1119:
    ; L1995: si t == 10:
    cmp r14, 10
    jne .L1122
    ; L1996: cte_32[cid] = 1;
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1121
.L1122:
.L1121:
    ; L1997: em_texto("[rel flt_");
    lea rdi, [rel str_265]
    call hu_em_texto
    ; L1998: em_ent(cid);
    mov rdi, r15
    call hu_em_ent
    ; L1999: em_texto("]");
    lea rdi, [rel str_266]
    call hu_em_texto
    jmp .L1116
.L1117:
    cmp r13, 1
    jne .L1123
    ; L2001: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L1116
.L1123:
    ; L2003: em_destino(tok_ini[idx_tok], tok_len[idx_tok]);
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
.L1116:
    ; L2004: em_nl();
    call hu_em_nl
    ; L2005: avanzar();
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
    ; L2009: si op == 64:
    cmp r12, 64
    jne .L1126
    ; L2010: em_texto("e");
    lea rdi, [rel str_267]
    call hu_em_texto
    jmp .L1125
.L1126:
    cmp r12, 65
    jne .L1127
    ; L2012: em_texto("ne");
    lea rdi, [rel str_268]
    call hu_em_texto
    jmp .L1125
.L1127:
    cmp r13, 1
    jne .L1128
    ; L2014: si op == 60:
    cmp r12, 60
    jne .L1130
    ; L2015: em_texto("b");
    lea rdi, [rel str_269]
    call hu_em_texto
    jmp .L1129
.L1130:
    cmp r12, 62
    jne .L1131
    ; L2017: em_texto("be");
    lea rdi, [rel str_270]
    call hu_em_texto
    jmp .L1129
.L1131:
    cmp r12, 61
    jne .L1132
    ; L2019: em_texto("a");
    lea rdi, [rel str_271]
    call hu_em_texto
    jmp .L1129
.L1132:
    ; L2021: em_texto("ae");
    lea rdi, [rel str_272]
    call hu_em_texto
.L1129:
    jmp .L1125
.L1128:
    ; L2023: si op == 60:
    cmp r12, 60
    jne .L1134
    ; L2024: em_texto("l");
    lea rdi, [rel str_273]
    call hu_em_texto
    jmp .L1133
.L1134:
    cmp r12, 62
    jne .L1135
    ; L2026: em_texto("le");
    lea rdi, [rel str_274]
    call hu_em_texto
    jmp .L1133
.L1135:
    cmp r12, 61
    jne .L1136
    ; L2028: em_texto("g");
    lea rdi, [rel str_275]
    call hu_em_texto
    jmp .L1133
.L1136:
    ; L2030: em_texto("ge");
    lea rdi, [rel str_276]
    call hu_em_texto
.L1133:
.L1125:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push r12
    mov r12, rdi
    ; L2033: si op == 60:
    cmp r12, 60
    jne .L1139
    ; L2034: retornar 63;
    mov rax, 63
    jmp .Lret_1137
.L1139:
    ; L2035: si op == 63:
    cmp r12, 63
    jne .L1141
    ; L2036: retornar 60;
    mov rax, 60
    jmp .Lret_1137
.L1141:
    ; L2037: si op == 61:
    cmp r12, 61
    jne .L1143
    ; L2038: retornar 62;
    mov rax, 62
    jmp .Lret_1137
.L1143:
    ; L2039: si op == 62:
    cmp r12, 62
    jne .L1145
    ; L2040: retornar 61;
    mov rax, 61
    jmp .Lret_1137
.L1145:
    ; L2041: si op == 64:
    cmp r12, 64
    jne .L1147
    ; L2042: retornar 65;
    mov rax, 65
    jmp .Lret_1137
.L1147:
    ; L2043: retornar 64;
    mov rax, 64
.Lret_1137:
    pop r12
    ret

global hu_em_set_entero
hu_em_set_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2046: em_texto("    set");
    lea rdi, [rel str_277]
    call hu_em_texto
    ; L2047: si t == 9:
    cmp r13, 9
    jne .L1150
    ; L2048: em_cc(op, 1);
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1149
.L1150:
    ; L2050: em_cc(op, 0);
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1149:
    ; L2051: em_texto(" al\n    movzx rax, al\n");
    lea rdi, [rel str_278]
    call hu_em_texto
    ; L2052: tipo_expr = 12;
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
    ; L2056: si t == 10:
    cmp r13, 10
    jne .L1153
    ; L2057: em_texto("    ucomiss ");
    lea rdi, [rel str_279]
    call hu_em_texto
    jmp .L1152
.L1153:
    ; L2059: em_texto("    ucomisd ");
    lea rdi, [rel str_280]
    call hu_em_texto
.L1152:
    ; L2060: si op == 60 || op == 62:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1156
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1156:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1155
    ; L2061: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_281]
    call hu_em_texto
    jmp .L1154
.L1155:
    ; L2063: em_texto("xmm1, xmm0\n");
    lea rdi, [rel str_282]
    call hu_em_texto
.L1154:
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
    ; L2066: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2067: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1160
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1160:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1159
    ; L2068: em_texto("    seta al\n");
    lea rdi, [rel str_283]
    call hu_em_texto
    jmp .L1158
.L1159:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1162
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1162:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1161
    ; L2070: em_texto("    setae al\n");
    lea rdi, [rel str_284]
    call hu_em_texto
    jmp .L1158
.L1161:
    cmp r12, 64
    jne .L1163
    ; L2072: em_texto("    sete al\n    setnp cl\n    and al, cl\n");
    lea rdi, [rel str_285]
    call hu_em_texto
    jmp .L1158
.L1163:
    ; L2074: em_texto("    setne al\n    setp cl\n    or  al, cl\n");
    lea rdi, [rel str_286]
    call hu_em_texto
.L1158:
    ; L2075: em_texto("    movzx rax, al\n");
    lea rdi, [rel str_287]
    call hu_em_texto
    ; L2076: tipo_expr = 12;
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
    ; L2080: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2081: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1167
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1167:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1166
    ; L2082: em_texto("    jbe .L");
    lea rdi, [rel str_288]
    call hu_em_texto
    jmp .L1165
.L1166:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1169
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1168
    ; L2084: em_texto("    jb .L");
    lea rdi, [rel str_289]
    call hu_em_texto
    jmp .L1165
.L1168:
    cmp r12, 64
    jne .L1170
    ; L2086: em_texto("    jp .L");
    lea rdi, [rel str_290]
    call hu_em_texto
    ; L2087: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2088: em_texto("\n    jne .L");
    lea rdi, [rel str_291]
    call hu_em_texto
    jmp .L1165
.L1170:
    ; L2090: variable si_v: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L2091: em_texto("    jp .L");
    lea rdi, [rel str_292]
    call hu_em_texto
    ; L2092: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2093: em_texto("\n    je .L");
    lea rdi, [rel str_293]
    call hu_em_texto
    ; L2094: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2095: em_texto("\n.L");
    lea rdi, [rel str_294]
    call hu_em_texto
    ; L2096: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2097: em_texto(":\n");
    lea rdi, [rel str_295]
    call hu_em_texto
    ; L2098: retornar;
    jmp .Lret_1164
.L1165:
    ; L2099: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2100: em_nl();
    call hu_em_nl
.Lret_1164:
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
    ; L2104: si op == 69:
    cmp r12, 69
    jne .L1173
    ; L2105: em_texto("    add rax, ");
    lea rdi, [rel str_296]
    call hu_em_texto
    jmp .L1172
.L1173:
    cmp r12, 70
    jne .L1174
    ; L2107: em_texto("    sub rax, ");
    lea rdi, [rel str_297]
    call hu_em_texto
    jmp .L1172
.L1174:
    cmp r12, 71
    jne .L1175
    ; L2109: em_texto("    imul rax, ");
    lea rdi, [rel str_298]
    call hu_em_texto
    jmp .L1172
.L1175:
    cmp r12, 77
    jne .L1176
    ; L2111: em_texto("    and rax, ");
    lea rdi, [rel str_299]
    call hu_em_texto
    jmp .L1172
.L1176:
    cmp r12, 78
    jne .L1177
    ; L2113: em_texto("    or  rax, ");
    lea rdi, [rel str_300]
    call hu_em_texto
    jmp .L1172
.L1177:
    cmp r12, 79
    jne .L1178
    ; L2115: em_texto("    xor rax, ");
    lea rdi, [rel str_301]
    call hu_em_texto
    jmp .L1172
.L1178:
    ; L2117: em_texto("    cmp rax, ");
    lea rdi, [rel str_302]
    call hu_em_texto
.L1172:
    pop r12
    ret

global hu_em_desplaza
hu_em_desplaza:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2120: si op == 81:
    cmp r12, 81
    jne .L1181
    ; L2121: em_texto("    shl rax, ");
    lea rdi, [rel str_303]
    call hu_em_texto
    jmp .L1180
.L1181:
    cmp r13, 9
    jne .L1182
    ; L2123: em_texto("    shr rax, ");
    lea rdi, [rel str_304]
    call hu_em_texto
    jmp .L1180
.L1182:
    ; L2125: em_texto("    sar rax, ");
    lea rdi, [rel str_305]
    call hu_em_texto
.L1180:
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
    ; L2128: si t == 9:
    cmp r13, 9
    jne .L1185
    ; L2129: em_texto("    xor edx, edx\n    div rcx\n");
    lea rdi, [rel str_306]
    call hu_em_texto
    jmp .L1184
.L1185:
    ; L2131: em_texto("    cqo\n    idiv rcx\n");
    lea rdi, [rel str_307]
    call hu_em_texto
.L1184:
    ; L2132: si op == 73:
    cmp r12, 73
    jne .L1187
    ; L2133: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_308]
    call hu_em_texto
    jmp .L1186
.L1187:
.L1186:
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
    ; L2137: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1191
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1191:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1190
    ; L2138: em_set_entero(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_entero
    ; L2139: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2140: retornar;
    jmp .Lret_1188
.L1190:
    ; L2141: marcar_sucio(r);
    mov rdi, r13
    call hu_marcar_sucio
    ; L2142: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2144: si r == 12 && op != 77 && op != 78 && op != 79:
    mov rax, r13
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1194
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1194:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1195
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1195:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1196
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1196:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1193
    ; L2145: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1192
.L1193:
.L1192:
.Lret_1188:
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
    ; L2148: si op == 69:
    cmp r12, 69
    jne .L1199
    ; L2149: lit_val = va + vb;
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1199:
    cmp r12, 70
    jne .L1200
    ; L2151: lit_val = va - vb;
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1200:
    cmp r12, 71
    jne .L1201
    ; L2153: lit_val = va * vb;
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1201:
    cmp r12, 77
    jne .L1202
    ; L2155: lit_val = va & vb;
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1202:
    cmp r12, 78
    jne .L1203
    ; L2157: lit_val = va | vb;
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1203:
    cmp r12, 79
    jne .L1204
    ; L2159: lit_val = va ^ vb;
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1204:
    cmp r12, 81
    jne .L1205
    ; L2161: lit_val = va << vb;
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1205:
    cmp r12, 82
    jne .L1206
    ; L2163: lit_val = va >> vb;
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1198
.L1206:
    ; L2165: lit_val = va;
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1198:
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
    ; L2169: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1210
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1210:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1209
    ; L2170: si es_flotante(ti) == 0 && opt_activo == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1213
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L1213:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1212
    ; L2171: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1212:
    jmp .L1208
.L1209:
.L1208:
    ; L2172: variable k: ent64 = operando_simple(nivel);
    mov rdi, r15
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L2173: si k == 0 || ti == 11:
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1216
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1215
    ; L2174: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1215:
    ; L2175: si ti == 1 || ti == 10:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1219
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1218
    ; L2176: retornar rapido_flotante(op, ti, k);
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
    jmp .Lret_1207
.L1218:
    ; L2177: si ti == 2 && k != 2:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1222
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1221
    ; L2179: si tok_tipo[idx_tok] != 4:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1224
    ; L2180: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1224:
    jmp .L1220
.L1221:
.L1220:
    ; L2181: variable tb: ent64 = 2;
    mov rax, 2
    mov [rbp - 16], rax
    ; L2182: variable vb: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2183: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1226
    ; L2184: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1228
    ; L2185: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1228:
    ; L2186: si tok_tipo[idx_tok] == 6:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1230
    ; L2187: tb = 6;
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1229
.L1230:
.L1229:
    ; L2188: vb = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    ; L2190: si vb < 0 || vb > 2147483647:
    mov rax, [rbp - 24]
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1233
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1233:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1232
    ; L2191: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1232:
    jmp .L1225
.L1226:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1234
    ; L2193: tb = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L1225
.L1234:
    ; L2195: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1225:
    ; L2196: si es_flotante(tb) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1236
    ; L2197: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1236:
    ; L2198: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2199: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1239
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1238
    ; L2200: r = ti;
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1237
.L1238:
    ; L2202: r = unir(ti, vi, tb, vb);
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
.L1237:
    ; L2203: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1242
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1241
    ; L2204: si opt_activo == 1 && k == 1 && vb >= 1 && r != 9:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1245
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1246
    mov rax, [rbp - 24]
    cmp rax, 1
    setge al
    movzx rax, al
.L1246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1247
    mov rax, [rbp - 32]
    cmp rax, 9
    setne al
    movzx rax, al
.L1247:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1244
    ; L2205: avanzar();
    call hu_avanzar
    ; L2206: si vb == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1249
    ; L2207: si op == 73:
    cmp r12, 73
    jne .L1251
    ; L2208: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_309]
    call hu_em_texto
    jmp .L1250
.L1251:
.L1250:
    jmp .L1248
.L1249:
    ; L2210: aritmetica_magica.calcular(vb);
    mov rdi, [rbp - 24]
    call hu_m3_calcular
    ; L2211: em_texto("    mov r8, rax\n    mov rcx, ");
    lea rdi, [rel str_310]
    call hu_em_texto
    ; L2212: em_ent(aritmetica_magica.magico());
    call hu_m3_magico
    mov rdi, rax
    call hu_em_ent
    ; L2213: em_texto("\n    imul rcx\n");
    lea rdi, [rel str_311]
    call hu_em_texto
    ; L2214: si aritmetica_magica.sumar() == 1:
    call hu_m3_sumar
    cmp rax, 1
    jne .L1253
    ; L2215: em_texto("    add rdx, r8\n");
    lea rdi, [rel str_312]
    call hu_em_texto
    jmp .L1252
.L1253:
.L1252:
    ; L2216: si aritmetica_magica.desp() > 0:
    call hu_m3_desp
    cmp rax, 0
    jle .L1255
    ; L2217: em_texto("    sar rdx, ");
    lea rdi, [rel str_313]
    call hu_em_texto
    ; L2218: em_ent(aritmetica_magica.desp());
    call hu_m3_desp
    mov rdi, rax
    call hu_em_ent
    ; L2219: em_nl();
    call hu_em_nl
    jmp .L1254
.L1255:
.L1254:
    ; L2220: em_texto("    mov rcx, r8\n    sar rcx, 63\n    sub rdx, rcx\n");
    lea rdi, [rel str_314]
    call hu_em_texto
    ; L2221: si op == 72:
    cmp r12, 72
    jne .L1257
    ; L2222: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_315]
    call hu_em_texto
    jmp .L1256
.L1257:
    ; L2224: em_texto("    imul rdx, rdx, ");
    lea rdi, [rel str_316]
    call hu_em_texto
    ; L2225: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2226: em_texto("\n    sub r8, rdx\n    mov rax, r8\n");
    lea rdi, [rel str_317]
    call hu_em_texto
.L1256:
.L1248:
    jmp .L1243
.L1244:
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1259
    mov rax, [rbp - 24]
    cmp rax, 0
    setne al
    movzx rax, al
.L1259:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1258
    ; L2228: em_texto("    mov rcx, ");
    lea rdi, [rel str_318]
    call hu_em_texto
    ; L2229: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2230: em_nl();
    call hu_em_nl
    ; L2231: avanzar();
    call hu_avanzar
    ; L2232: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1243
.L1258:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1260
    ; L2234: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_319]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2235: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1243
.L1260:
    ; L2237: retornar 0;
    mov rax, 0
    jmp .Lret_1207
.L1243:
    jmp .L1240
.L1241:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1262
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1262:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1261
    ; L2239: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1264
    ; L2240: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2241: em_ent(vb % 64);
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
    ; L2242: em_nl();
    call hu_em_nl
    ; L2243: avanzar();
    call hu_avanzar
    jmp .L1263
.L1264:
    ; L2245: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_320]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2246: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2247: em_texto("cl\n");
    lea rdi, [rel str_321]
    call hu_em_texto
.L1263:
    jmp .L1240
.L1261:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1266
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1266:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1267
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1268
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L1268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1269
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1270
    mov rax, [rbp - 24]
    cmp rax, 3
    sete al
    movzx rax, al
.L1270:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1271
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1272
    mov rax, [rbp - 24]
    cmp rax, 5
    sete al
    movzx rax, al
.L1272:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1273
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1273:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1274
    mov rax, [rbp - 24]
    cmp rax, 9
    sete al
    movzx rax, al
.L1274:
    test rax, rax
    setne al
    movzx rax, al
.L1267:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1265
    ; L2249: si vb == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1276
    ; L2250: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_322]
    call hu_em_texto
    jmp .L1275
.L1276:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1277
    ; L2252: em_texto("    shl rax, 1\n");
    lea rdi, [rel str_323]
    call hu_em_texto
    jmp .L1275
.L1277:
    mov rax, [rbp - 24]
    cmp rax, 3
    jne .L1278
    ; L2254: em_texto("    lea rax, [rax + rax*2]\n");
    lea rdi, [rel str_324]
    call hu_em_texto
    jmp .L1275
.L1278:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1279
    ; L2256: em_texto("    shl rax, 2\n");
    lea rdi, [rel str_325]
    call hu_em_texto
    jmp .L1275
.L1279:
    mov rax, [rbp - 24]
    cmp rax, 5
    jne .L1280
    ; L2258: em_texto("    lea rax, [rax + rax*4]\n");
    lea rdi, [rel str_326]
    call hu_em_texto
    jmp .L1275
.L1280:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1281
    ; L2260: em_texto("    shl rax, 3\n");
    lea rdi, [rel str_327]
    call hu_em_texto
    jmp .L1275
.L1281:
    mov rax, [rbp - 24]
    cmp rax, 9
    jne .L1282
    ; L2262: em_texto("    lea rax, [rax + rax*8]\n");
    lea rdi, [rel str_328]
    call hu_em_texto
    jmp .L1275
.L1282:
.L1275:
    ; L2263: avanzar();
    call hu_avanzar
    jmp .L1240
.L1265:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1284
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1285
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1286
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1286:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1283
    ; L2265: avanzar();
    call hu_avanzar
    jmp .L1240
.L1283:
    ; L2267: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2268: em_con_operando("", k, 0);
    lea rax, [rel str_329]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1240:
    ; L2269: plegar_literal(op, vi, vb);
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
    ; L2270: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2271: retornar 1;
    mov rax, 1
.Lret_1207:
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
    ; L2274: si k == 1:
    cmp r14, 1
    jne .L1289
    ; L2275: si tok_tipo[idx_tok] != 7 && (tok_tipo[idx_tok] != 4 || tok_val[idx_tok] < 0):
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1292
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1293
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1293:
    test rax, rax
    setne al
    movzx rax, al
.L1292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1291
    ; L2276: retornar 0;
    mov rax, 0
    jmp .Lret_1287
.L1291:
    jmp .L1288
.L1289:
    cmp r14, 2
    jne .L1294
    ; L2278: si loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])] != t:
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
    je .L1296
    ; L2279: retornar 0;
    mov rax, 0
    jmp .Lret_1287
.L1296:
    jmp .L1288
.L1294:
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
    je .L1297
    ; L2281: retornar 0;
    mov rax, 0
    jmp .Lret_1287
.L1297:
.L1288:
    ; L2282: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1300
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1300:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1299
    ; L2283: si t == 10:
    cmp r13, 10
    jne .L1302
    ; L2284: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_330]
    call hu_em_texto
    ; L2285: em_con_operando("    movss xmm0, ", k, t);
    lea rax, [rel str_331]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    jmp .L1301
.L1302:
    ; L2287: em_texto("    movapd xmm1, xmm0\n");
    lea rdi, [rel str_332]
    call hu_em_texto
    ; L2288: em_con_operando("    movsd xmm0, ", k, t);
    lea rax, [rel str_333]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1301:
    ; L2289: em_set_flotante(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2290: retornar 1;
    mov rax, 1
    jmp .Lret_1287
.L1299:
    ; L2291: si op == 69:
    cmp r12, 69
    jne .L1304
    ; L2292: em_con_sufijo("    add", t);
    lea rax, [rel str_334]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1303
.L1304:
    cmp r12, 70
    jne .L1305
    ; L2294: em_con_sufijo("    sub", t);
    lea rax, [rel str_335]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1303
.L1305:
    cmp r12, 71
    jne .L1306
    ; L2296: em_con_sufijo("    mul", t);
    lea rax, [rel str_336]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1303
.L1306:
    cmp r12, 72
    jne .L1307
    ; L2298: em_con_sufijo("    div", t);
    lea rax, [rel str_337]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1303
.L1307:
    ; L2300: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_338]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1303:
    ; L2301: em_con_operando("xmm0, ", k, t);
    lea rax, [rel str_339]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2302: tipo_expr = t;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2303: retornar 1;
    mov rax, 1
.Lret_1287:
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
    ; L2307: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L2308: variable vb: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L2309: si op == 81 || op == 82:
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
    ; L2310: exigir_entero();
    call hu_exigir_entero
    ; L2311: em_texto("    mov rcx, rax\n    pop rax\n");
    lea rdi, [rel str_340]
    call hu_em_texto
    ; L2312: em_desplaza(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2313: em_texto("cl\n");
    lea rdi, [rel str_341]
    call hu_em_texto
    ; L2314: cerrar_entero(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2315: retornar;
    jmp .Lret_1308
.L1310:
    ; L2316: variable r: ent64 = unir(ti, vi, tb, vb);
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
    ; L2317: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1313
    ; L2318: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1315
    ; L2319: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1314
.L1315:
.L1314:
    ; L2320: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L2321: em_pop_flotante(ti, r);
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L2322: combinar_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_combinar_flotante
    ; L2323: retornar;
    jmp .Lret_1308
.L1313:
    ; L2324: em_texto("    pop rcx\n");
    lea rdi, [rel str_342]
    call hu_em_texto
    ; L2325: si op == 70:
    cmp r12, 70
    jne .L1317
    ; L2326: em_texto("    xchg rax, rcx\n    sub rax, rcx\n");
    lea rdi, [rel str_343]
    call hu_em_texto
    jmp .L1316
.L1317:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1319
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1319:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1318
    ; L2328: em_texto("    xchg rax, rcx\n");
    lea rdi, [rel str_344]
    call hu_em_texto
    ; L2329: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1316
.L1318:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1321
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1321:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1320
    ; L2331: em_texto("    cmp rcx, rax\n");
    lea rdi, [rel str_345]
    call hu_em_texto
    jmp .L1316
.L1320:
    ; L2333: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2334: em_texto("rcx\n");
    lea rdi, [rel str_346]
    call hu_em_texto
.L1316:
    ; L2335: plegar_literal(op, vi, vb);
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
    ; L2337: si r == 2 && (op == 72 || op == 73):
    mov rax, [rbp - 16]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1324
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1325
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1325:
    test rax, rax
    setne al
    movzx rax, al
.L1324:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1323
    ; L2338: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1322
.L1323:
.L1322:
    ; L2339: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
.Lret_1308:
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
    ; L2343: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1329
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1329:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1328
    ; L2344: em_set_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2345: retornar;
    jmp .Lret_1326
.L1328:
    ; L2346: si op == 69:
    cmp r12, 69
    jne .L1331
    ; L2347: em_con_sufijo("    add", r);
    lea rax, [rel str_347]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2348: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_348]
    call hu_em_texto
    jmp .L1330
.L1331:
    cmp r12, 71
    jne .L1332
    ; L2350: em_con_sufijo("    mul", r);
    lea rax, [rel str_349]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2351: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_350]
    call hu_em_texto
    jmp .L1330
.L1332:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1334
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1334:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1333
    ; L2353: si op == 70:
    cmp r12, 70
    jne .L1336
    ; L2354: em_con_sufijo("    sub", r);
    lea rax, [rel str_351]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1335
.L1336:
    ; L2356: em_con_sufijo("    div", r);
    lea rax, [rel str_352]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L1335:
    ; L2357: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_353]
    call hu_em_texto
    jmp .L1330
.L1333:
    ; L2359: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_354]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1330:
    ; L2360: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1326:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_expr
hu_parse_expr:
    sub rsp, 8
    ; L2363: parse_or();
    call hu_parse_or
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    ; L2366: parse_and();
    call hu_parse_and
    ; L2367: mientras tt() == 75:
.L1339:
    call hu_tt
    cmp rax, 75
    jne .L1340
    ; L2368: exigir_entero();
    call hu_exigir_entero
    ; L2369: avanzar();
    call hu_avanzar
    ; L2370: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2371: em_texto("    test rax, rax\n    jnz .L");
    lea rdi, [rel str_355]
    call hu_em_texto
    ; L2372: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2373: em_nl();
    call hu_em_nl
    ; L2374: parse_and();
    call hu_parse_and
    ; L2375: exigir_entero();
    call hu_exigir_entero
    ; L2376: em_texto(".L");
    lea rdi, [rel str_356]
    call hu_em_texto
    ; L2377: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2378: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_357]
    call hu_em_texto
    ; L2379: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2380: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1339
.L1340:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    ; L2383: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2384: mientras tt() == 74:
.L1342:
    call hu_tt
    cmp rax, 74
    jne .L1343
    ; L2385: exigir_entero();
    call hu_exigir_entero
    ; L2386: avanzar();
    call hu_avanzar
    ; L2387: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2388: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_358]
    call hu_em_texto
    ; L2389: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2390: em_nl();
    call hu_em_nl
    ; L2391: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2392: exigir_entero();
    call hu_exigir_entero
    ; L2393: em_texto(".L");
    lea rdi, [rel str_359]
    call hu_em_texto
    ; L2394: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2395: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_360]
    call hu_em_texto
    ; L2396: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2397: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1342
.L1343:
    pop r12
    ret

global hu_parse_operando
hu_parse_operando:
    push r12
    mov r12, rdi
    ; L2400: si nivel >= 10:
    cmp r12, 10
    jl .L1346
    ; L2401: parse_unario();
    call hu_parse_unario
    jmp .L1345
.L1346:
    ; L2403: parse_binario(nivel + 1);
    mov rax, r12
    add rax, 1
    mov rdi, rax
    call hu_parse_binario
.L1345:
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
    ; L2407: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2408: mientras precedencia(tt()) == nivel:
.L1348:
    call hu_tt
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jne .L1349
    ; L2409: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L2410: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L2411: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L2413: si nivel == 3 || nivel == 4 || nivel == 5 || nivel == 8:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1352
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1352:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1353
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1353:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1354
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1354:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1351
    ; L2414: exigir_entero();
    call hu_exigir_entero
    jmp .L1350
.L1351:
.L1350:
    ; L2415: avanzar();
    call hu_avanzar
    ; L2416: si binario_rapido(op, ti, vi, nivel) == 0:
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
    jne .L1356
    ; L2417: em_push(ti);
    mov rdi, r14
    call hu_em_push
    ; L2418: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2419: si nivel == 3 || nivel == 4 || nivel == 5:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1359
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1359:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1360
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1358
    ; L2420: exigir_entero();
    call hu_exigir_entero
    jmp .L1357
.L1358:
.L1357:
    ; L2421: combinar(op, ti, vi);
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
    jmp .L1355
.L1356:
.L1355:
    jmp .L1348
.L1349:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_unario
hu_parse_unario:
    sub rsp, 8
    ; L2424: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L1363
    ; L2425: avanzar();
    call hu_avanzar
    ; L2426: parse_unario();
    call hu_parse_unario
    ; L2427: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1365
    ; L2428: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_361]
    call hu_em_texto
    jmp .L1364
.L1365:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L1366
    ; L2430: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_362]
    call hu_em_texto
    jmp .L1364
.L1366:
    ; L2432: em_texto("    neg rax\n");
    lea rdi, [rel str_363]
    call hu_em_texto
    ; L2433: si tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1368
    ; L2434: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1367
.L1368:
.L1367:
    ; L2435: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1370
    ; L2436: lit_val = 0 - lit_val;
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    ; L2437: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1369
.L1370:
    ; L2439: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
.L1369:
.L1364:
    ; L2440: retornar;
    jmp .Lret_1361
.L1363:
    ; L2441: si tt() == 80:
    call hu_tt
    cmp rax, 80
    jne .L1372
    ; L2442: avanzar();
    call hu_avanzar
    ; L2443: parse_unario();
    call hu_parse_unario
    ; L2444: exigir_entero();
    call hu_exigir_entero
    ; L2445: em_texto("    not rax\n");
    lea rdi, [rel str_364]
    call hu_em_texto
    ; L2446: si tipo_expr == 2 || tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1375
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1375:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1374
    ; L2447: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1373
.L1374:
.L1373:
    ; L2448: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    ; L2449: retornar;
    jmp .Lret_1361
.L1372:
    ; L2450: si tt() == 76:
    call hu_tt
    cmp rax, 76
    jne .L1377
    ; L2451: avanzar();
    call hu_avanzar
    ; L2452: parse_unario();
    call hu_parse_unario
    ; L2453: exigir_entero();
    call hu_exigir_entero
    ; L2454: em_texto("    test rax, rax\n    sete al\n    movzx rax, al\n");
    lea rdi, [rel str_365]
    call hu_em_texto
    ; L2455: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2456: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2457: retornar;
    jmp .Lret_1361
.L1377:
    ; L2458: parse_primario();
    call hu_parse_primario
.Lret_1361:
    add rsp, 8
    ret

global hu_parse_primario
hu_parse_primario:
    push r12
    push r13
    push r14
    ; L2461: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L2462: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2463: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L2464: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2465: si t == 4:
    cmp r12, 4
    jne .L1380
    ; L2466: lit_val = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    ; L2467: em_texto("    mov rax, ");
    lea rdi, [rel str_366]
    call hu_em_texto
    ; L2468: em_ent(lit_val);
    mov rdi, [rel glob_lit_val]
    call hu_em_ent
    ; L2469: em_nl();
    call hu_em_nl
    ; L2470: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    ; L2471: avanzar();
    call hu_avanzar
    ; L2472: retornar;
    jmp .Lret_1378
.L1380:
    ; L2473: si t == 6:
    cmp r12, 6
    jne .L1382
    ; L2474: em_texto("    mov rax, ");
    lea rdi, [rel str_367]
    call hu_em_texto
    ; L2475: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2476: em_nl();
    call hu_em_nl
    ; L2477: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L2478: avanzar();
    call hu_avanzar
    ; L2479: retornar;
    jmp .Lret_1378
.L1382:
    ; L2480: si t == 7:
    cmp r12, 7
    jne .L1384
    ; L2481: variable cid: ent64 = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    ; L2482: em_texto("    movsd xmm0, [rel flt_");
    lea rdi, [rel str_368]
    call hu_em_texto
    ; L2483: em_ent(cid);
    mov rdi, r13
    call hu_em_ent
    ; L2484: em_texto("]\n");
    lea rdi, [rel str_369]
    call hu_em_texto
    ; L2485: tipo_expr = 11;
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    ; L2486: avanzar();
    call hu_avanzar
    ; L2487: retornar;
    jmp .Lret_1378
.L1384:
    ; L2488: si t == 25:
    cmp r12, 25
    jne .L1386
    ; L2489: em_texto("    mov rax, 1\n");
    lea rdi, [rel str_370]
    call hu_em_texto
    ; L2490: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2491: avanzar();
    call hu_avanzar
    ; L2492: retornar;
    jmp .Lret_1378
.L1386:
    ; L2493: si t == 26:
    cmp r12, 26
    jne .L1388
    ; L2494: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_371]
    call hu_em_texto
    ; L2495: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2496: avanzar();
    call hu_avanzar
    ; L2497: retornar;
    jmp .Lret_1378
.L1388:
    ; L2498: si t == 27:
    cmp r12, 27
    jne .L1390
    ; L2499: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_372]
    call hu_em_texto
    ; L2500: avanzar();
    call hu_avanzar
    ; L2501: retornar;
    jmp .Lret_1378
.L1390:
    ; L2502: si tipo_de_token(t) != -1 && t != 32:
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
    jz .L1393
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1393:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1392
    ; L2503: avanzar();
    call hu_avanzar
    ; L2504: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2505: parse_expr();
    call hu_parse_expr
    ; L2506: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2507: si t == 31:
    cmp r12, 31
    jne .L1395
    ; L2508: exigir_entero();
    call hu_exigir_entero
    ; L2509: em_texto("    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_373]
    call hu_em_texto
    ; L2510: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2511: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1394
.L1395:
    ; L2513: convertir_explicito(tipo_de_token(t));
    mov rdi, r12
    call hu_tipo_de_token
    mov rdi, rax
    call hu_convertir_explicito
.L1394:
    ; L2514: retornar;
    jmp .Lret_1378
.L1392:
    ; L2515: si t == 36:
    cmp r12, 36
    jne .L1397
    ; L2516: parse_dir();
    call hu_parse_dir
    ; L2517: retornar;
    jmp .Lret_1378
.L1397:
    ; L2518: si t == 5:
    cmp r12, 5
    jne .L1399
    ; L2519: variable sid: ent64 = registrar_cad(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2520: em_texto("    lea rax, [rel str_");
    lea rdi, [rel str_374]
    call hu_em_texto
    ; L2521: em_ent(sid);
    mov rdi, r14
    call hu_em_ent
    ; L2522: em_texto("]\n");
    lea rdi, [rel str_375]
    call hu_em_texto
    ; L2523: avanzar();
    call hu_avanzar
    ; L2524: retornar;
    jmp .Lret_1378
.L1399:
    ; L2525: si t == 52:
    cmp r12, 52
    jne .L1401
    ; L2526: avanzar();
    call hu_avanzar
    ; L2527: parse_expr();
    call hu_parse_expr
    ; L2528: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2529: retornar;
    jmp .Lret_1378
.L1401:
    ; L2530: si t == 3:
    cmp r12, 3
    jne .L1403
    ; L2531: parse_nombre();
    call hu_parse_nombre
    ; L2532: retornar;
    jmp .Lret_1378
.L1403:
    ; L2533: error_tok("error de sintaxis");
    lea rdi, [rel str_376]
    call hu_error_tok
.Lret_1378:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_dir
hu_parse_dir:
    push r12
    push r13
    push r14
    ; L2536: avanzar();
    call hu_avanzar
    ; L2537: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2538: esperar_nombre();
    call hu_esperar_nombre
    ; L2539: variable d_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2540: variable d_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2541: avanzar();
    call hu_avanzar
    ; L2542: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2543: variable li: ent64 = buscar_local_idx(d_ini, d_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2544: si li == -1 && buscar_global(d_ini, d_len) == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1407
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
.L1407:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1406
    ; L2545: error_prev("identificador no declarado", d_ini, d_len);
    lea rax, [rel str_377]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1405
.L1406:
.L1405:
    ; L2546: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1409
    ; L2547: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_378]
    call hu_em_texto
    ; L2548: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2549: em_texto("]\n");
    lea rdi, [rel str_379]
    call hu_em_texto
    jmp .L1408
.L1409:
    ; L2551: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_380]
    call hu_em_texto
    ; L2552: em_nombre_glob(buscar_global(d_ini, d_len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L2553: em_texto("]\n");
    lea rdi, [rel str_381]
    call hu_em_texto
.L1408:
    ; L2554: tipo_expr = 0;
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
    ; L2557: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2558: em_texto("[rcx]\n");
    lea rdi, [rel str_382]
    call hu_em_texto
    ; L2559: si cam_bit_w[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1412
    ; L2560: si cam_bit_off[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1414
    ; L2561: em_texto("    shr rax, ");
    lea rdi, [rel str_383]
    call hu_em_texto
    ; L2562: em_ent(cam_bit_off[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2563: em_nl();
    call hu_em_nl
    jmp .L1413
.L1414:
.L1413:
    ; L2564: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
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
    ; L2565: em_texto("    and rax, ");
    lea rdi, [rel str_384]
    call hu_em_texto
    ; L2566: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2567: em_nl();
    call hu_em_nl
    jmp .L1411
.L1412:
.L1411:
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
    ; L2570: si cam_bit_w[c_idx] == 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1417
    ; L2571: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
    ; L2572: retornar;
    jmp .Lret_1415
.L1417:
    ; L2573: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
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
    ; L2574: variable boff: ent64 = cam_bit_off[c_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2575: em_texto("    and rax, ");
    lea rdi, [rel str_385]
    call hu_em_texto
    ; L2576: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2577: em_nl();
    call hu_em_nl
    ; L2578: si boff > 0:
    cmp r14, 0
    jle .L1419
    ; L2579: em_texto("    shl rax, ");
    lea rdi, [rel str_386]
    call hu_em_texto
    ; L2580: em_ent(boff);
    mov rdi, r14
    call hu_em_ent
    ; L2581: em_nl();
    call hu_em_nl
    jmp .L1418
.L1419:
.L1418:
    ; L2582: variable clear_m: ent64 = ~(mask << boff);
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    not rax
    mov r15, rax
    ; L2583: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_387]
    call hu_em_texto
    ; L2584: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2585: em_texto("[rcx]\n    mov r9, ");
    lea rdi, [rel str_388]
    call hu_em_texto
    ; L2586: em_ent(clear_m);
    mov rdi, r15
    call hu_em_ent
    ; L2587: em_texto("\n    and rax, r9\n    or  rax, r8\n");
    lea rdi, [rel str_389]
    call hu_em_texto
    ; L2588: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
.Lret_1415:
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
    sub rsp, 128
    ; L2591: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2592: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2593: avanzar();
    call hu_avanzar
    ; L2594: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L1422
    ; L2595: variable li_e: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2596: variable gi_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov r15, rax
    ; L2597: variable te_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L2598: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1424
    ; L2599: si loc_es_arr[li_e] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1426
    ; L2600: te_e = loc_tipo[li_e];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1425
.L1426:
.L1425:
    jmp .L1423
.L1424:
    ; L2602: gi_e = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L2603: si gi_e != -1 && glob_es_arr[gi_e] == 0:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1429
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1428
    ; L2604: te_e = glob_tipo[gi_e];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1427
.L1428:
.L1427:
.L1423:
    ; L2605: si te_e >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1431
    ; L2606: avanzar();
    call hu_avanzar
    ; L2607: esperar_nombre();
    call hu_esperar_nombre
    ; L2608: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L2609: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L2610: avanzar();
    call hu_avanzar
    ; L2611: variable s_idx: ent64 = te_e - 100;
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    ; L2612: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1433
    ; L2613: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1435
    ; L2614: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_390]
    call hu_em_texto
    ; L2615: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2616: em_texto("]\n");
    lea rdi, [rel str_391]
    call hu_em_texto
    jmp .L1434
.L1435:
    ; L2618: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_392]
    call hu_em_texto
    ; L2619: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2620: em_texto("]\n");
    lea rdi, [rel str_393]
    call hu_em_texto
.L1434:
    ; L2621: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L2622: retornar;
    jmp .Lret_1420
.L1433:
    ; L2623: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L2624: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1437
    ; L2625: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_394]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1436
.L1437:
.L1436:
    ; L2626: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1439
    ; L2627: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L2628: parse_expr();
    call hu_parse_expr
    ; L2629: exigir_entero();
    call hu_exigir_entero
    ; L2630: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L2631: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_395]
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
    ; L2632: em_texto("    push rax\n");
    lea rdi, [rel str_396]
    call hu_em_texto
    jmp .L1438
.L1439:
.L1438:
    ; L2633: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1441
    ; L2634: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_397]
    call hu_em_texto
    ; L2635: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2636: em_texto("]\n");
    lea rdi, [rel str_398]
    call hu_em_texto
    jmp .L1440
.L1441:
    ; L2638: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_399]
    call hu_em_texto
    ; L2639: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2640: em_texto("]\n");
    lea rdi, [rel str_400]
    call hu_em_texto
.L1440:
    ; L2641: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1443
    ; L2642: em_texto("    add rcx, ");
    lea rdi, [rel str_401]
    call hu_em_texto
    ; L2643: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2644: em_nl();
    call hu_em_nl
    jmp .L1442
.L1443:
.L1442:
    ; L2645: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1445
    ; L2646: em_texto("    pop rax\n    add rcx, rax\n");
    lea rdi, [rel str_402]
    call hu_em_texto
    jmp .L1444
.L1445:
.L1444:
    ; L2647: em_leer_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_leer_campo
    ; L2648: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2649: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2650: retornar;
    jmp .Lret_1420
.L1431:
    ; L2651: variable ei_n: ent64 = buscar_enum(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov [rbp - 48], rax
    ; L2652: si ei_n != -1:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1447
    ; L2653: avanzar();
    call hu_avanzar
    ; L2654: esperar_nombre();
    call hu_esperar_nombre
    ; L2655: variable ev_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L2656: variable ev_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L2657: avanzar();
    call hu_avanzar
    ; L2658: variable ev_i: ent64 = buscar_eval(ei_n, ev_ini, ev_len);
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
    ; L2659: si ev_i == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1449
    ; L2660: error_prev("variante desconocida en la enumeración", ev_ini, ev_len);
    lea rax, [rel str_403]
    push rax
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1448
.L1449:
.L1448:
    ; L2661: variable ev_v: ent64 = eval_val[ev_i];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_eval_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L2662: si ev_v == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1451
    ; L2663: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_404]
    call hu_em_texto
    jmp .L1450
.L1451:
    ; L2665: em_texto("    mov rax, ");
    lea rdi, [rel str_405]
    call hu_em_texto
    ; L2666: em_ent(ev_v);
    mov rdi, [rbp - 80]
    call hu_em_ent
    ; L2667: em_nl();
    call hu_em_nl
.L1450:
    ; L2668: tipo_expr = enum_base[ei_n];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2669: lit_val = ev_v;
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    ; L2670: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2671: retornar;
    jmp .Lret_1420
.L1447:
    ; L2672: parse_llamada_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_modulo
    ; L2673: retornar;
    jmp .Lret_1420
.L1422:
    ; L2674: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1453
    ; L2675: parse_llamada_funcion(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_funcion
    ; L2676: retornar;
    jmp .Lret_1420
.L1453:
    ; L2677: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L1455
    ; L2678: parse_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_elemento
    ; L2679: retornar;
    jmp .Lret_1420
.L1455:
    ; L2680: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 88], rax
    ; L2681: si li != -1:
    mov rax, [rbp - 88]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1457
    ; L2682: si loc_es_arr[li] == 1:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1459
    ; L2683: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_406]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1458
.L1459:
.L1458:
    ; L2684: si loc_reg[li] > 0:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1461
    ; L2685: em_texto("    mov rax, ");
    lea rdi, [rel str_407]
    call hu_em_texto
    ; L2686: em_reg(loc_reg[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L2687: em_nl();
    call hu_em_nl
    ; L2688: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1460
.L1461:
    ; L2690: em_carga(loc_tipo[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2691: em_texto("[rbp - ");
    lea rdi, [rel str_408]
    call hu_em_texto
    ; L2692: em_ent(loc_off[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2693: em_texto("]\n");
    lea rdi, [rel str_409]
    call hu_em_texto
    ; L2694: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1460:
    ; L2695: retornar;
    jmp .Lret_1420
.L1457:
    ; L2696: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov [rbp - 96], rax
    ; L2697: si gi != -1:
    mov rax, [rbp - 96]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1463
    ; L2698: variable tg: ent64 = glob_tipo[gi];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L2699: si glob_es_arr[gi] == 1:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1465
    ; L2700: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_410]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1464
.L1465:
.L1464:
    ; L2701: em_carga(tg);
    mov rdi, [rbp - 104]
    call hu_em_carga
    ; L2702: em_texto("[rel ");
    lea rdi, [rel str_411]
    call hu_em_texto
    ; L2703: em_nombre_glob(gi);
    mov rdi, [rbp - 96]
    call hu_em_nombre_glob
    ; L2704: em_texto("]\n");
    lea rdi, [rel str_412]
    call hu_em_texto
    ; L2705: tipo_expr = tg;
    mov rax, [rbp - 104]
    mov qword [rel glob_tipo_expr], rax
    ; L2706: retornar;
    jmp .Lret_1420
.L1463:
    ; L2707: variable ci: ent64 = buscar_cglob(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 112], rax
    ; L2708: si ci != -1:
    mov rax, [rbp - 112]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1467
    ; L2709: variable cv: ent64 = cglob_val[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L2710: si cv == 0:
    mov rax, [rbp - 120]
    cmp rax, 0
    jne .L1469
    ; L2711: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_413]
    call hu_em_texto
    jmp .L1468
.L1469:
    ; L2713: em_texto("    mov rax, ");
    lea rdi, [rel str_414]
    call hu_em_texto
    ; L2714: em_ent(cv);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L2715: em_nl();
    call hu_em_nl
.L1468:
    ; L2716: si cglob_tipo[ci] == 0:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1471
    ; L2717: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1470
.L1471:
    ; L2719: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1470:
    ; L2720: lit_val = cv;
    mov rax, [rbp - 120]
    mov qword [rel glob_lit_val], rax
    ; L2721: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2722: retornar;
    jmp .Lret_1420
.L1467:
    ; L2723: si es_pendiente(n_ini, n_len):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_es_pendiente
    test rax, rax
    jz .L1473
    ; L2724: error_prev("aún no está implementado en Xochiquetzal:", n_ini, n_len);
    lea rax, [rel str_415]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1472
.L1473:
.L1472:
    ; L2725: variable fj_p: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov [rbp - 128], rax
    ; L2726: si fj_p != -1:
    mov rax, [rbp - 128]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1475
    ; L2727: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_416]
    call hu_em_texto
    ; L2728: em_nombre_func(fj_p);
    mov rdi, [rbp - 128]
    call hu_em_nombre_func
    ; L2729: em_texto("]\n");
    lea rdi, [rel str_417]
    call hu_em_texto
    ; L2730: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2731: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2732: retornar;
    jmp .Lret_1420
.L1475:
    ; L2733: error_prev("identificador no declarado (decláralo con 'variable' o 'global')", n_ini, n_len);
    lea rax, [rel str_418]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.Lret_1420:
    add rsp, 128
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
    ; L2736: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1478
    ; L2737: si k == 0:
    cmp r12, 0
    jne .L1480
    ; L2738: em_texto("    pop rcx\n");
    lea rdi, [rel str_419]
    call hu_em_texto
    jmp .L1479
.L1480:
    cmp r12, 1
    jne .L1481
    ; L2740: em_texto("    pop rdx\n");
    lea rdi, [rel str_420]
    call hu_em_texto
    jmp .L1479
.L1481:
    cmp r12, 2
    jne .L1482
    ; L2742: em_texto("    pop r8\n");
    lea rdi, [rel str_421]
    call hu_em_texto
    jmp .L1479
.L1482:
    ; L2744: em_texto("    pop r9\n");
    lea rdi, [rel str_422]
    call hu_em_texto
.L1479:
    jmp .L1477
.L1478:
    ; L2746: si k == 0:
    cmp r12, 0
    jne .L1484
    ; L2747: em_texto("    pop rdi\n");
    lea rdi, [rel str_423]
    call hu_em_texto
    jmp .L1483
.L1484:
    cmp r12, 1
    jne .L1485
    ; L2749: em_texto("    pop rsi\n");
    lea rdi, [rel str_424]
    call hu_em_texto
    jmp .L1483
.L1485:
    cmp r12, 2
    jne .L1486
    ; L2751: em_texto("    pop rdx\n");
    lea rdi, [rel str_425]
    call hu_em_texto
    jmp .L1483
.L1486:
    cmp r12, 3
    jne .L1487
    ; L2753: em_texto("    pop rcx\n");
    lea rdi, [rel str_426]
    call hu_em_texto
    jmp .L1483
.L1487:
    cmp r12, 4
    jne .L1488
    ; L2755: em_texto("    pop r8\n");
    lea rdi, [rel str_427]
    call hu_em_texto
    jmp .L1483
.L1488:
    ; L2757: em_texto("    pop r9\n");
    lea rdi, [rel str_428]
    call hu_em_texto
.L1483:
.L1477:
    pop r12
    ret

global hu_em_cargar_arg_reg_desde_pila
hu_em_cargar_arg_reg_desde_pila:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2760: em_texto("    mov ");
    lea rdi, [rel str_429]
    call hu_em_texto
    ; L2761: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1491
    ; L2762: si k == 0:
    cmp r12, 0
    jne .L1493
    ; L2763: em_texto("rcx");
    lea rdi, [rel str_430]
    call hu_em_texto
    jmp .L1492
.L1493:
    cmp r12, 1
    jne .L1494
    ; L2765: em_texto("rdx");
    lea rdi, [rel str_431]
    call hu_em_texto
    jmp .L1492
.L1494:
    cmp r12, 2
    jne .L1495
    ; L2767: em_texto("r8");
    lea rdi, [rel str_432]
    call hu_em_texto
    jmp .L1492
.L1495:
    ; L2769: em_texto("r9");
    lea rdi, [rel str_433]
    call hu_em_texto
.L1492:
    jmp .L1490
.L1491:
    ; L2771: si k == 0:
    cmp r12, 0
    jne .L1497
    ; L2772: em_texto("rdi");
    lea rdi, [rel str_434]
    call hu_em_texto
    jmp .L1496
.L1497:
    cmp r12, 1
    jne .L1498
    ; L2774: em_texto("rsi");
    lea rdi, [rel str_435]
    call hu_em_texto
    jmp .L1496
.L1498:
    cmp r12, 2
    jne .L1499
    ; L2776: em_texto("rdx");
    lea rdi, [rel str_436]
    call hu_em_texto
    jmp .L1496
.L1499:
    cmp r12, 3
    jne .L1500
    ; L2778: em_texto("rcx");
    lea rdi, [rel str_437]
    call hu_em_texto
    jmp .L1496
.L1500:
    cmp r12, 4
    jne .L1501
    ; L2780: em_texto("r8");
    lea rdi, [rel str_438]
    call hu_em_texto
    jmp .L1496
.L1501:
    ; L2782: em_texto("r9");
    lea rdi, [rel str_439]
    call hu_em_texto
.L1496:
.L1490:
    ; L2783: em_texto(", [rsp + ");
    lea rdi, [rel str_440]
    call hu_em_texto
    ; L2784: em_ent(off);
    mov rdi, r13
    call hu_em_ent
    ; L2785: em_texto("]\n");
    lea rdi, [rel str_441]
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
    ; L2788: variable reg_max: ent64 = 6;
    mov r13, 6
    ; L2789: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1504
    ; L2790: reg_max = 4;
    mov rax, 4
    mov r13, rax
    jmp .L1503
.L1504:
.L1503:
    ; L2791: si nargs <= reg_max:
    cmp r12, r13
    jg .L1506
    ; L2792: variable k: ent64 = nargs;
    mov rax, r12
    mov r14, rax
    ; L2793: mientras k > 0:
.L1507:
    cmp r14, 0
    jle .L1508
    ; L2794: k -= 1;
    sub r14, 1
    ; L2795: em_pop_arg(k);
    mov rdi, r14
    call hu_em_pop_arg
    jmp .L1507
.L1508:
    ; L2796: retornar 0;
    mov rax, 0
    jmp .Lret_1502
.L1506:
    ; L2797: variable n_stk: ent64 = nargs - reg_max;
    mov rax, r12
    sub rax, r13
    mov r15, rax
    ; L2798: variable extra_pad: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L2799: si ((nargs + n_stk) % 2) == 1:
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
    jne .L1510
    ; L2800: extra_pad = 8;
    mov rax, 8
    mov qword [rbp - 8], rax
    ; L2801: em_texto("    sub rsp, 8\n");
    lea rdi, [rel str_442]
    call hu_em_texto
    jmp .L1509
.L1510:
.L1509:
    ; L2802: variable j: ent64 = nargs - 1;
    mov rax, r12
    sub rax, 1
    mov [rbp - 16], rax
    ; L2803: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2804: mientras j >= reg_max:
.L1511:
    mov rax, [rbp - 16]
    cmp rax, r13
    jl .L1512
    ; L2805: em_texto("    mov rax, [rsp + ");
    lea rdi, [rel str_443]
    call hu_em_texto
    ; L2806: em_ent(extra_pad + 2 * p * 8);
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    imul rax, [rbp - 24]
    shl rax, 3
    pop rcx
    add rax, rcx
    mov rdi, rax
    call hu_em_ent
    ; L2807: em_texto("]\n    push rax\n");
    lea rdi, [rel str_444]
    call hu_em_texto
    ; L2808: p += 1;
    add qword [rbp - 24], 1
    ; L2809: j -= 1;
    sub qword [rbp - 16], 1
    jmp .L1511
.L1512:
    ; L2810: variable k: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2811: mientras k < reg_max:
.L1513:
    mov rax, [rbp - 32]
    cmp rax, r13
    jge .L1514
    ; L2812: variable off_reg: ent64 = extra_pad + (n_stk + (nargs - 1 - k)) * 8;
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
    ; L2813: em_cargar_arg_reg_desde_pila(k, off_reg);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_cargar_arg_reg_desde_pila
    ; L2814: k += 1;
    add qword [rbp - 32], 1
    jmp .L1513
.L1514:
    ; L2815: retornar (nargs + n_stk) * 8 + extra_pad;
    mov rax, r12
    add rax, r15
    shl rax, 3
    add rax, [rbp - 8]
.Lret_1502:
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
    sub rsp, 16
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L2818: si contar_args() != func_npar[fj]:
    call hu_contar_args
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1517
    ; L2819: error_prev("número de argumentos incorrecto en", n_ini, n_len);
    lea rax, [rel str_445]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1516
.L1517:
.L1516:
    ; L2820: si opt_activo == 1 && func_npar[fj] == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1520
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L1520:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1519
    ; L2821: parse_expr();
    call hu_parse_expr
    ; L2822: convertir_a(func_ptipo[fj * 12]);
    mov rax, r12
    imul rax, 12
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L2823: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1522
    ; L2824: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_446]
    call hu_em_texto
    jmp .L1521
.L1522:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1523
    ; L2826: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_447]
    call hu_em_texto
    jmp .L1521
.L1523:
.L1521:
    ; L2827: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2828: em_poner_arg0();
    call hu_em_poner_arg0
    ; L2829: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2830: em_texto("    call ");
    lea rdi, [rel str_448]
    call hu_em_texto
    ; L2831: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L2832: em_nl();
    call hu_em_nl
    ; L2833: em_shadow_post();
    call hu_em_shadow_post
    ; L2834: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2835: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2836: retornar;
    jmp .Lret_1515
.L1519:
    ; L2837: variable nargs: ent64 = 0;
    mov r15, 0
    ; L2838: mientras tt() != 53 && tt() != 0:
.L1524:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1526
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1526:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1525
    ; L2839: parse_expr();
    call hu_parse_expr
    ; L2840: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r12
    imul rax, 12
    add rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L2842: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1528
    ; L2843: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_449]
    call hu_em_texto
    jmp .L1527
.L1528:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1529
    ; L2845: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_450]
    call hu_em_texto
    jmp .L1527
.L1529:
.L1527:
    ; L2846: em_texto("    push rax\n");
    lea rdi, [rel str_451]
    call hu_em_texto
    ; L2847: nargs += 1;
    add r15, 1
    ; L2848: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1531
    ; L2849: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1530
.L1531:
.L1530:
    jmp .L1524
.L1525:
    ; L2850: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2851: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, r15
    call hu_em_preparar_args_pila
    mov [rbp - 8], rax
    ; L2852: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2853: em_texto("    call ");
    lea rdi, [rel str_452]
    call hu_em_texto
    ; L2854: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L2855: em_nl();
    call hu_em_nl
    ; L2856: em_shadow_post();
    call hu_em_shadow_post
    ; L2857: si limpiar_rsp > 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1533
    ; L2858: em_texto("    add rsp, ");
    lea rdi, [rel str_453]
    call hu_em_texto
    ; L2859: em_ent(limpiar_rsp);
    mov rdi, [rbp - 8]
    call hu_em_ent
    ; L2860: em_nl();
    call hu_em_nl
    jmp .L1532
.L1533:
.L1532:
    ; L2861: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2862: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1515:
    add rsp, 16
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
    ; L2865: avanzar();
    call hu_avanzar
    ; L2866: variable fj: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov r14, rax
    ; L2867: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1536
    ; L2868: variable li_pf: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L2869: variable gi_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L2870: variable ap_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L2871: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1538
    ; L2872: ap_pf = loc_apunta[li_pf];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1537
.L1538:
    ; L2874: gi_pf = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 8], rax
    ; L2875: si gi_pf != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1540
    ; L2876: ap_pf = glob_apunta[gi_pf];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1539
.L1540:
.L1539:
.L1537:
    ; L2877: si ap_pf < 200:
    mov rax, [rbp - 16]
    cmp rax, 200
    jge .L1542
    ; L2878: error_prev("función no declarada", n_ini, n_len);
    lea rax, [rel str_454]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1541
.L1542:
.L1541:
    ; L2879: variable nargs_pf: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2880: mientras tt() != 53 && tt() != 0:
.L1543:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1545
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1545:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1544
    ; L2881: parse_expr();
    call hu_parse_expr
    ; L2882: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1547
    ; L2883: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_455]
    call hu_em_texto
    jmp .L1546
.L1547:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1548
    ; L2885: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_456]
    call hu_em_texto
    jmp .L1546
.L1548:
.L1546:
    ; L2886: em_texto("    push rax\n");
    lea rdi, [rel str_457]
    call hu_em_texto
    ; L2887: nargs_pf += 1;
    add qword [rbp - 24], 1
    ; L2888: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1550
    ; L2889: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1549
.L1550:
.L1549:
    jmp .L1543
.L1544:
    ; L2890: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2891: variable limpiar_pf: ent64 = em_preparar_args_pila(nargs_pf);
    mov rdi, [rbp - 24]
    call hu_em_preparar_args_pila
    mov [rbp - 32], rax
    ; L2892: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1552
    ; L2893: em_texto("    mov r10, ");
    lea rdi, [rel str_458]
    call hu_em_texto
    ; L2894: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L2895: em_nl();
    call hu_em_nl
    jmp .L1551
.L1552:
    ; L2897: em_texto("    mov r10, [rel ");
    lea rdi, [rel str_459]
    call hu_em_texto
    ; L2898: em_nombre_glob(gi_pf);
    mov rdi, [rbp - 8]
    call hu_em_nombre_glob
    ; L2899: em_texto("]\n");
    lea rdi, [rel str_460]
    call hu_em_texto
.L1551:
    ; L2900: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2901: em_texto("    call r10\n");
    lea rdi, [rel str_461]
    call hu_em_texto
    ; L2902: em_shadow_post();
    call hu_em_shadow_post
    ; L2903: si limpiar_pf > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L1554
    ; L2904: em_texto("    add rsp, ");
    lea rdi, [rel str_462]
    call hu_em_texto
    ; L2905: em_ent(limpiar_pf);
    mov rdi, [rbp - 32]
    call hu_em_ent
    ; L2906: em_nl();
    call hu_em_nl
    jmp .L1553
.L1554:
.L1553:
    ; L2907: tipo_expr = ap_pf - 200;
    mov rax, [rbp - 16]
    sub rax, 200
    mov qword [rel glob_tipo_expr], rax
    ; L2908: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2909: retornar;
    jmp .Lret_1534
.L1536:
    ; L2910: parse_llamada_func_idx(fj, n_ini, n_len);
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
.Lret_1534:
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
    ; L2913: avanzar();
    call hu_avanzar
    ; L2914: variable fj: ent64 = buscar_metodo(s_idx, m_ini, m_len);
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
    ; L2915: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1557
    ; L2916: error_prev("método no declarado en la estructura", m_ini, m_len);
    lea rax, [rel str_463]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1556
.L1557:
.L1556:
    ; L2917: si (1 + contar_args()) != func_npar[fj]:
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
    je .L1559
    ; L2918: error_prev("número de argumentos incorrecto en", m_ini, m_len);
    lea rax, [rel str_464]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1558
.L1559:
.L1558:
    ; L2919: em_texto("    push rax\n");
    lea rdi, [rel str_465]
    call hu_em_texto
    ; L2920: variable nargs: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L2921: mientras tt() != 53 && tt() != 0:
.L1560:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1562
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1562:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1561
    ; L2922: parse_expr();
    call hu_parse_expr
    ; L2923: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r15
    imul rax, 12
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L2924: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1564
    ; L2925: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_466]
    call hu_em_texto
    jmp .L1563
.L1564:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1565
    ; L2927: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_467]
    call hu_em_texto
    jmp .L1563
.L1565:
.L1563:
    ; L2928: em_texto("    push rax\n");
    lea rdi, [rel str_468]
    call hu_em_texto
    ; L2929: nargs += 1;
    add qword [rbp - 8], 1
    ; L2930: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1567
    ; L2931: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1566
.L1567:
.L1566:
    jmp .L1560
.L1561:
    ; L2932: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2933: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, [rbp - 8]
    call hu_em_preparar_args_pila
    mov [rbp - 16], rax
    ; L2934: em_shadow_pre();
    call hu_em_shadow_pre
    ; L2935: em_texto("    call hu_");
    lea rdi, [rel str_469]
    call hu_em_texto
    ; L2936: em_rango(est_ini[s_idx], est_len[s_idx]);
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
    ; L2937: em_texto("__");
    lea rdi, [rel str_470]
    call hu_em_texto
    ; L2938: em_rango(m_ini, m_len);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L2939: em_nl();
    call hu_em_nl
    ; L2940: em_shadow_post();
    call hu_em_shadow_post
    ; L2941: si limpiar_rsp > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1569
    ; L2942: em_texto("    add rsp, ");
    lea rdi, [rel str_471]
    call hu_em_texto
    ; L2943: em_ent(limpiar_rsp);
    mov rdi, [rbp - 16]
    call hu_em_ent
    ; L2944: em_nl();
    call hu_em_nl
    jmp .L1568
.L1569:
.L1568:
    ; L2945: tipo_expr = func_rtipo[fj];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2946: sucio = 0;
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
    ; L2950: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2951: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1572
    ; L2952: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1574
    ; L2953: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_472]
    call hu_em_texto
    ; L2954: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2955: em_texto("]\n");
    lea rdi, [rel str_473]
    call hu_em_texto
    ; L2956: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1570
.L1574:
    ; L2957: em_texto("    mov rcx, ");
    lea rdi, [rel str_474]
    call hu_em_texto
    ; L2958: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L2959: em_nl();
    call hu_em_nl
    ; L2960: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1570
.L1572:
    ; L2961: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L2962: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1576
    ; L2963: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_475]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1575
.L1576:
.L1575:
    ; L2964: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1578
    ; L2965: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_476]
    call hu_em_texto
    jmp .L1577
.L1578:
    ; L2967: em_texto("    mov rcx, [rel ");
    lea rdi, [rel str_477]
    call hu_em_texto
.L1577:
    ; L2968: em_nombre_glob(gi);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2969: em_texto("]\n");
    lea rdi, [rel str_478]
    call hu_em_texto
    ; L2970: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1580
    ; L2971: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1570
.L1580:
    ; L2972: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1570:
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
    ; L2975: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2976: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1583
    ; L2977: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1585
    ; L2978: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1581
.L1585:
    ; L2979: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1581
.L1583:
    ; L2980: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L2981: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1587
    ; L2982: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_479]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1586
.L1587:
.L1586:
    ; L2983: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1589
    ; L2984: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1581
.L1589:
    ; L2985: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1581:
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
    ; L2988: avanzar();
    call hu_avanzar
    ; L2989: parse_expr();
    call hu_parse_expr
    ; L2990: exigir_entero();
    call hu_exigir_entero
    ; L2991: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L2992: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L2993: em_escala("rax", te);
    lea rax, [rel str_480]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L2994: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L2995: em_texto("    add rcx, rax\n");
    lea rdi, [rel str_481]
    call hu_em_texto
    ; L2996: si te >= 100:
    cmp r14, 100
    jl .L1592
    ; L2997: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1594
    ; L2998: avanzar();
    call hu_avanzar
    ; L2999: em_escala("rax", te);
    lea rax, [rel str_482]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3000: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3001: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_483]
    call hu_em_texto
    ; L3002: parse_init_estructura(te - 100, -2, -1);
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
    ; L3003: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_484]
    call hu_em_texto
    ; L3004: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3005: retornar;
    jmp .Lret_1590
.L1594:
    ; L3006: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3007: esperar_nombre();
    call hu_esperar_nombre
    ; L3008: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3009: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3010: avanzar();
    call hu_avanzar
    ; L3011: variable s_idx: ent64 = te - 100;
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    ; L3012: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1596
    ; L3013: em_texto("    mov rax, rcx\n");
    lea rdi, [rel str_485]
    call hu_em_texto
    ; L3014: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L3015: retornar;
    jmp .Lret_1590
.L1596:
    ; L3016: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L3017: si c_idx == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1598
    ; L3018: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_486]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1597
.L1598:
.L1597:
    ; L3019: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1600
    ; L3020: em_texto("    push rcx\n");
    lea rdi, [rel str_487]
    call hu_em_texto
    ; L3021: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3022: parse_expr();
    call hu_parse_expr
    ; L3023: exigir_entero();
    call hu_exigir_entero
    ; L3024: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3025: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_488]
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
    ; L3026: em_texto("    pop rcx\n    add rcx, rax\n");
    lea rdi, [rel str_489]
    call hu_em_texto
    jmp .L1599
.L1600:
.L1599:
    ; L3027: si cam_off[c_idx] > 0:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1602
    ; L3028: em_texto("    add rcx, ");
    lea rdi, [rel str_490]
    call hu_em_texto
    ; L3029: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3030: em_nl();
    call hu_em_nl
    jmp .L1601
.L1602:
.L1601:
    ; L3031: em_leer_campo(c_idx);
    mov rdi, [rbp - 24]
    call hu_em_leer_campo
    ; L3032: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3033: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3034: retornar;
    jmp .Lret_1590
.L1592:
    ; L3035: em_carga(te);
    mov rdi, r14
    call hu_em_carga
    ; L3036: em_texto("[rcx]\n");
    lea rdi, [rel str_491]
    call hu_em_texto
    ; L3037: tipo_expr = te;
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    ; L3038: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1590:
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
    ; L3042: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1605
    ; L3043: variable op_tok: ent64 = comparacion_unica();
    call hu_comparacion_unica
    mov r13, rax
    ; L3044: si op_tok != 0:
    cmp r13, 0
    je .L1607
    ; L3045: si tt() == 3 && tt_sig() == op_tok:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1610
    call hu_tt_sig
    cmp rax, r13
    sete al
    movzx rax, al
.L1610:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1609
    ; L3046: variable li_c: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3047: si li_c != -1 && loc_reg[li_c] > 0 && loc_es_arr[li_c] == 0 && loc_tipo[li_c] < 100 && es_flotante(l
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1613
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1613:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1614
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1614:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1615
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1615:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1616
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1616:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1612
    ; L3048: variable t2: ent64 = tok_tipo[idx_tok + 2];
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3049: variable t3: ent64 = tok_tipo[idx_tok + 3];
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3050: si t2 == 4 && t3 == 50 && tok_val[idx_tok + 2] >= 0 && tok_val[idx_tok + 2] <= 2147483647:
    mov rax, r15
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1619
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1619:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1620
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1620:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1621
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1621:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1618
    ; L3051: em_texto("    cmp ");
    lea rdi, [rel str_492]
    call hu_em_texto
    ; L3052: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3053: em_texto(", ");
    lea rdi, [rel str_493]
    call hu_em_texto
    ; L3054: em_ent(tok_val[idx_tok + 2]);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3055: em_nl();
    call hu_em_nl
    ; L3056: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3057: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3058: retornar;
    jmp .Lret_1603
.L1618:
    ; L3059: si t2 == 3 && t3 == 50:
    mov rax, r15
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1624
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1624:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1623
    ; L3060: variable cg_c: ent64 = buscar_cglob(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3061: si cg_c != -1 && cglob_val[cg_c] >= 0 && cglob_val[cg_c] <= 2147483647:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1627
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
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
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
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
    jz .L1626
    ; L3062: em_texto("    cmp ");
    lea rdi, [rel str_494]
    call hu_em_texto
    ; L3063: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3064: em_texto(", ");
    lea rdi, [rel str_495]
    call hu_em_texto
    ; L3065: em_ent(cglob_val[cg_c]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3066: em_nl();
    call hu_em_nl
    ; L3067: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3068: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3069: retornar;
    jmp .Lret_1603
.L1626:
    ; L3070: variable li_d: ent64 = buscar_local_idx(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3071: si li_d != -1 && loc_reg[li_d] > 0 && loc_es_arr[li_d] == 0 && loc_tipo[li_d] < 100 && es_flotante(l
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1631
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1631:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1632
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1633
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1633:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1634
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1634:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1635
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
.L1635:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1630
    ; L3072: em_texto("    cmp ");
    lea rdi, [rel str_496]
    call hu_em_texto
    ; L3073: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3074: em_texto(", ");
    lea rdi, [rel str_497]
    call hu_em_texto
    ; L3075: em_reg(loc_reg[li_d]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3076: em_nl();
    call hu_em_nl
    ; L3077: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3078: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3079: retornar;
    jmp .Lret_1603
.L1630:
    jmp .L1622
.L1623:
.L1622:
    jmp .L1611
.L1612:
.L1611:
    jmp .L1608
.L1609:
.L1608:
    ; L3080: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3081: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    ; L3082: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    ; L3083: esperar(op_tok);
    mov rdi, r13
    call hu_esperar
    ; L3084: salto_comparando(op_tok, ti, vi, etq_falso);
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
    ; L3085: retornar;
    jmp .Lret_1603
.L1607:
    jmp .L1604
.L1605:
.L1604:
    ; L3086: parse_expr();
    call hu_parse_expr
    ; L3087: exigir_entero();
    call hu_exigir_entero
    ; L3088: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_498]
    call hu_em_texto
    ; L3089: em_ent(etq_falso);
    mov rdi, r12
    call hu_em_ent
    ; L3090: em_nl();
    call hu_em_nl
.Lret_1603:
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
    ; L3094: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L3095: variable par: ent64 = 0;
    mov r13, 0
    ; L3096: variable op_tok: ent64 = 0;
    mov r14, 0
    ; L3097: mientras tok_tipo[p] != 50 && tok_tipo[p] != 0:
.L1637:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1639
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1639:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1638
    ; L3098: variable pt: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3099: si pt == 52 || pt == 54:
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1642
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1642:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1641
    ; L3100: par += 1;
    add r13, 1
    jmp .L1640
.L1641:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1644
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1644:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1643
    ; L3102: par -= 1;
    sub r13, 1
    jmp .L1640
.L1643:
    cmp r13, 0
    jne .L1645
    ; L3104: variable pr: ent64 = precedencia(pt);
    mov rdi, r15
    call hu_precedencia
    mov [rbp - 8], rax
    ; L3105: si pr >= 1 && pr <= 5:
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1648
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1648:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1647
    ; L3106: retornar 0;
    mov rax, 0
    jmp .Lret_1636
.L1647:
    ; L3107: si pr == 6 || pr == 7:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1651
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1651:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1650
    ; L3108: si op_tok != 0:
    cmp r14, 0
    je .L1653
    ; L3109: retornar 0;
    mov rax, 0
    jmp .Lret_1636
.L1653:
    ; L3110: op_tok = pt;
    mov rax, r15
    mov r14, rax
    jmp .L1649
.L1650:
.L1649:
    jmp .L1640
.L1645:
.L1640:
    ; L3111: p += 1;
    add r12, 1
    jmp .L1637
.L1638:
    ; L3112: retornar op_tok;
    mov rax, r14
.Lret_1636:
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
    ; L3115: em_texto("    j");
    lea rdi, [rel str_499]
    call hu_em_texto
    ; L3116: si t == 9:
    cmp r13, 9
    jne .L1656
    ; L3117: em_cc(negar_comparacion(op), 1);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1655
.L1656:
    ; L3119: em_cc(negar_comparacion(op), 0);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1655:
    ; L3120: em_texto(" .L");
    lea rdi, [rel str_500]
    call hu_em_texto
    ; L3121: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L3122: em_nl();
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
    ; L3125: variable k: ent64 = operando_simple(7);
    mov rdi, 7
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L3126: si k == 1 && es_flotante(ti) == 0 && tok_tipo[idx_tok] == 4 && tok_val[idx_tok] >= 0 && tok_val[idx_
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1660
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1660:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1661
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1661:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1662
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1662:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1663
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1663:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1659
    ; L3127: variable r: ent64 = unir(ti, vi, 2, tok_val[idx_tok]);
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
    ; L3128: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_501]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3129: em_salto_si_falso(op, r, etq);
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
    ; L3130: retornar;
    jmp .Lret_1657
.L1659:
    ; L3131: si k == 2 && es_flotante(ti) == 0:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1666
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1666:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1665
    ; L3132: variable tb: ent64 = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L3133: si es_flotante(tb) == 0:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 0
    jne .L1668
    ; L3134: variable r2: ent64 = unir(ti, vi, tb, 0);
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
    ; L3135: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_502]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3136: em_salto_si_falso(op, r2, etq);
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
    ; L3137: retornar;
    jmp .Lret_1657
.L1668:
    jmp .L1664
.L1665:
.L1664:
    ; L3138: em_push(ti);
    mov rdi, r13
    call hu_em_push
    ; L3139: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3140: variable rg: ent64 = unir(ti, vi, tipo_expr, lit_val);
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
    ; L3141: si es_flotante(rg) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L1670
    ; L3142: si rg == 11:
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1672
    ; L3143: rg = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1671
.L1672:
.L1671:
    ; L3144: convertir_a(rg);
    mov rdi, [rbp - 40]
    call hu_convertir_a
    ; L3145: em_pop_flotante(ti, rg);
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L3146: em_salto_flotante(op, rg, etq);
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
    ; L3147: retornar;
    jmp .Lret_1657
.L1670:
    ; L3148: em_texto("    pop rcx\n    cmp rcx, rax\n");
    lea rdi, [rel str_503]
    call hu_em_texto
    ; L3149: em_salto_si_falso(op, rg, etq);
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
.Lret_1657:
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
    ; L3152: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L3153: variable base: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r12, rax
    ; L3154: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3155: mientras tt() != 2 && tt() != 0:
.L1674:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1676
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1676:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1675
    ; L3156: parse_sentencia();
    call hu_parse_sentencia
    jmp .L1674
.L1675:
    ; L3157: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L3159: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1678
    ; L3160: emitir_diferidos(base);
    mov rdi, r12
    call hu_emitir_diferidos
    jmp .L1677
.L1678:
.L1677:
    ; L3161: num_dif = base;
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    ; L3162: ult_salta = 0;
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
    ; L3166: variable k: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r13, rax
    ; L3167: mientras k > hasta:
.L1680:
    cmp r13, r12
    jle .L1681
    ; L3168: k -= 1;
    sub r13, 1
    ; L3169: variable vuelve: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L3170: variable nl: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r15, rax
    ; L3171: idx_tok = dif_tok[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L3172: num_loc = dif_nloc[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    ; L3173: en_diferido = 1;
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    ; L3174: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1683
    ; L3175: parse_bloque();
    call hu_parse_bloque
    jmp .L1682
.L1683:
    ; L3177: parse_sentencia();
    call hu_parse_sentencia
.L1682:
    ; L3178: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L3179: idx_tok = vuelve;
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    ; L3180: num_loc = nl;
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1680
.L1681:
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
    ; L3183: si num_dif >= 64:
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1686
    ; L3184: error_tok("demasiados al_salir");
    lea rdi, [rel str_504]
    call hu_error_tok
    jmp .L1685
.L1686:
.L1685:
    ; L3185: avanzar();
    call hu_avanzar
    ; L3186: variable es_bloque: ent64 = 0;
    mov r12, 0
    ; L3187: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L1688
    ; L3188: avanzar();
    call hu_avanzar
    ; L3189: es_bloque = 1;
    mov rax, 1
    mov r12, rax
    ; L3190: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L1690
    ; L3191: error_tok("se esperaba un bloque con sangría de espacios después de 'al_salir:'");
    lea rdi, [rel str_505]
    call hu_error_tok
    jmp .L1689
.L1690:
.L1689:
    jmp .L1687
.L1688:
.L1687:
    ; L3192: dif_tok[num_dif] = idx_tok;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3193: dif_nloc[num_dif] = num_loc;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3194: num_dif += 1;
    add qword [rel glob_num_dif], 1
    ; L3196: variable prof: ent64 = 0;
    mov r13, 0
    ; L3197: variable sigue: ent64 = 1;
    mov r14, 1
    ; L3198: mientras sigue == 1:
.L1691:
    cmp r14, 1
    jne .L1692
    ; L3199: si tt() == 0:
    call hu_tt
    cmp rax, 0
    jne .L1694
    ; L3200: error_tok("'al_salir' sin terminar");
    lea rdi, [rel str_506]
    call hu_error_tok
    jmp .L1693
.L1694:
.L1693:
    ; L3201: validar_diferido();
    call hu_validar_diferido
    ; L3202: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1696
    ; L3203: prof += 1;
    add r13, 1
    jmp .L1695
.L1696:
    call hu_tt
    cmp rax, 2
    jne .L1697
    ; L3205: prof -= 1;
    sub r13, 1
    ; L3206: si prof == 0:
    cmp r13, 0
    jne .L1699
    ; L3207: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1698
.L1699:
.L1698:
    jmp .L1695
.L1697:
    call hu_tt
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1701
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1701:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1700
    ; L3209: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1695
.L1700:
.L1695:
    ; L3210: avanzar();
    call hu_avanzar
    jmp .L1691
.L1692:
    pop r14
    pop r13
    pop r12
    ret

global hu_validar_diferido
hu_validar_diferido:
    push r12
    ; L3213: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L3214: si t == 12 || t == 13 || t == 38:
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1705
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1706
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1706:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1704
    ; L3215: error_tok("dentro de al_salir no se declaran variables ni ciclos 'para'");
    lea rdi, [rel str_507]
    call hu_error_tok
    jmp .L1703
.L1704:
.L1703:
    ; L3216: si t == 22 || t == 23 || t == 24:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1709
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1709:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1710
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1708
    ; L3217: error_tok("dentro de al_salir no se puede salir del bloque");
    lea rdi, [rel str_508]
    call hu_error_tok
    jmp .L1707
.L1708:
.L1707:
    ; L3218: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1713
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
    lea rax, [rel str_509]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L1713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1712
    ; L3219: error_tok("un al_salir no puede ir dentro de otro");
    lea rdi, [rel str_510]
    call hu_error_tok
    jmp .L1711
.L1712:
.L1711:
    pop r12
    ret

global hu_parse_si
hu_parse_si:
    push r12
    push r13
    push r14
    ; L3222: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3223: variable seguir: ent64 = 1;
    mov r13, 1
    ; L3224: mientras seguir == 1:
.L1715:
    cmp r13, 1
    jne .L1716
    ; L3225: avanzar();
    call hu_avanzar
    ; L3226: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L3227: parse_cond_y_salto(l_sig);
    mov rdi, rax
    call hu_parse_cond_y_salto
    ; L3228: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3229: parse_bloque();
    call hu_parse_bloque
    ; L3230: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1718
    ; L3231: em_texto("    jmp .L");
    lea rdi, [rel str_511]
    call hu_em_texto
    ; L3232: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3233: em_nl();
    call hu_em_nl
    jmp .L1717
.L1718:
.L1717:
    ; L3234: em_texto(".L");
    lea rdi, [rel str_512]
    call hu_em_texto
    ; L3235: em_ent(l_sig);
    mov rdi, r14
    call hu_em_ent
    ; L3236: em_texto(":\n");
    lea rdi, [rel str_513]
    call hu_em_texto
    ; L3237: si tt() == 19:
    call hu_tt
    cmp rax, 19
    jne .L1720
    ; L3238: seguir = 1;
    mov rax, 1
    mov r13, rax
    jmp .L1719
.L1720:
    ; L3240: seguir = 0;
    mov rax, 0
    mov r13, rax
.L1719:
    jmp .L1715
.L1716:
    ; L3241: si tt() == 20:
    call hu_tt
    cmp rax, 20
    jne .L1722
    ; L3242: avanzar();
    call hu_avanzar
    ; L3243: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3244: parse_bloque();
    call hu_parse_bloque
    jmp .L1721
.L1722:
.L1721:
    ; L3245: em_texto(".L");
    lea rdi, [rel str_514]
    call hu_em_texto
    ; L3246: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3247: em_texto(":\n");
    lea rdi, [rel str_515]
    call hu_em_texto
    pop r14
    pop r13
    pop r12
    ret

global hu_em_etiqueta
hu_em_etiqueta:
    push r12
    mov r12, rdi
    ; L3250: em_texto(".L");
    lea rdi, [rel str_516]
    call hu_em_texto
    ; L3251: em_ent(e);
    mov rdi, r12
    call hu_em_ent
    ; L3252: em_texto(":\n");
    lea rdi, [rel str_517]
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
    ; L3255: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L3256: em_texto(" .L");
    lea rdi, [rel str_518]
    call hu_em_texto
    ; L3257: em_ent(e);
    mov rdi, r13
    call hu_em_ent
    ; L3258: em_nl();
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
    ; L3261: avanzar();
    call hu_avanzar
    ; L3262: variable l_ini: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3263: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L3264: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1727
    ; L3265: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_519]
    call hu_error_tok
    jmp .L1726
.L1727:
.L1726:
    ; L3266: bucle_ini[prof_bucle] = l_ini;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3267: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3268: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3269: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3270: em_etiqueta(l_ini);
    mov rdi, r12
    call hu_em_etiqueta
    ; L3271: parse_cond_y_salto(l_fin);
    mov rdi, r13
    call hu_parse_cond_y_salto
    ; L3272: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3273: parse_bloque();
    call hu_parse_bloque
    ; L3274: em_salto("    jmp", l_ini);
    lea rax, [rel str_520]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L3275: em_etiqueta(l_fin);
    mov rdi, r13
    call hu_em_etiqueta
    ; L3276: prof_bucle -= 1;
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
    ; L3280: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1730
    ; L3281: em_texto("    cmp ");
    lea rdi, [rel str_521]
    call hu_em_texto
    ; L3282: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3283: em_texto(", ");
    lea rdi, [rel str_522]
    call hu_em_texto
    jmp .L1729
.L1730:
    ; L3285: em_texto("    mov rax, [rbp - ");
    lea rdi, [rel str_523]
    call hu_em_texto
    ; L3286: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3287: em_texto("]\n    cmp rax, ");
    lea rdi, [rel str_524]
    call hu_em_texto
.L1729:
    ; L3288: si lim == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1732
    ; L3289: em_ent(valor);
    mov rdi, r14
    call hu_em_ent
    jmp .L1731
.L1732:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1733
    ; L3291: em_reg(loc_reg[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1731
.L1733:
    ; L3293: em_texto("[rbp - ");
    lea rdi, [rel str_525]
    call hu_em_texto
    ; L3294: em_ent(loc_off[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3295: em_texto("]");
    lea rdi, [rel str_526]
    call hu_em_texto
.L1731:
    ; L3296: em_nl();
    call hu_em_nl
    pop r14
    pop r13
    pop r12
    ret

global hu_em_guarda_local
hu_em_guarda_local:
    push r12
    mov r12, rdi
    ; L3299: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1736
    ; L3300: em_texto("    mov ");
    lea rdi, [rel str_527]
    call hu_em_texto
    ; L3301: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3302: em_texto(", rax\n");
    lea rdi, [rel str_528]
    call hu_em_texto
    jmp .L1735
.L1736:
    ; L3304: em_texto("    mov [rbp - ");
    lea rdi, [rel str_529]
    call hu_em_texto
    ; L3305: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3306: em_texto("], rax\n");
    lea rdi, [rel str_530]
    call hu_em_texto
.L1735:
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
    ; L3310: avanzar();
    call hu_avanzar
    ; L3311: esperar_nombre();
    call hu_esperar_nombre
    ; L3312: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3313: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3314: avanzar();
    call hu_avanzar
    ; L3315: si tt() != 3 || !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "en"):
    call hu_tt
    cmp rax, 3
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1740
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
    lea rax, [rel str_531]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    sete al
    movzx rax, al
.L1740:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1739
    ; L3316: error_tok("se esperaba 'en'");
    lea rdi, [rel str_532]
    call hu_error_tok
    jmp .L1738
.L1739:
.L1738:
    ; L3317: avanzar();
    call hu_avanzar
    ; L3318: parse_expr();
    call hu_parse_expr
    ; L3319: exigir_entero();
    call hu_exigir_entero
    ; L3320: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L3321: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L3322: variable sa: ent64 = sucio;
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    ; L3323: variable incl: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L3324: si tt() == 95:
    call hu_tt
    cmp rax, 95
    jne .L1742
    ; L3325: incl = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1741
.L1742:
    call hu_tt
    cmp rax, 94
    je .L1743
    ; L3327: error_tok("se esperaba '..' o '..='");
    lea rdi, [rel str_533]
    call hu_error_tok
    jmp .L1741
.L1743:
.L1741:
    ; L3328: avanzar();
    call hu_avanzar
    ; L3329: em_texto("    push rax\n");
    lea rdi, [rel str_534]
    call hu_em_texto
    ; L3330: variable es_cte: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3331: variable valor: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3332: si opt_activo == 1 && tt() == 4 && tt_sig() == 50 && tok_val[idx_tok] >= 0 && tok_val[idx_tok] <= 21
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1746
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1746:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1747
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1747:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1748
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1748:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1749
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1745
    ; L3333: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3334: valor = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1744
.L1745:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1751
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
.L1751:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1752
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1752:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1750
    ; L3336: variable cg_lim: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3337: si cg_lim != -1 && cglob_val[cg_lim] >= 0 && cglob_val[cg_lim] <= 2147483647:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1755
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1755:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1756
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1756:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1754
    ; L3338: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3339: valor = cglob_val[cg_lim];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1753
.L1754:
.L1753:
    jmp .L1744
.L1750:
.L1744:
    ; L3340: parse_expr();
    call hu_parse_expr
    ; L3341: exigir_entero();
    call hu_exigir_entero
    ; L3342: variable tipo: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L3343: si tipo == 2 || sa == 1 || sucio == 1:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1759
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1759:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1760
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1760:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1758
    ; L3344: tipo = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1757
.L1758:
.L1757:
    ; L3345: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3346: tp_tipo = tipo;
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    ; L3347: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3348: agregar_local_tam(v_ini, v_len, 8, 0);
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
    ; L3349: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    ; L3350: variable lim: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    ; L3351: si es_cte == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1762
    ; L3352: agregar_local_tam(0, 0, 8, 0);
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
    ; L3353: lim = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    ; L3354: em_guarda_local(lim);
    mov rdi, [rbp - 64]
    call hu_em_guarda_local
    jmp .L1761
.L1762:
.L1761:
    ; L3355: em_texto("    pop rax\n");
    lea rdi, [rel str_535]
    call hu_em_texto
    ; L3356: em_guarda_local(v);
    mov rdi, [rbp - 56]
    call hu_em_guarda_local
    ; L3357: cuerpo_para(v, lim, valor, incl);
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
    ; L3358: loc_len[v] = 0;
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
    ; L3361: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 8], rax
    ; L3362: variable l_sigue: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 16], rax
    ; L3363: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 24], rax
    ; L3364: variable unsig: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3365: si loc_tipo[v] == 9:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1765
    ; L3366: unsig = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1764
.L1765:
.L1764:
    ; L3367: em_cmp_limite(v, lim, valor);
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
    ; L3368: si incl == 1:
    cmp r15, 1
    jne .L1767
    ; L3369: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1769
    ; L3370: em_salto("    ja", l_fin);
    lea rax, [rel str_536]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1768
.L1769:
    ; L3372: em_salto("    jg", l_fin);
    lea rax, [rel str_537]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1768:
    jmp .L1766
.L1767:
    ; L3374: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1771
    ; L3375: em_salto("    jae", l_fin);
    lea rax, [rel str_538]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1770
.L1771:
    ; L3377: em_salto("    jge", l_fin);
    lea rax, [rel str_539]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1770:
.L1766:
    ; L3378: em_etiqueta(l_cuerpo);
    mov rdi, [rbp - 8]
    call hu_em_etiqueta
    ; L3379: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1773
    ; L3380: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_540]
    call hu_error_tok
    jmp .L1772
.L1773:
.L1772:
    ; L3381: bucle_ini[prof_bucle] = l_sigue;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3382: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3383: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3384: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3385: parse_bloque();
    call hu_parse_bloque
    ; L3386: prof_bucle -= 1;
    sub qword [rel glob_prof_bucle], 1
    ; L3387: em_etiqueta(l_sigue);
    mov rdi, [rbp - 16]
    call hu_em_etiqueta
    ; L3388: si incl == 1:
    cmp r15, 1
    jne .L1775
    ; L3390: em_cmp_limite(v, lim, valor);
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
    ; L3391: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1777
    ; L3392: em_salto("    jae", l_fin);
    lea rax, [rel str_541]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1776
.L1777:
    ; L3394: em_salto("    jge", l_fin);
    lea rax, [rel str_542]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1776:
    ; L3395: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3396: em_salto("    jmp", l_cuerpo);
    lea rax, [rel str_543]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1774
.L1775:
    ; L3398: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3399: em_cmp_limite(v, lim, valor);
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
    ; L3400: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1779
    ; L3401: em_salto("    jb", l_cuerpo);
    lea rax, [rel str_544]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1778
.L1779:
    ; L3403: em_salto("    jl", l_cuerpo);
    lea rax, [rel str_545]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1778:
.L1774:
    ; L3404: em_etiqueta(l_fin);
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
    ; L3407: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1782
    ; L3408: em_texto("    inc ");
    lea rdi, [rel str_546]
    call hu_em_texto
    ; L3409: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3410: em_nl();
    call hu_em_nl
    jmp .L1781
.L1782:
    ; L3412: em_texto("    inc qword [rbp - ");
    lea rdi, [rel str_547]
    call hu_em_texto
    ; L3413: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3414: em_texto("]\n");
    lea rdi, [rel str_548]
    call hu_em_texto
.L1781:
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
    ; L3417: variable es_fija: ent64 = 0;
    mov r12, 0
    ; L3418: si tt() == 13:
    call hu_tt
    cmp rax, 13
    jne .L1785
    ; L3419: es_fija = 1;
    mov rax, 1
    mov r12, rax
    jmp .L1784
.L1785:
.L1784:
    ; L3420: avanzar();
    call hu_avanzar
    ; L3421: esperar_nombre();
    call hu_esperar_nombre
    ; L3422: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3423: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3424: avanzar();
    call hu_avanzar
    ; L3425: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3426: saltar_tipo();
    call hu_saltar_tipo
    ; L3427: variable es_arr: ent64 = tp_es_arr;
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    ; L3428: variable tipo: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    ; L3429: agregar_local_tam(v_ini, v_len, tp_count * tam_tipo(tipo), es_arr);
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
    ; L3430: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    ; L3431: loc_fija[v] = es_fija;
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3432: si es_fija == 1 && es_arr == 0 && tt() != 66:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1788
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1788:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1789
    call hu_tt
    cmp rax, 66
    setne al
    movzx rax, al
.L1789:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1787
    ; L3433: error_tok("una constante necesita su valor");
    lea rdi, [rel str_549]
    call hu_error_tok
    jmp .L1786
.L1787:
.L1786:
    ; L3434: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1791
    ; L3435: si es_arr == 1:
    cmp r15, 1
    jne .L1793
    ; L3436: error_tok("los arreglos aun no aceptan valor inicial");
    lea rdi, [rel str_550]
    call hu_error_tok
    jmp .L1792
.L1793:
.L1792:
    ; L3437: avanzar();
    call hu_avanzar
    ; L3438: si tipo >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1795
    ; L3439: parse_init_estructura(tipo - 100, v, -1);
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
    ; L3440: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3441: retornar;
    jmp .Lret_1783
.L1795:
    ; L3442: si opt_activo == 1 && es_arr == 0 && es_flotante(tipo) == 0 && loc_reg[v] > 0 && tt() == 4 && tt_sig
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1798
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1798:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1799
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1799:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1800
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1800:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1801
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1801:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1802
    call hu_tt_sig
    cmp rax, 51
    sete al
    movzx rax, al
.L1802:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1803
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1804
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1804:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1805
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
.L1805:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1797
    ; L3443: em_texto("    mov ");
    lea rdi, [rel str_551]
    call hu_em_texto
    ; L3444: em_reg(loc_reg[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3445: em_texto(", ");
    lea rdi, [rel str_552]
    call hu_em_texto
    ; L3446: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3447: em_nl();
    call hu_em_nl
    ; L3448: avanzar();
    call hu_avanzar
    ; L3449: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3450: retornar;
    jmp .Lret_1783
.L1797:
    ; L3451: parse_expr();
    call hu_parse_expr
    ; L3452: convertir_a(tipo);
    mov rdi, [rbp - 8]
    call hu_convertir_a
    ; L3453: si es_flotante(tipo) == 1:
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 1
    jne .L1807
    ; L3454: si tipo == 10:
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1809
    ; L3455: em_texto("    movss ");
    lea rdi, [rel str_553]
    call hu_em_texto
    jmp .L1808
.L1809:
    ; L3457: em_texto("    movsd ");
    lea rdi, [rel str_554]
    call hu_em_texto
.L1808:
    ; L3458: em_texto("[rbp - ");
    lea rdi, [rel str_555]
    call hu_em_texto
    ; L3459: em_ent(loc_off[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3460: em_texto("], xmm0\n");
    lea rdi, [rel str_556]
    call hu_em_texto
    jmp .L1806
.L1807:
    ; L3462: em_guarda_local(v);
    mov rdi, [rbp - 16]
    call hu_em_guarda_local
.L1806:
    jmp .L1790
.L1791:
.L1790:
    ; L3463: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_1783:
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
    ; L3466: esperar_nombre();
    call hu_esperar_nombre
    ; L3467: variable t_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3468: variable t_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3469: si buscar_estructura(t_ini, t_len) != s_idx:
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    cmp rax, r12
    je .L1812
    ; L3470: error_tok("el tipo del inicializador no coincide con la estructura");
    lea rdi, [rel str_557]
    call hu_error_tok
    jmp .L1811
.L1812:
.L1811:
    ; L3471: avanzar();
    call hu_avanzar
    ; L3472: esperar(56);
    mov rdi, 56
    call hu_esperar
    ; L3473: variable tam_z: ent64 = redondear8(est_tam[s_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rdi, [rcx]
    call hu_redondear8
    mov [rbp - 16], rax
    ; L3474: variable z_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3475: mientras z_off < tam_z:
.L1813:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1814
    ; L3476: si li >= 0:
    cmp r13, 0
    jl .L1816
    ; L3477: em_texto("    mov qword [rbp - ");
    lea rdi, [rel str_558]
    call hu_em_texto
    ; L3478: em_ent(loc_off[li] - z_off);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    sub rax, [rbp - 24]
    mov rdi, rax
    call hu_em_ent
    ; L3479: em_texto("], 0\n");
    lea rdi, [rel str_559]
    call hu_em_texto
    jmp .L1815
.L1816:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1817
    ; L3481: em_texto("    mov rcx, [rsp]\n    mov qword [rcx + ");
    lea rdi, [rel str_560]
    call hu_em_texto
    ; L3482: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L3483: em_texto("], 0\n");
    lea rdi, [rel str_561]
    call hu_em_texto
    jmp .L1815
.L1817:
    ; L3485: em_texto("    mov qword [rel ");
    lea rdi, [rel str_562]
    call hu_em_texto
    ; L3486: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3487: si z_off > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1819
    ; L3488: em_texto(" + ");
    lea rdi, [rel str_563]
    call hu_em_texto
    ; L3489: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    jmp .L1818
.L1819:
.L1818:
    ; L3490: em_texto("], 0\n");
    lea rdi, [rel str_564]
    call hu_em_texto
.L1815:
    ; L3491: z_off += 8;
    add qword [rbp - 24], 8
    jmp .L1813
.L1814:
    ; L3492: variable pos_c: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3493: mientras tt() != 57 && tt() != 0:
.L1820:
    call hu_tt
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L1822
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1822:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1821
    ; L3494: variable c_idx: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    ; L3495: si tt() == 3 && tt_sig() == 50:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1825
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1825:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1824
    ; L3496: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3497: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L3498: avanzar();
    call hu_avanzar
    ; L3499: avanzar();
    call hu_avanzar
    ; L3500: c_idx = buscar_campo(s_idx, f_ini, f_len);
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
    ; L3501: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1827
    ; L3502: error_prev("campo desconocido en estructura", f_ini, f_len);
    lea rax, [rel str_565]
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1826
.L1827:
.L1826:
    jmp .L1823
.L1824:
    ; L3504: si pos_c >= est_cam_num[s_idx]:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L1829
    ; L3505: error_tok("demasiados valores en inicializador de estructura");
    lea rdi, [rel str_566]
    call hu_error_tok
    jmp .L1828
.L1829:
.L1828:
    ; L3506: c_idx = est_cam_ini[s_idx] + pos_c;
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1823:
    ; L3507: pos_c += 1;
    add qword [rbp - 32], 1
    ; L3508: parse_expr();
    call hu_parse_expr
    ; L3509: convertir_a(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3510: si li >= 0:
    cmp r13, 0
    jl .L1831
    ; L3511: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_567]
    call hu_em_texto
    ; L3512: em_ent(loc_off[li]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3513: em_texto("]\n");
    lea rdi, [rel str_568]
    call hu_em_texto
    jmp .L1830
.L1831:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1832
    ; L3515: em_texto("    mov rcx, [rsp]\n");
    lea rdi, [rel str_569]
    call hu_em_texto
    jmp .L1830
.L1832:
    ; L3517: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_570]
    call hu_em_texto
    ; L3518: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3519: em_texto("]\n");
    lea rdi, [rel str_571]
    call hu_em_texto
.L1830:
    ; L3520: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1834
    ; L3521: em_texto("    add rcx, ");
    lea rdi, [rel str_572]
    call hu_em_texto
    ; L3522: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3523: em_nl();
    call hu_em_nl
    jmp .L1833
.L1834:
.L1833:
    ; L3524: em_escribir_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_escribir_campo
    ; L3525: si tt() != 57:
    call hu_tt
    cmp rax, 57
    je .L1836
    ; L3526: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1835
.L1836:
.L1835:
    jmp .L1820
.L1821:
    ; L3527: esperar(57);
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
    ; L3530: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3531: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3532: avanzar();
    call hu_avanzar
    ; L3533: avanzar();
    call hu_avanzar
    ; L3534: esperar_nombre();
    call hu_esperar_nombre
    ; L3535: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3536: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3537: avanzar();
    call hu_avanzar
    ; L3538: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 8], rax
    ; L3539: variable gi: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3540: variable te: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    ; L3541: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1839
    ; L3542: si loc_es_arr[li] == 0:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1841
    ; L3543: te = loc_tipo[li];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L1840
.L1841:
.L1840:
    jmp .L1838
.L1839:
    ; L3545: gi = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3546: si gi != -1 && glob_es_arr[gi] == 0:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1844
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1844:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1843
    ; L3547: te = glob_tipo[gi];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L1842
.L1843:
.L1842:
.L1838:
    ; L3548: si te < 100:
    mov rax, [rbp - 24]
    cmp rax, 100
    jge .L1846
    ; L3549: error_prev("no es una estructura", n_ini, n_len);
    lea rax, [rel str_573]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1845
.L1846:
.L1845:
    ; L3550: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3551: si c_idx == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1848
    ; L3552: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_574]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1847
.L1848:
.L1847:
    ; L3553: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L3554: variable tiene_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L3555: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1850
    ; L3556: tiene_idx = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L3557: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3558: parse_expr();
    call hu_parse_expr
    ; L3559: exigir_entero();
    call hu_exigir_entero
    ; L3560: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3561: em_texto("    push rax\n");
    lea rdi, [rel str_575]
    call hu_em_texto
    jmp .L1849
.L1850:
.L1849:
    ; L3562: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 56], rax
    ; L3563: si es_asignacion(op) == 0:
    mov rdi, [rbp - 56]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1852
    ; L3564: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1851
.L1852:
.L1851:
    ; L3565: avanzar();
    call hu_avanzar
    ; L3566: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1855
    mov rax, [rbp - 56]
    cmp rax, 66
    setne al
    movzx rax, al
.L1855:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1856
    mov rax, [rbp - 56]
    cmp rax, 67
    setne al
    movzx rax, al
.L1856:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1857
    mov rax, [rbp - 56]
    cmp rax, 68
    setne al
    movzx rax, al
.L1857:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1858
    mov rax, [rbp - 56]
    cmp rax, 84
    setne al
    movzx rax, al
.L1858:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1859
    mov rax, [rbp - 56]
    cmp rax, 85
    setne al
    movzx rax, al
.L1859:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1854
    ; L3567: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_576]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1853
.L1854:
.L1853:
    ; L3568: parse_expr();
    call hu_parse_expr
    ; L3569: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3570: si op == 90 || op == 91:
    mov rax, [rbp - 56]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1862
    mov rax, [rbp - 56]
    cmp rax, 91
    sete al
    movzx rax, al
.L1862:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1861
    ; L3571: exigir_entero();
    call hu_exigir_entero
    jmp .L1860
.L1861:
    ; L3573: convertir_a(tc);
    mov rdi, [rbp - 40]
    call hu_convertir_a
.L1860:
    ; L3574: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3575: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L1864
    ; L3576: si es_flotante(tc) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L1866
    ; L3577: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_577]
    call hu_em_texto
    jmp .L1865
.L1866:
    ; L3579: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_578]
    call hu_em_texto
.L1865:
    jmp .L1863
.L1864:
.L1863:
    ; L3580: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L1868
    ; L3581: em_texto("    pop rdx\n");
    lea rdi, [rel str_579]
    call hu_em_texto
    ; L3582: em_escala("rdx", tc);
    lea rax, [rel str_580]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    jmp .L1867
.L1868:
.L1867:
    ; L3583: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1870
    ; L3584: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_581]
    call hu_em_texto
    ; L3585: em_ent(loc_off[li]);
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3586: em_texto("]\n");
    lea rdi, [rel str_582]
    call hu_em_texto
    jmp .L1869
.L1870:
    ; L3588: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_583]
    call hu_em_texto
    ; L3589: em_nombre_glob(gi);
    mov rdi, [rbp - 16]
    call hu_em_nombre_glob
    ; L3590: em_texto("]\n");
    lea rdi, [rel str_584]
    call hu_em_texto
.L1869:
    ; L3591: si cam_off[c_idx] > 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1872
    ; L3592: em_texto("    add rcx, ");
    lea rdi, [rel str_585]
    call hu_em_texto
    ; L3593: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3594: em_nl();
    call hu_em_nl
    jmp .L1871
.L1872:
.L1871:
    ; L3595: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L1874
    ; L3596: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_586]
    call hu_em_texto
    jmp .L1873
.L1874:
.L1873:
    ; L3597: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L1876
    ; L3598: operar_elemento(op, tc);
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L1875
.L1876:
.L1875:
    ; L3599: em_escribir_campo(c_idx);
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
    ; L3602: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3603: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3604: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L3605: avanzar();
    call hu_avanzar
    ; L3606: avanzar();
    call hu_avanzar
    ; L3607: parse_expr();
    call hu_parse_expr
    ; L3608: exigir_entero();
    call hu_exigir_entero
    ; L3609: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3610: si te >= 100:
    cmp r14, 100
    jl .L1879
    ; L3611: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1881
    ; L3612: avanzar();
    call hu_avanzar
    ; L3613: em_escala("rax", te);
    lea rax, [rel str_587]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3614: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3615: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_588]
    call hu_em_texto
    ; L3616: parse_init_estructura(te - 100, -2, -1);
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
    ; L3617: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_589]
    call hu_em_texto
    ; L3618: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3619: retornar;
    jmp .Lret_1877
.L1881:
    ; L3620: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3621: esperar_nombre();
    call hu_esperar_nombre
    ; L3622: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3623: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3624: avanzar();
    call hu_avanzar
    ; L3625: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1883
    ; L3626: em_escala("rax", te);
    lea rax, [rel str_590]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3627: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3628: em_texto("    add rcx, rax\n    mov rax, rcx\n");
    lea rdi, [rel str_591]
    call hu_em_texto
    ; L3629: parse_llamada_metodo(te - 100, c_ini, c_len);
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
    ; L3630: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3631: retornar;
    jmp .Lret_1877
.L1883:
    ; L3632: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3633: si c_idx == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1885
    ; L3634: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_592]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1884
.L1885:
.L1884:
    ; L3635: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3636: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 32], rax
    ; L3637: si es_asignacion(op) == 0:
    mov rdi, [rbp - 32]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1887
    ; L3638: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1886
.L1887:
.L1886:
    ; L3639: avanzar();
    call hu_avanzar
    ; L3640: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1890
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L1890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1891
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L1891:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1892
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L1892:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1893
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L1893:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1894
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L1894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1889
    ; L3641: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_593]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1888
.L1889:
.L1888:
    ; L3642: em_texto("    push rax\n");
    lea rdi, [rel str_594]
    call hu_em_texto
    ; L3643: parse_expr();
    call hu_parse_expr
    ; L3644: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3645: si op == 90 || op == 91:
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1897
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L1897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1896
    ; L3646: exigir_entero();
    call hu_exigir_entero
    jmp .L1895
.L1896:
    ; L3648: convertir_a(tc);
    mov rdi, [rbp - 24]
    call hu_convertir_a
.L1895:
    ; L3649: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3650: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1899
    ; L3651: si es_flotante(tc) == 1:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    jne .L1901
    ; L3652: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_595]
    call hu_em_texto
    jmp .L1900
.L1901:
    ; L3654: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_596]
    call hu_em_texto
.L1900:
    jmp .L1898
.L1899:
.L1898:
    ; L3655: em_texto("    pop rdx\n");
    lea rdi, [rel str_597]
    call hu_em_texto
    ; L3656: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3657: em_escala("rdx", te);
    lea rax, [rel str_598]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3658: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_599]
    call hu_em_texto
    ; L3659: si cam_off[c_idx] > 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1903
    ; L3660: em_texto("    add rcx, ");
    lea rdi, [rel str_600]
    call hu_em_texto
    ; L3661: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3662: em_nl();
    call hu_em_nl
    jmp .L1902
.L1903:
.L1902:
    ; L3663: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1905
    ; L3664: operar_elemento(op, tc);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L1904
.L1905:
.L1904:
    ; L3665: em_guarda_en_rcx(tc);
    mov rdi, [rbp - 24]
    call hu_em_guarda_en_rcx
    ; L3666: retornar;
    jmp .Lret_1877
.L1879:
    ; L3667: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 40], rax
    ; L3668: si es_asignacion(op) == 0:
    mov rdi, [rbp - 40]
    call hu_es_asignacion
    cmp rax, 0
    jne .L1907
    ; L3669: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L1906
.L1907:
.L1906:
    ; L3670: avanzar();
    call hu_avanzar
    ; L3671: si es_flotante(te) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1910
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L1910:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1911
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L1911:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1912
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L1912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1913
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L1913:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1914
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L1914:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1909
    ; L3672: error_prev("operador de asignación no válido para un real", n_ini, n_len);
    lea rax, [rel str_601]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1908
.L1909:
.L1908:
    ; L3673: em_texto("    push rax\n");
    lea rdi, [rel str_602]
    call hu_em_texto
    ; L3674: parse_expr();
    call hu_parse_expr
    ; L3676: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3677: si op == 90 || op == 91:
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1917
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L1917:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1916
    ; L3678: exigir_entero();
    call hu_exigir_entero
    jmp .L1915
.L1916:
    ; L3680: convertir_a(te);
    mov rdi, r14
    call hu_convertir_a
.L1915:
    ; L3681: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3682: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1919
    ; L3683: si es_flotante(te) == 1:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    jne .L1921
    ; L3684: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_603]
    call hu_em_texto
    jmp .L1920
.L1921:
    ; L3686: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_604]
    call hu_em_texto
.L1920:
    jmp .L1918
.L1919:
.L1918:
    ; L3687: em_texto("    pop rdx\n");
    lea rdi, [rel str_605]
    call hu_em_texto
    ; L3688: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3689: em_escala("rdx", te);
    lea rax, [rel str_606]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3690: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_607]
    call hu_em_texto
    ; L3691: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1923
    ; L3692: operar_elemento(op, te);
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L1922
.L1923:
.L1922:
    ; L3693: em_guarda_en_rcx(te);
    mov rdi, r14
    call hu_em_guarda_en_rcx
.Lret_1877:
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
    ; L3697: variable bop: ent64 = operador_de(op);
    mov rdi, r12
    call hu_operador_de
    mov r14, rax
    ; L3698: em_carga(te);
    mov rdi, r13
    call hu_em_carga
    ; L3699: em_texto("[rcx]\n");
    lea rdi, [rel str_608]
    call hu_em_texto
    ; L3700: si es_flotante(te) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L1926
    ; L3701: si bop == 69:
    cmp r14, 69
    jne .L1928
    ; L3702: em_con_sufijo("    add", te);
    lea rax, [rel str_609]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1927
.L1928:
    cmp r14, 70
    jne .L1929
    ; L3704: em_con_sufijo("    sub", te);
    lea rax, [rel str_610]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1927
.L1929:
    cmp r14, 71
    jne .L1930
    ; L3706: em_con_sufijo("    mul", te);
    lea rax, [rel str_611]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1927
.L1930:
    ; L3708: em_con_sufijo("    div", te);
    lea rax, [rel str_612]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L1927:
    ; L3709: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_613]
    call hu_em_texto
    ; L3710: retornar;
    jmp .Lret_1924
.L1926:
    ; L3711: em_texto("    push rcx\n    mov rcx, r8\n");
    lea rdi, [rel str_614]
    call hu_em_texto
    ; L3712: si bop == 72 || bop == 73:
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1933
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L1933:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1932
    ; L3713: em_division(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1931
.L1932:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1935
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L1935:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1934
    ; L3715: em_desplaza(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L3716: em_texto("cl\n");
    lea rdi, [rel str_615]
    call hu_em_texto
    jmp .L1931
.L1934:
    ; L3718: em_mnemonico(bop);
    mov rdi, r14
    call hu_em_mnemonico
    ; L3719: em_texto("rcx\n");
    lea rdi, [rel str_616]
    call hu_em_texto
.L1931:
    ; L3720: normalizar(te);
    mov rdi, r13
    call hu_normalizar
    ; L3721: em_texto("    pop rcx\n");
    lea rdi, [rel str_617]
    call hu_em_texto
.Lret_1924:
    pop r14
    pop r13
    pop r12
    ret

global hu_es_asignacion
hu_es_asignacion:
    push r12
    mov r12, rdi
    ; L3724: si t == 66 || t == 67 || t == 68:
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1939
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L1939:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1940
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L1940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1938
    ; L3725: retornar 1;
    mov rax, 1
    jmp .Lret_1936
.L1938:
    ; L3726: si t >= 84 && t <= 91:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1943
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L1943:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1942
    ; L3727: retornar 1;
    mov rax, 1
    jmp .Lret_1936
.L1942:
    ; L3728: retornar 0;
    mov rax, 0
.Lret_1936:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rdi
    ; L3732: si op == 67:
    cmp r12, 67
    jne .L1946
    ; L3733: retornar 69;
    mov rax, 69
    jmp .Lret_1944
.L1946:
    ; L3734: si op == 68:
    cmp r12, 68
    jne .L1948
    ; L3735: retornar 70;
    mov rax, 70
    jmp .Lret_1944
.L1948:
    ; L3736: si op >= 84 && op <= 86:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L1951
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L1951:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1950
    ; L3737: retornar 71 + (op - 84);
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_1944
.L1950:
    ; L3738: si op >= 87 && op <= 89:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1954
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L1954:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1953
    ; L3739: retornar 77 + (op - 87);
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_1944
.L1953:
    ; L3740: retornar 81 + (op - 90);
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
.Lret_1944:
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
    ; L3743: variable ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3744: variable len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3745: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3746: variable tipo: ent64 = 0;
    mov r15, 0
    ; L3747: variable es_arr: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3748: variable gi_a: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3749: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1957
    ; L3750: si loc_fija[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1959
    ; L3751: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_618]
    call hu_error_tok
    jmp .L1958
.L1959:
.L1958:
    ; L3752: tipo = loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3753: es_arr = loc_es_arr[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1956
.L1957:
    ; L3755: gi_a = buscar_global(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3756: si gi_a == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1961
    ; L3757: si buscar_cglob(ini, len) != -1:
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
    je .L1963
    ; L3758: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_619]
    call hu_error_tok
    jmp .L1962
.L1963:
.L1962:
    ; L3759: error_tok("identificador no declarado");
    lea rdi, [rel str_620]
    call hu_error_tok
    jmp .L1960
.L1961:
.L1960:
    ; L3760: tipo = glob_tipo[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3761: es_arr = glob_es_arr[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L1956:
    ; L3762: si es_arr == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1965
    ; L3763: error_tok("no se puede asignar a un arreglo completo:");
    lea rdi, [rel str_621]
    call hu_error_tok
    jmp .L1964
.L1965:
.L1964:
    ; L3764: avanzar();
    call hu_avanzar
    ; L3765: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 24], rax
    ; L3766: avanzar();
    call hu_avanzar
    ; L3767: si tipo >= 100:
    cmp r15, 100
    jl .L1967
    ; L3768: si op != 66:
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L1969
    ; L3769: error_prev("las estructuras solo aceptan '='", ini, len);
    lea rax, [rel str_622]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1968
.L1969:
.L1968:
    ; L3770: parse_init_estructura(tipo - 100, li, gi_a);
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
    ; L3771: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3772: retornar;
    jmp .Lret_1955
.L1967:
    ; L3773: si es_flotante(tipo) == 1:
    mov rdi, r15
    call hu_es_flotante
    cmp rax, 1
    jne .L1971
    ; L3774: asignar_flotante(ini, len, op, tipo);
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
    jmp .L1970
.L1971:
    ; L3776: asignar_entero(ini, len, op, tipo);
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
.L1970:
.Lret_1955:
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
    ; L3780: si op == 66:
    cmp r14, 66
    jne .L1974
    ; L3781: em_texto("    mov ");
    lea rdi, [rel str_623]
    call hu_em_texto
    jmp .L1973
.L1974:
    cmp r14, 67
    jne .L1975
    ; L3783: em_texto("    add ");
    lea rdi, [rel str_624]
    call hu_em_texto
    jmp .L1973
.L1975:
    cmp r14, 68
    jne .L1976
    ; L3785: em_texto("    sub ");
    lea rdi, [rel str_625]
    call hu_em_texto
    jmp .L1973
.L1976:
    cmp r14, 87
    jne .L1977
    ; L3787: em_texto("    and ");
    lea rdi, [rel str_626]
    call hu_em_texto
    jmp .L1973
.L1977:
    cmp r14, 88
    jne .L1978
    ; L3789: em_texto("    or  ");
    lea rdi, [rel str_627]
    call hu_em_texto
    jmp .L1973
.L1978:
    ; L3791: em_texto("    xor ");
    lea rdi, [rel str_628]
    call hu_em_texto
.L1973:
    ; L3792: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3793: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1980
    ; L3794: em_texto("qword ");
    lea rdi, [rel str_629]
    call hu_em_texto
    jmp .L1979
.L1980:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1981
    ; L3796: em_texto("qword ");
    lea rdi, [rel str_630]
    call hu_em_texto
    jmp .L1979
.L1981:
.L1979:
    ; L3797: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3798: em_texto(", ");
    lea rdi, [rel str_631]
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
    ; L3801: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3802: variable en_reg: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3803: si li != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1984
    ; L3804: si loc_reg[li] > 0:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1986
    ; L3805: en_reg = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1985
.L1986:
.L1985:
    jmp .L1983
.L1984:
.L1983:
    ; L3806: si en_reg == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1988
    ; L3807: em_texto("    mov rax, ");
    lea rdi, [rel str_632]
    call hu_em_texto
    jmp .L1987
.L1988:
    ; L3809: em_carga(tipo);
    mov rdi, r14
    call hu_em_carga
.L1987:
    ; L3810: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3811: em_nl();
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
    ; L3815: variable directo: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3816: si (tipo == 0 || tipo == 9) && (op == 67 || op == 68 || (op >= 87 && op <= 89)):
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1992
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L1992:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1993
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1994
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L1994:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1995
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L1996
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L1996:
    test rax, rax
    setne al
    movzx rax, al
.L1995:
    test rax, rax
    setne al
    movzx rax, al
.L1993:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1991
    ; L3817: directo = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1990
.L1991:
.L1990:
    ; L3818: si opt_activo == 1 && directo == 1 && tok_tipo[idx_tok] == 4 && tok_tipo[idx_tok + 1] == 51 && tok_v
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1999
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1999:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2000
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2000:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2001
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L2001:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2002
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2002:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2003
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2003:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1998
    ; L3819: em_sobre_destino(ini, len, op);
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
    ; L3820: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3821: em_nl();
    call hu_em_nl
    ; L3822: avanzar();
    call hu_avanzar
    ; L3823: avanzar();
    call hu_avanzar
    ; L3824: retornar;
    jmp .Lret_1989
.L1998:
    ; L3825: parse_expr();
    call hu_parse_expr
    ; L3826: si op != 66:
    cmp r14, 66
    je .L2005
    ; L3827: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L2004
.L2005:
.L2004:
    ; L3828: si op == 90 || op == 91:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2008
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L2008:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2007
    ; L3829: exigir_entero();
    call hu_exigir_entero
    jmp .L2006
.L2007:
    ; L3831: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
.L2006:
    ; L3832: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3833: si op == 66 || directo == 1:
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2011
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2010
    ; L3834: em_sobre_destino(ini, len, op);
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
    ; L3835: em_texto("rax\n");
    lea rdi, [rel str_633]
    call hu_em_texto
    ; L3836: retornar;
    jmp .Lret_1989
.L2010:
    ; L3837: variable bop: ent64 = operador_de(op);
    mov rdi, r14
    call hu_operador_de
    mov [rbp - 16], rax
    ; L3838: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_634]
    call hu_em_texto
    ; L3839: em_lee_destino(ini, len, tipo);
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
    ; L3840: si bop == 72 || bop == 73:
    mov rax, [rbp - 16]
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2014
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L2014:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2013
    ; L3841: em_division(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L2012
.L2013:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2016
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L2016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2015
    ; L3843: em_desplaza(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L3844: em_texto("cl\n");
    lea rdi, [rel str_635]
    call hu_em_texto
    jmp .L2012
.L2015:
    ; L3846: em_mnemonico(bop);
    mov rdi, [rbp - 16]
    call hu_em_mnemonico
    ; L3847: em_texto("rcx\n");
    lea rdi, [rel str_636]
    call hu_em_texto
.L2012:
    ; L3848: normalizar(tipo);
    mov rdi, r15
    call hu_normalizar
    ; L3849: em_sobre_destino(ini, len, 66);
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
    ; L3850: em_texto("rax\n");
    lea rdi, [rel str_637]
    call hu_em_texto
.Lret_1989:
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
    ; L3853: si op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, r14
    cmp rax, 66
    setne al
    movzx rax, al
    test rax, rax
    jz .L2020
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L2020:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2021
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L2021:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2022
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L2022:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2023
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L2023:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2019
    ; L3854: error_prev("operador de asignación no válido para un real", ini, len);
    lea rax, [rel str_638]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2018
.L2019:
.L2018:
    ; L3855: parse_expr();
    call hu_parse_expr
    ; L3856: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
    ; L3857: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3858: si op == 67 || op == 84:
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2026
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L2026:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2025
    ; L3859: si op == 67:
    cmp r14, 67
    jne .L2028
    ; L3860: em_con_sufijo("    add", tipo);
    lea rax, [rel str_639]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2027
.L2028:
    ; L3862: em_con_sufijo("    mul", tipo);
    lea rax, [rel str_640]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2027:
    ; L3863: em_texto("xmm0, ");
    lea rdi, [rel str_641]
    call hu_em_texto
    ; L3864: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3865: em_nl();
    call hu_em_nl
    jmp .L2024
.L2025:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2030
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L2030:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2029
    ; L3867: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_642]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L3868: em_texto("xmm1, ");
    lea rdi, [rel str_643]
    call hu_em_texto
    ; L3869: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3870: em_nl();
    call hu_em_nl
    ; L3871: si op == 68:
    cmp r14, 68
    jne .L2032
    ; L3872: em_con_sufijo("    sub", tipo);
    lea rax, [rel str_644]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2031
.L2032:
    ; L3874: em_con_sufijo("    div", tipo);
    lea rax, [rel str_645]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2031:
    ; L3875: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_646]
    call hu_em_texto
    jmp .L2024
.L2029:
.L2024:
    ; L3876: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_647]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L3877: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3878: em_texto(", xmm0\n");
    lea rdi, [rel str_648]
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
    ; L3881: avanzar();
    call hu_avanzar
    ; L3882: si tt() != 51:
    call hu_tt
    cmp rax, 51
    je .L2035
    ; L3883: parse_expr();
    call hu_parse_expr
    ; L3884: convertir_a(fun_tipo);
    mov rdi, [rel glob_fun_tipo]
    call hu_convertir_a
    jmp .L2034
.L2035:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2036
    ; L3886: error_tok("esta función debe retornar un valor real");
    lea rdi, [rel str_649]
    call hu_error_tok
    jmp .L2034
.L2036:
.L2034:
    ; L3887: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3888: si num_dif > 0:
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L2038
    ; L3889: diferidos_al_retornar();
    call hu_diferidos_al_retornar
    jmp .L2037
.L2038:
.L2037:
    ; L3890: em_texto("    jmp .Lret_");
    lea rdi, [rel str_650]
    call hu_em_texto
    ; L3891: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L3892: em_nl();
    call hu_em_nl
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    ; L3896: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2041
    ; L3897: em_texto("    sub rsp, 16\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_651]
    call hu_em_texto
    jmp .L2040
.L2041:
    ; L3899: em_texto("    sub rsp, 16\n    mov [rsp], rax\n");
    lea rdi, [rel str_652]
    call hu_em_texto
.L2040:
    ; L3900: emitir_diferidos(0);
    mov rdi, 0
    call hu_emitir_diferidos
    ; L3901: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2043
    ; L3902: em_texto("    movsd xmm0, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_653]
    call hu_em_texto
    jmp .L2042
.L2043:
    ; L3904: em_texto("    mov rax, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_654]
    call hu_em_texto
.L2042:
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
    ; L3907: si pos < 0 || fuente_src[0] == '\0':
    mov rax, r12
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L2047
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2047:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2046
    ; L3908: retornar;
    jmp .Lret_2044
.L2046:
    ; L3909: variable ln: ent64 = linea_de(pos);
    mov rdi, r12
    call hu_linea_de
    mov r13, rax
    ; L3910: si ln == ult_linea_asm:
    push rax
    mov rax, [rel glob_ult_linea_asm]
    pop rcx
    cmp rcx, rax
    jne .L2049
    ; L3911: retornar;
    jmp .Lret_2044
.L2049:
    ; L3912: ult_linea_asm = ln;
    mov rax, r13
    mov qword [rel glob_ult_linea_asm], rax
    ; L3913: variable l_ini: ent64 = pos;
    mov rax, r12
    mov r14, rax
    ; L3914: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L2050:
    mov rax, r14
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2052
    mov rax, r14
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2052:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2051
    ; L3915: l_ini -= 1;
    sub r14, 1
    jmp .L2050
.L2051:
    ; L3916: variable l_fin: ent64 = pos;
    mov rax, r12
    mov r15, rax
    ; L3917: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L2053:
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L2055
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2055:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2056
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L2056:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2054
    ; L3918: l_fin += 1;
    add r15, 1
    jmp .L2053
.L2054:
    ; L3919: mientras l_ini < l_fin && (fuente_src[l_ini] == ' ' || fuente_src[l_ini] == '\t'):
.L2057:
    mov rax, r14
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L2059
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2060
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
.L2060:
    test rax, rax
    setne al
    movzx rax, al
.L2059:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2058
    ; L3920: l_ini += 1;
    add r14, 1
    jmp .L2057
.L2058:
    ; L3921: si l_fin <= l_ini:
    cmp r15, r14
    jg .L2062
    ; L3922: retornar;
    jmp .Lret_2044
.L2062:
    ; L3923: variable l_len: ent64 = l_fin - l_ini;
    mov rax, r15
    sub rax, r14
    mov [rbp - 8], rax
    ; L3924: si l_len > 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jle .L2064
    ; L3925: l_len = 100;
    mov rax, 100
    mov qword [rbp - 8], rax
    jmp .L2063
.L2064:
.L2063:
    ; L3926: mientras l_len > 0 && fuente_src[l_ini + l_len - 1] == '\\':
.L2065:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2067
    mov rax, r14
    add rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L2067:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2066
    ; L3927: l_len -= 1;
    sub qword [rbp - 8], 1
    jmp .L2065
.L2066:
    ; L3928: si l_len <= 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jg .L2069
    ; L3929: retornar;
    jmp .Lret_2044
.L2069:
    ; L3930: em_texto("    ; L");
    lea rdi, [rel str_655]
    call hu_em_texto
    ; L3931: em_ent(ln);
    mov rdi, r13
    call hu_em_ent
    ; L3932: em_texto(": ");
    lea rdi, [rel str_656]
    call hu_em_texto
    ; L3933: em_rango(l_ini, l_len);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L3934: em_nl();
    call hu_em_nl
.Lret_2044:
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
    ; L3937: avanzar();
    call hu_avanzar
    ; L3938: parse_expr();
    call hu_parse_expr
    ; L3939: exigir_entero();
    call hu_exigir_entero
    ; L3940: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3941: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L3942: tp_tipo = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov qword [rel glob_tp_tipo], rax
    ; L3943: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3944: si tp_tipo == 2 || tp_tipo == 12:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2073
    mov rax, [rel glob_tp_tipo]
    cmp rax, 12
    sete al
    movzx rax, al
.L2073:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2072
    ; L3945: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    jmp .L2071
.L2072:
.L2071:
    ; L3946: variable tmp_off: ent64 = agregar_local_tam(0, 0, 8, 2);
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
    ; L3947: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L3948: em_texto("    mov [rbp - ");
    lea rdi, [rel str_657]
    call hu_em_texto
    ; L3949: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L3950: em_texto("], rax\n");
    lea rdi, [rel str_658]
    call hu_em_texto
    ; L3951: mientras tt() != 2 && tt() != 0:
.L2074:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2076
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2076:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2075
    ; L3952: si tt() == 98:
    call hu_tt
    cmp rax, 98
    jne .L2078
    ; L3953: avanzar();
    call hu_avanzar
    ; L3954: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L3955: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L3956: variable mas: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L3957: mientras mas == 1:
.L2079:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2080
    ; L3958: parse_expr();
    call hu_parse_expr
    ; L3959: exigir_entero();
    call hu_exigir_entero
    ; L3960: em_texto("    mov rcx, [rbp - ");
    lea rdi, [rel str_659]
    call hu_em_texto
    ; L3961: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L3962: em_texto("]\n    cmp rcx, rax\n    je .L");
    lea rdi, [rel str_660]
    call hu_em_texto
    ; L3963: em_ent(l_cuerpo);
    mov rdi, r14
    call hu_em_ent
    ; L3964: em_nl();
    call hu_em_nl
    ; L3965: si tt() == 58:
    call hu_tt
    cmp rax, 58
    jne .L2082
    ; L3966: avanzar();
    call hu_avanzar
    jmp .L2081
.L2082:
    ; L3968: mas = 0;
    mov rax, 0
    mov qword [rbp - 8], rax
.L2081:
    jmp .L2079
.L2080:
    ; L3969: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3970: em_salto("    jmp", l_sig);
    lea rax, [rel str_661]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L3971: em_etiqueta(l_cuerpo);
    mov rdi, r14
    call hu_em_etiqueta
    ; L3972: parse_bloque();
    call hu_parse_bloque
    ; L3973: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2084
    ; L3974: em_salto("    jmp", l_fin);
    lea rax, [rel str_662]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2083
.L2084:
.L2083:
    ; L3975: em_etiqueta(l_sig);
    mov rdi, r15
    call hu_em_etiqueta
    jmp .L2077
.L2078:
    call hu_tt
    cmp rax, 99
    jne .L2085
    ; L3977: avanzar();
    call hu_avanzar
    ; L3978: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3979: parse_bloque();
    call hu_parse_bloque
    ; L3980: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2087
    ; L3981: em_salto("    jmp", l_fin);
    lea rax, [rel str_663]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2086
.L2087:
.L2086:
    jmp .L2077
.L2085:
    ; L3983: error_tok("se esperaba 'caso' o 'defecto' dentro de 'segun'");
    lea rdi, [rel str_664]
    call hu_error_tok
.L2077:
    jmp .L2074
.L2075:
    ; L3984: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L3985: em_etiqueta(l_fin);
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
    ; L3988: em_comentario_linea(tok_ini[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_comentario_linea
    ; L3989: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L3990: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3991: si t == 97:
    cmp r12, 97
    jne .L2090
    ; L3992: parse_segun();
    call hu_parse_segun
    ; L3993: retornar;
    jmp .Lret_2088
.L2090:
    ; L3994: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2093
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
    lea rax, [rel str_665]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2093:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2092
    ; L3995: parse_al_salir();
    call hu_parse_al_salir
    ; L3996: retornar;
    jmp .Lret_2088
.L2092:
    ; L3997: si t == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2096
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
.L2096:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2095
    ; L3998: si buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]) == -1 && buscar_global(tok_ini[idx_tok], tok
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
    jz .L2099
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
.L2099:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2098
    ; L3999: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_666]
    call hu_error_tok
    jmp .L2097
.L2098:
.L2097:
    jmp .L2094
.L2095:
.L2094:
    ; L4000: si t == 12 || t == 13:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2102
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2102:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2101
    ; L4001: parse_declaracion();
    call hu_parse_declaracion
    ; L4002: retornar;
    jmp .Lret_2088
.L2101:
    ; L4003: si t == 18:
    cmp r12, 18
    jne .L2104
    ; L4004: parse_si();
    call hu_parse_si
    ; L4005: retornar;
    jmp .Lret_2088
.L2104:
    ; L4006: si t == 21:
    cmp r12, 21
    jne .L2106
    ; L4007: parse_mientras();
    call hu_parse_mientras
    ; L4008: retornar;
    jmp .Lret_2088
.L2106:
    ; L4009: si t == 38:
    cmp r12, 38
    jne .L2108
    ; L4010: parse_para();
    call hu_parse_para
    ; L4011: retornar;
    jmp .Lret_2088
.L2108:
    ; L4012: si t == 22 || t == 23:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2111
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2111:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2110
    ; L4013: si prof_bucle == 0:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2113
    ; L4014: si t == 22:
    cmp r12, 22
    jne .L2115
    ; L4015: error_tok("'romper' fuera de un ciclo");
    lea rdi, [rel str_667]
    call hu_error_tok
    jmp .L2114
.L2115:
.L2114:
    ; L4016: error_tok("'continuar' fuera de un ciclo");
    lea rdi, [rel str_668]
    call hu_error_tok
    jmp .L2112
.L2113:
.L2112:
    ; L4017: avanzar();
    call hu_avanzar
    ; L4018: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4019: emitir_diferidos(bucle_dif[prof_bucle - 1]);
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_dif]
    add rcx, rax
    mov rdi, [rcx]
    call hu_emitir_diferidos
    ; L4020: si t == 22:
    cmp r12, 22
    jne .L2117
    ; L4021: em_salto("    jmp", bucle_fin[prof_bucle - 1]);
    lea rax, [rel str_669]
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
    jmp .L2116
.L2117:
    ; L4023: em_salto("    jmp", bucle_ini[prof_bucle - 1]);
    lea rax, [rel str_670]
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
.L2116:
    ; L4024: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4025: retornar;
    jmp .Lret_2088
.L2110:
    ; L4026: si t == 24:
    cmp r12, 24
    jne .L2119
    ; L4027: parse_retorno();
    call hu_parse_retorno
    ; L4028: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4029: retornar;
    jmp .Lret_2088
.L2119:
    ; L4030: si t == 3 && tt_sig() == 54:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2122
    call hu_tt_sig
    cmp rax, 54
    sete al
    movzx rax, al
.L2122:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2121
    ; L4031: parse_asigna_elemento();
    call hu_parse_asigna_elemento
    ; L4032: retornar;
    jmp .Lret_2088
.L2121:
    ; L4033: si t == 3 && tt_sig() == 59 && tok_tipo[idx_tok + 2] == 3 && (es_asignacion(tok_tipo[idx_tok + 3]) =
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2125
    call hu_tt_sig
    cmp rax, 59
    sete al
    movzx rax, al
.L2125:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2126
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2126:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2127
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
    jnz .L2128
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2128:
    test rax, rax
    setne al
    movzx rax, al
.L2127:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2124
    ; L4034: parse_asigna_campo();
    call hu_parse_asigna_campo
    ; L4035: retornar;
    jmp .Lret_2088
.L2124:
    ; L4036: si t == 3 && es_asignacion(tt_sig()) == 1:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2131
    call hu_tt_sig
    mov rdi, rax
    call hu_es_asignacion
    cmp rax, 1
    sete al
    movzx rax, al
.L2131:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2130
    ; L4037: parse_asignacion();
    call hu_parse_asignacion
    ; L4038: retornar;
    jmp .Lret_2088
.L2130:
    ; L4039: parse_expr();
    call hu_parse_expr
    ; L4040: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_2088:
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
    ; L4044: num_dir = 0;
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    ; L4045: func_hace_call = 0;
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    ; L4046: variable bytes_pila: ent64 = 0;
    mov r14, 0
    ; L4047: variable n_regs_cand: ent64 = 0;
    mov r15, 0
    ; L4048: variable i: ent64 = pos_ini;
    mov rax, r12
    mov [rbp - 8], rax
    ; L4051: mientras i < pos_fin:
.L2133:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2134
    ; L4052: si tok_tipo[i] == 36 && tok_tipo[i + 1] == 52 && tok_tipo[i + 2] == 3:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2137
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2137:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2138
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2138:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2136
    ; L4053: si num_dir < 512:
    mov rax, [rel glob_num_dir]
    cmp rax, 512
    jge .L2140
    ; L4054: dir_ini[num_dir] = tok_ini[i + 2];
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
    ; L4055: dir_len[num_dir] = tok_len[i + 2];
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
    ; L4056: num_dir += 1;
    add qword [rel glob_num_dir], 1
    jmp .L2139
.L2140:
.L2139:
    jmp .L2135
.L2136:
.L2135:
    ; L4057: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2143
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2143:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2142
    ; L4058: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2141
.L2142:
.L2141:
    ; L4059: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 59:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2146
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2146:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2145
    ; L4060: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2144
.L2145:
.L2144:
    ; L4061: i += 1;
    add qword [rbp - 8], 1
    jmp .L2133
.L2134:
    ; L4065: i = pos_ini;
    mov rax, r12
    mov qword [rbp - 8], rax
    ; L4066: mientras i < pos_fin && tok_tipo[i] != 52:
.L2147:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2149
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2148
    ; L4067: i += 1;
    add qword [rbp - 8], 1
    jmp .L2147
.L2148:
    ; L4068: variable par_p1: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L4069: i += 1;
    add qword [rbp - 8], 1
    ; L4070: mientras i < pos_fin && par_p1 > 0:
.L2150:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2152
    mov rax, [rbp - 16]
    cmp rax, 0
    setg al
    movzx rax, al
.L2152:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2151
    ; L4071: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2154
    ; L4072: par_p1 += 1;
    add qword [rbp - 16], 1
    jmp .L2153
.L2154:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2155
    ; L4074: par_p1 -= 1;
    sub qword [rbp - 16], 1
    jmp .L2153
.L2155:
    mov rax, [rbp - 16]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2157
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2157:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2158
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2158:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2156
    ; L4076: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2160
    ; L4077: n_regs_cand += 1;
    add r15, 1
    jmp .L2159
.L2160:
    ; L4079: bytes_pila += 8;
    add r14, 8
.L2159:
    jmp .L2153
.L2156:
.L2153:
    ; L4080: i += 1;
    add qword [rbp - 8], 1
    jmp .L2150
.L2151:
    ; L4081: si tok_tipo[pos_ini + 1] == 52:
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2162
    ; L4082: mientras i < pos_fin && tok_tipo[i] != 52:
.L2163:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2165
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2165:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2164
    ; L4083: i += 1;
    add qword [rbp - 8], 1
    jmp .L2163
.L2164:
    ; L4084: variable par_p2: ent64 = 1;
    mov rax, 1
    mov [rbp - 24], rax
    ; L4085: i += 1;
    add qword [rbp - 8], 1
    ; L4086: mientras i < pos_fin && par_p2 > 0:
.L2166:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2168
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L2168:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2167
    ; L4087: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2170
    ; L4088: par_p2 += 1;
    add qword [rbp - 24], 1
    jmp .L2169
.L2170:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2171
    ; L4090: par_p2 -= 1;
    sub qword [rbp - 24], 1
    jmp .L2169
.L2171:
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2173
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2173:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2174
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2174:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2172
    ; L4092: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2176
    ; L4093: n_regs_cand += 1;
    add r15, 1
    jmp .L2175
.L2176:
    ; L4095: bytes_pila += 8;
    add r14, 8
.L2175:
    jmp .L2169
.L2172:
.L2169:
    ; L4096: i += 1;
    add qword [rbp - 8], 1
    jmp .L2166
.L2167:
    jmp .L2161
.L2162:
.L2161:
    ; L4099: mientras i < pos_fin:
.L2177:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2178
    ; L4100: si tok_tipo[i] == 12 || tok_tipo[i] == 13:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2181
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2181:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2180
    ; L4101: variable j: ent64 = i + 3;
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 32], rax
    ; L4102: variable es_ptr: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4103: mientras j < pos_fin && tok_tipo[j] == 33:
.L2182:
    mov rax, [rbp - 32]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2184
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2184:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2183
    ; L4104: es_ptr = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4105: j += 1;
    add qword [rbp - 32], 1
    jmp .L2182
.L2183:
    ; L4106: variable el: ent64 = tipo_de_token(tok_tipo[j]);
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_token
    mov [rbp - 48], rax
    ; L4107: si el == -1 && tok_tipo[j] == 3:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2187
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2187:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2186
    ; L4108: variable se_idx: ent64 = buscar_estructura(tok_ini[j], tok_len[j]);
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
    ; L4109: si se_idx != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2189
    ; L4110: el = 100 + se_idx;
    mov rax, 100
    add rax, [rbp - 56]
    mov qword [rbp - 48], rax
    jmp .L2188
.L2189:
    ; L4112: variable ee_idx: ent64 = buscar_enum(tok_ini[j], tok_len[j]);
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
    ; L4113: si ee_idx != -1:
    mov rax, [rbp - 64]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2191
    ; L4114: el = enum_base[ee_idx];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2190
.L2191:
.L2190:
.L2188:
    jmp .L2185
.L2186:
.L2185:
    ; L4115: si es_ptr == 1:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2193
    ; L4116: el = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L2192
.L2193:
.L2192:
    ; L4117: si es_ptr == 0 && tok_tipo[j + 1] == 54:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2196
    mov rax, [rbp - 32]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2196:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2195
    ; L4118: variable cnt_arr: ent64 = tok_val[j + 2];
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4119: si tok_tipo[j + 2] == 3:
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2198
    ; L4120: variable cg_a: ent64 = buscar_cglob(tok_ini[j + 2], tok_len[j + 2]);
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
    ; L4121: si cg_a != -1:
    mov rax, [rbp - 80]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2200
    ; L4122: cnt_arr = cglob_val[cg_a];
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 72], rax
    jmp .L2199
.L2200:
.L2199:
    jmp .L2197
.L2198:
.L2197:
    ; L4123: bytes_pila += redondear8(cnt_arr * tam_tipo(el));
    mov rax, [rbp - 72]
    push rax
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    pop rcx
    imul rax, rcx
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2194
.L2195:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2202
    mov rax, [rbp - 48]
    cmp rax, 100
    setge al
    movzx rax, al
.L2202:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2201
    ; L4125: bytes_pila += redondear8(tam_tipo(el));
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2194
.L2201:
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
    jne .L2203
    ; L4127: n_regs_cand += 1;
    add r15, 1
    jmp .L2194
.L2203:
    ; L4129: bytes_pila += 8;
    add r14, 8
.L2194:
    jmp .L2179
.L2180:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 97
    jne .L2204
    ; L4131: bytes_pila += 8;
    add r14, 8
    jmp .L2179
.L2204:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2205
    ; L4133: si cabe_en_registro(i + 1, 0, n_regs_cand) == 1:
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
    jne .L2207
    ; L4134: n_regs_cand += 1;
    add r15, 1
    jmp .L2206
.L2207:
    ; L4136: bytes_pila += 8;
    add r14, 8
.L2206:
    ; L4137: si limite_es_constante(i, pos_fin) == 0:
    mov rax, [rbp - 8]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_limite_es_constante
    cmp rax, 0
    jne .L2209
    ; L4138: si opt_activo == 1 && n_regs_cand < 4:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2212
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2212:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2211
    ; L4139: n_regs_cand += 1;
    add r15, 1
    jmp .L2210
.L2211:
    ; L4141: bytes_pila += 8;
    add r14, 8
.L2210:
    jmp .L2208
.L2209:
.L2208:
    jmp .L2179
.L2205:
.L2179:
    ; L4142: i += 1;
    add qword [rbp - 8], 1
    jmp .L2177
.L2178:
    ; L4144: est_regs_usados = n_regs_cand;
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    ; L4145: retornar bytes_pila;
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
    ; L4148: si b < 8:
    cmp r12, 8
    jge .L2215
    ; L4149: retornar 8;
    mov rax, 8
    jmp .Lret_2213
.L2215:
    ; L4150: retornar ((b + 7) / 8) * 8;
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
.Lret_2213:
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
    ; L4154: si opt_activo == 0 || usados >= 4 || es_flotante(tipo) == 1 || tipo >= 100:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2219
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2220
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L2220:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2221
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2221:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2218
    ; L4155: retornar 0;
    mov rax, 0
    jmp .Lret_2216
.L2218:
    ; L4156: si tiene_dir_tomado(tok_ini[p], tok_len[p]):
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
    jz .L2223
    ; L4157: retornar 0;
    mov rax, 0
    jmp .Lret_2216
.L2223:
    ; L4158: retornar 1;
    mov rax, 1
.Lret_2216:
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
    ; L4162: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2226
    ; L4163: retornar 0;
    mov rax, 0
    jmp .Lret_2224
.L2226:
    ; L4164: mientras p < pos_fin && tok_tipo[p] != 94 && tok_tipo[p] != 95:
.L2227:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2229
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2229:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2230
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2230:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2228
    ; L4165: p += 1;
    add r12, 1
    jmp .L2227
.L2228:
    ; L4166: si tok_tipo[p + 1] == 4 && tok_tipo[p + 2] == 50 && tok_val[p + 1] >= 0 && tok_val[p + 1] <= 2147483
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
    jz .L2233
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2233:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2234
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2234:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2235
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2235:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2232
    ; L4167: retornar 1;
    mov rax, 1
    jmp .Lret_2224
.L2232:
    ; L4168: si tok_tipo[p + 1] == 3 && tok_tipo[p + 2] == 50:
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
    jz .L2238
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2238:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2237
    ; L4169: variable cg_l: ent64 = buscar_cglob(tok_ini[p + 1], tok_len[p + 1]);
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
    ; L4170: si cg_l != -1 && cglob_val[cg_l] >= 0 && cglob_val[cg_l] <= 2147483647:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2241
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2241:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2242
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2240
    ; L4171: retornar 1;
    mov rax, 1
    jmp .Lret_2224
.L2240:
    jmp .L2236
.L2237:
.L2236:
    ; L4172: retornar 0;
    mov rax, 0
.Lret_2224:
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
    ; L4175: variable i: ent64 = 0;
    mov r15, 0
    ; L4176: mientras pref[i] != '\0':
.L2244:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2245
    ; L4177: si i >= len || buf_ir[ini + i] != pref[i]:
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2248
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
.L2248:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2247
    ; L4178: retornar falso;
    xor rax, rax
    jmp .Lret_2243
.L2247:
    ; L4179: i += 1;
    add r15, 1
    jmp .L2244
.L2245:
    ; L4180: retornar verdadero;
    mov rax, 1
.Lret_2243:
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
    ; L4183: variable i: ent64 = 0;
    mov r15, 0
    ; L4184: mientras i < len:
.L2250:
    cmp r15, r13
    jge .L2251
    ; L4185: si s[i] == '\0' || buf_ir[ini + i] != s[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2254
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
.L2254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2253
    ; L4186: retornar falso;
    xor rax, rax
    jmp .Lret_2249
.L2253:
    ; L4187: i += 1;
    add r15, 1
    jmp .L2250
.L2251:
    ; L4188: retornar s[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2249:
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
    ; L4191: variable v: ent64 = 0;
    mov r15, 0
    ; L4192: variable i: ent64 = off;
    mov rax, r14
    mov [rbp - 8], rax
    ; L4193: mientras i < len && buf_ir[ini + i] >= '0' && buf_ir[ini + i] <= '9':
.L2256:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2258
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2258:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2259
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2259:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2257
    ; L4194: v = v * 10 + (ent64(buf_ir[ini + i]) - 48);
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
    ; L4195: i += 1;
    add qword [rbp - 8], 1
    jmp .L2256
.L2257:
    ; L4196: retornar v;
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
    ; L4199: variable i: ent64 = 0;
    mov r14, 0
    ; L4200: mientras (i + 1) < len:
.L2261:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2262
    ; L4201: si buf_ir[ini + i] == '.' && buf_ir[ini + i + 1] == 'L':
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2265
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2265:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2264
    ; L4202: si (i + 6) < len && buf_ir[ini + i + 2] == 'r' && buf_ir[ini + i + 3] == 'e' && buf_ir[ini + i + 4] 
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2268
    mov rax, r12
    add rax, r14
    add rax, 2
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
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2270
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2270:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2271
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2267
    ; L4203: retornar -ir_parse_num(ini, len, i + 6);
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
    jmp .Lret_2260
.L2267:
    ; L4204: si buf_ir[ini + i + 2] >= '0' && buf_ir[ini + i + 2] <= '9':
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
    jz .L2274
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2274:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2273
    ; L4205: retornar ir_parse_num(ini, len, i + 2);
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
    jmp .Lret_2260
.L2273:
    jmp .L2263
.L2264:
.L2263:
    ; L4206: i += 1;
    add r14, 1
    jmp .L2261
.L2262:
    ; L4207: retornar 0;
    mov rax, 0
.Lret_2260:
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
    mov r12, rdi
    ; L4210: variable fn_len: ent64 = emisor_asm.pos() - fn_ini;
    call hu_m4_pos
    sub rax, r12
    mov r13, rax
    ; L4211: si fn_len <= 0 || fn_len >= 2097140 || (opt_activo == 0 && ver_ir == 0):
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2278
    mov rax, r13
    cmp rax, 2097140
    setge al
    movzx rax, al
.L2278:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2279
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2280
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2280:
    test rax, rax
    setne al
    movzx rax, al
.L2279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2277
    ; L4212: retornar;
    jmp .Lret_2275
.L2277:
    ; L4213: variable asm_ptr: puntero carac = emisor_asm.datos();
    call hu_m4_datos
    mov r14, rax
    ; L4214: variable k: ent64 = 0;
    mov r15, 0
    ; L4215: mientras k < fn_len:
.L2281:
    cmp r15, r13
    jge .L2282
    ; L4216: buf_ir[k] = asm_ptr[fn_ini + k];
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
    ; L4217: k += 1;
    add r15, 1
    jmp .L2281
.L2282:
    ; L4218: num_ir = 0;
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    ; L4219: variable pos: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4220: mientras pos < fn_len:
.L2283:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2284
    ; L4221: variable l_ini: ent64 = pos;
    mov rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L4222: mientras pos < fn_len && buf_ir[pos] != '\n':
.L2285:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2287
    mov rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2287:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2286
    ; L4223: pos += 1;
    add qword [rbp - 8], 1
    jmp .L2285
.L2286:
    ; L4224: variable l_len: ent64 = pos - l_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 16]
    mov [rbp - 24], rax
    ; L4225: si pos < fn_len && buf_ir[pos] == '\n':
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2290
    mov rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2290:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2289
    ; L4226: pos += 1;
    add qword [rbp - 8], 1
    jmp .L2288
.L2289:
.L2288:
    ; L4227: si l_len > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L2292
    ; L4228: si num_ir >= 32760:
    mov rax, [rel glob_num_ir]
    cmp rax, 32760
    jl .L2294
    ; L4229: retornar;
    jmp .Lret_2275
.L2294:
    ; L4230: variable op: ent64 = 5;
    mov rax, 5
    mov [rbp - 32], rax
    ; L4231: variable etq: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4232: si ir_es_prefijo(l_ini, l_len, ";") || ir_es_prefijo(l_ini, l_len, "    ;"):
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_671]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2297
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_672]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2297:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2296
    ; L4233: op = 7;
    mov rax, 7
    mov qword [rbp - 32], rax
    jmp .L2295
.L2296:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_673]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2299
    mov rax, [rbp - 16]
    add rax, [rbp - 24]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2299:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2298
    ; L4235: op = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    ; L4236: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    jmp .L2295
.L2298:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_674]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2300
    ; L4238: op = 2;
    mov rax, 2
    mov qword [rbp - 32], rax
    ; L4239: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    jmp .L2295
.L2300:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_675]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2301
    ; L4241: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 40], rax
    ; L4242: si etq != 0:
    mov rax, [rbp - 40]
    cmp rax, 0
    je .L2303
    ; L4243: op = 3;
    mov rax, 3
    mov qword [rbp - 32], rax
    jmp .L2302
.L2303:
.L2302:
    jmp .L2295
.L2301:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_676]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jz .L2304
    ; L4245: op = 4;
    mov rax, 4
    mov qword [rbp - 32], rax
    jmp .L2295
.L2304:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    lea rax, [rel str_677]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2306
    mov rax, [rbp - 16]
    add rax, [rbp - 24]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2306:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2305
    ; L4247: op = 6;
    mov rax, 6
    mov qword [rbp - 32], rax
    jmp .L2295
.L2305:
.L2295:
    ; L4248: ir_op[num_ir] = op;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4249: ir_ini[num_ir] = l_ini;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4250: ir_len[num_ir] = l_len;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4251: ir_etq[num_ir] = etq;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4252: ir_vivo[num_ir] = 1;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4253: num_ir += 1;
    add qword [rel glob_num_ir], 1
    jmp .L2291
.L2292:
.L2291:
    jmp .L2283
.L2284:
    ; L4255: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2308
    ; L4256: variable cambio: ent64 = 1;
    mov rax, 1
    mov [rbp - 48], rax
    ; L4257: mientras cambio == 1:
.L2309:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2310
    ; L4258: cambio = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4260: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4261: mientras i < num_ir:
.L2311:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2312
    ; L4262: si ir_vivo[i] == 1 && ir_op[i] == 2:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2315
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2315:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2314
    ; L4263: variable j: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 64], rax
    ; L4264: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2316:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2318
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2319
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2319:
    test rax, rax
    setne al
    movzx rax, al
.L2318:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2317
    ; L4265: j += 1;
    add qword [rbp - 64], 1
    jmp .L2316
.L2317:
    ; L4266: si j < num_ir && ir_op[j] == 1 && ir_etq[j] == ir_etq[i]:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2322
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2323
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
.L2323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2321
    ; L4267: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4268: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2320
.L2321:
.L2320:
    jmp .L2313
.L2314:
.L2313:
    ; L4269: i += 1;
    add qword [rbp - 56], 1
    jmp .L2311
.L2312:
    ; L4271: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4272: mientras i < num_ir:
.L2324:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2325
    ; L4273: si ir_vivo[i] == 1 && (ir_op[i] == 2 || ir_op[i] == 4):
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2328
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2329
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2329:
    test rax, rax
    setne al
    movzx rax, al
.L2328:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2327
    ; L4274: variable d: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 72], rax
    ; L4275: mientras d < num_ir:
.L2330:
    mov rax, [rbp - 72]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2331
    ; L4276: si ir_vivo[d] == 1:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2333
    ; L4277: si ir_op[d] == 1 || ir_op[d] == 6:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2336
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2335
    ; L4278: romper;
    jmp .L2331
.L2335:
    ; L4279: ir_vivo[d] = 0;
    mov rax, [rbp - 72]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4280: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2332
.L2333:
.L2332:
    ; L4281: d += 1;
    add qword [rbp - 72], 1
    jmp .L2330
.L2331:
    jmp .L2326
.L2327:
.L2326:
    ; L4282: i += 1;
    add qword [rbp - 56], 1
    jmp .L2324
.L2325:
    ; L4284: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4285: mientras i < num_ir:
.L2337:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2338
    ; L4286: si ir_vivo[i] == 1 && ir_op[i] == 1:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2341
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2340
    ; L4287: variable usada: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4288: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 88], rax
    ; L4289: mientras r < num_ir:
.L2342:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2343
    ; L4290: si ir_vivo[r] == 1 && (ir_op[r] == 2 || ir_op[r] == 3) && ir_etq[r] == ir_etq[i]:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2346
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2347
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2347:
    test rax, rax
    setne al
    movzx rax, al
.L2346:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2348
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
.L2348:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2345
    ; L4291: usada = 1;
    mov rax, 1
    mov qword [rbp - 80], rax
    ; L4292: romper;
    jmp .L2343
.L2345:
    ; L4293: r += 1;
    add qword [rbp - 88], 1
    jmp .L2342
.L2343:
    ; L4294: si usada == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L2350
    ; L4295: ir_vivo[i] = 0;
    mov rax, [rbp - 56]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4296: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2349
.L2350:
.L2349:
    jmp .L2339
.L2340:
.L2339:
    ; L4297: i += 1;
    add qword [rbp - 56], 1
    jmp .L2337
.L2338:
    ; L4299: i = 0;
    mov rax, 0
    mov qword [rbp - 56], rax
    ; L4300: mientras i < num_ir:
.L2351:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2352
    ; L4301: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2355
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2355:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2354
    ; L4302: variable j: ent64 = i + 1;
    mov rax, [rbp - 56]
    add rax, 1
    mov [rbp - 96], rax
    ; L4303: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2356:
    mov rax, [rbp - 96]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2358
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2359
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2359:
    test rax, rax
    setne al
    movzx rax, al
.L2358:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2357
    ; L4304: j += 1;
    add qword [rbp - 96], 1
    jmp .L2356
.L2357:
    ; L4305: si j < num_ir && ir_op[j] == 5:
    mov rax, [rbp - 96]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2362
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2362:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2361
    ; L4306: variable li: ent64 = ir_ini[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4307: variable ll: ent64 = ir_len[i];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4308: variable ji: ent64 = ir_ini[j];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L4309: variable jl: ent64 = ir_len[j];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 128], rax
    ; L4311: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov rax, r1") && ir_es_prefijo(ji, jl, "    mo
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2365
    mov rax, [rbp - 128]
    cmp rax, 16
    sete al
    movzx rax, al
.L2365:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2366
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_678]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2366:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2367
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_679]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2367:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2364
    ; L4312: si buf_ir[li + 15] == buf_ir[ji + 10] && buf_ir[ji + 11] == ',' && buf_ir[ji + 13] == 'r' && buf_ir[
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
    jz .L2370
    mov rax, [rbp - 120]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2371
    mov rax, [rbp - 120]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2371:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2372
    mov rax, [rbp - 120]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2372:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2373
    mov rax, [rbp - 120]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2373:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2369
    ; L4313: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4314: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L4315: i += 1;
    add qword [rbp - 56], 1
    ; L4316: continuar;
    jmp .L2351
.L2369:
    jmp .L2363
.L2364:
.L2363:
    ; L4318: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov r1") && ir_es_prefijo(ji, jl, "    mov rax
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2376
    mov rax, [rbp - 128]
    cmp rax, 16
    sete al
    movzx rax, al
.L2376:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2377
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_680]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2377:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2378
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_681]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2378:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2375
    ; L4319: si buf_ir[li + 10] == buf_ir[ji + 15] && buf_ir[li + 11] == ',' && buf_ir[li + 13] == 'r' && buf_ir[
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
    jz .L2381
    mov rax, [rbp - 104]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2381:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2382
    mov rax, [rbp - 104]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2382:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2383
    mov rax, [rbp - 104]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2383:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2384
    mov rax, [rbp - 104]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2384:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2380
    ; L4320: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4321: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L4322: i += 1;
    add qword [rbp - 56], 1
    ; L4323: continuar;
    jmp .L2351
.L2380:
    jmp .L2374
.L2375:
.L2374:
    ; L4325: si (ir_igual(ji, jl, "    mov rdi, rax") || ir_igual(ji, jl, "    mov rcx, rax")) && (ir_es_prefijo(
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_682]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jnz .L2387
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 128]
    push rax
    lea rax, [rel str_683]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2387:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2388
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_684]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2389
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
    push rax
    lea rax, [rel str_685]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2389:
    test rax, rax
    setne al
    movzx rax, al
.L2388:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2386
    ; L4326: variable c: ent64 = j + 1;
    mov rax, [rbp - 96]
    add rax, 1
    mov [rbp - 136], rax
    ; L4327: mientras c < num_ir && (ir_vivo[c] == 0 || ir_op[c] == 7):
.L2390:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2392
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2393
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2393:
    test rax, rax
    setne al
    movzx rax, al
.L2392:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2391
    ; L4328: c += 1;
    add qword [rbp - 136], 1
    jmp .L2390
.L2391:
    ; L4329: si c < num_ir && ir_op[c] == 5 && ir_es_prefijo(ir_ini[c], ir_len[c], "    call "):
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2396
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2396:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2397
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
    lea rax, [rel str_686]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2395
    ; L4330: buf_ir[li + 8] = buf_ir[ji + 8];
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
    ; L4331: buf_ir[li + 9] = buf_ir[ji + 9];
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
    ; L4332: buf_ir[li + 10] = buf_ir[ji + 10];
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
    ; L4333: ir_vivo[j] = 0;
    mov rax, [rbp - 96]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4334: cambio = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2394
.L2395:
.L2394:
    jmp .L2385
.L2386:
.L2385:
    jmp .L2360
.L2361:
.L2360:
    jmp .L2353
.L2354:
.L2353:
    ; L4335: i += 1;
    add qword [rbp - 56], 1
    jmp .L2351
.L2352:
    jmp .L2309
.L2310:
    jmp .L2307
.L2308:
.L2307:
    ; L4337: si ver_ir == 1:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2399
    ; L4338: consola.escribir("; === IR ===\n");
    lea rdi, [rel str_687]
    call rt_consola_escribir
    ; L4339: variable vi: ent64 = 0;
    mov rax, 0
    mov [rbp - 144], rax
    ; L4340: mientras vi < num_ir:
.L2400:
    mov rax, [rbp - 144]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2401
    ; L4341: si ir_vivo[vi] == 1:
    mov rax, [rbp - 144]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2403
    ; L4342: variable vo: ent64 = ir_op[vi];
    mov rax, [rbp - 144]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 152], rax
    ; L4343: si vo == 6:
    mov rax, [rbp - 152]
    cmp rax, 6
    jne .L2405
    ; L4344: consola.escribir("[HDR] ");
    lea rdi, [rel str_688]
    call rt_consola_escribir
    jmp .L2404
.L2405:
    mov rax, [rbp - 152]
    cmp rax, 1
    jne .L2406
    ; L4346: consola.escribir("[LAB] ");
    lea rdi, [rel str_689]
    call rt_consola_escribir
    jmp .L2404
.L2406:
    mov rax, [rbp - 152]
    cmp rax, 2
    jne .L2407
    ; L4348: consola.escribir("[JMP] ");
    lea rdi, [rel str_690]
    call rt_consola_escribir
    jmp .L2404
.L2407:
    mov rax, [rbp - 152]
    cmp rax, 3
    jne .L2408
    ; L4350: consola.escribir("[JCC] ");
    lea rdi, [rel str_691]
    call rt_consola_escribir
    jmp .L2404
.L2408:
    mov rax, [rbp - 152]
    cmp rax, 4
    jne .L2409
    ; L4352: consola.escribir("[RET] ");
    lea rdi, [rel str_692]
    call rt_consola_escribir
    jmp .L2404
.L2409:
    mov rax, [rbp - 152]
    cmp rax, 7
    jne .L2410
    ; L4354: consola.escribir("[COM] ");
    lea rdi, [rel str_693]
    call rt_consola_escribir
    jmp .L2404
.L2410:
    ; L4356: consola.escribir("[INS] ");
    lea rdi, [rel str_694]
    call rt_consola_escribir
.L2404:
    ; L4357: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L4358: mientras p < ir_len[vi] && p < 254:
.L2411:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rbp - 144]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2413
    mov rax, [rbp - 160]
    cmp rax, 254
    setl al
    movzx rax, al
.L2413:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2412
    ; L4359: msg_buf[p] = buf_ir[ir_ini[vi] + p];
    mov rax, [rbp - 160]
    push rax
    mov rax, [rbp - 144]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 160]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4360: p += 1;
    add qword [rbp - 160], 1
    jmp .L2411
.L2412:
    ; L4361: msg_buf[p] = '\0';
    mov rax, [rbp - 160]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4362: consola.escribir(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_consola_escribir
    ; L4363: consola.escribir("\n");
    lea rdi, [rel str_695]
    call rt_consola_escribir
    jmp .L2402
.L2403:
.L2402:
    ; L4364: vi += 1;
    add qword [rbp - 144], 1
    jmp .L2400
.L2401:
    jmp .L2398
.L2399:
.L2398:
    ; L4366: emisor_asm.poner_pos(fn_ini);
    mov rdi, r12
    call hu_m4_poner_pos
    ; L4367: variable oi: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L4368: mientras oi < num_ir:
.L2414:
    mov rax, [rbp - 168]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2415
    ; L4369: si ir_vivo[oi] == 1:
    mov rax, [rbp - 168]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2417
    ; L4370: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 176], rax
    ; L4371: mientras p < ir_len[oi]:
.L2418:
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 168]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2419
    ; L4372: em_carac(buf_ir[ir_ini[oi] + p]);
    mov rax, [rbp - 168]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 176]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    ; L4373: p += 1;
    add qword [rbp - 176], 1
    jmp .L2418
.L2419:
    ; L4374: em_nl();
    call hu_em_nl
    jmp .L2416
.L2417:
.L2416:
    ; L4375: oi += 1;
    add qword [rbp - 168], 1
    jmp .L2414
.L2415:
    ; L4376: em_nl();
    call hu_em_nl
.Lret_2275:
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
    sub rsp, 144
    mov r12, rdi
    ; L4379: variable fn_ini_asm: ent64 = emisor_asm.pos();
    call hu_m4_pos
    mov r13, rax
    ; L4380: cur_mod = func_mod[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4381: idx_tok = func_tok_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L4382: avanzar();
    call hu_avanzar
    ; L4383: variable rec_s: ent64 = func_rec_est[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L4384: variable f_ini: ent64 = func_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4385: variable f_len: ent64 = func_len[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4386: si rec_s == -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2422
    ; L4387: avanzar();
    call hu_avanzar
    jmp .L2421
.L2422:
.L2421:
    ; L4389: fun_tipo = func_rtipo[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    ; L4390: num_loc = 0;
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    ; L4391: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4392: tam_pila = 0;
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    ; L4393: regs_usados = 0;
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    ; L4394: ult_linea_asm = 0;
    mov rax, 0
    mov qword [rel glob_ult_linea_asm], rax
    ; L4395: func_etq = nueva_etq();
    call hu_nueva_etq
    mov qword [rel glob_func_etq], rax
    ; L4398: variable est_pila: ent64 = preescanear_funcion(func_tok_ini[f_idx], func_tok_fin[f_idx]);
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
    ; L4399: variable n_regs_pres: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4400: variable usa_rbp: ent64 = 1;
    mov rax, 1
    mov [rbp - 32], rax
    ; L4401: variable reg_max_f: ent64 = 6;
    mov rax, 6
    mov [rbp - 40], rax
    ; L4402: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2424
    ; L4403: reg_max_f = 4;
    mov rax, 4
    mov qword [rbp - 40], rax
    jmp .L2423
.L2424:
.L2423:
    ; L4404: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2426
    ; L4405: n_regs_pres = est_regs_usados;
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    ; L4406: si est_pila == 0 && func_npar[f_idx] <= reg_max_f:
    mov rax, [rbp - 16]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2429
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, [rbp - 40]
    setle al
    movzx rax, al
.L2429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2428
    ; L4407: usa_rbp = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2427
.L2428:
.L2427:
    jmp .L2425
.L2426:
.L2425:
    ; L4410: variable total_pushes: ent64 = usa_rbp + n_regs_pres;
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 48], rax
    ; L4411: variable pila_sub: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4412: si est_pila > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2431
    ; L4413: pila_sub = ((est_pila + 15) / 16) * 16;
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
    ; L4414: si (total_pushes % 2) == 0:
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
    jne .L2433
    ; L4415: pila_sub += 8;
    add qword [rbp - 56], 8
    jmp .L2432
.L2433:
.L2432:
    jmp .L2430
.L2431:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2435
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
.L2435:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2434
    ; L4417: pila_sub = 8;
    mov rax, 8
    mov qword [rbp - 56], rax
    jmp .L2430
.L2434:
.L2430:
    ; L4419: em_texto("global ");
    lea rdi, [rel str_696]
    call hu_em_texto
    ; L4420: si rec_s >= 0:
    cmp r14, 0
    jl .L2437
    ; L4421: em_texto("hu_");
    lea rdi, [rel str_697]
    call hu_em_texto
    ; L4422: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4423: em_texto("__");
    lea rdi, [rel str_698]
    call hu_em_texto
    ; L4424: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2436
.L2437:
    ; L4426: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2436:
    ; L4427: em_nl();
    call hu_em_nl
    ; L4428: si rec_s >= 0:
    cmp r14, 0
    jl .L2439
    ; L4429: em_texto("hu_");
    lea rdi, [rel str_699]
    call hu_em_texto
    ; L4430: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4431: em_texto("__");
    lea rdi, [rel str_700]
    call hu_em_texto
    ; L4432: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2438
.L2439:
    ; L4434: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2438:
    ; L4435: em_texto(":\n");
    lea rdi, [rel str_701]
    call hu_em_texto
    ; L4436: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2441
    ; L4437: em_texto("    push rbp\n");
    lea rdi, [rel str_702]
    call hu_em_texto
    jmp .L2440
.L2441:
.L2440:
    ; L4438: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2443
    ; L4439: em_texto("    push r12\n");
    lea rdi, [rel str_703]
    call hu_em_texto
    jmp .L2442
.L2443:
.L2442:
    ; L4440: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2445
    ; L4441: em_texto("    push r13\n");
    lea rdi, [rel str_704]
    call hu_em_texto
    jmp .L2444
.L2445:
.L2444:
    ; L4442: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2447
    ; L4443: em_texto("    push r14\n");
    lea rdi, [rel str_705]
    call hu_em_texto
    jmp .L2446
.L2447:
.L2446:
    ; L4444: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2449
    ; L4445: em_texto("    push r15\n");
    lea rdi, [rel str_706]
    call hu_em_texto
    jmp .L2448
.L2449:
.L2448:
    ; L4446: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2451
    ; L4447: em_texto("    mov rbp, rsp\n");
    lea rdi, [rel str_707]
    call hu_em_texto
    jmp .L2450
.L2451:
.L2450:
    ; L4448: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2453
    ; L4449: em_texto("    sub rsp, ");
    lea rdi, [rel str_708]
    call hu_em_texto
    ; L4450: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4451: em_nl();
    call hu_em_nl
    jmp .L2452
.L2453:
.L2452:
    ; L4453: variable p_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4454: si rec_s >= 0:
    cmp r14, 0
    jl .L2455
    ; L4455: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4456: esperar_nombre();
    call hu_esperar_nombre
    ; L4457: variable r_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4458: variable r_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L4459: avanzar();
    call hu_avanzar
    ; L4460: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4461: saltar_tipo();
    call hu_saltar_tipo
    ; L4462: variable r_off: ent64 = agregar_local_tam(r_ini, r_len, 8, 0);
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
    ; L4463: variable r_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 96], rax
    ; L4464: si loc_reg[r_loc_i] > 0:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2457
    ; L4465: em_texto("    mov ");
    lea rdi, [rel str_709]
    call hu_em_texto
    ; L4466: em_reg(loc_reg[r_loc_i]);
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4467: em_texto(", ");
    lea rdi, [rel str_710]
    call hu_em_texto
    jmp .L2456
.L2457:
    ; L4469: em_texto("    mov [rbp - ");
    lea rdi, [rel str_711]
    call hu_em_texto
    ; L4470: em_ent(r_off);
    mov rdi, [rbp - 88]
    call hu_em_ent
    ; L4471: em_texto("], ");
    lea rdi, [rel str_712]
    call hu_em_texto
.L2456:
    ; L4472: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2459
    ; L4473: em_texto("rcx\n");
    lea rdi, [rel str_713]
    call hu_em_texto
    jmp .L2458
.L2459:
    ; L4475: em_texto("rdi\n");
    lea rdi, [rel str_714]
    call hu_em_texto
.L2458:
    ; L4476: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4477: avanzar();
    call hu_avanzar
    ; L4478: p_idx = 1;
    mov rax, 1
    mov qword [rbp - 64], rax
    jmp .L2454
.L2455:
.L2454:
    ; L4480: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4481: mientras tt() != 53 && tt() != 0:
.L2460:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2462
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2462:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2461
    ; L4482: esperar_nombre();
    call hu_esperar_nombre
    ; L4483: variable p_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4484: variable p_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4485: avanzar();
    call hu_avanzar
    ; L4486: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4487: saltar_tipo();
    call hu_saltar_tipo
    ; L4488: variable p_off: ent64 = agregar_local_tam(p_ini, p_len, 8, 0);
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
    ; L4489: variable p_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 128], rax
    ; L4490: si p_idx >= reg_max_f:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 40]
    jl .L2464
    ; L4491: variable off_arg: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4492: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2466
    ; L4493: off_arg = (6 + n_regs_pres + (p_idx - 4)) * 8;
    mov rax, 6
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 4
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
    jmp .L2465
.L2466:
    ; L4495: off_arg = (2 + n_regs_pres + (p_idx - 6)) * 8;
    mov rax, 2
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 6
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
.L2465:
    ; L4496: em_texto("    mov rax, [rbp + ");
    lea rdi, [rel str_715]
    call hu_em_texto
    ; L4497: em_ent(off_arg);
    mov rdi, [rbp - 136]
    call hu_em_ent
    ; L4498: em_texto("]\n");
    lea rdi, [rel str_716]
    call hu_em_texto
    ; L4499: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2468
    ; L4500: em_texto("    mov ");
    lea rdi, [rel str_717]
    call hu_em_texto
    ; L4501: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4502: em_texto(", rax\n");
    lea rdi, [rel str_718]
    call hu_em_texto
    jmp .L2467
.L2468:
    ; L4504: em_texto("    mov [rbp - ");
    lea rdi, [rel str_719]
    call hu_em_texto
    ; L4505: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4506: em_texto("], rax\n");
    lea rdi, [rel str_720]
    call hu_em_texto
.L2467:
    jmp .L2463
.L2464:
    ; L4508: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2470
    ; L4509: em_texto("    mov ");
    lea rdi, [rel str_721]
    call hu_em_texto
    ; L4510: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4511: em_texto(", ");
    lea rdi, [rel str_722]
    call hu_em_texto
    jmp .L2469
.L2470:
    ; L4513: em_texto("    mov [rbp - ");
    lea rdi, [rel str_723]
    call hu_em_texto
    ; L4514: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4515: em_texto("], ");
    lea rdi, [rel str_724]
    call hu_em_texto
.L2469:
    ; L4516: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2472
    ; L4517: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2474
    ; L4518: em_texto("rcx\n");
    lea rdi, [rel str_725]
    call hu_em_texto
    jmp .L2473
.L2474:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2475
    ; L4520: em_texto("rdx\n");
    lea rdi, [rel str_726]
    call hu_em_texto
    jmp .L2473
.L2475:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2476
    ; L4522: em_texto("r8\n");
    lea rdi, [rel str_727]
    call hu_em_texto
    jmp .L2473
.L2476:
    ; L4524: em_texto("r9\n");
    lea rdi, [rel str_728]
    call hu_em_texto
.L2473:
    jmp .L2471
.L2472:
    ; L4526: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2478
    ; L4527: em_texto("rdi\n");
    lea rdi, [rel str_729]
    call hu_em_texto
    jmp .L2477
.L2478:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2479
    ; L4529: em_texto("rsi\n");
    lea rdi, [rel str_730]
    call hu_em_texto
    jmp .L2477
.L2479:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2480
    ; L4531: em_texto("rdx\n");
    lea rdi, [rel str_731]
    call hu_em_texto
    jmp .L2477
.L2480:
    mov rax, [rbp - 64]
    cmp rax, 3
    jne .L2481
    ; L4533: em_texto("rcx\n");
    lea rdi, [rel str_732]
    call hu_em_texto
    jmp .L2477
.L2481:
    mov rax, [rbp - 64]
    cmp rax, 4
    jne .L2482
    ; L4535: em_texto("r8\n");
    lea rdi, [rel str_733]
    call hu_em_texto
    jmp .L2477
.L2482:
    ; L4537: em_texto("r9\n");
    lea rdi, [rel str_734]
    call hu_em_texto
.L2477:
.L2471:
.L2463:
    ; L4538: p_idx += 1;
    add qword [rbp - 64], 1
    ; L4539: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L2484
    ; L4540: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L2483
.L2484:
.L2483:
    jmp .L2460
.L2461:
    ; L4541: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4543: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L2486
    ; L4544: avanzar();
    call hu_avanzar
    ; L4545: saltar_tipo();
    call hu_saltar_tipo
    jmp .L2485
.L2486:
.L2485:
    ; L4546: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4547: parse_bloque();
    call hu_parse_bloque
    ; L4549: em_texto(".Lret_");
    lea rdi, [rel str_735]
    call hu_em_texto
    ; L4550: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L4551: em_texto(":\n");
    lea rdi, [rel str_736]
    call hu_em_texto
    ; L4552: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2488
    ; L4553: em_texto("    add rsp, ");
    lea rdi, [rel str_737]
    call hu_em_texto
    ; L4554: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4555: em_nl();
    call hu_em_nl
    jmp .L2487
.L2488:
.L2487:
    ; L4556: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2490
    ; L4557: em_texto("    pop r15\n");
    lea rdi, [rel str_738]
    call hu_em_texto
    jmp .L2489
.L2490:
.L2489:
    ; L4558: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2492
    ; L4559: em_texto("    pop r14\n");
    lea rdi, [rel str_739]
    call hu_em_texto
    jmp .L2491
.L2492:
.L2491:
    ; L4560: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2494
    ; L4561: em_texto("    pop r13\n");
    lea rdi, [rel str_740]
    call hu_em_texto
    jmp .L2493
.L2494:
.L2493:
    ; L4562: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2496
    ; L4563: em_texto("    pop r12\n");
    lea rdi, [rel str_741]
    call hu_em_texto
    jmp .L2495
.L2496:
.L2495:
    ; L4564: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2498
    ; L4565: em_texto("    pop rbp\n");
    lea rdi, [rel str_742]
    call hu_em_texto
    jmp .L2497
.L2498:
.L2497:
    ; L4566: em_texto("    ret\n\n");
    lea rdi, [rel str_743]
    call hu_em_texto
    ; L4567: optimizar_funcion_ir(fn_ini_asm);
    mov rdi, r13
    call hu_optimizar_funcion_ir
    ; L4568: cur_mod = 0;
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
    ; L4572: si usa_pot_ent == 1:
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2501
    ; L4573: em_texto("rt_mate_potencia_ent:\n    mov rdx, rax\n    mov rax, 1\n    test rcx, rcx\n    js .neg_pe
    lea rdi, [rel str_744]
    call hu_em_texto
    jmp .L2500
.L2501:
.L2500:
    ; L4574: si usa_pot == 1:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2503
    ; L4575: em_texto("rt_mate_potencia:\n    sub rsp, 40\n    xor ecx, ecx\n    xorpd xmm2, xmm2\n    ucomisd xm
    lea rdi, [rel str_745]
    call hu_em_texto
    jmp .L2502
.L2503:
.L2502:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    ; L4578: si (usa_mem & 9) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2506
    ; L4579: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2508
    ; L4580: em_texto("extern VirtualAlloc\nrt_mem_pide:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    s
    lea rdi, [rel str_746]
    call hu_em_texto
    jmp .L2507
.L2508:
    ; L4582: em_texto("rt_mem_pide:\n    push rdi\n    push rsi\n    mov rsi, rax\n    xor edi, edi\n    mov edx,
    lea rdi, [rel str_747]
    call hu_em_texto
.L2507:
    jmp .L2505
.L2506:
.L2505:
    ; L4583: si (usa_mem & 20) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2510
    ; L4584: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2512
    ; L4585: em_texto("extern VirtualFree\nrt_mem_suelta:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    
    lea rdi, [rel str_748]
    call hu_em_texto
    jmp .L2511
.L2512:
    ; L4587: em_texto("rt_mem_suelta:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov ea
    lea rdi, [rel str_749]
    call hu_em_texto
.L2511:
    jmp .L2509
.L2510:
.L2509:
    ; L4588: si (usa_mem & 1) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2514
    ; L4589: em_texto("rt_mem_creaarena:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_ca\n    add r
    lea rdi, [rel str_750]
    call hu_em_texto
    jmp .L2513
.L2514:
.L2513:
    ; L4590: si (usa_mem & 2) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2516
    ; L4591: em_texto("rt_mem_damebytes:\n    test rax, rax\n    jz .fin_db\n    mov rdx, [rax]\n    mov r8, [rax
    lea rdi, [rel str_751]
    call hu_em_texto
    jmp .L2515
.L2516:
.L2515:
    ; L4592: si (usa_mem & 4) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2518
    ; L4593: em_texto("rt_mem_terminaarena:\n    test rax, rax\n    jz .fin_ta\n    mov rcx, [rax + 8]\n    jmp r
    lea rdi, [rel str_752]
    call hu_em_texto
    jmp .L2517
.L2518:
.L2517:
    ; L4594: si (usa_mem & 8) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2520
    ; L4595: em_texto("rt_mem_damebloque:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_dq\n    add 
    lea rdi, [rel str_753]
    call hu_em_texto
    jmp .L2519
.L2520:
.L2519:
    ; L4596: si (usa_mem & 16) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2522
    ; L4597: em_texto("rt_mem_adiosbloque:\n    test rax, rax\n    jz .fin_ab\n    sub rax, 16\n    mov rcx, [rax
    lea rdi, [rel str_754]
    call hu_em_texto
    jmp .L2521
.L2522:
.L2521:
    ; L4598: si (usa_mem & 24) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2524
    ; L4599: em_texto("section .bss\n    alignb 8\n    rt_libres: resq 8\n    rt_trozo_pos: resq 1\n    rt_trozo_
    lea rdi, [rel str_755]
    call hu_em_texto
    jmp .L2523
.L2524:
.L2523:
    ; L4600: si (usa_mem & 32) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2526
    ; L4601: em_texto("rt_mem_copialoya:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov
    lea rdi, [rel str_756]
    call hu_em_texto
    jmp .L2525
.L2526:
.L2525:
    ; L4602: si (usa_mem & 64) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2528
    ; L4603: em_texto("rt_mem_llenaloya:\n    push rdi\n    mov rdi, rax\n    mov rax, rcx\n    mov rcx, rdx\n   
    lea rdi, [rel str_757]
    call hu_em_texto
    jmp .L2527
.L2528:
.L2527:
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
    ; L4606: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2531
    ; L4607: variable usa_win_out: ent64 = 0;
    mov r12, 0
    ; L4608: variable usa_win_in: ent64 = 0;
    mov r13, 0
    ; L4609: si usa_esc == 1 || usa_esc_ent == 1 || usa_esc_nat == 1 || usa_esc_real == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2534
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2534:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2535
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2535:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2536
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2533
    ; L4610: usa_win_out = 1;
    mov rax, 1
    mov r12, rax
    ; L4611: em_texto("extern SetConsoleOutputCP\n");
    lea rdi, [rel str_758]
    call hu_em_texto
    jmp .L2532
.L2533:
.L2532:
    ; L4612: si usa_llin == 1 || usa_lcar == 1 || usa_lent == 1 || usa_lreal == 1 || usa_tecla == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2539
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2539:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2540
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2540:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2541
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2541:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2542
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2542:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2538
    ; L4613: usa_win_in = 1;
    mov rax, 1
    mov r13, rax
    ; L4614: em_texto("extern SetConsoleCP\n");
    lea rdi, [rel str_759]
    call hu_em_texto
    jmp .L2537
.L2538:
.L2537:
    ; L4615: em_texto("global mainCRTStartup\nmainCRTStartup:\n    sub rsp, 40\n");
    lea rdi, [rel str_760]
    call hu_em_texto
    ; L4616: si usa_win_out == 1:
    cmp r12, 1
    jne .L2544
    ; L4617: em_texto("    mov ecx, 65001\n    call SetConsoleOutputCP\n");
    lea rdi, [rel str_761]
    call hu_em_texto
    jmp .L2543
.L2544:
.L2543:
    ; L4618: si usa_win_in == 1:
    cmp r13, 1
    jne .L2546
    ; L4619: em_texto("    mov ecx, 65001\n    call SetConsoleCP\n");
    lea rdi, [rel str_762]
    call hu_em_texto
    jmp .L2545
.L2546:
.L2545:
    ; L4620: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2548
    ; L4621: em_texto("    call rt_init_args_win\n");
    lea rdi, [rel str_763]
    call hu_em_texto
    jmp .L2547
.L2548:
.L2547:
    ; L4622: em_texto("    call hu_principal\n    mov ecx, eax\n    call ExitProcess\n\n");
    lea rdi, [rel str_764]
    call hu_em_texto
    jmp .L2530
.L2531:
    ; L4624: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2550
    ; L4625: em_texto("global _start\n_start:\n    mov rax, [rsp]\n    mov [rel rt_argc], rax\n    lea rax, [rsp 
    lea rdi, [rel str_765]
    call hu_em_texto
    ; L4626: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2552
    ; L4627: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_766]
    call hu_em_texto
    jmp .L2551
.L2552:
.L2551:
    ; L4628: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_767]
    call hu_em_texto
    jmp .L2549
.L2550:
    ; L4630: em_texto("global _start\n_start:\n    call hu_principal\n");
    lea rdi, [rel str_768]
    call hu_em_texto
    ; L4631: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2554
    ; L4632: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_769]
    call hu_em_texto
    jmp .L2553
.L2554:
.L2553:
    ; L4633: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_770]
    call hu_em_texto
.L2549:
.L2530:
    ; L4635: emitir_runtime_mate();
    call hu_emitir_runtime_mate
    ; L4636: emitir_runtime_memoria();
    call hu_emitir_runtime_memoria
    ; L4638: si usa_esc == 1 || usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2557
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2556
    ; L4639: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2559
    ; L4640: em_texto("rt_consola_escribir:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n 
    lea rdi, [rel str_771]
    call hu_em_texto
    jmp .L2558
.L2559:
    ; L4642: em_texto("rt_consola_escribir:\n    xor rdx, rdx\n.ll:\n    cmp byte [rdi + rdx], 0\n    je .el\n   
    lea rdi, [rel str_772]
    call hu_em_texto
.L2558:
    jmp .L2555
.L2556:
.L2555:
    ; L4644: si usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2561
    ; L4645: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2563
    ; L4646: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_773]
    call hu_em_texto
    jmp .L2562
.L2563:
    ; L4648: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_774]
    call hu_em_texto
.L2562:
    jmp .L2560
.L2561:
.L2560:
    ; L4650: si usa_esc_nat == 1:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2565
    ; L4651: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2567
    ; L4652: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_775]
    call hu_em_texto
    jmp .L2566
.L2567:
    ; L4654: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_776]
    call hu_em_texto
.L2566:
    jmp .L2564
.L2565:
.L2564:
    ; L4656: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2569
    ; L4657: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2571
    ; L4658: em_texto("rt_init_args_win:\n    push rbx\n    push r12\n    sub rsp, 40\n    call GetCommandLineA\n
    lea rdi, [rel str_777]
    call hu_em_texto
    ; L4659: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_778]
    call hu_em_texto
    jmp .L2570
.L2571:
    ; L4661: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_779]
    call hu_em_texto
.L2570:
    jmp .L2568
.L2569:
.L2568:
    ; L4663: si usa_arch_leelo == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2573
    ; L4664: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2575
    ; L4665: em_texto("rt_arch_leelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n    cal
    lea rdi, [rel str_780]
    call hu_em_texto
    jmp .L2574
.L2575:
    ; L4667: em_texto("rt_arch_leelo:\n    push rbx\n    mov rax, 2\n    xor rsi, rsi\n    xor rdx, rdx\n    sysc
    lea rdi, [rel str_781]
    call hu_em_texto
.L2574:
    jmp .L2572
.L2573:
.L2572:
    ; L4669: si usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2577
    ; L4670: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2579
    ; L4671: em_texto("rt_arch_escribelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n   
    lea rdi, [rel str_782]
    call hu_em_texto
    jmp .L2578
.L2579:
    ; L4673: em_texto("rt_arch_escribelo:\n    push rbx\n    push r12\n    mov r12, rsi\n    mov rax, 2\n    mov 
    lea rdi, [rel str_783]
    call hu_em_texto
.L2578:
    jmp .L2576
.L2577:
.L2576:
    ; L4675: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2581
    ; L4676: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2583
    ; L4677: em_texto("extern GetFileType\nextern PeekNamedPipe\nextern GetNumberOfConsoleInputEvents\nextern Rea
    lea rdi, [rel str_784]
    call hu_em_texto
    jmp .L2582
.L2583:
    ; L4679: em_texto("rt_consola_tecla:\n    cmp qword [rel rt_tty_estado], 0\n    jne .listo_tl\n    call rt_tt
    lea rdi, [rel str_785]
    call hu_em_texto
.L2582:
    jmp .L2580
.L2581:
.L2580:
    ; L4681: si usa_dormir == 1:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2585
    ; L4682: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2587
    ; L4683: em_texto("extern Sleep\nrt_sis_dormir_ms:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub
    lea rdi, [rel str_786]
    call hu_em_texto
    jmp .L2586
.L2587:
    ; L4685: em_texto("rt_sis_dormir_ms:\n    test rdi, rdi\n    jle .fin_dl\n    mov rax, rdi\n    xor rdx, rdx
    lea rdi, [rel str_787]
    call hu_em_texto
.L2586:
    jmp .L2584
.L2585:
.L2584:
    ; L4687: si usa_quees == 1:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2589
    ; L4688: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2591
    ; L4689: em_texto("extern GetEnvironmentVariableA\nrt_sis_quees:\n    push rbp\n    mov rbp, rsp\n    push rb
    lea rdi, [rel str_788]
    call hu_em_texto
    jmp .L2590
.L2591:
    ; L4691: em_texto("rt_sis_quees:\n    mov rax, [rel rt_argc]\n    mov rsi, [rel rt_argv]\n    lea rsi, [rsi +
    lea rdi, [rel str_789]
    call hu_em_texto
.L2590:
    jmp .L2588
.L2589:
.L2588:
    ; L4693: si usa_term == 1:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2593
    ; L4694: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2595
    ; L4695: em_texto("rt_sis_terminalo:\n    and rsp, -16\n    sub rsp, 32\n    call ExitProcess\n\n");
    lea rdi, [rel str_790]
    call hu_em_texto
    jmp .L2594
.L2595:
    ; L4697: em_texto("rt_sis_terminalo:\n");
    lea rdi, [rel str_791]
    call hu_em_texto
    ; L4698: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2597
    ; L4699: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_792]
    call hu_em_texto
    jmp .L2596
.L2597:
.L2596:
    ; L4700: em_texto("    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_793]
    call hu_em_texto
.L2594:
    jmp .L2592
.L2593:
.L2592:
    ; L4702: si usa_esc_real == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2599
    ; L4703: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2601
    ; L4704: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_794]
    call hu_em_texto
    jmp .L2600
.L2601:
    ; L4706: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_795]
    call hu_em_texto
.L2600:
    jmp .L2598
.L2599:
.L2598:
    ; L4708: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2603
    ; L4709: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2605
    ; L4710: em_texto("rt_consola_leer_linea:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_796]
    call hu_em_texto
    jmp .L2604
.L2605:
    ; L4713: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2607
    ; L4714: em_texto("rt_consola_leer_linea:\n    call rt_tty_restaurar\n    jmp rt_consola_leer_linea_i\n\nrt_c
    lea rdi, [rel str_797]
    call hu_em_texto
    jmp .L2606
.L2607:
    ; L4716: em_texto("rt_consola_leer_linea:\n");
    lea rdi, [rel str_798]
    call hu_em_texto
.L2606:
    ; L4717: em_texto("    push rbx\n    push r12\n    sub rsp, 16\n    mov rbx, [rel rt_pos_in]\n    cmp rbx, 76
    lea rdi, [rel str_799]
    call hu_em_texto
.L2604:
    jmp .L2602
.L2603:
.L2602:
    ; L4719: si usa_lcar == 1:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2609
    ; L4720: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2611
    ; L4721: em_texto("rt_consola_leer_carac:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_800]
    call hu_em_texto
    jmp .L2610
.L2611:
    ; L4723: em_texto("rt_consola_leer_carac:\n");
    lea rdi, [rel str_801]
    call hu_em_texto
    ; L4724: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2613
    ; L4725: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_802]
    call hu_em_texto
    jmp .L2612
.L2613:
.L2612:
    ; L4726: em_texto("    sub rsp, 16\n    xor rax, rax\n    xor rdi, rdi\n    mov rsi, rsp\n    mov rdx, 1\n   
    lea rdi, [rel str_803]
    call hu_em_texto
.L2610:
    jmp .L2608
.L2609:
.L2608:
    ; L4728: si usa_lent == 1:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2615
    ; L4729: em_texto("rt_consola_leer_ent:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n 
    lea rdi, [rel str_804]
    call hu_em_texto
    jmp .L2614
.L2615:
.L2614:
    ; L4730: si usa_lreal == 1:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2617
    ; L4731: em_texto("rt_consola_leer_real:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n
    lea rdi, [rel str_805]
    call hu_em_texto
    jmp .L2616
.L2617:
.L2616:
    ; L4733: si usa_esc_real == 1 || usa_lreal == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2620
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2620:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2619
    ; L4734: em_texto("\nsection .rodata\n    align 16\n    rt_f_neg_mask: dq 0x8000000000000000, 0\n    rt_f_1e6
    lea rdi, [rel str_806]
    call hu_em_texto
    jmp .L2618
.L2619:
.L2618:
    ; L4736: si num_cte > 0:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2622
    ; L4737: em_texto("\nsection .rodata\n    align 8\n");
    lea rdi, [rel str_807]
    call hu_em_texto
    ; L4738: variable c: ent64 = 0;
    mov r14, 0
    ; L4739: mientras c < num_cte:
.L2623:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2624
    ; L4740: em_texto("    flt_");
    lea rdi, [rel str_808]
    call hu_em_texto
    ; L4741: em_ent(c);
    mov rdi, r14
    call hu_em_ent
    ; L4742: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2626
    ; L4743: em_texto(": dd ");
    lea rdi, [rel str_809]
    call hu_em_texto
    jmp .L2625
.L2626:
    ; L4745: em_texto(": dq ");
    lea rdi, [rel str_810]
    call hu_em_texto
.L2625:
    ; L4746: si cte_len[c] > 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2628
    ; L4747: em_rango(cte_ini[c], cte_len[c]);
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
    jmp .L2627
.L2628:
    ; L4749: em_ent(cte_val[c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4750: em_texto(".0");
    lea rdi, [rel str_811]
    call hu_em_texto
.L2627:
    ; L4751: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2630
    ; L4752: em_texto(", 0");
    lea rdi, [rel str_812]
    call hu_em_texto
    jmp .L2629
.L2630:
.L2629:
    ; L4753: em_nl();
    call hu_em_nl
    ; L4754: c += 1;
    add r14, 1
    jmp .L2623
.L2624:
    jmp .L2621
.L2622:
.L2621:
    ; L4756: si num_cad > 0:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2632
    ; L4757: em_texto("\nsection .rodata\n");
    lea rdi, [rel str_813]
    call hu_em_texto
    ; L4758: variable i: ent64 = 0;
    mov r15, 0
    ; L4759: mientras i < num_cad:
.L2633:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2634
    ; L4760: em_texto("    str_");
    lea rdi, [rel str_814]
    call hu_em_texto
    ; L4761: em_ent(i);
    mov rdi, r15
    call hu_em_ent
    ; L4762: em_texto(": db ");
    lea rdi, [rel str_815]
    call hu_em_texto
    ; L4763: variable j: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4764: variable ini: ent64 = cad_ini[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L4765: variable len: ent64 = cad_len[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L4766: mientras j < len:
.L2635:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2636
    ; L4767: variable b: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L4768: si b == '\\' && (j + 1) < len:
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2639
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2639:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2638
    ; L4769: j += 1;
    add qword [rbp - 8], 1
    ; L4770: variable esc: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    ; L4771: si esc == 'n':
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2641
    ; L4772: em_ent(10);
    mov rdi, 10
    call hu_em_ent
    jmp .L2640
.L2641:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2642
    ; L4774: em_ent(9);
    mov rdi, 9
    call hu_em_ent
    jmp .L2640
.L2642:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2643
    ; L4776: em_ent(0);
    mov rdi, 0
    call hu_em_ent
    jmp .L2640
.L2643:
    ; L4778: em_ent(ent64(esc));
    movzx eax, byte [rbp - 40]
    mov rdi, rax
    call hu_em_ent
.L2640:
    jmp .L2637
.L2638:
    ; L4780: em_ent(ent64(b));
    movzx eax, byte [rbp - 32]
    mov rdi, rax
    call hu_em_ent
.L2637:
    ; L4781: em_texto(", ");
    lea rdi, [rel str_816]
    call hu_em_texto
    ; L4782: j += 1;
    add qword [rbp - 8], 1
    jmp .L2635
.L2636:
    ; L4783: em_texto("0\n");
    lea rdi, [rel str_817]
    call hu_em_texto
    ; L4784: i += 1;
    add r15, 1
    jmp .L2633
.L2634:
    jmp .L2631
.L2632:
.L2631:
    ; L4786: variable hay_data: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4787: variable hay_bss: ent64 = usa_sis_args + usa_arch_leelo + usa_arch_esc + usa_llin;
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
    ; L4788: variable g: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4789: mientras g < num_glob:
.L2644:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2645
    ; L4790: si glob_usada[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2647
    ; L4791: si glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2650
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2650:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2649
    ; L4792: hay_data = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2648
.L2649:
    ; L4794: hay_bss += 1;
    add qword [rbp - 56], 1
.L2648:
    jmp .L2646
.L2647:
.L2646:
    ; L4795: g += 1;
    add qword [rbp - 64], 1
    jmp .L2644
.L2645:
    ; L4797: si hay_data == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2652
    ; L4798: em_texto("\nsection .data\n");
    lea rdi, [rel str_818]
    call hu_em_texto
    ; L4799: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4800: mientras g < num_glob:
.L2653:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2654
    ; L4801: si glob_usada[g] == 1 && glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2657
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2657:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2658
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2658:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2656
    ; L4802: em_texto("    ");
    lea rdi, [rel str_819]
    call hu_em_texto
    ; L4803: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L4804: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2660
    ; L4805: em_texto(": dd ");
    lea rdi, [rel str_820]
    call hu_em_texto
    jmp .L2659
.L2660:
    ; L4807: em_texto(": dq ");
    lea rdi, [rel str_821]
    call hu_em_texto
.L2659:
    ; L4808: si es_flotante(glob_tipo[g]) == 0:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    jne .L2662
    ; L4809: em_ent(glob_val[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L2661
.L2662:
    ; L4811: si glob_fneg[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2664
    ; L4812: em_texto("-");
    lea rdi, [rel str_822]
    call hu_em_texto
    jmp .L2663
.L2664:
.L2663:
    ; L4813: variable ft: ent64 = glob_ftok[g];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4814: si ft == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2666
    ; L4815: em_texto("0.0");
    lea rdi, [rel str_823]
    call hu_em_texto
    jmp .L2665
.L2666:
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2667
    ; L4817: em_rango(tok_ini[ft], tok_len[ft]);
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
    jmp .L2665
.L2667:
    ; L4819: em_ent(tok_val[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4820: em_texto(".0");
    lea rdi, [rel str_824]
    call hu_em_texto
.L2665:
.L2661:
    ; L4821: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2669
    ; L4822: em_texto(", 0");
    lea rdi, [rel str_825]
    call hu_em_texto
    jmp .L2668
.L2669:
.L2668:
    ; L4823: em_nl();
    call hu_em_nl
    jmp .L2655
.L2656:
.L2655:
    ; L4824: g += 1;
    add qword [rbp - 64], 1
    jmp .L2653
.L2654:
    jmp .L2651
.L2652:
.L2651:
    ; L4826: si hay_bss > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2671
    ; L4827: em_texto("\nsection .bss\n");
    lea rdi, [rel str_826]
    call hu_em_texto
    ; L4828: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2673
    ; L4829: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2675
    ; L4830: em_texto("    rt_argc: resq 1\n    rt_argv: resq 64\n    rt_cmd_buf: resb 4096\n    rt_arg_vacio: re
    lea rdi, [rel str_827]
    call hu_em_texto
    jmp .L2674
.L2675:
    ; L4832: em_texto("    rt_argc: resq 1\n    rt_argv: resq 1\n    rt_arg_vacio: resb 1\n");
    lea rdi, [rel str_828]
    call hu_em_texto
.L2674:
    jmp .L2672
.L2673:
.L2672:
    ; L4833: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2677
    ; L4834: em_texto("    rt_buf_in: resb 8192\n    rt_pos_in: resq 1\n");
    lea rdi, [rel str_829]
    call hu_em_texto
    jmp .L2676
.L2677:
.L2676:
    ; L4835: si usa_arch_leelo == 1 || usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2680
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2680:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2679
    ; L4836: em_texto("    rt_buf_arch: resb 524288\n    rt_arch_io: resd 1\n");
    lea rdi, [rel str_830]
    call hu_em_texto
    jmp .L2678
.L2679:
.L2678:
    ; L4837: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4838: mientras g < num_glob:
.L2681:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2682
    ; L4839: si glob_usada[g] == 1 && (glob_es_arr[g] == 1 || glob_tipo[g] >= 100):
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2685
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2686
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2686:
    test rax, rax
    setne al
    movzx rax, al
.L2685:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2684
    ; L4840: em_texto("    alignb 8\n    ");
    lea rdi, [rel str_831]
    call hu_em_texto
    ; L4841: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L4842: em_texto(": resb ");
    lea rdi, [rel str_832]
    call hu_em_texto
    ; L4843: em_ent(glob_bytes[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4844: em_nl();
    call hu_em_nl
    jmp .L2683
.L2684:
.L2683:
    ; L4845: g += 1;
    add qword [rbp - 64], 1
    jmp .L2681
.L2682:
    jmp .L2670
.L2671:
.L2670:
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
    ; L4849: variable i: ent64 = 0;
    mov r12, 0
    ; L4850: mientras i < num_func:
.L2688:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2689
    ; L4851: si func_exp[i] == 1 || (func_mod[i] == 0 && rango_igual_cstr(func_ini[i], func_len[i], "principal"))
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2692
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2693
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
    lea rax, [rel str_833]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2693:
    test rax, rax
    setne al
    movzx rax, al
.L2692:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2694
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2694:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2691
    ; L4852: func_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2690
.L2691:
.L2690:
    ; L4853: i += 1;
    add r12, 1
    jmp .L2688
.L2689:
    ; L4855: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2696
    ; L4856: i = 0;
    mov rax, 0
    mov r12, rax
    ; L4857: mientras i < num_glob:
.L2697:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2698
    ; L4858: glob_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4859: i += 1;
    add r12, 1
    jmp .L2697
.L2698:
    ; L4860: retornar;
    jmp .Lret_2687
.L2696:
    ; L4863: variable cambio: ent64 = 1;
    mov r13, 1
    ; L4864: mientras cambio == 1:
.L2699:
    cmp r13, 1
    jne .L2700
    ; L4865: cambio = 0;
    mov rax, 0
    mov r13, rax
    ; L4866: variable fi: ent64 = 0;
    mov r14, 0
    ; L4867: mientras fi < num_func:
.L2701:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2702
    ; L4868: si func_usada[fi] == 1 && func_ext[fi] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2705
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2704
    ; L4869: cur_mod = func_mod[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4870: variable p: ent64 = func_tok_ini[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4871: variable fin_p: ent64 = func_tok_fin[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4872: mientras p < fin_p:
.L2706:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2707
    ; L4873: si tok_tipo[p] == 3:
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2709
    ; L4874: si (p + 2) < fin_p && tok_tipo[p + 1] == 59 && tok_tipo[p + 2] == 3:
    mov rax, r15
    add rax, 2
    cmp rax, [rbp - 8]
    setl al
    movzx rax, al
    test rax, rax
    jz .L2712
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2712:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2713
    mov rax, r15
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2711
    ; L4875: variable um: ent64 = buscar_umod(tok_ini[p], tok_len[p]);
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
    ; L4876: si um != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2715
    ; L4877: variable fm: ent64 = buscar_func_en_mod(um, tok_ini[p + 2], tok_len[p + 2]);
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
    ; L4878: si fm != -1 && func_usada[fm] == 0:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2718
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2718:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2717
    ; L4879: func_usada[fm] = 1;
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4880: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2716
.L2717:
.L2716:
    jmp .L2714
.L2715:
.L2714:
    jmp .L2710
.L2711:
.L2710:
    ; L4881: variable fj: ent64 = buscar_func(tok_ini[p], tok_len[p]);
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
    ; L4882: si fj != -1 && func_usada[fj] == 0:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2721
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2720
    ; L4883: func_usada[fj] = 1;
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4884: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2719
.L2720:
.L2719:
    ; L4885: si p > 0 && tok_tipo[p - 1] == 59 && tok_tipo[p + 1] == 52:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2724
    mov rax, r15
    sub rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2724:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2725
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2725:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2723
    ; L4886: variable mk: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4887: mientras mk < num_func:
.L2726:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2727
    ; L4888: si func_rec_est[mk] >= 0 && func_usada[mk] == 0 && rangos_iguales(func_ini[mk], func_len[mk], tok_in
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2730
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2730:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2731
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
.L2731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2729
    ; L4889: func_usada[mk] = 1;
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4890: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2728
.L2729:
.L2728:
    ; L4891: mk += 1;
    add qword [rbp - 40], 1
    jmp .L2726
.L2727:
    jmp .L2722
.L2723:
.L2722:
    ; L4892: variable gi: ent64 = buscar_global(tok_ini[p], tok_len[p]);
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
    ; L4893: si gi != -1 && glob_usada[gi] == 0:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2734
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2734:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2733
    ; L4894: glob_usada[gi] = 1;
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4895: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2732
.L2733:
.L2732:
    jmp .L2708
.L2709:
.L2708:
    ; L4896: p += 1;
    add r15, 1
    jmp .L2706
.L2707:
    jmp .L2703
.L2704:
.L2703:
    ; L4897: fi += 1;
    add r14, 1
    jmp .L2701
.L2702:
    jmp .L2699
.L2700:
    ; L4898: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
.Lret_2687:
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
    ; L4904: copia[0] = emisor_asm.pos();
    mov rax, 0
    push rax
    call hu_m4_pos
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4905: copia[1] = num_cad;
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4906: copia[2] = cont_etq;
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4907: copia[3] = usa_esc;
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4908: copia[4] = usa_esc_ent;
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4909: copia[5] = usa_sis_args;
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4910: copia[6] = usa_arch_leelo;
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4911: copia[7] = usa_arch_esc;
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4912: copia[8] = usa_tecla;
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4913: copia[9] = usa_dormir;
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4914: copia[10] = usa_quees;
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4915: copia[11] = usa_term;
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4916: copia[12] = usa_esc_real;
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4917: copia[13] = usa_lent;
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4918: copia[14] = usa_lreal;
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4919: copia[15] = usa_llin;
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4920: copia[16] = usa_lcar;
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4921: copia[17] = num_cte;
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4922: copia[18] = usa_esc_nat;
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4923: copia[19] = usa_pot;
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4924: copia[20] = usa_pot_ent;
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4925: copia[21] = usa_mem;
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4926: parse_funcion(f_idx);
    mov rdi, r12
    call hu_parse_funcion
    ; L4927: emisor_asm.poner_pos(copia[0]);
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rdi, [rcx]
    call hu_m4_poner_pos
    ; L4928: num_cad = copia[1];
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    ; L4929: cont_etq = copia[2];
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    ; L4930: usa_esc = copia[3];
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    ; L4931: usa_esc_ent = copia[4];
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    ; L4932: usa_sis_args = copia[5];
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    ; L4933: usa_arch_leelo = copia[6];
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4934: usa_arch_esc = copia[7];
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    ; L4935: usa_tecla = copia[8];
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    ; L4936: usa_dormir = copia[9];
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    ; L4937: usa_quees = copia[10];
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    ; L4938: usa_term = copia[11];
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    ; L4939: usa_esc_real = copia[12];
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    ; L4940: usa_lent = copia[13];
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    ; L4941: usa_lreal = copia[14];
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    ; L4942: usa_llin = copia[15];
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    ; L4943: usa_lcar = copia[16];
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    ; L4944: num_cte = copia[17];
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    ; L4945: usa_esc_nat = copia[18];
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    ; L4946: usa_pot = copia[19];
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    ; L4947: usa_pot_ent = copia[20];
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    ; L4948: usa_mem = copia[21];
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
    ; L4952: variable r: ent64 = tipo_de_token(tk);
    mov rdi, r12
    call hu_tipo_de_token
    mov r13, rax
    ; L4953: si r == -1 || tk == 32:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2739
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2739:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2738
    ; L4954: retornar 0;
    mov rax, 0
    jmp .Lret_2736
.L2738:
    ; L4955: retornar r;
    mov rax, r13
.Lret_2736:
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
    ; L4958: si tok_tipo[p] == 3:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2742
    ; L4959: variable ei: ent64 = buscar_enum(tok_ini[p], tok_len[p]);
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
    ; L4960: si ei != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2744
    ; L4961: retornar enum_base[ei];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_2740
.L2744:
    jmp .L2741
.L2742:
.L2741:
    ; L4962: retornar tipo_de_firma(tok_tipo[p]);
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_firma
.Lret_2740:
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
    sub rsp, 448
    ; L4965: emisor_asm.poner_pos(0);
    mov rdi, 0
    call hu_m4_poner_pos
    ; L4966: idx_tok = 0;
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    ; L4967: num_cad = 0;
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    ; L4968: num_glob = 0;
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    ; L4969: num_cglob = 0;
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    ; L4970: num_func = 0;
    mov rax, 0
    mov qword [rel glob_num_func], rax
    ; L4971: num_est = 0;
    mov rax, 0
    mov qword [rel glob_num_est], rax
    ; L4972: num_cam = 0;
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    ; L4973: num_enum = 0;
    mov rax, 0
    mov qword [rel glob_num_enum], rax
    ; L4974: num_eval = 0;
    mov rax, 0
    mov qword [rel glob_num_eval], rax
    ; L4975: cont_etq = 1;
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    ; L4976: usa_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    ; L4977: usa_esc_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    ; L4978: usa_sis_args = 0;
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    ; L4979: usa_arch_leelo = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4980: usa_arch_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    ; L4981: usa_tecla = 0;
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    ; L4982: usa_dormir = 0;
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    ; L4983: usa_quees = 0;
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    ; L4984: usa_term = 0;
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    ; L4985: usa_esc_real = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    ; L4986: usa_lent = 0;
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    ; L4987: usa_lreal = 0;
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    ; L4988: usa_llin = 0;
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    ; L4989: usa_lcar = 0;
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    ; L4990: num_cte = 0;
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    ; L4991: usa_esc_nat = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    ; L4992: usa_pot = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    ; L4993: usa_pot_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    ; L4994: usa_mem = 0;
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    ; L4995: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4996: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L4997: fun_tipo = 0;
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    ; L4998: cod_mods = 0;
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    ; L4999: prof_bucle = 0;
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    ; L5000: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5001: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5003: em_texto("; Generado por Xochiquetzal v0.6 (optimizador en .hu)\nbits 64\ndefault rel\n\n");
    lea rdi, [rel str_834]
    call hu_em_texto
    ; L5004: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2747
    ; L5005: em_texto("extern GetStdHandle\nextern WriteFile\nextern ReadFile\nextern GetCommandLineA\nextern Cre
    lea rdi, [rel str_835]
    call hu_em_texto
    jmp .L2746
.L2747:
.L2746:
    ; L5006: em_texto("section .text\n");
    lea rdi, [rel str_836]
    call hu_em_texto
    ; L5009: variable prox_exp: ent64 = 0;
    mov r12, 0
    ; L5010: mientras tt() != 0:
.L2748:
    call hu_tt
    cmp rax, 0
    je .L2749
    ; L5011: si tt() == 48:
    call hu_tt
    cmp rax, 48
    jne .L2751
    ; L5012: cur_mod = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L5013: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5014: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5015: avanzar();
    call hu_avanzar
    jmp .L2750
.L2751:
    call hu_tt
    cmp rax, 49
    jne .L2752
    ; L5017: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5018: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5019: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5020: avanzar();
    call hu_avanzar
    jmp .L2750
.L2752:
    call hu_tt
    cmp rax, 10
    jne .L2753
    ; L5022: avanzar();
    call hu_avanzar
    ; L5023: esperar(60);
    mov rdi, 60
    call hu_esperar
    ; L5024: si rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "tenoch"):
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
    lea rax, [rel str_837]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L2755
    ; L5025: avanzar();
    call hu_avanzar
    ; L5026: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L2757
    ; L5027: avanzar();
    call hu_avanzar
    ; L5028: variable mb: ent64 = bit_modulo(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L5029: si mb == 0:
    cmp r13, 0
    jne .L2759
    ; L5030: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rdi, [rel str_838]
    call hu_error_tok
    jmp .L2758
.L2759:
.L2758:
    ; L5031: si (cod_mods / mb) % 2 == 0:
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
    jne .L2761
    ; L5032: cod_mods += mb;
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2760
.L2761:
.L2760:
    ; L5033: avanzar();
    call hu_avanzar
    jmp .L2756
.L2757:
    ; L5035: cod_mods = 63;
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2756:
    jmp .L2754
.L2755:
    ; L5037: mientras tt() != 61 && tt() != 0:
.L2762:
    call hu_tt
    cmp rax, 61
    setne al
    movzx rax, al
    test rax, rax
    jz .L2764
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2764:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2763
    ; L5038: avanzar();
    call hu_avanzar
    jmp .L2762
.L2763:
.L2754:
    ; L5039: esperar(61);
    mov rdi, 61
    call hu_esperar
    ; L5040: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2750
.L2753:
    call hu_tt
    cmp rax, 15
    jne .L2765
    ; L5042: prox_pub = 1;
    mov rax, 1
    mov qword [rel glob_prox_pub], rax
    ; L5043: avanzar();
    call hu_avanzar
    jmp .L2750
.L2765:
    call hu_tt
    cmp rax, 16
    jne .L2766
    ; L5045: prox_exp = 1;
    mov rax, 1
    mov r12, rax
    ; L5046: avanzar();
    call hu_avanzar
    jmp .L2750
.L2766:
    call hu_tt
    cmp rax, 96
    jne .L2767
    ; L5048: avanzar();
    call hu_avanzar
    ; L5049: esperar_nombre();
    call hu_esperar_nombre
    ; L5050: variable en_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L5051: variable en_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L5052: si buscar_enum(en_ini, en_len) != -1:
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
    je .L2769
    ; L5053: error_tok("enumeración declarada dos veces");
    lea rdi, [rel str_839]
    call hu_error_tok
    jmp .L2768
.L2769:
.L2768:
    ; L5054: si num_enum >= 512:
    mov rax, [rel glob_num_enum]
    cmp rax, 512
    jl .L2771
    ; L5055: error_tok("demasiadas enumeraciones");
    lea rdi, [rel str_840]
    call hu_error_tok
    jmp .L2770
.L2771:
.L2770:
    ; L5056: avanzar();
    call hu_avanzar
    ; L5057: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5058: variable base_t: ent64 = 5;
    mov rax, 5
    mov [rbp - 8], rax
    ; L5059: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L2773
    ; L5060: saltar_tipo();
    call hu_saltar_tipo
    ; L5061: base_t = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rbp - 8], rax
    ; L5062: esperar(50);
    mov rdi, 50
    call hu_esperar
    jmp .L2772
.L2773:
.L2772:
    ; L5063: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5064: variable next_v: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L5065: mientras tt() != 2 && tt() != 0:
.L2774:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2776
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2776:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2775
    ; L5066: esperar_nombre();
    call hu_esperar_nombre
    ; L5067: variable vi_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L5068: variable vi_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L5069: avanzar();
    call hu_avanzar
    ; L5070: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2778
    ; L5071: avanzar();
    call hu_avanzar
    ; L5072: variable v_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L5073: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2780
    ; L5074: v_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 40], rax
    ; L5075: avanzar();
    call hu_avanzar
    jmp .L2779
.L2780:
.L2779:
    ; L5076: si tt() != 4:
    call hu_tt
    cmp rax, 4
    je .L2782
    ; L5077: error_tok("el valor de una variante debe ser un número entero");
    lea rdi, [rel str_841]
    call hu_error_tok
    jmp .L2781
.L2782:
.L2781:
    ; L5078: next_v = tok_val[idx_tok] * v_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 40]
    mov qword [rbp - 16], rax
    ; L5079: avanzar();
    call hu_avanzar
    jmp .L2777
.L2778:
.L2777:
    ; L5080: si num_eval >= 4096:
    mov rax, [rel glob_num_eval]
    cmp rax, 4096
    jl .L2784
    ; L5081: error_tok("demasiadas variantes de enumeración");
    lea rdi, [rel str_842]
    call hu_error_tok
    jmp .L2783
.L2784:
.L2783:
    ; L5082: eval_enum[num_eval] = num_enum;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rel glob_num_enum]
    pop rdx
    lea rcx, [rel glob_eval_enum]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5083: eval_ini[num_eval] = vi_ini;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_eval_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5084: eval_len[num_eval] = vi_len;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_eval_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5085: eval_val[num_eval] = next_v;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_eval_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5086: num_eval += 1;
    add qword [rel glob_num_eval], 1
    ; L5087: next_v += 1;
    add qword [rbp - 16], 1
    ; L5088: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2774
.L2775:
    ; L5089: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5090: enum_ini[num_enum] = en_ini;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_enum_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5091: enum_len[num_enum] = en_len;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_enum_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5092: enum_base[num_enum] = base_t;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_enum_base]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5093: num_enum += 1;
    add qword [rel glob_num_enum], 1
    ; L5094: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5095: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2750
.L2767:
    call hu_tt
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2786
    call hu_tt
    cmp rax, 100
    sete al
    movzx rax, al
.L2786:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2785
    ; L5097: variable e_modo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L5098: si tt() == 100:
    call hu_tt
    cmp rax, 100
    jne .L2788
    ; L5099: e_modo = 3;
    mov rax, 3
    mov qword [rbp - 48], rax
    jmp .L2787
.L2788:
.L2787:
    ; L5100: avanzar();
    call hu_avanzar
    ; L5101: si e_modo == 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L2790
    ; L5102: si tt() == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "fija"):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2793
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
    lea rax, [rel str_843]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2793:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2792
    ; L5103: e_modo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L5104: avanzar();
    call hu_avanzar
    jmp .L2791
.L2792:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2795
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
    lea rax, [rel str_844]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2795:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2794
    ; L5106: e_modo = 2;
    mov rax, 2
    mov qword [rbp - 48], rax
    ; L5107: avanzar();
    call hu_avanzar
    jmp .L2791
.L2794:
.L2791:
    jmp .L2789
.L2790:
.L2789:
    ; L5108: esperar_nombre();
    call hu_esperar_nombre
    ; L5109: variable e_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L5110: variable e_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L5111: si buscar_estructura(e_ini, e_len) != -1:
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
    je .L2797
    ; L5112: error_tok("estructura declarada dos veces");
    lea rdi, [rel str_845]
    call hu_error_tok
    jmp .L2796
.L2797:
.L2796:
    ; L5113: si num_est >= 1024:
    mov rax, [rel glob_num_est]
    cmp rax, 1024
    jl .L2799
    ; L5114: error_tok("demasiadas estructuras");
    lea rdi, [rel str_846]
    call hu_error_tok
    jmp .L2798
.L2799:
.L2798:
    ; L5115: avanzar();
    call hu_avanzar
    ; L5116: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5117: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5118: variable c_ini: ent64 = num_cam;
    mov rax, [rel glob_num_cam]
    mov [rbp - 72], rax
    ; L5119: variable c_num: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L5120: mientras tt() != 2 && tt() != 0:
.L2800:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2802
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2802:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2801
    ; L5121: esperar_nombre();
    call hu_esperar_nombre
    ; L5122: variable fn_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 88], rax
    ; L5123: variable fn_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L5124: avanzar();
    call hu_avanzar
    ; L5125: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5126: saltar_tipo();
    call hu_saltar_tipo
    ; L5127: variable bw: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L5128: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L2804
    ; L5129: avanzar();
    call hu_avanzar
    ; L5130: si tt() != 4 || tok_val[idx_tok] <= 0 || tok_val[idx_tok] > tam_tipo(tp_tipo) * 8:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2807
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setle al
    movzx rax, al
.L2807:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2808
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
.L2808:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2806
    ; L5131: error_tok("ancho de campo de bits inválido");
    lea rdi, [rel str_847]
    call hu_error_tok
    jmp .L2805
.L2806:
.L2805:
    ; L5132: bw = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 104], rax
    ; L5133: avanzar();
    call hu_avanzar
    jmp .L2803
.L2804:
.L2803:
    ; L5134: si num_cam >= 8192:
    mov rax, [rel glob_num_cam]
    cmp rax, 8192
    jl .L2810
    ; L5135: error_tok("demasiados campos de estructura");
    lea rdi, [rel str_848]
    call hu_error_tok
    jmp .L2809
.L2810:
.L2809:
    ; L5136: cam_ini[num_cam] = fn_ini;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 88]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5137: cam_len[num_cam] = fn_len;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 96]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5138: cam_tipo[num_cam] = tp_tipo;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5139: cam_apunta[num_cam] = tp_apunta;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5140: cam_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5141: cam_es_arr[num_cam] = tp_es_arr;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_cam_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5142: cam_count[num_cam] = tp_count;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_count]
    pop rdx
    lea rcx, [rel glob_cam_count]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5143: cam_bit_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5144: cam_bit_w[num_cam] = bw;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 104]
    pop rdx
    lea rcx, [rel glob_cam_bit_w]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5145: num_cam += 1;
    add qword [rel glob_num_cam], 1
    ; L5146: c_num += 1;
    add qword [rbp - 80], 1
    ; L5147: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2800
.L2801:
    ; L5148: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5149: variable max_al: ent64 = 1;
    mov rax, 1
    mov [rbp - 112], rax
    ; L5150: variable off_cur: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L5151: si e_modo == 3:
    mov rax, [rbp - 48]
    cmp rax, 3
    jne .L2812
    ; L5152: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L5153: mientras ci < c_num:
.L2813:
    mov rax, [rbp - 128]
    cmp rax, [rbp - 80]
    jge .L2814
    ; L5154: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 128]
    mov [rbp - 136], rax
    ; L5155: cam_off[idx_c] = 0;
    mov rax, [rbp - 136]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5156: variable tc_u: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 144], rax
    ; L5157: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2816
    ; L5158: tc_u = tc_u * cam_count[idx_c];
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
    jmp .L2815
.L2816:
.L2815:
    ; L5159: variable al_u: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 152], rax
    ; L5160: si al_u > max_al:
    mov rax, [rbp - 152]
    cmp rax, [rbp - 112]
    jle .L2818
    ; L5161: max_al = al_u;
    mov rax, [rbp - 152]
    mov qword [rbp - 112], rax
    jmp .L2817
.L2818:
.L2817:
    ; L5162: si tc_u > off_cur:
    mov rax, [rbp - 144]
    cmp rax, [rbp - 120]
    jle .L2820
    ; L5163: off_cur = tc_u;
    mov rax, [rbp - 144]
    mov qword [rbp - 120], rax
    jmp .L2819
.L2820:
.L2819:
    ; L5164: ci += 1;
    add qword [rbp - 128], 1
    jmp .L2813
.L2814:
    ; L5165: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L2811
.L2812:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2822
    mov rax, [rbp - 48]
    cmp rax, 1
    sete al
    movzx rax, al
.L2822:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2821
    ; L5167: variable bf_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L5168: variable bf_bits: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L5169: variable bf_utam: ent64 = 0;
    mov rax, 0
    mov [rbp - 176], rax
    ; L5170: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L5171: mientras ci < c_num:
.L2823:
    mov rax, [rbp - 184]
    cmp rax, [rbp - 80]
    jge .L2824
    ; L5172: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 184]
    mov [rbp - 192], rax
    ; L5173: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 200], rax
    ; L5174: si e_modo == 2:
    mov rax, [rbp - 48]
    cmp rax, 2
    jne .L2826
    ; L5175: al_c = 1;
    mov rax, 1
    mov qword [rbp - 200], rax
    jmp .L2825
.L2826:
.L2825:
    ; L5176: si al_c > max_al:
    mov rax, [rbp - 200]
    cmp rax, [rbp - 112]
    jle .L2828
    ; L5177: max_al = al_c;
    mov rax, [rbp - 200]
    mov qword [rbp - 112], rax
    jmp .L2827
.L2828:
.L2827:
    ; L5178: si cam_bit_w[idx_c] > 0:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2830
    ; L5179: variable ut: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 208], rax
    ; L5180: si bf_utam != ut || (bf_bits + cam_bit_w[idx_c]) > ut * 8:
    mov rax, [rbp - 176]
    cmp rax, [rbp - 208]
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2833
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
.L2833:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2832
    ; L5181: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2835
    ; L5182: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L2834
.L2835:
.L2834:
    ; L5183: bf_off = off_cur;
    mov rax, [rbp - 120]
    mov qword [rbp - 160], rax
    ; L5184: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5185: bf_utam = ut;
    mov rax, [rbp - 208]
    mov qword [rbp - 176], rax
    ; L5186: off_cur += ut;
    mov rax, [rbp - 208]
    add qword [rbp - 120], rax
    jmp .L2831
.L2832:
.L2831:
    ; L5187: cam_off[idx_c] = bf_off;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 160]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5188: cam_bit_off[idx_c] = bf_bits;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5189: bf_bits += cam_bit_w[idx_c];
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    add qword [rbp - 168], rax
    jmp .L2829
.L2830:
    ; L5191: bf_utam = 0;
    mov rax, 0
    mov qword [rbp - 176], rax
    ; L5192: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5193: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2837
    ; L5194: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L2836
.L2837:
.L2836:
    ; L5195: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5196: variable tc_s: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 216], rax
    ; L5197: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2839
    ; L5198: tc_s = tc_s * cam_count[idx_c];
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
    jmp .L2838
.L2839:
.L2838:
    ; L5199: off_cur += tc_s;
    mov rax, [rbp - 216]
    add qword [rbp - 120], rax
.L2829:
    ; L5200: ci += 1;
    add qword [rbp - 184], 1
    jmp .L2823
.L2824:
    ; L5201: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2841
    ; L5202: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L2840
.L2841:
.L2840:
    jmp .L2811
.L2821:
    ; L5204: variable p_al: ent64 = 8;
    mov rax, 8
    mov [rbp - 224], rax
    ; L5205: mientras p_al >= 1:
.L2842:
    mov rax, [rbp - 224]
    cmp rax, 1
    jl .L2843
    ; L5206: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 232], rax
    ; L5207: mientras ci < c_num:
.L2844:
    mov rax, [rbp - 232]
    cmp rax, [rbp - 80]
    jge .L2845
    ; L5208: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 232]
    mov [rbp - 240], rax
    ; L5209: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 248], rax
    ; L5210: si (p_al == 8 && al_c >= 8) || al_c == p_al:
    mov rax, [rbp - 224]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2848
    mov rax, [rbp - 248]
    cmp rax, 8
    setge al
    movzx rax, al
.L2848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2849
    mov rax, [rbp - 248]
    cmp rax, [rbp - 224]
    sete al
    movzx rax, al
.L2849:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2847
    ; L5211: si al_c > max_al:
    mov rax, [rbp - 248]
    cmp rax, [rbp - 112]
    jle .L2851
    ; L5212: max_al = al_c;
    mov rax, [rbp - 248]
    mov qword [rbp - 112], rax
    jmp .L2850
.L2851:
.L2850:
    ; L5213: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 248]
    sub rax, 1
    mov rcx, [rbp - 248]
    cqo
    idiv rcx
    imul rax, [rbp - 248]
    mov qword [rbp - 120], rax
    ; L5214: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 240]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5215: variable tc_r: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 256], rax
    ; L5216: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2853
    ; L5217: tc_r = tc_r * cam_count[idx_c];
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
    jmp .L2852
.L2853:
.L2852:
    ; L5218: off_cur += tc_r;
    mov rax, [rbp - 256]
    add qword [rbp - 120], rax
    jmp .L2846
.L2847:
.L2846:
    ; L5219: ci += 1;
    add qword [rbp - 232], 1
    jmp .L2844
.L2845:
    ; L5220: p_al /= 2;
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 224]
    cqo
    idiv rcx
    mov qword [rbp - 224], rax
    jmp .L2842
.L2843:
    ; L5221: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
.L2811:
    ; L5222: si off_cur == 0:
    mov rax, [rbp - 120]
    cmp rax, 0
    jne .L2855
    ; L5223: off_cur = 1;
    mov rax, 1
    mov qword [rbp - 120], rax
    jmp .L2854
.L2855:
.L2854:
    ; L5224: est_ini[num_est] = e_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5225: est_len[num_est] = e_len;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 64]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5226: est_tam[num_est] = off_cur;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5227: est_alin[num_est] = max_al;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 112]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5228: est_cam_ini[num_est] = c_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 72]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5229: est_cam_num[num_est] = c_num;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 80]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5230: num_est += 1;
    add qword [rel glob_num_est], 1
    ; L5231: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2750
.L2785:
    call hu_tt
    cmp rax, 14
    jne .L2856
    ; L5233: avanzar();
    call hu_avanzar
    ; L5234: esperar_nombre();
    call hu_esperar_nombre
    ; L5235: variable g_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 264], rax
    ; L5236: variable g_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 272], rax
    ; L5237: si buscar_global(g_ini, g_len) != -1:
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
    je .L2858
    ; L5238: error_tok("global declarada dos veces");
    lea rdi, [rel str_849]
    call hu_error_tok
    jmp .L2857
.L2858:
.L2857:
    ; L5239: si num_glob >= 4096:
    mov rax, [rel glob_num_glob]
    cmp rax, 4096
    jl .L2860
    ; L5240: error_tok("demasiadas globales");
    lea rdi, [rel str_850]
    call hu_error_tok
    jmp .L2859
.L2860:
.L2859:
    ; L5241: avanzar();
    call hu_avanzar
    ; L5242: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5243: saltar_tipo();
    call hu_saltar_tipo
    ; L5244: glob_ini[num_glob] = g_ini;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 264]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5245: glob_len[num_glob] = g_len;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 272]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5246: glob_es_arr[num_glob] = tp_es_arr;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5247: glob_bytes[num_glob] = tp_count * tam_tipo(tp_tipo);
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
    ; L5248: glob_tipo[num_glob] = tp_tipo;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5249: glob_apunta[num_glob] = tp_apunta;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5250: glob_usada[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5251: variable gv: ent64 = 0;
    mov rax, 0
    mov [rbp - 280], rax
    ; L5252: glob_ftok[num_glob] = -1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5253: glob_fneg[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5254: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2862
    ; L5255: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2864
    ; L5256: error_tok("los arreglos aún no aceptan valor inicial");
    lea rdi, [rel str_851]
    call hu_error_tok
    jmp .L2863
.L2864:
.L2863:
    ; L5257: avanzar();
    call hu_avanzar
    ; L5258: variable sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 288], rax
    ; L5259: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L5260: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2866
    ; L5261: sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 288], rax
    ; L5262: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    ; L5263: glob_fneg[num_glob] = 1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5264: avanzar();
    call hu_avanzar
    jmp .L2865
.L2866:
.L2865:
    ; L5265: si es_flotante(tp_tipo) == 1:
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2868
    ; L5266: si tt() != 4 && tt() != 7:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2871
    call hu_tt
    cmp rax, 7
    setne al
    movzx rax, al
.L2871:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2870
    ; L5267: error_tok("el valor inicial de una global real debe ser un número");
    lea rdi, [rel str_852]
    call hu_error_tok
    jmp .L2869
.L2870:
.L2869:
    ; L5268: glob_ftok[num_glob] = idx_tok;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2867
.L2868:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2873
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L2873:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2872
    ; L5270: gv = tok_val[idx_tok] * sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 288]
    mov qword [rbp - 280], rax
    ; L5271: si cabe_literal(tp_tipo, gv) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 280]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L2875
    ; L5272: error_no_cabe(gv, tp_tipo);
    mov rax, [rbp - 280]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L2874
.L2875:
.L2874:
    jmp .L2867
.L2872:
    call hu_tt
    cmp rax, 25
    jne .L2876
    ; L5274: gv = 1;
    mov rax, 1
    mov qword [rbp - 280], rax
    jmp .L2867
.L2876:
    call hu_tt
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2878
    call hu_tt
    cmp rax, 27
    setne al
    movzx rax, al
.L2878:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2877
    ; L5276: error_tok("el valor inicial de una global debe ser una constante entera");
    lea rdi, [rel str_853]
    call hu_error_tok
    jmp .L2867
.L2877:
.L2867:
    ; L5277: avanzar();
    call hu_avanzar
    jmp .L2861
.L2862:
.L2861:
    ; L5278: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5279: glob_val[num_glob] = gv;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 280]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5280: glob_mod[num_glob] = cur_mod;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_glob_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5281: num_glob += 1;
    add qword [rel glob_num_glob], 1
    ; L5282: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5283: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2750
.L2856:
    call hu_tt
    cmp rax, 11
    jne .L2879
    ; L5285: variable f_tok_ini: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov [rbp - 296], rax
    ; L5286: avanzar();
    call hu_avanzar
    ; L5287: variable rec_est: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 304], rax
    ; L5288: variable np: ent64 = 0;
    mov rax, 0
    mov [rbp - 312], rax
    ; L5289: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L2881
    ; L5290: avanzar();
    call hu_avanzar
    ; L5291: esperar_nombre();
    call hu_esperar_nombre
    ; L5292: avanzar();
    call hu_avanzar
    ; L5293: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5294: saltar_tipo();
    call hu_saltar_tipo
    ; L5295: si tp_tipo != 0 || tp_apunta < 100:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2884
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2884:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2883
    ; L5296: error_tok("el receptor de un método debe ser puntero a una estructura (ejemplo: puntero Vector2D)")
    lea rdi, [rel str_854]
    call hu_error_tok
    jmp .L2882
.L2883:
.L2882:
    ; L5297: rec_est = tp_apunta - 100;
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 304], rax
    ; L5298: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5299: func_ptipo[num_func * 12] = 0;
    mov rax, [rel glob_num_func]
    imul rax, 12
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5300: np = 1;
    mov rax, 1
    mov qword [rbp - 312], rax
    jmp .L2880
.L2881:
.L2880:
    ; L5301: esperar_nombre();
    call hu_esperar_nombre
    ; L5302: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 320], rax
    ; L5303: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 328], rax
    ; L5304: si rec_est == -1 && buscar_func(f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2887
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
.L2887:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2886
    ; L5305: error_tok("función declarada dos veces");
    lea rdi, [rel str_855]
    call hu_error_tok
    jmp .L2885
.L2886:
.L2885:
    ; L5306: si rec_est >= 0 && buscar_metodo(rec_est, f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2890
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
.L2890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2889
    ; L5307: error_tok("método declarado dos veces en la estructura");
    lea rdi, [rel str_856]
    call hu_error_tok
    jmp .L2888
.L2889:
.L2888:
    ; L5308: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L2892
    ; L5309: error_tok("demasiadas funciones");
    lea rdi, [rel str_857]
    call hu_error_tok
    jmp .L2891
.L2892:
.L2891:
    ; L5310: avanzar();
    call hu_avanzar
    ; L5311: si tt() != 52:
    call hu_tt
    cmp rax, 52
    je .L2894
    ; L5312: error_tok("falta '('");
    lea rdi, [rel str_858]
    call hu_error_tok
    jmp .L2893
.L2894:
.L2893:
    ; L5313: avanzar();
    call hu_avanzar
    ; L5314: variable par_f1: ent64 = 1;
    mov rax, 1
    mov [rbp - 336], rax
    ; L5315: mientras par_f1 > 0 && tt() != 0 && tt() != 1:
.L2895:
    mov rax, [rbp - 336]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2897
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2898
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
.L2898:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2896
    ; L5316: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L2900
    ; L5317: par_f1 += 1;
    add qword [rbp - 336], 1
    jmp .L2899
.L2900:
    call hu_tt
    cmp rax, 53
    jne .L2901
    ; L5319: par_f1 -= 1;
    sub qword [rbp - 336], 1
    ; L5320: si par_f1 == 0:
    mov rax, [rbp - 336]
    cmp rax, 0
    jne .L2903
    ; L5321: romper;
    jmp .L2896
.L2903:
    jmp .L2899
.L2901:
    mov rax, [rbp - 336]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2905
    call hu_tt
    cmp rax, 50
    sete al
    movzx rax, al
.L2905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2904
    ; L5323: si np < 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jge .L2907
    ; L5324: func_ptipo[num_func * 12 + np] = tipo_de_firma_en(idx_tok + 1);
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
    jmp .L2906
.L2907:
.L2906:
    ; L5325: np += 1;
    add qword [rbp - 312], 1
    jmp .L2899
.L2904:
.L2899:
    ; L5326: avanzar();
    call hu_avanzar
    jmp .L2895
.L2896:
    ; L5327: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5328: si tt() == 53 && tok_tipo[idx_tok + 1] == 83:
    call hu_tt
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L2910
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2910:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2909
    ; L5329: variable rt: ent64 = tipo_de_firma_en(idx_tok + 2);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    mov rdi, rax
    call hu_tipo_de_firma_en
    mov [rbp - 344], rax
    ; L5330: si es_flotante(rt) == 1 && rec_est == -1 && rango_igual_cstr(f_ini, f_len, "principal"):
    mov rdi, [rbp - 344]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2913
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2913:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2914
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    lea rax, [rel str_859]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2914:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2912
    ; L5331: error_tok("'principal' debe retornar un entero (ejemplo: funcion principal() -> ent64:)");
    lea rdi, [rel str_860]
    call hu_error_tok
    jmp .L2911
.L2912:
.L2911:
    ; L5332: func_rtipo[num_func] = rt;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 344]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2908
.L2909:
.L2908:
    ; L5333: si np > 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jle .L2916
    ; L5334: error_prev("máximo 12 parámetros en", f_ini, f_len);
    lea rax, [rel str_861]
    push rax
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2915
.L2916:
.L2915:
    ; L5335: func_npar[num_func] = np;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 312]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5336: func_rec_est[num_func] = rec_est;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 304]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5338: mientras tt() != 1 && tt() != 0:
.L2917:
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2919
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2919:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2918
    ; L5339: avanzar();
    call hu_avanzar
    jmp .L2917
.L2918:
    ; L5340: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L2921
    ; L5341: variable prof: ent64 = 1;
    mov rax, 1
    mov [rbp - 352], rax
    ; L5342: avanzar();
    call hu_avanzar
    ; L5343: mientras prof > 0 && tt() != 0:
.L2922:
    mov rax, [rbp - 352]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2924
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2924:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2923
    ; L5344: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L2926
    ; L5345: prof += 1;
    add qword [rbp - 352], 1
    jmp .L2925
.L2926:
    call hu_tt
    cmp rax, 2
    jne .L2927
    ; L5347: prof -= 1;
    sub qword [rbp - 352], 1
    jmp .L2925
.L2927:
.L2925:
    ; L5348: avanzar();
    call hu_avanzar
    jmp .L2922
.L2923:
    jmp .L2920
.L2921:
.L2920:
    ; L5349: func_ini[num_func] = f_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 320]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5350: func_len[num_func] = f_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 328]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5351: func_tok_ini[num_func] = f_tok_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 296]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5352: func_tok_fin[num_func] = idx_tok;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5353: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5354: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5355: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5356: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5357: func_ext[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5358: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5359: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5360: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2750
.L2879:
    call hu_tt
    cmp rax, 17
    jne .L2928
    ; L5362: avanzar();
    call hu_avanzar
    ; L5363: si tt() != 11:
    call hu_tt
    cmp rax, 11
    je .L2930
    ; L5364: error_tok("se esperaba 'funcion' después de 'externa'");
    lea rdi, [rel str_862]
    call hu_error_tok
    jmp .L2929
.L2930:
.L2929:
    ; L5365: avanzar();
    call hu_avanzar
    ; L5366: esperar_nombre();
    call hu_esperar_nombre
    ; L5367: variable ef_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 360], rax
    ; L5368: variable ef_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 368], rax
    ; L5369: si buscar_func(ef_ini, ef_len) != -1:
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
    je .L2932
    ; L5370: error_tok("función declarada dos veces");
    lea rdi, [rel str_863]
    call hu_error_tok
    jmp .L2931
.L2932:
.L2931:
    ; L5371: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L2934
    ; L5372: error_tok("demasiadas funciones");
    lea rdi, [rel str_864]
    call hu_error_tok
    jmp .L2933
.L2934:
.L2933:
    ; L5373: avanzar();
    call hu_avanzar
    ; L5374: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L5375: variable enp: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L5376: mientras tt() != 53 && tt() != 0:
.L2935:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2937
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2937:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2936
    ; L5377: esperar_nombre();
    call hu_esperar_nombre
    ; L5378: avanzar();
    call hu_avanzar
    ; L5379: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5380: saltar_tipo();
    call hu_saltar_tipo
    ; L5381: si enp < 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jge .L2939
    ; L5382: variable eft: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 384], rax
    ; L5383: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2942
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2942:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2941
    ; L5384: eft = 0;
    mov rax, 0
    mov qword [rbp - 384], rax
    jmp .L2940
.L2941:
.L2940:
    ; L5385: func_ptipo[num_func * 12 + enp] = eft;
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
    jmp .L2938
.L2939:
.L2938:
    ; L5386: enp += 1;
    add qword [rbp - 376], 1
    ; L5387: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L2944
    ; L5388: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L2943
.L2944:
.L2943:
    jmp .L2935
.L2936:
    ; L5389: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5390: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5391: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L2946
    ; L5392: avanzar();
    call hu_avanzar
    ; L5393: saltar_tipo();
    call hu_saltar_tipo
    ; L5394: variable ert: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 392], rax
    ; L5395: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2949
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2949:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2948
    ; L5396: ert = 0;
    mov rax, 0
    mov qword [rbp - 392], rax
    jmp .L2947
.L2948:
.L2947:
    ; L5397: func_rtipo[num_func] = ert;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 392]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2945
.L2946:
.L2945:
    ; L5398: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5399: si enp > 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jle .L2951
    ; L5400: error_prev("máximo 12 parámetros en", ef_ini, ef_len);
    lea rax, [rel str_865]
    push rax
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2950
.L2951:
.L2950:
    ; L5401: func_ini[num_func] = ef_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5402: func_len[num_func] = ef_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5403: func_tok_ini[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5404: func_tok_fin[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5405: func_npar[num_func] = enp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 376]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5406: func_rec_est[num_func] = -1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5407: func_ext[num_func] = 1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5408: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5409: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5410: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5411: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5412: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5413: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5414: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2750
.L2928:
    call hu_tt
    cmp rax, 13
    jne .L2952
    ; L5416: avanzar();
    call hu_avanzar
    ; L5417: esperar_nombre();
    call hu_esperar_nombre
    ; L5418: variable cg_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 400], rax
    ; L5419: variable cg_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 408], rax
    ; L5420: si buscar_global(cg_ini, cg_len) != -1 || buscar_cglob(cg_ini, cg_len) != -1:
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
    jnz .L2955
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
.L2955:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2954
    ; L5421: error_tok("constante declarada dos veces");
    lea rdi, [rel str_866]
    call hu_error_tok
    jmp .L2953
.L2954:
.L2953:
    ; L5422: si num_cglob >= 4096:
    mov rax, [rel glob_num_cglob]
    cmp rax, 4096
    jl .L2957
    ; L5423: error_tok("demasiadas constantes globales");
    lea rdi, [rel str_867]
    call hu_error_tok
    jmp .L2956
.L2957:
.L2956:
    ; L5424: avanzar();
    call hu_avanzar
    ; L5425: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5426: saltar_tipo();
    call hu_saltar_tipo
    ; L5427: si tp_es_arr == 1 || tp_tipo >= 100 || es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2960
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L2960:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2961
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L2961:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2959
    ; L5428: error_tok("una constante global debe ser de tipo entero, carac o logico");
    lea rdi, [rel str_868]
    call hu_error_tok
    jmp .L2958
.L2959:
.L2958:
    ; L5429: esperar(66);
    mov rdi, 66
    call hu_esperar
    ; L5430: variable cg_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 416], rax
    ; L5431: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2963
    ; L5432: cg_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 416], rax
    ; L5433: avanzar();
    call hu_avanzar
    jmp .L2962
.L2963:
.L2962:
    ; L5434: variable cg_val: ent64 = 0;
    mov rax, 0
    mov [rbp - 424], rax
    ; L5435: si tt() == 4 || tt() == 6:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2966
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L2966:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2965
    ; L5436: cg_val = tok_val[idx_tok] * cg_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 416]
    mov qword [rbp - 424], rax
    jmp .L2964
.L2965:
    call hu_tt
    cmp rax, 25
    jne .L2967
    ; L5438: cg_val = 1;
    mov rax, 1
    mov qword [rbp - 424], rax
    jmp .L2964
.L2967:
    call hu_tt
    cmp rax, 26
    jne .L2968
    ; L5440: cg_val = 0;
    mov rax, 0
    mov qword [rbp - 424], rax
    jmp .L2964
.L2968:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2970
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
.L2970:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2969
    ; L5442: cg_val = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])] * cg_sig;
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
    imul rax, [rbp - 416]
    mov qword [rbp - 424], rax
    jmp .L2964
.L2969:
    ; L5444: error_tok("el valor de una constante global debe ser una constante entera");
    lea rdi, [rel str_869]
    call hu_error_tok
.L2964:
    ; L5445: si cabe_literal(tp_tipo, cg_val) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 424]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L2972
    ; L5446: error_no_cabe(cg_val, tp_tipo);
    mov rax, [rbp - 424]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L2971
.L2972:
.L2971:
    ; L5447: avanzar();
    call hu_avanzar
    ; L5448: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5449: cglob_ini[num_cglob] = cg_ini;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 400]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5450: cglob_len[num_cglob] = cg_len;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 408]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5451: cglob_val[num_cglob] = cg_val;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 424]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5452: cglob_tipo[num_cglob] = tp_tipo;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5453: num_cglob += 1;
    add qword [rel glob_num_cglob], 1
    ; L5454: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2750
.L2952:
    ; L5456: si tt() == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2975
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
.L2975:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2974
    ; L5457: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_870]
    call hu_error_tok
    jmp .L2973
.L2974:
.L2973:
    ; L5458: error_tok("error de sintaxis");
    lea rdi, [rel str_871]
    call hu_error_tok
.L2750:
    jmp .L2748
.L2749:
    ; L5460: variable hay_principal: ent64 = 0;
    mov rax, 0
    mov [rbp - 432], rax
    ; L5461: variable h: ent64 = 0;
    mov rax, 0
    mov [rbp - 440], rax
    ; L5462: mientras h < num_func:
.L2976:
    mov rax, [rbp - 440]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2977
    ; L5463: si rango_igual_cstr(func_ini[h], func_len[h], "principal"):
    mov rax, [rbp - 440]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 440]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_872]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L2979
    ; L5464: hay_principal = 1;
    mov rax, 1
    mov qword [rbp - 432], rax
    jmp .L2978
.L2979:
.L2978:
    ; L5465: h += 1;
    add qword [rbp - 440], 1
    jmp .L2976
.L2977:
    ; L5466: si hay_principal == 0:
    mov rax, [rbp - 432]
    cmp rax, 0
    jne .L2981
    ; L5467: error_prev("falta la función 'principal' (ejemplo: funcion principal() -> ent64:)", 0, 0);
    lea rax, [rel str_873]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2980
.L2981:
.L2980:
    ; L5470: ejecutar_purga();
    call hu_ejecutar_purga
    ; L5473: variable fi: ent64 = 0;
    mov rax, 0
    mov [rbp - 448], rax
    ; L5474: mientras fi < num_func:
.L2982:
    mov rax, [rbp - 448]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2983
    ; L5475: si func_usada[fi] == 0 && func_ext[fi] == 0:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2986
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2986:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2985
    ; L5476: revisar_funcion(fi);
    mov rdi, [rbp - 448]
    call hu_revisar_funcion
    jmp .L2984
.L2985:
.L2984:
    ; L5477: fi += 1;
    add qword [rbp - 448], 1
    jmp .L2982
.L2983:
    ; L5480: fi = 0;
    mov rax, 0
    mov qword [rbp - 448], rax
    ; L5481: mientras fi < num_func:
.L2987:
    mov rax, [rbp - 448]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2988
    ; L5482: si func_usada[fi] == 1:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2990
    ; L5483: si func_ext[fi] == 1:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2992
    ; L5484: em_texto("extern ");
    lea rdi, [rel str_874]
    call hu_em_texto
    ; L5485: em_rango(func_ini[fi], func_len[fi]);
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
    pop rsi
    pop rdi
    call hu_em_rango
    ; L5486: em_nl();
    call hu_em_nl
    jmp .L2991
.L2992:
    ; L5488: parse_funcion(fi);
    mov rdi, [rbp - 448]
    call hu_parse_funcion
.L2991:
    jmp .L2989
.L2990:
.L2989:
    ; L5489: fi += 1;
    add qword [rbp - 448], 1
    jmp .L2987
.L2988:
    ; L5491: emitir_runtime_y_datos();
    call hu_emitir_runtime_y_datos
    add rsp, 448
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
    ; L5497: variable nargs: ent64 = sistema.queargumentos();
    call rt_sis_queargumentos
    mov r12, rax
    ; L5498: si nargs < 3:
    cmp r12, 3
    jge .L2995
    ; L5499: consola.escribir("Xochiquetzal v0.6 (.hu)\nUso: xochiquetzal <entrada.hu> <salida.asm> [windows-x64]
    lea rdi, [rel str_875]
    call rt_consola_escribir
    ; L5500: retornar 1;
    mov rax, 1
    jmp .Lret_2993
.L2995:
    ; L5502: variable ruta_in: texto = sistema.cualargumento(1);
    mov rdi, 1
    call rt_sis_cualargumento
    mov r13, rax
    ; L5503: variable ruta_out: texto = sistema.cualargumento(2);
    mov rdi, 2
    call rt_sis_cualargumento
    mov r14, rax
    ; L5504: destino_win = 0;
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    ; L5505: opt_activo = 1;
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    ; L5506: ver_ir = 0;
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    ; L5508: variable ai: ent64 = 3;
    mov r15, 3
    ; L5509: mientras ai < nargs:
.L2996:
    cmp r15, r12
    jge .L2997
    ; L5510: variable arg: texto = sistema.cualargumento(ai);
    mov rdi, r15
    call rt_sis_cualargumento
    mov [rbp - 8], rax
    ; L5511: si util_texto.texto_igual(arg, "windows-x64"):
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_876]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L2999
    ; L5512: destino_win = 1;
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L2998
.L2999:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_877]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L3000
    ; L5514: opt_activo = 0;
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L2998
.L3000:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_878]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    jz .L3001
    ; L5516: ver_ir = 1;
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L2998
.L3001:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_879]
    push rax
    pop rsi
    pop rdi
    call hu_m1_texto_igual
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3002
    ; L5518: consola.escribir("Error: opcion no reconocida: ");
    lea rdi, [rel str_880]
    call rt_consola_escribir
    ; L5519: consola.escribir(arg);
    mov rdi, [rbp - 8]
    call rt_consola_escribir
    ; L5520: consola.escribir("\n");
    lea rdi, [rel str_881]
    call rt_consola_escribir
    ; L5521: retornar 1;
    mov rax, 1
    jmp .Lret_2993
.L3002:
.L2998:
    ; L5522: ai += 1;
    add r15, 1
    jmp .L2996
.L2997:
    ; L5524: ruta_fuente = ruta_in;
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    ; L5525: init_tablas();
    call hu_init_tablas
    ; L5526: cargar_fuente_y_modulos(ruta_in);
    mov rdi, r13
    call hu_cargar_fuente_y_modulos
    ; L5527: compilar_programa();
    call hu_compilar_programa
    ; L5529: si emisor_asm.cerrar_y_guardar(ruta_out) != 0:
    mov rdi, r14
    call hu_m4_cerrar_y_guardar
    cmp rax, 0
    je .L3004
    ; L5530: consola.escribir("Error: no se pudo escribir salida\n");
    lea rdi, [rel str_882]
    call rt_consola_escribir
    ; L5531: retornar 1;
    mov rax, 1
    jmp .Lret_2993
.L3004:
    ; L5533: retornar 0;
    mov rax, 0
.Lret_2993:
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
    jne .L3007
    ; L10: consola.escribir("Error: sin memoria al ampliar búfer\n");
    lea rdi, [rel str_883]
    call rt_consola_escribir
    ; L11: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3006
.L3007:
.L3006:
    ; L12: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3010
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3010:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3009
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
    jmp .L3008
.L3009:
.L3008:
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
    jne .L3013
    ; L20: consola.escribir("Error: sin memoria al ampliar tabla\n");
    lea rdi, [rel str_884]
    call rt_consola_escribir
    ; L21: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3012
.L3013:
.L3012:
    ; L22: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3016
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3015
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
    jmp .L3014
.L3015:
.L3014:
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
.L3018:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L3019
    ; L30: i += 1;
    add r13, 1
    jmp .L3018
.L3019:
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
.L3021:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L3023
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L3023:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3022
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
    je .L3025
    ; L37: retornar falso;
    xor rax, rax
    jmp .Lret_3020
.L3025:
    ; L38: i += 1;
    add r14, 1
    jmp .L3021
.L3022:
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
.Lret_3020:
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
    jz .L3027
    mov rax, r12
    cmp rax, 57
    setle al
    movzx rax, al
.L3027:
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
    jz .L3029
    mov rax, r12
    cmp rax, 122
    setle al
    movzx rax, al
.L3029:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3030
    mov rax, r12
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L3031
    mov rax, r12
    cmp rax, 90
    setle al
    movzx rax, al
.L3031:
    test rax, rax
    setne al
    movzx rax, al
.L3030:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3032
    mov rax, r12
    cmp rax, 95
    sete al
    movzx rax, al
.L3032:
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
    jz .L3035
    ; L52: retornar 1;
    mov rax, 1
    jmp .Lret_3033
.L3035:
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
    jz .L3038
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3038:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3037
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
    jz .L3041
    mov rax, [rbp - 8]
    cmp rax, 191
    setle al
    movzx rax, al
.L3041:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3042
    mov rax, [rbp - 8]
    cmp rax, 151
    setne al
    movzx rax, al
.L3042:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3043
    mov rax, [rbp - 8]
    cmp rax, 183
    setne al
    movzx rax, al
.L3043:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3040
    ; L57: retornar 2;
    mov rax, 2
    jmp .Lret_3033
.L3040:
    jmp .L3036
.L3037:
.L3036:
    ; L58: si (b0 == 196 || b0 == 197) && (i + 1) < n:
    mov rax, r15
    cmp rax, 196
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3046
    mov rax, r15
    cmp rax, 197
    sete al
    movzx rax, al
.L3046:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3047
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3047:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3045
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
    jz .L3050
    mov rax, [rbp - 16]
    cmp rax, 191
    setle al
    movzx rax, al
.L3050:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3049
    ; L61: retornar 2;
    mov rax, 2
    jmp .Lret_3033
.L3049:
    jmp .L3044
.L3045:
.L3044:
    ; L62: retornar 0;
    mov rax, 0
.Lret_3033:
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
    jz .L3054
    mov rax, r13
    add rax, 3
    cmp rax, r14
    setl al
    movzx rax, al
.L3054:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3053
    ; L67: retornar 4;
    mov rax, 4
    jmp .Lret_3051
.L3053:
    ; L68: si b0 >= 224 && (i + 2) < n:
    mov rax, r15
    cmp rax, 224
    setge al
    movzx rax, al
    test rax, rax
    jz .L3057
    mov rax, r13
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
.L3057:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3056
    ; L69: retornar 3;
    mov rax, 3
    jmp .Lret_3051
.L3056:
    ; L70: si b0 >= 192 && (i + 1) < n:
    mov rax, r15
    cmp rax, 192
    setge al
    movzx rax, al
    test rax, rax
    jz .L3060
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L3060:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3059
    ; L71: retornar 2;
    mov rax, 2
    jmp .Lret_3051
.L3059:
    ; L72: retornar 1;
    mov rax, 1
.Lret_3051:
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
    jz .L3064
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L3064:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3063
    ; L77: retornar v - 48;
    mov rax, r13
    sub rax, 48
    jmp .Lret_3061
.L3063:
    ; L78: si v >= 65 && v <= 70:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L3067
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L3067:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3066
    ; L79: retornar v - 55;
    mov rax, r13
    sub rax, 55
    jmp .Lret_3061
.L3066:
    ; L80: si v >= 97 && v <= 102:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L3070
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L3070:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3069
    ; L81: retornar v - 87;
    mov rax, r13
    sub rax, 87
    jmp .Lret_3061
.L3069:
    ; L82: retornar -1;
    mov rax, 1
    neg rax
.Lret_3061:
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
.L3072:
    mov rax, [rbp - 8]
    cmp rax, r14
    jge .L3073
    ; L6: si b[i] == '\0' || src[ini + i] != b[i]:
    mov rax, [rbp - 8]
    mov rcx, r15
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3076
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
.L3076:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3075
    ; L7: retornar falso;
    xor rax, rax
    jmp .Lret_3071
.L3075:
    ; L8: i += 1;
    add qword [rbp - 8], 1
    jmp .L3072
.L3073:
    ; L9: retornar b[i] == '\0';
    mov rax, [rbp - 8]
    mov rcx, r15
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_3071:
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
    lea rax, [rel str_885]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3080
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_886]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3080:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3079
    ; L13: retornar 10;
    mov rax, 10
    jmp .Lret_3077
.L3079:
    ; L14: si kw_igual(src, ini, len, "funcion") || kw_igual(src, ini, len, "función"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_887]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3083
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_888]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3083:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3082
    ; L15: retornar 11;
    mov rax, 11
    jmp .Lret_3077
.L3082:
    ; L16: si kw_igual(src, ini, len, "variable"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_889]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3085
    ; L17: retornar 12;
    mov rax, 12
    jmp .Lret_3077
.L3085:
    ; L18: si kw_igual(src, ini, len, "constante"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_890]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3087
    ; L19: retornar 13;
    mov rax, 13
    jmp .Lret_3077
.L3087:
    ; L20: si kw_igual(src, ini, len, "global"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_891]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3089
    ; L21: retornar 14;
    mov rax, 14
    jmp .Lret_3077
.L3089:
    ; L22: si kw_igual(src, ini, len, "publico") || kw_igual(src, ini, len, "público"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_892]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3092
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_893]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3092:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3091
    ; L23: retornar 15;
    mov rax, 15
    jmp .Lret_3077
.L3091:
    ; L24: si kw_igual(src, ini, len, "exportar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_894]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3094
    ; L25: retornar 16;
    mov rax, 16
    jmp .Lret_3077
.L3094:
    ; L26: si kw_igual(src, ini, len, "externa"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_895]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3096
    ; L27: retornar 17;
    mov rax, 17
    jmp .Lret_3077
.L3096:
    ; L28: si kw_igual(src, ini, len, "si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_896]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3098
    ; L29: retornar 18;
    mov rax, 18
    jmp .Lret_3077
.L3098:
    ; L30: si kw_igual(src, ini, len, "sino_si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_897]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3100
    ; L31: retornar 19;
    mov rax, 19
    jmp .Lret_3077
.L3100:
    ; L32: si kw_igual(src, ini, len, "sino"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_898]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3102
    ; L33: retornar 20;
    mov rax, 20
    jmp .Lret_3077
.L3102:
    ; L34: si kw_igual(src, ini, len, "mientras"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_899]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3104
    ; L35: retornar 21;
    mov rax, 21
    jmp .Lret_3077
.L3104:
    ; L36: si kw_igual(src, ini, len, "romper"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_900]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3106
    ; L37: retornar 22;
    mov rax, 22
    jmp .Lret_3077
.L3106:
    ; L38: si kw_igual(src, ini, len, "continuar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_901]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3108
    ; L39: retornar 23;
    mov rax, 23
    jmp .Lret_3077
.L3108:
    ; L40: si kw_igual(src, ini, len, "retornar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_902]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3110
    ; L41: retornar 24;
    mov rax, 24
    jmp .Lret_3077
.L3110:
    ; L42: si kw_igual(src, ini, len, "verdadero"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_903]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3112
    ; L43: retornar 25;
    mov rax, 25
    jmp .Lret_3077
.L3112:
    ; L44: si kw_igual(src, ini, len, "falso"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_904]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3114
    ; L45: retornar 26;
    mov rax, 26
    jmp .Lret_3077
.L3114:
    ; L46: si kw_igual(src, ini, len, "nulo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_905]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3116
    ; L47: retornar 27;
    mov rax, 27
    jmp .Lret_3077
.L3116:
    ; L48: si kw_igual(src, ini, len, "ent64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_906]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3118
    ; L49: retornar 28;
    mov rax, 28
    jmp .Lret_3077
.L3118:
    ; L50: si kw_igual(src, ini, len, "nat8"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_907]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3120
    ; L51: retornar 29;
    mov rax, 29
    jmp .Lret_3077
.L3120:
    ; L52: si kw_igual(src, ini, len, "carac"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_908]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3122
    ; L53: retornar 30;
    mov rax, 30
    jmp .Lret_3077
.L3122:
    ; L54: si kw_igual(src, ini, len, "logico") || kw_igual(src, ini, len, "lógico"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_909]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jnz .L3125
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_910]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
.L3125:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3124
    ; L55: retornar 31;
    mov rax, 31
    jmp .Lret_3077
.L3124:
    ; L56: si kw_igual(src, ini, len, "texto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_911]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3127
    ; L57: retornar 32;
    mov rax, 32
    jmp .Lret_3077
.L3127:
    ; L58: si kw_igual(src, ini, len, "puntero"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_912]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3129
    ; L59: retornar 33;
    mov rax, 33
    jmp .Lret_3077
.L3129:
    ; L60: si kw_igual(src, ini, len, "dir"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_913]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3131
    ; L61: retornar 36;
    mov rax, 36
    jmp .Lret_3077
.L3131:
    ; L62: si kw_igual(src, ini, len, "real64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_914]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3133
    ; L63: retornar 37;
    mov rax, 37
    jmp .Lret_3077
.L3133:
    ; L64: si kw_igual(src, ini, len, "para"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_915]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3135
    ; L65: retornar 38;
    mov rax, 38
    jmp .Lret_3077
.L3135:
    ; L66: si kw_igual(src, ini, len, "ent8"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_916]
    push rax
    pop rcx
    pop rdx
    pop rsi
    pop rdi
    call hu_m2_kw_igual
    test rax, rax
    jz .L3137
    ; L67: retornar 40;
    mov rax, 40
    jmp .Lret_3077
.L3137:
    ; L68: si kw_igual(src, ini, len, "ent16"):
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
    jz .L3139
    ; L69: retornar 41;
    mov rax, 41
    jmp .Lret_3077
.L3139:
    ; L70: si kw_igual(src, ini, len, "ent32"):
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
    test rax, rax
    jz .L3141
    ; L71: retornar 42;
    mov rax, 42
    jmp .Lret_3077
.L3141:
    ; L72: si kw_igual(src, ini, len, "nat16"):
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
    jz .L3143
    ; L73: retornar 43;
    mov rax, 43
    jmp .Lret_3077
.L3143:
    ; L74: si kw_igual(src, ini, len, "nat32"):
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
    test rax, rax
    jz .L3145
    ; L75: retornar 44;
    mov rax, 44
    jmp .Lret_3077
.L3145:
    ; L76: si kw_igual(src, ini, len, "nat64"):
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
    jz .L3147
    ; L77: retornar 45;
    mov rax, 45
    jmp .Lret_3077
.L3147:
    ; L78: si kw_igual(src, ini, len, "real32"):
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
    jz .L3149
    ; L79: retornar 46;
    mov rax, 46
    jmp .Lret_3077
.L3149:
    ; L80: si kw_igual(src, ini, len, "estructura"):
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
    jz .L3151
    ; L81: retornar 47;
    mov rax, 47
    jmp .Lret_3077
.L3151:
    ; L82: si kw_igual(src, ini, len, "enumeracion") || kw_igual(src, ini, len, "enumeración"):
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
    jnz .L3154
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
.L3154:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3153
    ; L83: retornar 96;
    mov rax, 96
    jmp .Lret_3077
.L3153:
    ; L84: si kw_igual(src, ini, len, "segun") || kw_igual(src, ini, len, "según"):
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
    jnz .L3157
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
.L3157:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3156
    ; L85: retornar 97;
    mov rax, 97
    jmp .Lret_3077
.L3156:
    ; L86: si kw_igual(src, ini, len, "caso"):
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
    jz .L3159
    ; L87: retornar 98;
    mov rax, 98
    jmp .Lret_3077
.L3159:
    ; L88: si kw_igual(src, ini, len, "defecto"):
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
    jz .L3161
    ; L89: retornar 99;
    mov rax, 99
    jmp .Lret_3077
.L3161:
    ; L90: si kw_igual(src, ini, len, "union") || kw_igual(src, ini, len, "unión"):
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
    jnz .L3164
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
.L3164:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3163
    ; L91: retornar 100;
    mov rax, 100
    jmp .Lret_3077
.L3163:
    ; L92: retornar 3;
    mov rax, 3
.Lret_3077:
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
.L3166:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L3167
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
    jb .L3169
    ; L22: q1 += nat64(1);
    mov rax, 1
    add qword [rbp - 16], rax
    ; L23: r1 -= anc;
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L3168
.L3169:
.L3168:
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
    jb .L3171
    ; L27: q2 += nat64(1);
    mov rax, 1
    add qword [rbp - 32], rax
    ; L28: r2 -= dn;
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L3170
.L3171:
.L3170:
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
    jnz .L3174
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    sete al
    movzx rax, al
    test rax, rax
    jz .L3175
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L3175:
    test rax, rax
    setne al
    movzx rax, al
.L3174:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3173
    ; L31: listo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L3172
.L3173:
.L3172:
    jmp .L3166
.L3167:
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
    jb .L3177
    ; L36: mag_add = 1;
    mov rax, 1
    mov qword [rel glob_m3_mag_add], rax
    jmp .L3176
.L3177:
    ; L38: mag_add = 0;
    mov rax, 0
    mov qword [rel glob_m3_mag_add], rax
.L3176:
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
    jne .L3183
    ; L15: consola.escribir("Error: sin memoria al ampliar búfer ASM\n");
    lea rdi, [rel str_932]
    call rt_consola_escribir
    ; L16: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L3182
.L3183:
.L3182:
    ; L17: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3186
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L3186:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3185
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
    jmp .L3184
.L3185:
.L3184:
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
    jl .L3190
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
    jmp .L3189
.L3190:
.L3189:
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
.L3193:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L3194
    ; L41: carac_em(s[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m4_carac_em
    ; L42: i += 1;
    add r13, 1
    jmp .L3193
.L3194:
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
.L3196:
    cmp r15, r14
    jge .L3197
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
    jmp .L3196
.L3197:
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
    jge .L3200
    ; L52: carac_em('-');
    mov rdi, 45
    call hu_m4_carac_em
    ; L53: n = -n;
    mov rax, r12
    neg rax
    mov r12, rax
    ; L54: si n < 0:
    cmp r12, 0
    jge .L3202
    ; L55: texto_em("9223372036854775808");
    lea rdi, [rel str_933]
    call hu_m4_texto_em
    ; L56: retornar;
    jmp .Lret_3198
.L3202:
    jmp .L3199
.L3200:
.L3199:
    ; L57: si n == 0:
    cmp r12, 0
    jne .L3204
    ; L58: carac_em('0');
    mov rdi, 48
    call hu_m4_carac_em
    ; L59: retornar;
    jmp .Lret_3198
.L3204:
    ; L60: variable dig: carac[24];
    ; L61: variable k: ent64 = 0;
    mov r13, 0
    ; L62: mientras n > 0:
.L3205:
    cmp r12, 0
    jle .L3206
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
    jmp .L3205
.L3206:
    ; L66: mientras k > 0:
.L3207:
    cmp r13, 0
    jle .L3208
    ; L67: k -= 1;
    sub r13, 1
    ; L68: carac_em(dig[k]);
    mov rax, r13
    lea rcx, [rbp - 24]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_m4_carac_em
    jmp .L3207
.L3208:
.Lret_3198:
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
    jne .L3211
    ; L72: texto_em("r12");
    lea rdi, [rel str_934]
    call hu_m4_texto_em
    jmp .L3210
.L3211:
    cmp r12, 13
    jne .L3212
    ; L74: texto_em("r13");
    lea rdi, [rel str_935]
    call hu_m4_texto_em
    jmp .L3210
.L3212:
    cmp r12, 14
    jne .L3213
    ; L76: texto_em("r14");
    lea rdi, [rel str_936]
    call hu_m4_texto_em
    jmp .L3210
.L3213:
    ; L78: texto_em("r15");
    lea rdi, [rel str_937]
    call hu_m4_texto_em
.L3210:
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
    str_41: db 97, 114, 101, 110, 97, 0
    str_42: db 97, 115, 109, 0
    str_43: db 99, 111, 110, 115, 111, 108, 97, 0
    str_44: db 115, 105, 115, 116, 101, 109, 97, 0
    str_45: db 97, 114, 99, 104, 105, 118, 111, 0
    str_46: db 109, 101, 109, 111, 114, 105, 97, 0
    str_47: db 109, 97, 116, 101, 0
    str_48: db 116, 101, 120, 116, 111, 0
    str_49: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_50: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_51: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_52: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_53: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_54: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_55: db 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 0
    str_56: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_57: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_58: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_59: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_60: db 113, 117, 101, 101, 115, 0
    str_61: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_62: db 108, 101, 101, 108, 111, 0
    str_63: db 101, 115, 99, 114, 105, 98, 101, 108, 111, 0
    str_64: db 118, 101, 114, 105, 102, 105, 99, 97, 108, 111, 0
    str_65: db 98, 111, 114, 114, 97, 108, 111, 0
    str_66: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_67: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_68: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_69: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_70: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_71: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_72: db 108, 108, 101, 110, 97, 108, 111, 121, 97, 0
    str_73: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_74: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_75: db 109, 105, 110, 105, 109, 111, 0
    str_76: db 109, 97, 120, 105, 109, 111, 0
    str_77: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_78: db 99, 117, 101, 110, 116, 97, 108, 101, 116, 114, 97, 0
    str_79: db 99, 111, 109, 112, 97, 114, 97, 108, 101, 116, 114, 97, 0
    str_80: db 98, 117, 115, 99, 97, 108, 101, 116, 114, 97, 0
    str_81: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 108, 101, 116, 114, 97, 0
    str_82: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 101, 110, 116, 0
    str_83: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_84: db 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 101, 115, 32, 112, 114, 105, 118, 97, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 59, 32, 109, 195, 161, 114, 99, 97, 108, 97, 32, 99, 111, 110, 32, 39, 112, 117, 98, 108, 105, 99, 111, 39, 0
    str_85: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_86: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_87: db 102, 97, 108, 116, 97, 32, 105, 109, 112, 111, 114, 116, 97, 114, 32, 101, 108, 32, 99, 195, 179, 100, 105, 99, 101, 32, 97, 114, 114, 105, 98, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 99, 111, 100, 105, 99, 101, 60, 116, 101, 110, 111, 99, 104, 46, 99, 111, 110, 115, 111, 108, 97, 62, 59, 41, 32, 112, 97, 114, 97, 32, 117, 115, 97, 114, 0
    str_88: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 0
    str_89: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_90: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_91: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 10, 0
    str_92: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_93: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 10, 0
    str_94: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_95: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 10, 0
    str_96: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_97: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 10, 0
    str_98: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_99: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 0
    str_100: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 10, 0
    str_101: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_102: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_103: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_104: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 10, 0
    str_105: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_106: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 10, 0
    str_107: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_108: db 108, 101, 101, 108, 111, 0
    str_109: db 113, 117, 101, 101, 115, 0
    str_110: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_111: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_112: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 0
    str_113: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 10, 0
    str_114: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_115: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 0
    str_116: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_117: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 10, 0
    str_118: db 108, 101, 101, 108, 111, 0
    str_119: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 10, 0
    str_120: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_121: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 10, 0
    str_122: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_123: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 10, 0
    str_124: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 10, 0
    str_125: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_126: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_127: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_128: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_129: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_130: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_131: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 115, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_132: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_133: db 109, 105, 110, 105, 109, 111, 0
    str_134: db 32, 32, 32, 32, 109, 105, 110, 0
    str_135: db 32, 32, 32, 32, 109, 97, 120, 0
    str_136: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_137: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_138: db 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_139: db 32, 32, 32, 32, 99, 109, 111, 118, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_140: db 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_141: db 32, 32, 32, 32, 99, 109, 111, 118, 108, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_142: db 99, 111, 110, 32, 101, 120, 112, 111, 110, 101, 110, 116, 101, 32, 110, 101, 103, 97, 116, 105, 118, 111, 32, 117, 115, 97, 32, 114, 101, 97, 108, 101, 115, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 112, 111, 116, 101, 110, 99, 105, 97, 40, 50, 46, 48, 44, 32, 45, 49, 41, 0
    str_143: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 10, 0
    str_144: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 10, 0
    str_145: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_146: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_147: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_148: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_149: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 97, 120, 10, 0
    str_150: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_151: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_152: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_153: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_154: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_155: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 10, 0
    str_156: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_157: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_158: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 10, 0
    str_159: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_160: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 10, 0
    str_161: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_162: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 10, 0
    str_163: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_164: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 10, 0
    str_165: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_166: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_167: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_168: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_169: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 10, 0
    str_170: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 10, 0
    str_171: db 116, 105, 112, 111, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 115, 58, 32, 101, 110, 116, 54, 52, 44, 32, 114, 101, 97, 108, 54, 52, 44, 32, 116, 101, 120, 116, 111, 44, 32, 108, 111, 103, 105, 99, 111, 44, 32, 112, 117, 110, 116, 101, 114, 111, 32, 101, 110, 116, 54, 52, 41, 0
    str_172: db 101, 108, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 108, 32, 97, 114, 114, 101, 103, 108, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 101, 110, 116, 54, 52, 91, 49, 48, 93, 41, 0
    str_173: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_174: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_175: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_176: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 0
    str_177: db 108, 111, 103, 105, 99, 111, 0
    str_178: db 114, 101, 97, 108, 54, 52, 0
    str_179: db 101, 110, 116, 56, 0
    str_180: db 101, 110, 116, 49, 54, 0
    str_181: db 101, 110, 116, 51, 50, 0
    str_182: db 110, 97, 116, 56, 0
    str_183: db 110, 97, 116, 49, 54, 0
    str_184: db 110, 97, 116, 51, 50, 0
    str_185: db 110, 97, 116, 54, 52, 0
    str_186: db 114, 101, 97, 108, 51, 50, 0
    str_187: db 101, 110, 116, 54, 52, 0
    str_188: db 58, 0
    str_189: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 115, 111, 108, 111, 32, 100, 101, 32, 0
    str_190: db 32, 97, 32, 0
    str_191: db 59, 32, 117, 115, 97, 32, 0
    str_192: db 40, 120, 41, 10, 0
    str_193: db 58, 0
    str_194: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 101, 108, 32, 110, 117, 109, 101, 114, 111, 32, 0
    str_195: db 32, 110, 111, 32, 99, 97, 98, 101, 32, 101, 110, 32, 0
    str_196: db 10, 0
    str_197: db 116, 105, 112, 111, 115, 32, 105, 110, 99, 111, 109, 112, 97, 116, 105, 98, 108, 101, 115, 59, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 117, 110, 111, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 99, 111, 110, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 111, 32, 114, 101, 97, 108, 54, 52, 40, 120, 41, 0
    str_198: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 59, 32, 117, 115, 97, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 112, 97, 114, 97, 32, 99, 111, 110, 118, 101, 114, 116, 105, 114, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_199: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 116, 101, 120, 116, 111, 0
    str_200: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_201: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 120, 10, 0
    str_202: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_203: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 108, 10, 0
    str_204: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 120, 10, 0
    str_205: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_206: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_207: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_208: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_209: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_210: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_211: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_212: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_213: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_214: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_215: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_216: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_217: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 108, 10, 0
    str_218: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 120, 10, 0
    str_219: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 101, 97, 120, 10, 0
    str_220: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 114, 97, 120, 10, 0
    str_221: db 32, 32, 32, 32, 115, 104, 108, 32, 0
    str_222: db 44, 32, 49, 10, 0
    str_223: db 44, 32, 50, 10, 0
    str_224: db 44, 32, 51, 10, 0
    str_225: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 0
    str_226: db 44, 32, 0
    str_227: db 44, 32, 0
    str_228: db 115, 115, 32, 0
    str_229: db 115, 100, 32, 0
    str_230: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_231: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_232: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_233: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_234: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_235: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_236: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_237: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_238: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_239: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_240: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_241: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_242: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_243: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_244: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_245: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_246: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_247: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_248: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 115, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_249: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_250: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 76, 0
    str_251: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_252: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_253: db 10, 46, 76, 0
    str_254: db 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_255: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_256: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_257: db 32, 32, 32, 32, 97, 100, 100, 0
    str_258: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 46, 76, 0
    str_259: db 58, 10, 0
    str_260: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 114, 101, 97, 108, 101, 115, 0
    str_261: db 91, 114, 101, 108, 32, 0
    str_262: db 93, 0
    str_263: db 91, 114, 98, 112, 32, 45, 32, 0
    str_264: db 93, 0
    str_265: db 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_266: db 93, 0
    str_267: db 101, 0
    str_268: db 110, 101, 0
    str_269: db 98, 0
    str_270: db 98, 101, 0
    str_271: db 97, 0
    str_272: db 97, 101, 0
    str_273: db 108, 0
    str_274: db 108, 101, 0
    str_275: db 103, 0
    str_276: db 103, 101, 0
    str_277: db 32, 32, 32, 32, 115, 101, 116, 0
    str_278: db 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_279: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 115, 32, 0
    str_280: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 0
    str_281: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_282: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_283: db 32, 32, 32, 32, 115, 101, 116, 97, 32, 97, 108, 10, 0
    str_284: db 32, 32, 32, 32, 115, 101, 116, 97, 101, 32, 97, 108, 10, 0
    str_285: db 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 110, 112, 32, 99, 108, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_286: db 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 112, 32, 99, 108, 10, 32, 32, 32, 32, 111, 114, 32, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_287: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_288: db 32, 32, 32, 32, 106, 98, 101, 32, 46, 76, 0
    str_289: db 32, 32, 32, 32, 106, 98, 32, 46, 76, 0
    str_290: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_291: db 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 76, 0
    str_292: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_293: db 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_294: db 10, 46, 76, 0
    str_295: db 58, 10, 0
    str_296: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 0
    str_297: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 0
    str_298: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 0
    str_299: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_300: db 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 0
    str_301: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 0
    str_302: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_303: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_304: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_305: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 97, 120, 44, 32, 0
    str_306: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_307: db 32, 32, 32, 32, 99, 113, 111, 10, 32, 32, 32, 32, 105, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_308: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_309: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_310: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_311: db 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 99, 120, 10, 0
    str_312: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 56, 10, 0
    str_313: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 100, 120, 44, 32, 0
    str_314: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 115, 97, 114, 32, 114, 99, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 100, 120, 44, 32, 114, 99, 120, 10, 0
    str_315: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_316: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 0
    str_317: db 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_318: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_319: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_320: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_321: db 99, 108, 10, 0
    str_322: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_323: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_324: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 50, 93, 10, 0
    str_325: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_326: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 52, 93, 10, 0
    str_327: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_328: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 56, 93, 10, 0
    str_329: db 0
    str_330: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_331: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_332: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_333: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_334: db 32, 32, 32, 32, 97, 100, 100, 0
    str_335: db 32, 32, 32, 32, 115, 117, 98, 0
    str_336: db 32, 32, 32, 32, 109, 117, 108, 0
    str_337: db 32, 32, 32, 32, 100, 105, 118, 0
    str_338: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_339: db 120, 109, 109, 48, 44, 32, 0
    str_340: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_341: db 99, 108, 10, 0
    str_342: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_343: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_344: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_345: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_346: db 114, 99, 120, 10, 0
    str_347: db 32, 32, 32, 32, 97, 100, 100, 0
    str_348: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_349: db 32, 32, 32, 32, 109, 117, 108, 0
    str_350: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_351: db 32, 32, 32, 32, 115, 117, 98, 0
    str_352: db 32, 32, 32, 32, 100, 105, 118, 0
    str_353: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_354: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_355: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_356: db 46, 76, 0
    str_357: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_358: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_359: db 46, 76, 0
    str_360: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_361: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_362: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_363: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_364: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_365: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_366: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_367: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_368: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_369: db 93, 10, 0
    str_370: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_371: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_372: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_373: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_374: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_375: db 93, 10, 0
    str_376: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_377: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_378: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_379: db 93, 10, 0
    str_380: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_381: db 93, 10, 0
    str_382: db 91, 114, 99, 120, 93, 10, 0
    str_383: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_384: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_385: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_386: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_387: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_388: db 91, 114, 99, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 44, 32, 0
    str_389: db 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 114, 57, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_390: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_391: db 93, 10, 0
    str_392: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_393: db 93, 10, 0
    str_394: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_395: db 114, 97, 120, 0
    str_396: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_397: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_398: db 93, 10, 0
    str_399: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_400: db 93, 10, 0
    str_401: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_402: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_403: db 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 108, 97, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_404: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_405: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_406: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_407: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_408: db 91, 114, 98, 112, 32, 45, 32, 0
    str_409: db 93, 10, 0
    str_410: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_411: db 91, 114, 101, 108, 32, 0
    str_412: db 93, 10, 0
    str_413: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_414: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_415: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_416: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_417: db 93, 10, 0
    str_418: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_419: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_420: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_421: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_422: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_423: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_424: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_425: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_426: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_427: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_428: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_429: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_430: db 114, 99, 120, 0
    str_431: db 114, 100, 120, 0
    str_432: db 114, 56, 0
    str_433: db 114, 57, 0
    str_434: db 114, 100, 105, 0
    str_435: db 114, 115, 105, 0
    str_436: db 114, 100, 120, 0
    str_437: db 114, 99, 120, 0
    str_438: db 114, 56, 0
    str_439: db 114, 57, 0
    str_440: db 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_441: db 93, 10, 0
    str_442: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_443: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_444: db 93, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_445: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_446: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_447: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_448: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_449: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_450: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_451: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_452: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_453: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_454: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_455: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_456: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_457: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_458: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 0
    str_459: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 91, 114, 101, 108, 32, 0
    str_460: db 93, 10, 0
    str_461: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 49, 48, 10, 0
    str_462: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_463: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_464: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_465: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_466: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_467: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_468: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_469: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_470: db 95, 95, 0
    str_471: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_472: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_473: db 93, 10, 0
    str_474: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_475: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_476: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_477: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_478: db 93, 10, 0
    str_479: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_480: db 114, 97, 120, 0
    str_481: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_482: db 114, 97, 120, 0
    str_483: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_484: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_485: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_486: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_487: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 0
    str_488: db 114, 97, 120, 0
    str_489: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_490: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_491: db 91, 114, 99, 120, 93, 10, 0
    str_492: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_493: db 44, 32, 0
    str_494: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_495: db 44, 32, 0
    str_496: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_497: db 44, 32, 0
    str_498: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_499: db 32, 32, 32, 32, 106, 0
    str_500: db 32, 46, 76, 0
    str_501: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_502: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_503: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_504: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_505: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_506: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_507: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_508: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_509: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_510: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_511: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_512: db 46, 76, 0
    str_513: db 58, 10, 0
    str_514: db 46, 76, 0
    str_515: db 58, 10, 0
    str_516: db 46, 76, 0
    str_517: db 58, 10, 0
    str_518: db 32, 46, 76, 0
    str_519: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_520: db 32, 32, 32, 32, 106, 109, 112, 0
    str_521: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_522: db 44, 32, 0
    str_523: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_524: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_525: db 91, 114, 98, 112, 32, 45, 32, 0
    str_526: db 93, 0
    str_527: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_528: db 44, 32, 114, 97, 120, 10, 0
    str_529: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_530: db 93, 44, 32, 114, 97, 120, 10, 0
    str_531: db 101, 110, 0
    str_532: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_533: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_534: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_535: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_536: db 32, 32, 32, 32, 106, 97, 0
    str_537: db 32, 32, 32, 32, 106, 103, 0
    str_538: db 32, 32, 32, 32, 106, 97, 101, 0
    str_539: db 32, 32, 32, 32, 106, 103, 101, 0
    str_540: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_541: db 32, 32, 32, 32, 106, 97, 101, 0
    str_542: db 32, 32, 32, 32, 106, 103, 101, 0
    str_543: db 32, 32, 32, 32, 106, 109, 112, 0
    str_544: db 32, 32, 32, 32, 106, 98, 0
    str_545: db 32, 32, 32, 32, 106, 108, 0
    str_546: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_547: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_548: db 93, 10, 0
    str_549: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_550: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_551: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_552: db 44, 32, 0
    str_553: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_554: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_555: db 91, 114, 98, 112, 32, 45, 32, 0
    str_556: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_557: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_558: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_559: db 93, 44, 32, 48, 10, 0
    str_560: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_561: db 93, 44, 32, 48, 10, 0
    str_562: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 0
    str_563: db 32, 43, 32, 0
    str_564: db 93, 44, 32, 48, 10, 0
    str_565: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_566: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_567: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_568: db 93, 10, 0
    str_569: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_570: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_571: db 93, 10, 0
    str_572: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_573: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_574: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_575: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_576: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_577: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_578: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_579: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_580: db 114, 100, 120, 0
    str_581: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_582: db 93, 10, 0
    str_583: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_584: db 93, 10, 0
    str_585: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_586: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_587: db 114, 97, 120, 0
    str_588: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_589: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_590: db 114, 97, 120, 0
    str_591: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_592: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_593: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_594: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_595: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_596: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_597: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_598: db 114, 100, 120, 0
    str_599: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_600: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_601: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_602: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_603: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_604: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_605: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_606: db 114, 100, 120, 0
    str_607: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_608: db 91, 114, 99, 120, 93, 10, 0
    str_609: db 32, 32, 32, 32, 97, 100, 100, 0
    str_610: db 32, 32, 32, 32, 115, 117, 98, 0
    str_611: db 32, 32, 32, 32, 109, 117, 108, 0
    str_612: db 32, 32, 32, 32, 100, 105, 118, 0
    str_613: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_614: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_615: db 99, 108, 10, 0
    str_616: db 114, 99, 120, 10, 0
    str_617: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_618: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_619: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_620: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_621: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_622: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_623: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_624: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_625: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_626: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_627: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_628: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_629: db 113, 119, 111, 114, 100, 32, 0
    str_630: db 113, 119, 111, 114, 100, 32, 0
    str_631: db 44, 32, 0
    str_632: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_633: db 114, 97, 120, 10, 0
    str_634: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_635: db 99, 108, 10, 0
    str_636: db 114, 99, 120, 10, 0
    str_637: db 114, 97, 120, 10, 0
    str_638: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_639: db 32, 32, 32, 32, 97, 100, 100, 0
    str_640: db 32, 32, 32, 32, 109, 117, 108, 0
    str_641: db 120, 109, 109, 48, 44, 32, 0
    str_642: db 32, 32, 32, 32, 109, 111, 118, 0
    str_643: db 120, 109, 109, 49, 44, 32, 0
    str_644: db 32, 32, 32, 32, 115, 117, 98, 0
    str_645: db 32, 32, 32, 32, 100, 105, 118, 0
    str_646: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_647: db 32, 32, 32, 32, 109, 111, 118, 0
    str_648: db 44, 32, 120, 109, 109, 48, 10, 0
    str_649: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_650: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_651: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_652: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_653: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_654: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_655: db 32, 32, 32, 32, 59, 32, 76, 0
    str_656: db 58, 32, 0
    str_657: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_658: db 93, 44, 32, 114, 97, 120, 10, 0
    str_659: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_660: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_661: db 32, 32, 32, 32, 106, 109, 112, 0
    str_662: db 32, 32, 32, 32, 106, 109, 112, 0
    str_663: db 32, 32, 32, 32, 106, 109, 112, 0
    str_664: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 99, 97, 115, 111, 39, 32, 111, 32, 39, 100, 101, 102, 101, 99, 116, 111, 39, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 39, 115, 101, 103, 117, 110, 39, 0
    str_665: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_666: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_667: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_668: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_669: db 32, 32, 32, 32, 106, 109, 112, 0
    str_670: db 32, 32, 32, 32, 106, 109, 112, 0
    str_671: db 59, 0
    str_672: db 32, 32, 32, 32, 59, 0
    str_673: db 46, 76, 0
    str_674: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_675: db 32, 32, 32, 32, 106, 0
    str_676: db 32, 32, 32, 32, 114, 101, 116, 0
    str_677: db 103, 108, 111, 98, 97, 108, 32, 0
    str_678: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_679: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_680: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_681: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_682: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_683: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_684: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_685: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_686: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_687: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_688: db 91, 72, 68, 82, 93, 32, 0
    str_689: db 91, 76, 65, 66, 93, 32, 0
    str_690: db 91, 74, 77, 80, 93, 32, 0
    str_691: db 91, 74, 67, 67, 93, 32, 0
    str_692: db 91, 82, 69, 84, 93, 32, 0
    str_693: db 91, 67, 79, 77, 93, 32, 0
    str_694: db 91, 73, 78, 83, 93, 32, 0
    str_695: db 10, 0
    str_696: db 103, 108, 111, 98, 97, 108, 32, 0
    str_697: db 104, 117, 95, 0
    str_698: db 95, 95, 0
    str_699: db 104, 117, 95, 0
    str_700: db 95, 95, 0
    str_701: db 58, 10, 0
    str_702: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_703: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_704: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_705: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_706: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_707: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_708: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_709: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_710: db 44, 32, 0
    str_711: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_712: db 93, 44, 32, 0
    str_713: db 114, 99, 120, 10, 0
    str_714: db 114, 100, 105, 10, 0
    str_715: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 43, 32, 0
    str_716: db 93, 10, 0
    str_717: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_718: db 44, 32, 114, 97, 120, 10, 0
    str_719: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_720: db 93, 44, 32, 114, 97, 120, 10, 0
    str_721: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_722: db 44, 32, 0
    str_723: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_724: db 93, 44, 32, 0
    str_725: db 114, 99, 120, 10, 0
    str_726: db 114, 100, 120, 10, 0
    str_727: db 114, 56, 10, 0
    str_728: db 114, 57, 10, 0
    str_729: db 114, 100, 105, 10, 0
    str_730: db 114, 115, 105, 10, 0
    str_731: db 114, 100, 120, 10, 0
    str_732: db 114, 99, 120, 10, 0
    str_733: db 114, 56, 10, 0
    str_734: db 114, 57, 10, 0
    str_735: db 46, 76, 114, 101, 116, 95, 0
    str_736: db 58, 10, 0
    str_737: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_738: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_739: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_740: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_741: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_742: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_743: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_744: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_745: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_746: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_747: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_748: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_749: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_750: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_751: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_752: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_753: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_754: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_755: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_756: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_757: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_758: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_759: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_760: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_761: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_762: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_763: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_764: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_765: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_766: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_767: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_768: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_769: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_770: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_771: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_772: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_773: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_774: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_775: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_776: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_777: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_778: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_779: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_780: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_781: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_782: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_783: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_784: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_785: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_786: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_787: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_788: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_789: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_790: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_791: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_792: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_793: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_794: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_795: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_796: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_797: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_798: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_799: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_800: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_801: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_802: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_803: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_804: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_805: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_806: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_807: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_808: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_809: db 58, 32, 100, 100, 32, 0
    str_810: db 58, 32, 100, 113, 32, 0
    str_811: db 46, 48, 0
    str_812: db 44, 32, 48, 0
    str_813: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_814: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_815: db 58, 32, 100, 98, 32, 0
    str_816: db 44, 32, 0
    str_817: db 48, 10, 0
    str_818: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_819: db 32, 32, 32, 32, 0
    str_820: db 58, 32, 100, 100, 32, 0
    str_821: db 58, 32, 100, 113, 32, 0
    str_822: db 45, 0
    str_823: db 48, 46, 48, 0
    str_824: db 46, 48, 0
    str_825: db 44, 32, 48, 0
    str_826: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_827: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_828: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_829: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_830: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_831: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 0
    str_832: db 58, 32, 114, 101, 115, 98, 32, 0
    str_833: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_834: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_835: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_836: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_837: db 116, 101, 110, 111, 99, 104, 0
    str_838: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_839: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_840: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 101, 115, 0
    str_841: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 0
    str_842: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 110, 116, 101, 115, 32, 100, 101, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_843: db 102, 105, 106, 97, 0
    str_844: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_845: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_846: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_847: db 97, 110, 99, 104, 111, 32, 100, 101, 32, 99, 97, 109, 112, 111, 32, 100, 101, 32, 98, 105, 116, 115, 32, 105, 110, 118, 195, 161, 108, 105, 100, 111, 0
    str_848: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_849: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_850: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_851: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_852: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_853: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_854: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_855: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_856: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_857: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_858: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_859: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_860: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_861: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_862: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 102, 117, 110, 99, 105, 111, 110, 39, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 101, 120, 116, 101, 114, 110, 97, 39, 0
    str_863: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_864: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_865: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_866: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_867: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_868: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_869: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_870: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_871: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_872: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_873: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_874: db 101, 120, 116, 101, 114, 110, 32, 0
    str_875: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_876: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_877: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_878: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_879: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_880: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_881: db 10, 0
    str_882: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0
    str_883: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 98, 195, 186, 102, 101, 114, 10, 0
    str_884: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 116, 97, 98, 108, 97, 10, 0
    str_885: db 99, 111, 100, 105, 99, 101, 0
    str_886: db 99, 195, 179, 100, 105, 99, 101, 0
    str_887: db 102, 117, 110, 99, 105, 111, 110, 0
    str_888: db 102, 117, 110, 99, 105, 195, 179, 110, 0
    str_889: db 118, 97, 114, 105, 97, 98, 108, 101, 0
    str_890: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 0
    str_891: db 103, 108, 111, 98, 97, 108, 0
    str_892: db 112, 117, 98, 108, 105, 99, 111, 0
    str_893: db 112, 195, 186, 98, 108, 105, 99, 111, 0
    str_894: db 101, 120, 112, 111, 114, 116, 97, 114, 0
    str_895: db 101, 120, 116, 101, 114, 110, 97, 0
    str_896: db 115, 105, 0
    str_897: db 115, 105, 110, 111, 95, 115, 105, 0
    str_898: db 115, 105, 110, 111, 0
    str_899: db 109, 105, 101, 110, 116, 114, 97, 115, 0
    str_900: db 114, 111, 109, 112, 101, 114, 0
    str_901: db 99, 111, 110, 116, 105, 110, 117, 97, 114, 0
    str_902: db 114, 101, 116, 111, 114, 110, 97, 114, 0
    str_903: db 118, 101, 114, 100, 97, 100, 101, 114, 111, 0
    str_904: db 102, 97, 108, 115, 111, 0
    str_905: db 110, 117, 108, 111, 0
    str_906: db 101, 110, 116, 54, 52, 0
    str_907: db 110, 97, 116, 56, 0
    str_908: db 99, 97, 114, 97, 99, 0
    str_909: db 108, 111, 103, 105, 99, 111, 0
    str_910: db 108, 195, 179, 103, 105, 99, 111, 0
    str_911: db 116, 101, 120, 116, 111, 0
    str_912: db 112, 117, 110, 116, 101, 114, 111, 0
    str_913: db 100, 105, 114, 0
    str_914: db 114, 101, 97, 108, 54, 52, 0
    str_915: db 112, 97, 114, 97, 0
    str_916: db 101, 110, 116, 56, 0
    str_917: db 101, 110, 116, 49, 54, 0
    str_918: db 101, 110, 116, 51, 50, 0
    str_919: db 110, 97, 116, 49, 54, 0
    str_920: db 110, 97, 116, 51, 50, 0
    str_921: db 110, 97, 116, 54, 52, 0
    str_922: db 114, 101, 97, 108, 51, 50, 0
    str_923: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_924: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_925: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_926: db 115, 101, 103, 117, 110, 0
    str_927: db 115, 101, 103, 195, 186, 110, 0
    str_928: db 99, 97, 115, 111, 0
    str_929: db 100, 101, 102, 101, 99, 116, 111, 0
    str_930: db 117, 110, 105, 111, 110, 0
    str_931: db 117, 110, 105, 195, 179, 110, 0
    str_932: db 69, 114, 114, 111, 114, 58, 32, 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 98, 195, 186, 102, 101, 114, 32, 65, 83, 77, 10, 0
    str_933: db 57, 50, 50, 51, 51, 55, 50, 48, 51, 54, 56, 53, 52, 55, 55, 53, 56, 48, 56, 0
    str_934: db 114, 49, 50, 0
    str_935: db 114, 49, 51, 0
    str_936: db 114, 49, 52, 0
    str_937: db 114, 49, 53, 0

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
