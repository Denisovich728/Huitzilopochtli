; Generado por Xochiquetzal v0.6 (optimizador en .hu)
bits 64
default rel

section .text
global hu_crecer_carac
hu_crecer_carac:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L200: variable np: puntero carac = memoria.damebloque(nuevo);
    mov rax, r14
    call rt_mem_damebloque
    mov r15, rax
    ; L201: si np == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L3
    ; L202: error_en(0, "sin memoria al ampliar búfer", 0, 0);
    mov rax, 0
    push rax
    lea rax, [rel str_0]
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
    jmp .L2
.L3:
.L2:
    ; L203: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L6
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L6:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L5
    ; L204: memoria.copialoya(np, p, viejo);
    mov rax, r15
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    mov rdx, rax
    pop rcx
    pop rax
    call rt_mem_copialoya
    ; L205: memoria.adiosbloque(p);
    mov rax, r12
    call rt_mem_adiosbloque
    jmp .L4
.L5:
.L4:
    ; L206: retornar np;
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_crecer_ent64
hu_crecer_ent64:
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L209: variable np: puntero ent64 = memoria.damebloque(nuevo * 8);
    mov rax, r14
    shl rax, 3
    call rt_mem_damebloque
    mov r15, rax
    ; L210: si np == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L9
    ; L211: error_en(0, "sin memoria al ampliar tabla", 0, 0);
    mov rax, 0
    push rax
    lea rax, [rel str_1]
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
    jmp .L8
.L9:
.L8:
    ; L212: si p != nulo && viejo > 0:
    mov rax, r12
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L12
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
.L12:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L11
    ; L213: memoria.copialoya(np, p, viejo * 8);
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
    ; L214: memoria.adiosbloque(p);
    mov rax, r12
    call rt_mem_adiosbloque
    jmp .L10
.L11:
.L10:
    ; L215: retornar np;
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_init_tablas
hu_init_tablas:
    sub rsp, 8
    ; L218: cap_asm = 2097152;
    mov rax, 2097152
    mov qword [rel glob_cap_asm], rax
    ; L219: buf_asm = crecer_carac(nulo, 0, cap_asm);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_asm]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_carac
    mov qword [rel glob_buf_asm], rax
    ; L220: cap_fuente_total = 2097152;
    mov rax, 2097152
    mov qword [rel glob_cap_fuente_total], rax
    ; L221: buf_fuente_total = crecer_carac(nulo, 0, cap_fuente_total);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_fuente_total]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_carac
    mov qword [rel glob_buf_fuente_total], rax
    ; L222: cap_tok = 131072;
    mov rax, 131072
    mov qword [rel glob_cap_tok], rax
    ; L223: tok_tipo = crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_tipo], rax
    ; L224: tok_ini = crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_ini], rax
    ; L225: tok_len = crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_len], rax
    ; L226: tok_val = crecer_ent64(nulo, 0, cap_tok);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_val], rax
    ; L227: cap_cad = 2048;
    mov rax, 2048
    mov qword [rel glob_cap_cad], rax
    ; L228: cad_ini = crecer_ent64(nulo, 0, cap_cad);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_cad_ini], rax
    ; L229: cad_len = crecer_ent64(nulo, 0, cap_cad);
    xor rax, rax
    push rax
    mov rax, 0
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_cad_len], rax
    add rsp, 8
    ret

global hu_em_carac
hu_em_carac:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L232: si (pos_asm + 16) >= cap_asm:
    mov rax, [rel glob_pos_asm]
    add rax, 16
    push rax
    mov rax, [rel glob_cap_asm]
    pop rcx
    cmp rcx, rax
    jl .L16
    ; L233: variable nuevo_asm: ent64 = cap_asm * 2;
    mov rax, [rel glob_cap_asm]
    shl rax, 1
    mov r13, rax
    ; L234: buf_asm = crecer_carac(buf_asm, cap_asm, nuevo_asm);
    mov rax, [rel glob_buf_asm]
    push rax
    mov rax, [rel glob_cap_asm]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_carac
    mov qword [rel glob_buf_asm], rax
    ; L235: cap_asm = nuevo_asm;
    mov rax, r13
    mov qword [rel glob_cap_asm], rax
    jmp .L15
.L16:
.L15:
    ; L236: buf_asm[pos_asm] = c;
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    ; L237: pos_asm += 1;
    add qword [rel glob_pos_asm], 1
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    ; L240: em_carac('\n');
    mov rdi, 10
    call hu_em_carac
    add rsp, 8
    ret

global hu_em_texto
hu_em_texto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L243: variable i: ent64 = 0;
    mov r13, 0
    ; L244: mientras s[i] != '\0':
.L19:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L20
    ; L245: em_carac(s[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    ; L246: i += 1;
    add r13, 1
    jmp .L19
.L20:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_rango
hu_em_rango:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L249: variable i: ent64 = 0;
    mov r14, 0
    ; L250: mientras i < len:
.L22:
    cmp r14, r13
    jge .L23
    ; L251: em_carac(fuente_src[ini + i]);
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    ; L252: i += 1;
    add r14, 1
    jmp .L22
.L23:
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
    mov r12, rdi
    ; L255: si n < 0:
    cmp r12, 0
    jge .L26
    ; L256: em_carac('-');
    mov rdi, 45
    call hu_em_carac
    ; L257: n = -n;
    mov rax, r12
    neg rax
    mov r12, rax
    ; L259: si n < 0:
    cmp r12, 0
    jge .L28
    ; L260: em_texto("9223372036854775808");
    lea rdi, [rel str_2]
    call hu_em_texto
    ; L261: retornar;
    jmp .Lret_24
.L28:
    jmp .L25
.L26:
.L25:
    ; L262: si n == 0:
    cmp r12, 0
    jne .L30
    ; L263: em_carac('0');
    mov rdi, 48
    call hu_em_carac
    ; L264: retornar;
    jmp .Lret_24
.L30:
    ; L265: variable dig: carac[24];
    ; L266: variable k: ent64 = 0;
    mov r13, 0
    ; L267: mientras n > 0:
.L31:
    cmp r12, 0
    jle .L32
    ; L268: dig[k] = carac((n % 10) + 48);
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
    ; L269: n /= 10;
    mov rax, 10
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    ; L270: k += 1;
    add r13, 1
    jmp .L31
.L32:
    ; L271: mientras k > 0:
.L33:
    cmp r13, 0
    jle .L34
    ; L272: k -= 1;
    sub r13, 1
    ; L273: em_carac(dig[k]);
    mov rax, r13
    lea rcx, [rbp - 24]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    jmp .L33
.L34:
.Lret_24:
    add rsp, 32
    pop r13
    pop r12
    pop rbp
    ret

global hu_em_reg
hu_em_reg:
    push r12
    mov r12, rdi
    ; L276: si r == 12:
    cmp r12, 12
    jne .L37
    ; L277: em_texto("r12");
    lea rdi, [rel str_3]
    call hu_em_texto
    jmp .L36
.L37:
    cmp r12, 13
    jne .L38
    ; L279: em_texto("r13");
    lea rdi, [rel str_4]
    call hu_em_texto
    jmp .L36
.L38:
    cmp r12, 14
    jne .L39
    ; L281: em_texto("r14");
    lea rdi, [rel str_5]
    call hu_em_texto
    jmp .L36
.L39:
    ; L283: em_texto("r15");
    lea rdi, [rel str_6]
    call hu_em_texto
.L36:
    pop r12
    ret

global hu_escribir_rango
hu_escribir_rango:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L289: variable i: ent64 = 0;
    mov r14, 0
    ; L290: mientras i < len && i < 255:
.L41:
    mov rax, r14
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L43
    mov rax, r14
    cmp rax, 255
    setl al
    movzx rax, al
.L43:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L42
    ; L291: msg_buf[i] = fuente_src[ini + i];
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
    ; L292: i += 1;
    add r14, 1
    jmp .L41
.L42:
    ; L293: msg_buf[i] = '\0';
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L294: consola.escribir(dir(msg_buf));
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
    ; L297: variable i: ent64 = 0;
    mov r13, 0
    ; L298: variable m: ent64 = 0;
    mov r14, 0
    ; L299: mientras m < num_umod:
.L45:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L46
    ; L300: si pos >= umod_src_ini[m] && pos < umod_src_fin[m]:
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
    jz .L49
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
.L49:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L48
    ; L301: i = umod_src_ini[m];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L302: romper;
    jmp .L46
.L48:
    ; L303: m += 1;
    add r14, 1
    jmp .L45
.L46:
    ; L304: variable linea: ent64 = 1;
    mov r15, 1
    ; L305: mientras i < pos && fuente_src[i] != '\0':
.L50:
    mov rax, r13
    cmp rax, r12
    setl al
    movzx rax, al
    test rax, rax
    jz .L52
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L52:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L51
    ; L306: si fuente_src[i] == '\n':
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L54
    ; L307: linea += 1;
    add r15, 1
    jmp .L53
.L54:
.L53:
    ; L308: i += 1;
    add r13, 1
    jmp .L50
.L51:
    ; L309: retornar linea;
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
    ; L312: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L313: consola.escribir(":");
    lea rdi, [rel str_7]
    call rt_consola_escribir
    ; L314: consola.escribir_ent(linea_de(pos));
    mov rdi, r12
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L315: consola.escribir(": error: ");
    lea rdi, [rel str_8]
    call rt_consola_escribir
    ; L316: consola.escribir(msg);
    mov rdi, r13
    call rt_consola_escribir
    ; L317: si len > 0:
    cmp r15, 0
    jle .L57
    ; L318: consola.escribir(" '");
    lea rdi, [rel str_9]
    call rt_consola_escribir
    ; L319: escribir_rango(ini, len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L320: consola.escribir("'");
    lea rdi, [rel str_10]
    call rt_consola_escribir
    jmp .L56
.L57:
.L56:
    ; L321: consola.escribir("\n");
    lea rdi, [rel str_11]
    call rt_consola_escribir
    ; L322: si pos >= 0 && fuente_src[0] != '\0':
    mov rax, r12
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L60
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L60:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L59
    ; L323: variable l_ini: ent64 = pos;
    mov rax, r12
    mov [rbp - 8], rax
    ; L324: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L61:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L63
    mov rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L63:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L62
    ; L325: l_ini -= 1;
    sub qword [rbp - 8], 1
    jmp .L61
.L62:
    ; L326: variable l_fin: ent64 = pos;
    mov rax, r12
    mov [rbp - 16], rax
    ; L327: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L64:
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L66
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L66:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L67
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L67:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L65
    ; L328: l_fin += 1;
    add qword [rbp - 16], 1
    jmp .L64
.L65:
    ; L329: si l_fin > l_ini:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L69
    ; L330: consola.escribir("  ");
    lea rdi, [rel str_12]
    call rt_consola_escribir
    ; L331: escribir_rango(l_ini, l_fin - l_ini);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    sub rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_escribir_rango
    ; L332: consola.escribir("\n  ");
    lea rdi, [rel str_13]
    call rt_consola_escribir
    ; L333: variable k: ent64 = l_ini;
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
    ; L334: mientras k < pos:
.L70:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L71
    ; L335: variable ch: ent64 = ent64(fuente_src[k]);
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L336: si ch == 9:
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L73
    ; L337: consola.escribir("\t");
    lea rdi, [rel str_14]
    call rt_consola_escribir
    jmp .L72
.L73:
    mov rax, [rbp - 32]
    cmp rax, 128
    setl al
    movzx rax, al
    test rax, rax
    jnz .L75
    mov rax, [rbp - 32]
    cmp rax, 192
    setge al
    movzx rax, al
.L75:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L74
    ; L339: consola.escribir(" ");
    lea rdi, [rel str_15]
    call rt_consola_escribir
    jmp .L72
.L74:
.L72:
    ; L340: k += 1;
    add qword [rbp - 24], 1
    jmp .L70
.L71:
    ; L341: consola.escribir("^\n");
    lea rdi, [rel str_16]
    call rt_consola_escribir
    jmp .L68
.L69:
.L68:
    jmp .L58
.L59:
.L58:
    ; L342: sistema.terminalo(1);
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
    ; L345: si tok_tipo[idx_tok] == 3:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L78
    ; L346: error_en(tok_ini[idx_tok], msg, tok_ini[idx_tok], tok_len[idx_tok]);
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
    jmp .L77
.L78:
.L77:
    ; L347: error_en(tok_ini[idx_tok], msg, 0, 0);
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
    ; L350: variable k: ent64 = idx_tok - 1;
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    ; L351: si k < 0:
    cmp r15, 0
    jge .L81
    ; L352: k = 0;
    mov rax, 0
    mov r15, rax
    jmp .L80
.L81:
.L80:
    ; L353: error_en(tok_ini[k], msg, ini, len);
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

global hu_longitud_texto
hu_longitud_texto:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L359: variable i: ent64 = 0;
    mov r13, 0
    ; L360: mientras s[i] != '\0':
.L83:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L84
    ; L361: i += 1;
    add r13, 1
    jmp .L83
.L84:
    ; L362: retornar i;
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
    mov r12, rdi
    mov r13, rsi
    ; L365: variable i: ent64 = 0;
    mov r14, 0
    ; L366: mientras a[i] != '\0' && b[i] != '\0':
.L86:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L88
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L88:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L87
    ; L367: si a[i] != b[i]:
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
    je .L90
    ; L368: retornar falso;
    xor rax, rax
    jmp .Lret_85
.L90:
    ; L369: i += 1;
    add r14, 1
    jmp .L86
.L87:
    ; L370: retornar a[i] == b[i];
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
.Lret_85:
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
    ; L373: variable i: ent64 = 0;
    mov r15, 0
    ; L374: mientras i < len:
.L92:
    cmp r15, r13
    jge .L93
    ; L375: si b[i] == '\0' || fuente_src[ini + i] != b[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L96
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
.L96:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L95
    ; L376: retornar falso;
    xor rax, rax
    jmp .Lret_91
.L95:
    ; L377: i += 1;
    add r15, 1
    jmp .L92
.L93:
    ; L378: retornar b[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_91:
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
    ; L381: si l1 != l2:
    cmp r13, r15
    je .L99
    ; L382: retornar falso;
    xor rax, rax
    jmp .Lret_97
.L99:
    ; L383: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L384: mientras i < l1:
.L100:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L101
    ; L385: si fuente_src[i1 + i] != fuente_src[i2 + i]:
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
    je .L103
    ; L386: retornar falso;
    xor rax, rax
    jmp .Lret_97
.L103:
    ; L387: i += 1;
    add qword [rbp - 8], 1
    jmp .L100
.L101:
    ; L388: retornar verdadero;
    mov rax, 1
.Lret_97:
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
    mov r12, rdi
    ; L394: retornar c >= '0' && c <= '9';
    mov rax, r12
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L105
    mov rax, r12
    cmp rax, 57
    setle al
    movzx rax, al
.L105:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_es_letra
hu_es_letra:
    push r12
    mov r12, rdi
    ; L397: retornar (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
    mov rax, r12
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L107
    mov rax, r12
    cmp rax, 122
    setle al
    movzx rax, al
.L107:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L108
    mov rax, r12
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L109
    mov rax, r12
    cmp rax, 90
    setle al
    movzx rax, al
.L109:
    test rax, rax
    setne al
    movzx rax, al
.L108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L110
    mov rax, r12
    cmp rax, 95
    sete al
    movzx rax, al
.L110:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L403: si es_letra(src[i]):
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_letra
    test rax, rax
    jz .L113
    ; L404: retornar 1;
    mov rax, 1
    jmp .Lret_111
.L113:
    ; L405: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L406: si b0 == 195 && (i + 1) < n:
    cmp rax, 195
    sete al
    movzx rax, al
    test rax, rax
    jz .L116
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L116:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L115
    ; L407: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 8], rax
    ; L408: si b1 >= 128 && b1 <= 191 && b1 != 151 && b1 != 183:
    mov rax, [rbp - 8]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L119
    mov rax, [rbp - 8]
    cmp rax, 191
    setle al
    movzx rax, al
.L119:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L120
    mov rax, [rbp - 8]
    cmp rax, 151
    setne al
    movzx rax, al
.L120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L121
    mov rax, [rbp - 8]
    cmp rax, 183
    setne al
    movzx rax, al
.L121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L118
    ; L409: retornar 2;
    mov rax, 2
    jmp .Lret_111
.L118:
    jmp .L114
.L115:
.L114:
    ; L410: si (b0 == 196 || b0 == 197) && (i + 1) < n:
    mov rax, r15
    cmp rax, 196
    sete al
    movzx rax, al
    test rax, rax
    jnz .L124
    mov rax, r15
    cmp rax, 197
    sete al
    movzx rax, al
.L124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L125
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L125:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L123
    ; L411: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 16], rax
    ; L412: si b1 >= 128 && b1 <= 191:
    mov rax, [rbp - 16]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L128
    mov rax, [rbp - 16]
    cmp rax, 191
    setle al
    movzx rax, al
.L128:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L127
    ; L413: retornar 2;
    mov rax, 2
    jmp .Lret_111
.L127:
    jmp .L122
.L123:
.L122:
    ; L414: retornar 0;
    mov rax, 0
.Lret_111:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    ; L417: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L418: si b0 >= 240 && (i + 3) < n:
    cmp rax, 240
    setge al
    movzx rax, al
    test rax, rax
    jz .L132
    mov rax, r13
    add rax, 3
    cmp rax, r14
    setl al
    movzx rax, al
.L132:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L131
    ; L419: retornar 4;
    mov rax, 4
    jmp .Lret_129
.L131:
    ; L420: si b0 >= 224 && (i + 2) < n:
    mov rax, r15
    cmp rax, 224
    setge al
    movzx rax, al
    test rax, rax
    jz .L135
    mov rax, r13
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
.L135:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L134
    ; L421: retornar 3;
    mov rax, 3
    jmp .Lret_129
.L134:
    ; L422: si b0 >= 192 && (i + 1) < n:
    mov rax, r15
    cmp rax, 192
    setge al
    movzx rax, al
    test rax, rax
    jz .L138
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L138:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L137
    ; L423: retornar 2;
    mov rax, 2
    jmp .Lret_129
.L137:
    ; L424: retornar 1;
    mov rax, 1
.Lret_129:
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
    mov r12, rdi
    mov r13, rsi
    ; L427: si rango_igual_cstr(ini, len, "codice") || rango_igual_cstr(ini, len, "códice"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_17]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L142
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_18]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L142:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L141
    ; L428: retornar 10;
    mov rax, 10
    jmp .Lret_139
.L141:
    ; L429: si rango_igual_cstr(ini, len, "funcion") || rango_igual_cstr(ini, len, "función"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_19]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L145
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_20]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L145:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L144
    ; L430: retornar 11;
    mov rax, 11
    jmp .Lret_139
.L144:
    ; L431: si rango_igual_cstr(ini, len, "variable"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_21]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L147
    ; L432: retornar 12;
    mov rax, 12
    jmp .Lret_139
.L147:
    ; L433: si rango_igual_cstr(ini, len, "constante"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_22]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L149
    ; L434: retornar 13;
    mov rax, 13
    jmp .Lret_139
.L149:
    ; L435: si rango_igual_cstr(ini, len, "global"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_23]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L151
    ; L436: retornar 14;
    mov rax, 14
    jmp .Lret_139
.L151:
    ; L437: si rango_igual_cstr(ini, len, "publico") || rango_igual_cstr(ini, len, "público"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L154
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_25]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L154:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L153
    ; L438: retornar 15;
    mov rax, 15
    jmp .Lret_139
.L153:
    ; L439: si rango_igual_cstr(ini, len, "exportar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_26]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L156
    ; L440: retornar 16;
    mov rax, 16
    jmp .Lret_139
.L156:
    ; L441: si rango_igual_cstr(ini, len, "externa"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_27]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L158
    ; L442: retornar 17;
    mov rax, 17
    jmp .Lret_139
.L158:
    ; L443: si rango_igual_cstr(ini, len, "si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_28]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L160
    ; L444: retornar 18;
    mov rax, 18
    jmp .Lret_139
.L160:
    ; L445: si rango_igual_cstr(ini, len, "sino_si"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_29]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L162
    ; L446: retornar 19;
    mov rax, 19
    jmp .Lret_139
.L162:
    ; L447: si rango_igual_cstr(ini, len, "sino"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_30]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L164
    ; L448: retornar 20;
    mov rax, 20
    jmp .Lret_139
.L164:
    ; L449: si rango_igual_cstr(ini, len, "mientras"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_31]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L166
    ; L450: retornar 21;
    mov rax, 21
    jmp .Lret_139
.L166:
    ; L451: si rango_igual_cstr(ini, len, "romper"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_32]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L168
    ; L452: retornar 22;
    mov rax, 22
    jmp .Lret_139
.L168:
    ; L453: si rango_igual_cstr(ini, len, "continuar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_33]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L170
    ; L454: retornar 23;
    mov rax, 23
    jmp .Lret_139
.L170:
    ; L455: si rango_igual_cstr(ini, len, "retornar"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_34]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L172
    ; L456: retornar 24;
    mov rax, 24
    jmp .Lret_139
.L172:
    ; L457: si rango_igual_cstr(ini, len, "verdadero"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_35]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L174
    ; L458: retornar 25;
    mov rax, 25
    jmp .Lret_139
.L174:
    ; L459: si rango_igual_cstr(ini, len, "falso"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_36]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L176
    ; L460: retornar 26;
    mov rax, 26
    jmp .Lret_139
.L176:
    ; L461: si rango_igual_cstr(ini, len, "nulo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_37]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L178
    ; L462: retornar 27;
    mov rax, 27
    jmp .Lret_139
.L178:
    ; L463: si rango_igual_cstr(ini, len, "ent64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_38]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L180
    ; L464: retornar 28;
    mov rax, 28
    jmp .Lret_139
.L180:
    ; L465: si rango_igual_cstr(ini, len, "nat8"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_39]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L182
    ; L466: retornar 29;
    mov rax, 29
    jmp .Lret_139
.L182:
    ; L467: si rango_igual_cstr(ini, len, "carac"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_40]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L184
    ; L468: retornar 30;
    mov rax, 30
    jmp .Lret_139
.L184:
    ; L469: si rango_igual_cstr(ini, len, "logico") || rango_igual_cstr(ini, len, "lógico"):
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
    jnz .L187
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
.L187:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L186
    ; L470: retornar 31;
    mov rax, 31
    jmp .Lret_139
.L186:
    ; L471: si rango_igual_cstr(ini, len, "texto"):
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
    jz .L189
    ; L472: retornar 32;
    mov rax, 32
    jmp .Lret_139
.L189:
    ; L473: si rango_igual_cstr(ini, len, "puntero"):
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
    jz .L191
    ; L474: retornar 33;
    mov rax, 33
    jmp .Lret_139
.L191:
    ; L475: si rango_igual_cstr(ini, len, "dir"):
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
    jz .L193
    ; L476: retornar 36;
    mov rax, 36
    jmp .Lret_139
.L193:
    ; L477: si rango_igual_cstr(ini, len, "real64"):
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
    jz .L195
    ; L478: retornar 37;
    mov rax, 37
    jmp .Lret_139
.L195:
    ; L479: si rango_igual_cstr(ini, len, "para"):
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
    jz .L197
    ; L480: retornar 38;
    mov rax, 38
    jmp .Lret_139
.L197:
    ; L481: si rango_igual_cstr(ini, len, "ent8"):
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
    jz .L199
    ; L482: retornar 40;
    mov rax, 40
    jmp .Lret_139
.L199:
    ; L483: si rango_igual_cstr(ini, len, "ent16"):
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
    jz .L201
    ; L484: retornar 41;
    mov rax, 41
    jmp .Lret_139
.L201:
    ; L485: si rango_igual_cstr(ini, len, "ent32"):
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
    jz .L203
    ; L486: retornar 42;
    mov rax, 42
    jmp .Lret_139
.L203:
    ; L487: si rango_igual_cstr(ini, len, "nat16"):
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
    jz .L205
    ; L488: retornar 43;
    mov rax, 43
    jmp .Lret_139
.L205:
    ; L489: si rango_igual_cstr(ini, len, "nat32"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_52]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L207
    ; L490: retornar 44;
    mov rax, 44
    jmp .Lret_139
.L207:
    ; L491: si rango_igual_cstr(ini, len, "nat64"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_53]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L209
    ; L492: retornar 45;
    mov rax, 45
    jmp .Lret_139
.L209:
    ; L493: si rango_igual_cstr(ini, len, "real32"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_54]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L211
    ; L494: retornar 46;
    mov rax, 46
    jmp .Lret_139
.L211:
    ; L495: si rango_igual_cstr(ini, len, "estructura"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_55]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L213
    ; L496: retornar 47;
    mov rax, 47
    jmp .Lret_139
.L213:
    ; L497: si rango_igual_cstr(ini, len, "enumeracion") || rango_igual_cstr(ini, len, "enumeración"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L216
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_57]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L215
    ; L498: retornar 96;
    mov rax, 96
    jmp .Lret_139
.L215:
    ; L499: si rango_igual_cstr(ini, len, "segun") || rango_igual_cstr(ini, len, "según"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_58]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L219
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_59]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L218
    ; L500: retornar 97;
    mov rax, 97
    jmp .Lret_139
.L218:
    ; L501: si rango_igual_cstr(ini, len, "caso"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_60]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L221
    ; L502: retornar 98;
    mov rax, 98
    jmp .Lret_139
.L221:
    ; L503: si rango_igual_cstr(ini, len, "defecto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_61]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L223
    ; L504: retornar 99;
    mov rax, 99
    jmp .Lret_139
.L223:
    ; L505: si rango_igual_cstr(ini, len, "union") || rango_igual_cstr(ini, len, "unión"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_62]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L226
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_63]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L226:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L225
    ; L506: retornar 100;
    mov rax, 100
    jmp .Lret_139
.L225:
    ; L507: retornar 3;
    mov rax, 3
.Lret_139:
    add rsp, 8
    pop r13
    pop r12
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
    ; L510: si (num_tok + 4) >= cap_tok:
    mov rax, [rel glob_num_tok]
    add rax, 4
    push rax
    mov rax, [rel glob_cap_tok]
    pop rcx
    cmp rcx, rax
    jl .L229
    ; L511: variable ncap: ent64 = cap_tok * 2;
    mov rax, [rel glob_cap_tok]
    shl rax, 1
    mov [rbp - 8], rax
    ; L512: tok_tipo = crecer_ent64(tok_tipo, cap_tok, ncap);
    mov rax, [rel glob_tok_tipo]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_tipo], rax
    ; L513: tok_ini = crecer_ent64(tok_ini, cap_tok, ncap);
    mov rax, [rel glob_tok_ini]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_ini], rax
    ; L514: tok_len = crecer_ent64(tok_len, cap_tok, ncap);
    mov rax, [rel glob_tok_len]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_len], rax
    ; L515: tok_val = crecer_ent64(tok_val, cap_tok, ncap);
    mov rax, [rel glob_tok_val]
    push rax
    mov rax, [rel glob_cap_tok]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_tok_val], rax
    ; L516: cap_tok = ncap;
    mov rax, [rbp - 8]
    mov qword [rel glob_cap_tok], rax
    jmp .L228
.L229:
.L228:
    ; L517: tok_tipo[num_tok] = tipo;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L518: tok_ini[num_tok] = ini;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L519: tok_len[num_tok] = len;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    mov rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L520: tok_val[num_tok] = val;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    mov rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L521: num_tok += 1;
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
    ; L525: variable p: ent64 = i;
    mov rax, r13
    mov r15, rax
    ; L526: si src[p] == '#':
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L232
    ; L527: si (p + 2) < n && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L235
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L235:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L236
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L236:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L234
    ; L528: p += 3;
    add r15, 3
    ; L529: mientras (p + 2) < n:
.L237:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L238
    ; L530: si src[p] == '#' && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
    test rax, rax
    jz .L241
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L241:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L242
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L240
    ; L531: retornar p + 3;
    mov rax, r15
    add rax, 3
    jmp .Lret_230
.L240:
    ; L532: p += 1;
    add r15, 1
    jmp .L237
.L238:
    ; L533: error_en(i, "comentario '###' sin cerrar", 0, 0);
    mov rax, r13
    push rax
    lea rax, [rel str_64]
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
    jmp .L233
.L234:
.L233:
    ; L534: mientras p < n && src[p] != '\n':
.L243:
    mov rax, r15
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L245
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L244
    ; L535: p += 1;
    add r15, 1
    jmp .L243
.L244:
    ; L536: retornar p;
    mov rax, r15
    jmp .Lret_230
.L232:
    ; L537: si src[p] == '/' && (p + 1) < n && src[p + 1] == '*':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L248
    mov rax, r15
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L248:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L249
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
.L249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L247
    ; L538: p += 2;
    add r15, 2
    ; L539: mientras (p + 1) < n:
.L250:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L251
    ; L540: si src[p] == '*' && src[p + 1] == '/':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L254
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
.L254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L253
    ; L541: retornar p + 2;
    mov rax, r15
    add rax, 2
    jmp .Lret_230
.L253:
    ; L542: p += 1;
    add r15, 1
    jmp .L250
.L251:
    ; L543: error_en(i, "comentario '/*' sin cerrar", 0, 0);
    mov rax, r13
    push rax
    lea rax, [rel str_65]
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
    jmp .L246
.L247:
.L246:
    ; L544: retornar i;
    mov rax, r13
.Lret_230:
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
    mov r12, rdi
    ; L548: variable v: ent64 = ent64(c);
    mov rax, r12
    mov r13, rax
    ; L549: si v >= 48 && v <= 57:
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L258
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L258:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L257
    ; L550: retornar v - 48;
    mov rax, r13
    sub rax, 48
    jmp .Lret_255
.L257:
    ; L551: si v >= 65 && v <= 70:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L261
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L261:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L260
    ; L552: retornar v - 55;
    mov rax, r13
    sub rax, 55
    jmp .Lret_255
.L260:
    ; L553: si v >= 97 && v <= 102:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L264
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L264:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L263
    ; L554: retornar v - 87;
    mov rax, r13
    sub rax, 87
    jmp .Lret_255
.L263:
    ; L555: retornar -1;
    mov rax, 1
    neg rax
.Lret_255:
    add rsp, 8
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
    ; L558: variable src: texto = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov r14, rax
    ; L559: variable n: ent64 = base_off + len;
    mov rax, r12
    add rax, r13
    mov r15, rax
    ; L560: variable i: ent64 = base_off;
    mov rax, r12
    mov [rbp - 8], rax
    ; L561: variable al_inicio: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L562: variable tope: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L563: variable agrup: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L564: pila_sangria[0] = 0;
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L567: si len >= 3 && ent64(src[i]) == 239 && ent64(src[i + 1]) == 187 && ent64(src[i + 2]) == 191:
    mov rax, r13
    cmp rax, 3
    setge al
    movzx rax, al
    test rax, rax
    jz .L268
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 239
    sete al
    movzx rax, al
.L268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L269
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 187
    sete al
    movzx rax, al
.L269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L270
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 191
    sete al
    movzx rax, al
.L270:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L267
    ; L568: i += 3;
    add qword [rbp - 8], 3
    jmp .L266
.L267:
.L266:
    ; L570: mientras i < n:
.L271:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L272
    ; L571: si al_inicio == 1:
    mov rax, [rbp - 16]
    cmp rax, 1
    jne .L274
    ; L572: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L276
    ; L573: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L275
.L276:
    ; L575: variable esp: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L576: mientras i < n && src[i] == ' ':
.L277:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L279
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
.L279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L278
    ; L577: esp += 1;
    add qword [rbp - 40], 1
    ; L578: i += 1;
    add qword [rbp - 8], 1
    jmp .L277
.L278:
    ; L579: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L281
    ; L580: romper;
    jmp .L272
.L281:
    ; L581: si src[i] == '\n' || src[i] == 13:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L284
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L283
    ; L582: i += 1;
    add qword [rbp - 8], 1
    ; L583: continuar;
    jmp .L271
.L283:
    ; L584: si src[i] == '\t':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L286
    ; L585: error_en(i, "tabulador prohibido en la sangría; usa espacios (ejemplo: 4 espacios)", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_66]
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
    jmp .L285
.L286:
.L285:
    ; L586: variable tras: ent64 = saltar_comentario(src, i, n);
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
    ; L587: si tras != i:
    mov rax, [rbp - 48]
    cmp rax, [rbp - 8]
    je .L288
    ; L588: i = tras;
    mov rax, [rbp - 48]
    mov qword [rbp - 8], rax
    ; L589: continuar;
    jmp .L271
.L288:
    ; L590: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    ; L591: variable actual: ent64 = pila_sangria[tope];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L592: si esp > actual:
    mov rax, [rbp - 40]
    cmp rax, [rbp - 56]
    jle .L290
    ; L593: si tope >= 62:
    mov rax, [rbp - 24]
    cmp rax, 62
    jl .L292
    ; L594: error_en(i, "demasiados niveles de sangría", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_67]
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
    jmp .L291
.L292:
.L291:
    ; L595: tope += 1;
    add qword [rbp - 24], 1
    ; L596: pila_sangria[tope] = esp;
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L597: agregar_tok(1, i, 0, 0);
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
    jmp .L289
.L290:
    ; L599: mientras esp < pila_sangria[tope] && tope > 0:
.L293:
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
    jz .L295
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L295:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L294
    ; L600: tope -= 1;
    sub qword [rbp - 24], 1
    ; L601: agregar_tok(2, i, 0, 0);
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
    jmp .L293
.L294:
    ; L602: si esp != pila_sangria[tope]:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L297
    ; L603: error_en(i, "sangría inconsistente; alinea el bloque con el mismo número de espacios", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_68]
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
    jmp .L296
.L297:
.L296:
.L289:
.L275:
    jmp .L273
.L274:
.L273:
    ; L605: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L299
    ; L606: romper;
    jmp .L272
.L299:
    ; L608: variable c: carac = src[i];
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 64], rax
    ; L609: si c == ' ' || c == '\t' || c == 13:
    movzx eax, byte [rbp - 64]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L302
    movzx eax, byte [rbp - 64]
    cmp rax, 9
    sete al
    movzx rax, al
.L302:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L303
    movzx eax, byte [rbp - 64]
    cmp rax, 13
    sete al
    movzx rax, al
.L303:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L301
    ; L610: i += 1;
    add qword [rbp - 8], 1
    ; L611: continuar;
    jmp .L271
.L301:
    ; L612: si c == '\n':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L305
    ; L613: i += 1;
    add qword [rbp - 8], 1
    ; L614: al_inicio = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    ; L615: continuar;
    jmp .L271
.L305:
    ; L616: variable tras_c: ent64 = saltar_comentario(src, i, n);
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
    ; L617: si tras_c != i:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 8]
    je .L307
    ; L618: i = tras_c;
    mov rax, [rbp - 72]
    mov qword [rbp - 8], rax
    ; L619: continuar;
    jmp .L271
.L307:
    ; L621: si c == '"':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L309
    ; L622: i += 1;
    add qword [rbp - 8], 1
    ; L623: variable c_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 80], rax
    ; L624: mientras i < n && src[i] != '"' && src[i] != '\n':
.L310:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L312
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L313
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L313:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L311
    ; L625: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L316
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L316:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L315
    ; L626: i += 2;
    add qword [rbp - 8], 2
    ; L627: continuar;
    jmp .L310
.L315:
    ; L628: i += 1;
    add qword [rbp - 8], 1
    jmp .L310
.L311:
    ; L629: variable c_len: ent64 = i - c_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L630: si i >= n || src[i] != '"':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L319
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L319:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L318
    ; L631: error_en(c_ini, "cadena de texto sin cerrar", 0, 0);
    mov rax, [rbp - 80]
    push rax
    lea rax, [rel str_69]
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
    jmp .L317
.L318:
.L317:
    ; L632: i += 1;
    add qword [rbp - 8], 1
    ; L633: agregar_tok(5, c_ini, c_len, 0);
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
    ; L634: continuar;
    jmp .L271
.L309:
    ; L636: si c == '\'':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L321
    ; L637: i += 1;
    add qword [rbp - 8], 1
    ; L638: variable cv: ent64 = 0;
    mov rax, 0
    mov [rbp - 96], rax
    ; L639: si i < n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L323
    ; L640: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L326
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L326:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L325
    ; L641: i += 1;
    add qword [rbp - 8], 1
    ; L642: si src[i] == 'n':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L328
    ; L643: cv = 10;
    mov rax, 10
    mov qword [rbp - 96], rax
    jmp .L327
.L328:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L329
    ; L645: cv = 9;
    mov rax, 9
    mov qword [rbp - 96], rax
    jmp .L327
.L329:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L330
    ; L647: cv = 0;
    mov rax, 0
    mov qword [rbp - 96], rax
    jmp .L327
.L330:
    ; L649: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L327:
    jmp .L324
.L325:
    ; L651: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L324:
    ; L652: i += 1;
    add qword [rbp - 8], 1
    jmp .L322
.L323:
.L322:
    ; L653: si i >= n || src[i] != '\'':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L333
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 39
    setne al
    movzx rax, al
.L333:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L332
    ; L654: error_en(i - 1, "literal de carácter mal formado (ejemplo: 'a' o '\\n')", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_70]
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
    jmp .L331
.L332:
.L331:
    ; L655: i += 1;
    add qword [rbp - 8], 1
    ; L656: agregar_tok(6, i - 1, 0, cv);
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
    ; L657: continuar;
    jmp .L271
.L321:
    ; L659: si es_digito(c):
    movzx eax, byte [rbp - 64]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jz .L335
    ; L660: variable val: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L661: variable base: ent64 = 10;
    mov rax, 10
    mov [rbp - 112], rax
    ; L662: si c == '0' && (i + 1) < n:
    movzx eax, byte [rbp - 64]
    cmp rax, 48
    sete al
    movzx rax, al
    test rax, rax
    jz .L338
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L338:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L337
    ; L663: si src[i + 1] == 'x' || src[i + 1] == 'X':
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
    test rax, rax
    jnz .L341
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 88
    sete al
    movzx rax, al
.L341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L340
    ; L664: base = 16;
    mov rax, 16
    mov qword [rbp - 112], rax
    jmp .L339
.L340:
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 98
    sete al
    movzx rax, al
    test rax, rax
    jnz .L343
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 66
    sete al
    movzx rax, al
.L343:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L342
    ; L666: base = 2;
    mov rax, 2
    mov qword [rbp - 112], rax
    jmp .L339
.L342:
.L339:
    jmp .L336
.L337:
.L336:
    ; L667: si base != 10:
    mov rax, [rbp - 112]
    cmp rax, 10
    je .L345
    ; L668: i += 2;
    add qword [rbp - 8], 2
    ; L669: variable digitos: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L670: variable significativos: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L671: mientras i < n && (src[i] == '_' || (valor_digito(src[i]) >= 0 && valor_digito(src[i]) < base)):
.L346:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L348
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
    test rax, rax
    jnz .L349
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_valor_digito
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L350
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_valor_digito
    cmp rax, [rbp - 112]
    setl al
    movzx rax, al
.L350:
    test rax, rax
    setne al
    movzx rax, al
.L349:
    test rax, rax
    setne al
    movzx rax, al
.L348:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L347
    ; L672: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L352
    ; L673: val = val * base + valor_digito(src[i]);
    mov rax, [rbp - 104]
    imul rax, [rbp - 112]
    push rax
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_valor_digito
    pop rcx
    add rax, rcx
    mov qword [rbp - 104], rax
    ; L674: digitos += 1;
    add qword [rbp - 120], 1
    ; L675: si val != 0:
    mov rax, [rbp - 104]
    cmp rax, 0
    je .L354
    ; L676: significativos += 1;
    add qword [rbp - 128], 1
    jmp .L353
.L354:
.L353:
    jmp .L351
.L352:
.L351:
    ; L677: i += 1;
    add qword [rbp - 8], 1
    jmp .L346
.L347:
    ; L678: si digitos == 0 || (base == 16 && significativos > 16) || (base == 2 && significativos > 64):
    mov rax, [rbp - 120]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L357
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L358
    mov rax, [rbp - 128]
    cmp rax, 16
    setg al
    movzx rax, al
.L358:
    test rax, rax
    setne al
    movzx rax, al
.L357:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L359
    mov rax, [rbp - 112]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L360
    mov rax, [rbp - 128]
    cmp rax, 64
    setg al
    movzx rax, al
.L360:
    test rax, rax
    setne al
    movzx rax, al
.L359:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L356
    ; L679: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_71]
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
    jmp .L355
.L356:
.L355:
    ; L680: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L363
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jnz .L364
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L364:
    test rax, rax
    setne al
    movzx rax, al
.L363:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L362
    ; L681: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_72]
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
    jmp .L361
.L362:
.L361:
    ; L682: agregar_tok(4, i - 1, 0, val);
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
    ; L683: continuar;
    jmp .L271
.L345:
    ; L684: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
.L365:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L367
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jnz .L368
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L368:
    test rax, rax
    setne al
    movzx rax, al
.L367:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L366
    ; L685: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L370
    ; L686: val = val * 10 + (ent64(src[i]) - 48);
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
    jmp .L369
.L370:
.L369:
    ; L687: i += 1;
    add qword [rbp - 8], 1
    jmp .L365
.L366:
    ; L688: si (i + 1) < n && src[i] == '.' && es_digito(src[i + 1]):
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L373
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
.L373:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L374
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
.L374:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L372
    ; L690: variable r_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 136], rax
    ; L691: mientras r_ini > 0 && (es_digito(src[r_ini - 1]) || src[r_ini - 1] == '_'):
.L375:
    mov rax, [rbp - 136]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L377
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jnz .L378
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L378:
    test rax, rax
    setne al
    movzx rax, al
.L377:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L376
    ; L692: r_ini -= 1;
    sub qword [rbp - 136], 1
    jmp .L375
.L376:
    ; L693: i += 1;
    add qword [rbp - 8], 1
    ; L694: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
.L379:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L381
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jnz .L382
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L382:
    test rax, rax
    setne al
    movzx rax, al
.L381:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L380
    ; L695: i += 1;
    add qword [rbp - 8], 1
    jmp .L379
.L380:
    ; L696: si i < n && (src[i] == 'e' || src[i] == 'E'):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L385
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
    test rax, rax
    jnz .L386
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 69
    sete al
    movzx rax, al
.L386:
    test rax, rax
    setne al
    movzx rax, al
.L385:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L384
    ; L697: i += 1;
    add qword [rbp - 8], 1
    ; L698: si i < n && (src[i] == '+' || src[i] == '-'):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L389
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jnz .L390
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 45
    sete al
    movzx rax, al
.L390:
    test rax, rax
    setne al
    movzx rax, al
.L389:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L388
    ; L699: i += 1;
    add qword [rbp - 8], 1
    jmp .L387
.L388:
.L387:
    ; L700: si i >= n || !es_digito(src[i]):
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L393
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    sete al
    movzx rax, al
.L393:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L392
    ; L701: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_73]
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
    jmp .L391
.L392:
.L391:
    ; L702: mientras i < n && es_digito(src[i]):
.L394:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L396
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
.L396:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L395
    ; L703: i += 1;
    add qword [rbp - 8], 1
    jmp .L394
.L395:
    jmp .L383
.L384:
.L383:
    ; L704: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L399
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jnz .L400
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L400:
    test rax, rax
    setne al
    movzx rax, al
.L399:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L398
    ; L705: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_74]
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
    jmp .L397
.L398:
.L397:
    ; L706: agregar_tok(7, r_ini, i - r_ini, 0);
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
    ; L707: continuar;
    jmp .L271
.L372:
    ; L708: si i < n && len_letra_utf8(src, i, n) > 0:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L403
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_len_letra_utf8
    cmp rax, 0
    setg al
    movzx rax, al
.L403:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L402
    ; L709: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_75]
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
    jmp .L401
.L402:
.L401:
    ; L710: agregar_tok(4, i - 1, 0, val);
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
    ; L711: continuar;
    jmp .L271
.L335:
    ; L713: variable ll: ent64 = len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_len_letra_utf8
    mov [rbp - 144], rax
    ; L714: si ll > 0:
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L405
    ; L715: variable p_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 152], rax
    ; L716: i += ll;
    mov rax, [rbp - 144]
    add qword [rbp - 8], rax
    ; L717: mientras i < n:
.L406:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L407
    ; L718: si es_digito(src[i]):
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_es_digito
    test rax, rax
    jz .L409
    ; L719: i += 1;
    add qword [rbp - 8], 1
    jmp .L408
.L409:
    ; L721: variable l2: ent64 = len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_len_letra_utf8
    mov [rbp - 160], rax
    ; L722: si l2 > 0:
    mov rax, [rbp - 160]
    cmp rax, 0
    jle .L411
    ; L723: i += l2;
    mov rax, [rbp - 160]
    add qword [rbp - 8], rax
    jmp .L410
.L411:
    ; L725: romper;
    jmp .L407
.L410:
.L408:
    jmp .L406
.L407:
    ; L726: variable p_len: ent64 = i - p_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 152]
    mov [rbp - 168], rax
    ; L727: variable kw: ent64 = buscar_kw(p_ini, p_len);
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 168]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_kw
    mov [rbp - 176], rax
    ; L728: agregar_tok(kw, p_ini, p_len, 0);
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
    ; L729: continuar;
    jmp .L271
.L405:
    ; L731: variable sig: carac = '\0';
    mov rax, 0
    mov [rbp - 184], rax
    ; L732: si (i + 1) < n:
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    jge .L413
    ; L733: sig = src[i + 1];
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 184], rax
    jmp .L412
.L413:
.L412:
    ; L735: variable ter: carac = '\0';
    mov rax, 0
    mov [rbp - 192], rax
    ; L736: si (i + 2) < n:
    mov rax, [rbp - 8]
    add rax, 2
    cmp rax, r15
    jge .L415
    ; L737: ter = src[i + 2];
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 192], rax
    jmp .L414
.L415:
.L414:
    ; L738: si c == '<' && sig == '<':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L418
    movzx eax, byte [rbp - 184]
    cmp rax, 60
    sete al
    movzx rax, al
.L418:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L417
    ; L739: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L420
    ; L740: agregar_tok(90, i, 3, 0);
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
    ; L741: i += 3;
    add qword [rbp - 8], 3
    jmp .L419
.L420:
    ; L743: agregar_tok(81, i, 2, 0);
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
    ; L744: i += 2;
    add qword [rbp - 8], 2
.L419:
    ; L745: continuar;
    jmp .L271
.L417:
    ; L746: si c == '>' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L423
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L423:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L422
    ; L747: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L425
    ; L748: agregar_tok(91, i, 3, 0);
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
    ; L749: i += 3;
    add qword [rbp - 8], 3
    jmp .L424
.L425:
    ; L751: agregar_tok(82, i, 2, 0);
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
    ; L752: i += 2;
    add qword [rbp - 8], 2
.L424:
    ; L753: continuar;
    jmp .L271
.L422:
    ; L754: si c == '.' && sig == '.':
    movzx eax, byte [rbp - 64]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L428
    movzx eax, byte [rbp - 184]
    cmp rax, 46
    sete al
    movzx rax, al
.L428:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L427
    ; L755: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L430
    ; L756: agregar_tok(95, i, 3, 0);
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
    ; L757: i += 3;
    add qword [rbp - 8], 3
    jmp .L429
.L430:
    ; L759: agregar_tok(94, i, 2, 0);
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
    ; L760: i += 2;
    add qword [rbp - 8], 2
.L429:
    ; L761: continuar;
    jmp .L271
.L427:
    ; L762: si c == '&' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L433
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L433:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L432
    ; L763: agregar_tok(87, i, 2, 0);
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
    ; L764: i += 2;
    add qword [rbp - 8], 2
    ; L765: continuar;
    jmp .L271
.L432:
    ; L766: si c == '|' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L436
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L436:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L435
    ; L767: agregar_tok(88, i, 2, 0);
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
    ; L768: i += 2;
    add qword [rbp - 8], 2
    ; L769: continuar;
    jmp .L271
.L435:
    ; L770: si c == '^' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 94
    sete al
    movzx rax, al
    test rax, rax
    jz .L439
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L439:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L438
    ; L771: agregar_tok(89, i, 2, 0);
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
    ; L772: i += 2;
    add qword [rbp - 8], 2
    ; L773: continuar;
    jmp .L271
.L438:
    ; L774: si c == '-' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L442
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L442:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L441
    ; L775: agregar_tok(83, i, 2, 0);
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
    ; L776: i += 2;
    add qword [rbp - 8], 2
    ; L777: continuar;
    jmp .L271
.L441:
    ; L778: si c == '<' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L445
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L445:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L444
    ; L779: agregar_tok(62, i, 2, 0);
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
    ; L780: i += 2;
    add qword [rbp - 8], 2
    ; L781: continuar;
    jmp .L271
.L444:
    ; L782: si c == '>' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L448
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L448:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L447
    ; L783: agregar_tok(63, i, 2, 0);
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
    ; L784: i += 2;
    add qword [rbp - 8], 2
    ; L785: continuar;
    jmp .L271
.L447:
    ; L786: si c == '=' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 61
    sete al
    movzx rax, al
    test rax, rax
    jz .L451
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L451:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L450
    ; L787: agregar_tok(64, i, 2, 0);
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
    ; L788: i += 2;
    add qword [rbp - 8], 2
    ; L789: continuar;
    jmp .L271
.L450:
    ; L790: si c == '!' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 33
    sete al
    movzx rax, al
    test rax, rax
    jz .L454
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L454:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L453
    ; L791: agregar_tok(65, i, 2, 0);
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
    ; L792: i += 2;
    add qword [rbp - 8], 2
    ; L793: continuar;
    jmp .L271
.L453:
    ; L794: si c == '+' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jz .L457
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L457:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L456
    ; L795: agregar_tok(67, i, 2, 0);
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
    ; L796: i += 2;
    add qword [rbp - 8], 2
    ; L797: continuar;
    jmp .L271
.L456:
    ; L798: si c == '-' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L460
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L460:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L459
    ; L799: agregar_tok(68, i, 2, 0);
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
    ; L800: i += 2;
    add qword [rbp - 8], 2
    ; L801: continuar;
    jmp .L271
.L459:
    ; L802: si c == '*' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L463
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L463:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L462
    ; L803: agregar_tok(84, i, 2, 0);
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
    ; L804: i += 2;
    add qword [rbp - 8], 2
    ; L805: continuar;
    jmp .L271
.L462:
    ; L806: si c == '/' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L466
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L466:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L465
    ; L807: agregar_tok(85, i, 2, 0);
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
    ; L808: i += 2;
    add qword [rbp - 8], 2
    ; L809: continuar;
    jmp .L271
.L465:
    ; L810: si c == '%' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 37
    sete al
    movzx rax, al
    test rax, rax
    jz .L469
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L469:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L468
    ; L811: agregar_tok(86, i, 2, 0);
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
    ; L812: i += 2;
    add qword [rbp - 8], 2
    ; L813: continuar;
    jmp .L271
.L468:
    ; L814: si c == '&' && sig == '&':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L472
    movzx eax, byte [rbp - 184]
    cmp rax, 38
    sete al
    movzx rax, al
.L472:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L471
    ; L815: agregar_tok(74, i, 2, 0);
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
    ; L816: i += 2;
    add qword [rbp - 8], 2
    ; L817: continuar;
    jmp .L271
.L471:
    ; L818: si c == '|' && sig == '|':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L475
    movzx eax, byte [rbp - 184]
    cmp rax, 124
    sete al
    movzx rax, al
.L475:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L474
    ; L819: agregar_tok(75, i, 2, 0);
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
    ; L820: i += 2;
    add qword [rbp - 8], 2
    ; L821: continuar;
    jmp .L271
.L474:
    ; L823: i += 1;
    add qword [rbp - 8], 1
    ; L824: si c == ':':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L477
    ; L825: agregar_tok(50, i - 1, 1, 0);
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
    jmp .L476
.L477:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 59
    pop rcx
    cmp rcx, rax
    jne .L478
    ; L827: agregar_tok(51, i - 1, 1, 0);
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
    jmp .L476
.L478:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 40
    pop rcx
    cmp rcx, rax
    jne .L479
    ; L829: agrup += 1;
    add qword [rbp - 32], 1
    ; L830: agregar_tok(52, i - 1, 1, 0);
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
    jmp .L476
.L479:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 41
    pop rcx
    cmp rcx, rax
    jne .L480
    ; L832: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L482
    ; L833: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L481
.L482:
.L481:
    ; L834: agregar_tok(53, i - 1, 1, 0);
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
    jmp .L476
.L480:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 91
    pop rcx
    cmp rcx, rax
    jne .L483
    ; L836: agrup += 1;
    add qword [rbp - 32], 1
    ; L837: agregar_tok(54, i - 1, 1, 0);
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
    jmp .L476
.L483:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 93
    pop rcx
    cmp rcx, rax
    jne .L484
    ; L839: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L486
    ; L840: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L485
.L486:
.L485:
    ; L841: agregar_tok(55, i - 1, 1, 0);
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
    jmp .L476
.L484:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 123
    pop rcx
    cmp rcx, rax
    jne .L487
    ; L843: agrup += 1;
    add qword [rbp - 32], 1
    ; L844: agregar_tok(56, i - 1, 1, 0);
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
    jmp .L476
.L487:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 125
    pop rcx
    cmp rcx, rax
    jne .L488
    ; L846: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L490
    ; L847: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L489
.L490:
.L489:
    ; L848: agregar_tok(57, i - 1, 1, 0);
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
    jmp .L476
.L488:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 44
    pop rcx
    cmp rcx, rax
    jne .L491
    ; L850: agregar_tok(58, i - 1, 1, 0);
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
    jmp .L476
.L491:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 46
    pop rcx
    cmp rcx, rax
    jne .L492
    ; L852: agregar_tok(59, i - 1, 1, 0);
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
    jmp .L476
.L492:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 60
    pop rcx
    cmp rcx, rax
    jne .L493
    ; L854: agregar_tok(60, i - 1, 1, 0);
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
    jmp .L476
.L493:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 62
    pop rcx
    cmp rcx, rax
    jne .L494
    ; L856: agregar_tok(61, i - 1, 1, 0);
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
    jmp .L476
.L494:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L495
    ; L858: agregar_tok(66, i - 1, 1, 0);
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
    jmp .L476
.L495:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 43
    pop rcx
    cmp rcx, rax
    jne .L496
    ; L860: agregar_tok(69, i - 1, 1, 0);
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
    jmp .L476
.L496:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 45
    pop rcx
    cmp rcx, rax
    jne .L497
    ; L862: agregar_tok(70, i - 1, 1, 0);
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
    jmp .L476
.L497:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 42
    pop rcx
    cmp rcx, rax
    jne .L498
    ; L864: agregar_tok(71, i - 1, 1, 0);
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
    jmp .L476
.L498:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 47
    pop rcx
    cmp rcx, rax
    jne .L499
    ; L866: agregar_tok(72, i - 1, 1, 0);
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
    jmp .L476
.L499:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 37
    pop rcx
    cmp rcx, rax
    jne .L500
    ; L868: agregar_tok(73, i - 1, 1, 0);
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
    jmp .L476
.L500:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 33
    pop rcx
    cmp rcx, rax
    jne .L501
    ; L870: agregar_tok(76, i - 1, 1, 0);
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
    jmp .L476
.L501:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 38
    pop rcx
    cmp rcx, rax
    jne .L502
    ; L872: agregar_tok(77, i - 1, 1, 0);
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
    jmp .L476
.L502:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 124
    pop rcx
    cmp rcx, rax
    jne .L503
    ; L874: agregar_tok(78, i - 1, 1, 0);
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
    jmp .L476
.L503:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 94
    pop rcx
    cmp rcx, rax
    jne .L504
    ; L876: agregar_tok(79, i - 1, 1, 0);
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
    jmp .L476
.L504:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 126
    pop rcx
    cmp rcx, rax
    jne .L505
    ; L878: agregar_tok(80, i - 1, 1, 0);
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
    jmp .L476
.L505:
    ; L880: variable clen: ent64 = len_utf8_car(src, i - 1, n);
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
    call hu_len_utf8_car
    mov [rbp - 200], rax
    ; L881: error_en(i - 1, "carácter no reconocido", i - 1, clen);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_76]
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
.L476:
    jmp .L271
.L272:
    ; L883: mientras tope > 0:
.L506:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L507
    ; L884: tope -= 1;
    sub qword [rbp - 24], 1
    ; L885: agregar_tok(2, i, 0, 0);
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
    jmp .L506
.L507:
    ; L886: retornar num_tok;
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
    ; L889: variable m: ent64 = 0;
    mov r13, 0
    ; L890: mientras m < num_umod:
.L509:
    mov rax, r13
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L510
    ; L891: si umod_ruta_len[m] == r_len:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_umod_ruta_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    jne .L512
    ; L892: variable k: ent64 = 0;
    mov r14, 0
    ; L893: variable ig: ent64 = 1;
    mov r15, 1
    ; L894: mientras k < r_len:
.L513:
    cmp r14, r12
    jge .L514
    ; L895: si umod_ruta_buf[umod_ruta_ini[m] + k] != msg_buf[k]:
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
    je .L516
    ; L896: ig = 0;
    mov rax, 0
    mov r15, rax
    ; L897: romper;
    jmp .L514
.L516:
    ; L898: k += 1;
    add r14, 1
    jmp .L513
.L514:
    ; L899: si ig == 1:
    cmp r15, 1
    jne .L518
    ; L900: retornar m;
    mov rax, r13
    jmp .Lret_508
.L518:
    jmp .L511
.L512:
.L511:
    ; L901: m += 1;
    add r13, 1
    jmp .L509
.L510:
    ; L902: retornar -1;
    mov rax, 1
    neg rax
.Lret_508:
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
    ; L905: variable ini: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov r13, rax
    ; L906: variable k: ent64 = 0;
    mov r14, 0
    ; L907: mientras src[k] != '\0':
.L520:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L521
    ; L908: si (pos_fuente_total + 16) >= cap_fuente_total:
    mov rax, [rel glob_pos_fuente_total]
    add rax, 16
    push rax
    mov rax, [rel glob_cap_fuente_total]
    pop rcx
    cmp rcx, rax
    jl .L523
    ; L909: variable ncap: ent64 = cap_fuente_total * 2;
    mov rax, [rel glob_cap_fuente_total]
    shl rax, 1
    mov r15, rax
    ; L910: buf_fuente_total = crecer_carac(buf_fuente_total, cap_fuente_total, ncap);
    mov rax, [rel glob_buf_fuente_total]
    push rax
    mov rax, [rel glob_cap_fuente_total]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_carac
    mov qword [rel glob_buf_fuente_total], rax
    ; L911: cap_fuente_total = ncap;
    mov rax, r15
    mov qword [rel glob_cap_fuente_total], rax
    ; L912: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    jmp .L522
.L523:
.L522:
    ; L913: buf_fuente_total[pos_fuente_total] = src[k];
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
    ; L914: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L915: k += 1;
    add r14, 1
    jmp .L520
.L521:
    ; L916: buf_fuente_total[pos_fuente_total] = '\0';
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, 0
    pop rdx
    mov rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L917: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L918: retornar ini;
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
    ; L921: variable src0: texto = archivo.leelo(ruta_in);
    mov rdi, r12
    call rt_arch_leelo
    mov r13, rax
    ; L922: si src0 == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L526
    ; L923: consola.escribir("Error: no se pudo leer entrada\n");
    lea rdi, [rel str_77]
    call rt_consola_escribir
    ; L924: sistema.terminalo(1);
    mov rdi, 1
    call rt_sis_terminalo
    jmp .L525
.L526:
.L525:
    ; L925: fuente_src = buf_fuente_total;
    mov rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    ; L926: pos_fuente_total = 0;
    mov rax, 0
    mov qword [rel glob_pos_fuente_total], rax
    ; L927: num_tok = 0;
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    ; L928: num_umod = 0;
    mov rax, 0
    mov qword [rel glob_num_umod], rax
    ; L929: umod_ruta_pos = 0;
    mov rax, 0
    mov qword [rel glob_umod_ruta_pos], rax
    ; L931: variable len0: ent64 = longitud_texto(src0);
    mov rdi, r13
    call hu_longitud_texto
    mov r14, rax
    ; L932: copiar_a_fuente_total(src0);
    mov rdi, r13
    call hu_copiar_a_fuente_total
    ; L933: tokenizar_desde(0, len0);
    mov rax, 0
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L935: variable dir_len: ent64 = 0;
    mov r15, 0
    ; L936: variable ri: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L937: mientras ruta_in[ri] != '\0':
.L527:
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L528
    ; L938: si ruta_in[ri] == '/' || ruta_in[ri] == '\\':
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L531
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L531:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L530
    ; L939: dir_len = ri + 1;
    mov rax, [rbp - 8]
    add rax, 1
    mov r15, rax
    jmp .L529
.L530:
.L529:
    ; L940: ri += 1;
    add qword [rbp - 8], 1
    jmp .L527
.L528:
    ; L942: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L943: mientras p < num_tok:
.L532:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    jge .L533
    ; L944: si tok_tipo[p] == 10 && (p + 3) < num_tok && tok_tipo[p + 1] == 60 && tok_tipo[p + 2] == 3:
    mov rax, [rbp - 16]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L536
    mov rax, [rbp - 16]
    add rax, 3
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L537
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 60
    sete al
    movzx rax, al
.L537:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L538
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L538:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L535
    ; L945: si !rango_igual_cstr(tok_ini[p + 2], tok_len[p + 2], "tenoch"):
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
    lea rax, [rel str_78]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L540
    ; L946: variable q: ent64 = p + 2;
    mov rax, [rbp - 16]
    add rax, 2
    mov [rbp - 24], rax
    ; L947: variable seg_ini: ent64 = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L948: variable seg_len: ent64 = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L949: variable rp: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L950: variable d: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L951: mientras d < dir_len && rp < 240:
.L541:
    mov rax, [rbp - 56]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L543
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L543:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L542
    ; L952: msg_buf[rp] = ruta_in[d];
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
    ; L953: rp += 1;
    add qword [rbp - 48], 1
    ; L954: d += 1;
    add qword [rbp - 56], 1
    jmp .L541
.L542:
    ; L955: variable rel_ini: ent64 = rp;
    mov rax, [rbp - 48]
    mov [rbp - 64], rax
    ; L956: mientras q < num_tok && tok_tipo[q] == 3:
.L544:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L546
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L546:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L545
    ; L957: seg_ini = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    ; L958: seg_len = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 40], rax
    ; L959: variable s: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L960: mientras s < seg_len && rp < 240:
.L547:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 40]
    setl al
    movzx rax, al
    test rax, rax
    jz .L549
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L549:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L548
    ; L961: msg_buf[rp] = buf_fuente_total[seg_ini + s];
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
    ; L962: rp += 1;
    add qword [rbp - 48], 1
    ; L963: s += 1;
    add qword [rbp - 72], 1
    jmp .L547
.L548:
    ; L964: q += 1;
    add qword [rbp - 24], 1
    ; L965: si q < num_tok && tok_tipo[q] == 59:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L552
    mov rax, [rbp - 24]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L552:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L551
    ; L966: msg_buf[rp] = '/';
    mov rax, [rbp - 48]
    push rax
    mov rax, 47
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L967: rp += 1;
    add qword [rbp - 48], 1
    ; L968: q += 1;
    add qword [rbp - 24], 1
    jmp .L550
.L551:
    ; L970: romper;
    jmp .L545
.L550:
    jmp .L544
.L545:
    ; L971: msg_buf[rp] = '.';
    mov rax, [rbp - 48]
    push rax
    mov rax, 46
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L972: msg_buf[rp + 1] = 'h';
    mov rax, [rbp - 48]
    add rax, 1
    push rax
    mov rax, 104
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L973: msg_buf[rp + 2] = 'u';
    mov rax, [rbp - 48]
    add rax, 2
    push rax
    mov rax, 117
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L974: msg_buf[rp + 3] = '\0';
    mov rax, [rbp - 48]
    add rax, 3
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L975: rp += 3;
    add qword [rbp - 48], 3
    ; L976: si buscar_umod_ruta(rp) == -1:
    mov rdi, [rbp - 48]
    call hu_buscar_umod_ruta
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L554
    ; L977: variable m_src: texto = archivo.leelo(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_arch_leelo
    mov [rbp - 80], rax
    ; L978: si m_src == nulo && dir_len > 0:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L557
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
.L557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L556
    ; L979: variable alt: carac[256];
    ; L980: variable ak: ent64 = 0;
    mov rax, 0
    mov [rbp - 344], rax
    ; L981: mientras (rel_ini + ak) <= rp && ak < 255:
.L558:
    mov rax, [rbp - 64]
    add rax, [rbp - 344]
    cmp rax, [rbp - 48]
    setle al
    movzx rax, al
    test rax, rax
    jz .L560
    mov rax, [rbp - 344]
    cmp rax, 255
    setl al
    movzx rax, al
.L560:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L559
    ; L982: alt[ak] = msg_buf[rel_ini + ak];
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
    ; L983: ak += 1;
    add qword [rbp - 344], 1
    jmp .L558
.L559:
    ; L984: m_src = archivo.leelo(dir(alt));
    lea rdi, [rbp - 336]
    call rt_arch_leelo
    mov qword [rbp - 80], rax
    jmp .L555
.L556:
.L555:
    ; L985: si m_src == nulo:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L562
    ; L986: error_en(tok_ini[p + 2], "no se pudo abrir el módulo", seg_ini, seg_len);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_79]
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
    jmp .L561
.L562:
.L561:
    ; L987: si num_umod >= 255:
    mov rax, [rel glob_num_umod]
    cmp rax, 255
    jl .L564
    ; L988: error_en(tok_ini[p + 2], "demasiados módulos importados", 0, 0);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_80]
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
    jmp .L563
.L564:
.L563:
    ; L989: variable m_id: ent64 = num_umod + 1;
    mov rax, [rel glob_num_umod]
    add rax, 1
    mov [rbp - 352], rax
    ; L990: variable m_base: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov [rbp - 360], rax
    ; L991: variable m_len: ent64 = longitud_texto(m_src);
    mov rdi, [rbp - 80]
    call hu_longitud_texto
    mov [rbp - 368], rax
    ; L992: copiar_a_fuente_total(m_src);
    mov rdi, [rbp - 80]
    call hu_copiar_a_fuente_total
    ; L993: umod_ini[num_umod] = seg_ini;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_umod_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L994: umod_len[num_umod] = seg_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_umod_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L995: umod_src_ini[num_umod] = m_base;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_umod_src_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L996: umod_src_fin[num_umod] = m_base + m_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    add rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_umod_src_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L997: umod_ruta_ini[num_umod] = umod_ruta_pos;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rel glob_umod_ruta_pos]
    pop rdx
    lea rcx, [rel glob_umod_ruta_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L998: umod_ruta_len[num_umod] = rp;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_umod_ruta_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L999: variable rc: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L1000: mientras rc < rp && umod_ruta_pos < 16380:
.L565:
    mov rax, [rbp - 376]
    cmp rax, [rbp - 48]
    setl al
    movzx rax, al
    test rax, rax
    jz .L567
    mov rax, [rel glob_umod_ruta_pos]
    cmp rax, 16380
    setl al
    movzx rax, al
.L567:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L566
    ; L1001: umod_ruta_buf[umod_ruta_pos] = msg_buf[rc];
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
    ; L1002: umod_ruta_pos += 1;
    add qword [rel glob_umod_ruta_pos], 1
    ; L1003: rc += 1;
    add qword [rbp - 376], 1
    jmp .L565
.L566:
    ; L1004: num_umod += 1;
    add qword [rel glob_num_umod], 1
    ; L1005: agregar_tok(48, 0, 0, m_id);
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
    ; L1006: tokenizar_desde(m_base, m_len);
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rsi
    pop rdi
    call hu_tokenizar_desde
    ; L1007: agregar_tok(49, 0, 0, 0);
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
    jmp .L553
.L554:
.L553:
    ; L1008: p = q;
    mov rax, [rbp - 24]
    mov qword [rbp - 16], rax
    jmp .L539
.L540:
.L539:
    jmp .L534
.L535:
.L534:
    ; L1009: p += 1;
    add qword [rbp - 16], 1
    jmp .L532
.L533:
    ; L1010: agregar_tok(0, pos_fuente_total, 0, 0);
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
    ; L1016: variable r: ent64 = cont_etq;
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    ; L1017: cont_etq += 1;
    add qword [rel glob_cont_etq], 1
    ; L1018: retornar r;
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
    ; L1021: variable i: ent64 = 0;
    mov r14, 0
    ; L1022: mientras i < num_dir:
.L570:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L571
    ; L1023: si rangos_iguales(dir_ini[i], dir_len[i], ini, len):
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
    jz .L573
    ; L1024: retornar verdadero;
    mov rax, 1
    jmp .Lret_569
.L573:
    ; L1025: i += 1;
    add r14, 1
    jmp .L570
.L571:
    ; L1026: retornar falso;
    xor rax, rax
.Lret_569:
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
    ; L1029: si num_loc >= 2048:
    mov rax, [rel glob_num_loc]
    cmp rax, 2048
    jl .L576
    ; L1030: error_tok("demasiadas variables en una funcion");
    lea rdi, [rel str_81]
    call hu_error_tok
    jmp .L575
.L576:
.L575:
    ; L1031: si opt_activo == 1 && es_arr == 0 && tp_tipo < 100 && es_flotante(tp_tipo) == 0 && regs_usados < 4 &
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L579
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L579:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L580
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setl al
    movzx rax, al
.L580:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L581
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L581:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L582
    mov rax, [rel glob_regs_usados]
    cmp rax, 4
    setl al
    movzx rax, al
.L582:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L583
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
.L583:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L578
    ; L1032: variable reg: ent64 = 12 + regs_usados;
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L1033: regs_usados += 1;
    add qword [rel glob_regs_usados], 1
    ; L1034: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1035: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1036: loc_off[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1037: loc_reg[num_loc] = reg;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1038: loc_es_arr[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1039: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1040: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1041: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1042: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L1043: retornar 0;
    mov rax, 0
    jmp .Lret_574
.L578:
    ; L1045: variable alin: ent64 = ((bytes + 7) / 8) * 8;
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
    ; L1046: si alin < 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L585
    ; L1047: alin = 8;
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L584
.L585:
.L584:
    ; L1048: tam_pila += alin;
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    ; L1049: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1050: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1051: loc_off[num_loc] = tam_pila;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1052: loc_reg[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1053: loc_es_arr[num_loc] = es_arr;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1054: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1055: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1056: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1057: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L1058: retornar tam_pila;
    mov rax, [rel glob_tam_pila]
.Lret_574:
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
    ; L1061: variable i: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r14, rax
    ; L1062: mientras i > 0:
.L587:
    cmp r14, 0
    jle .L588
    ; L1063: i -= 1;
    sub r14, 1
    ; L1064: si rangos_iguales(loc_ini[i], loc_len[i], ini, len):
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
    jz .L590
    ; L1065: retornar i;
    mov rax, r14
    jmp .Lret_586
.L590:
    jmp .L587
.L588:
    ; L1066: retornar -1;
    mov rax, 1
    neg rax
.Lret_586:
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
    ; L1069: variable i: ent64 = 0;
    mov r14, 0
    ; L1070: mientras i < num_glob:
.L592:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L593
    ; L1071: si glob_mod[i] == cur_mod && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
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
    jz .L596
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
.L596:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L595
    ; L1072: retornar i;
    mov rax, r14
    jmp .Lret_591
.L595:
    ; L1073: i += 1;
    add r14, 1
    jmp .L592
.L593:
    ; L1074: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L598
    ; L1075: i = 0;
    mov rax, 0
    mov r14, rax
    ; L1076: mientras i < num_glob:
.L599:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L600
    ; L1077: si glob_mod[i] == 0 && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L603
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
.L603:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L602
    ; L1078: retornar i;
    mov rax, r14
    jmp .Lret_591
.L602:
    ; L1079: i += 1;
    add r14, 1
    jmp .L599
.L600:
    jmp .L597
.L598:
.L597:
    ; L1080: retornar -1;
    mov rax, 1
    neg rax
.Lret_591:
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
    ; L1083: variable i: ent64 = 0;
    mov r14, 0
    ; L1084: mientras i < num_cglob:
.L605:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L606
    ; L1085: si rangos_iguales(cglob_ini[i], cglob_len[i], ini, len):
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
    jz .L608
    ; L1086: retornar i;
    mov rax, r14
    jmp .Lret_604
.L608:
    ; L1087: i += 1;
    add r14, 1
    jmp .L605
.L606:
    ; L1088: retornar -1;
    mov rax, 1
    neg rax
.Lret_604:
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
    ; L1091: variable i: ent64 = 0;
    mov r14, 0
    ; L1092: mientras i < num_func:
.L610:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L611
    ; L1093: si func_rec_est[i] == -1 && func_mod[i] == cur_mod && rangos_iguales(func_ini[i], func_len[i], ini, 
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
    jz .L614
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
.L614:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L615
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
.L615:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L613
    ; L1094: retornar i;
    mov rax, r14
    jmp .Lret_609
.L613:
    ; L1095: i += 1;
    add r14, 1
    jmp .L610
.L611:
    ; L1096: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L617
    ; L1097: i = 0;
    mov rax, 0
    mov r14, rax
    ; L1098: mientras i < num_func:
.L618:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L619
    ; L1099: si func_rec_est[i] == -1 && func_mod[i] == 0 && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    jz .L622
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L622:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L623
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
.L623:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L621
    ; L1100: retornar i;
    mov rax, r14
    jmp .Lret_609
.L621:
    ; L1101: i += 1;
    add r14, 1
    jmp .L618
.L619:
    jmp .L616
.L617:
.L616:
    ; L1102: retornar -1;
    mov rax, 1
    neg rax
.Lret_609:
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
    ; L1105: variable m: ent64 = 0;
    mov r14, 0
    ; L1106: mientras m < num_umod:
.L625:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L626
    ; L1107: si rangos_iguales(umod_ini[m], umod_len[m], ini, len):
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
    jz .L628
    ; L1108: retornar m + 1;
    mov rax, r14
    add rax, 1
    jmp .Lret_624
.L628:
    ; L1109: m += 1;
    add r14, 1
    jmp .L625
.L626:
    ; L1110: retornar -1;
    mov rax, 1
    neg rax
.Lret_624:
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
    ; L1113: variable i: ent64 = 0;
    mov r15, 0
    ; L1114: mientras i < num_func:
.L630:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L631
    ; L1115: si func_rec_est[i] == -1 && func_mod[i] == m_id && rangos_iguales(func_ini[i], func_len[i], ini, len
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
    jz .L634
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
.L634:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L635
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
.L635:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L633
    ; L1116: retornar i;
    mov rax, r15
    jmp .Lret_629
.L633:
    ; L1117: i += 1;
    add r15, 1
    jmp .L630
.L631:
    ; L1118: retornar -1;
    mov rax, 1
    neg rax
.Lret_629:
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
    ; L1121: si func_ext[fi] == 1:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L638
    ; L1122: em_rango(func_ini[fi], func_len[fi]);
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
    jmp .L637
.L638:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L639
    ; L1124: em_texto("hu_m");
    lea rdi, [rel str_82]
    call hu_em_texto
    ; L1125: em_ent(func_mod[fi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L1126: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L1127: em_rango(func_ini[fi], func_len[fi]);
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
    jmp .L637
.L639:
    ; L1129: em_texto("hu_");
    lea rdi, [rel str_83]
    call hu_em_texto
    ; L1130: em_rango(func_ini[fi], func_len[fi]);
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
.L637:
    pop r12
    ret

global hu_em_nombre_glob
hu_em_nombre_glob:
    push r12
    mov r12, rdi
    ; L1133: si glob_mod[gi] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L642
    ; L1134: em_texto("glob_m");
    lea rdi, [rel str_84]
    call hu_em_texto
    ; L1135: em_ent(glob_mod[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L1136: em_carac('_');
    mov rdi, 95
    call hu_em_carac
    ; L1137: em_rango(glob_ini[gi], glob_len[gi]);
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
    jmp .L641
.L642:
    ; L1139: em_texto("glob_");
    lea rdi, [rel str_85]
    call hu_em_texto
    ; L1140: em_rango(glob_ini[gi], glob_len[gi]);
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
.L641:
    pop r12
    ret

global hu_buscar_estructura
hu_buscar_estructura:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1143: variable i: ent64 = 0;
    mov r14, 0
    ; L1144: mientras i < num_est:
.L644:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L645
    ; L1145: si rangos_iguales(est_ini[i], est_len[i], ini, len):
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
    jz .L647
    ; L1146: retornar i;
    mov rax, r14
    jmp .Lret_643
.L647:
    ; L1147: i += 1;
    add r14, 1
    jmp .L644
.L645:
    ; L1148: retornar -1;
    mov rax, 1
    neg rax
.Lret_643:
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
    ; L1151: variable c: ent64 = est_cam_ini[s_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1152: variable fin_c: ent64 = c + est_cam_num[s_idx];
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L1153: mientras c < fin_c:
.L649:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L650
    ; L1154: si rangos_iguales(cam_ini[c], cam_len[c], ini, len):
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
    jz .L652
    ; L1155: retornar c;
    mov rax, r15
    jmp .Lret_648
.L652:
    ; L1156: c += 1;
    add r15, 1
    jmp .L649
.L650:
    ; L1157: retornar -1;
    mov rax, 1
    neg rax
.Lret_648:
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
    ; L1160: variable i: ent64 = 0;
    mov r15, 0
    ; L1161: mientras i < num_func:
.L654:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L655
    ; L1162: si func_rec_est[i] == s_idx && rangos_iguales(func_ini[i], func_len[i], ini, len):
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L658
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
.L658:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L657
    ; L1163: retornar i;
    mov rax, r15
    jmp .Lret_653
.L657:
    ; L1164: i += 1;
    add r15, 1
    jmp .L654
.L655:
    ; L1165: retornar -1;
    mov rax, 1
    neg rax
.Lret_653:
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
    ; L1168: variable i: ent64 = 0;
    mov r14, 0
    ; L1169: mientras i < num_enum:
.L660:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_enum]
    pop rcx
    cmp rcx, rax
    jge .L661
    ; L1170: si rangos_iguales(enum_ini[i], enum_len[i], ini, len):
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
    jz .L663
    ; L1171: retornar i;
    mov rax, r14
    jmp .Lret_659
.L663:
    ; L1172: i += 1;
    add r14, 1
    jmp .L660
.L661:
    ; L1173: retornar -1;
    mov rax, 1
    neg rax
.Lret_659:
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
    ; L1176: variable i: ent64 = 0;
    mov r15, 0
    ; L1177: mientras i < num_eval:
.L665:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_eval]
    pop rcx
    cmp rcx, rax
    jge .L666
    ; L1178: si eval_enum[i] == e_idx && rangos_iguales(eval_ini[i], eval_len[i], ini, len):
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_eval_enum]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L669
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
.L669:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L668
    ; L1179: retornar i;
    mov rax, r15
    jmp .Lret_664
.L668:
    ; L1180: i += 1;
    add r15, 1
    jmp .L665
.L666:
    ; L1181: retornar -1;
    mov rax, 1
    neg rax
.Lret_664:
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
    ; L1184: variable id: ent64 = num_cad;
    mov rax, [rel glob_num_cad]
    mov r14, rax
    ; L1185: si id >= cap_cad:
    push rax
    mov rax, [rel glob_cap_cad]
    pop rcx
    cmp rcx, rax
    jl .L672
    ; L1186: variable ncap: ent64 = cap_cad * 2;
    mov rax, [rel glob_cap_cad]
    shl rax, 1
    mov r15, rax
    ; L1187: cad_ini = crecer_ent64(cad_ini, cap_cad, ncap);
    mov rax, [rel glob_cad_ini]
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_cad_ini], rax
    ; L1188: cad_len = crecer_ent64(cad_len, cap_cad, ncap);
    mov rax, [rel glob_cad_len]
    push rax
    mov rax, [rel glob_cap_cad]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_crecer_ent64
    mov qword [rel glob_cad_len], rax
    ; L1189: cap_cad = ncap;
    mov rax, r15
    mov qword [rel glob_cap_cad], rax
    jmp .L671
.L672:
.L671:
    ; L1190: cad_ini[id] = ini;
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    mov rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1191: cad_len[id] = len;
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    mov rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1192: num_cad += 1;
    add qword [rel glob_num_cad], 1
    ; L1193: retornar id;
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
    ; L1199: retornar tok_tipo[idx_tok];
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
    ; L1202: retornar tok_tipo[idx_tok + 1];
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
    ; L1205: idx_tok += 1;
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rdi
    ; L1208: si tt() == t:
    call hu_tt
    cmp rax, r12
    jne .L678
    ; L1209: avanzar();
    call hu_avanzar
    ; L1210: retornar;
    jmp .Lret_676
.L678:
    ; L1211: si t == 51:
    cmp r12, 51
    jne .L680
    ; L1212: error_prev("falta ';' al final de la sentencia", 0, 0);
    lea rax, [rel str_86]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L679
.L680:
.L679:
    ; L1213: si t == 50:
    cmp r12, 50
    jne .L682
    ; L1214: error_prev("falta ':' para abrir el bloque (ejemplo: si x > 0:)", 0, 0);
    lea rax, [rel str_87]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L681
.L682:
.L681:
    ; L1215: si t == 53:
    cmp r12, 53
    jne .L684
    ; L1216: error_prev("falta ')' para cerrar la expresión o llamada", 0, 0);
    lea rax, [rel str_88]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L683
.L684:
.L683:
    ; L1217: si t == 55:
    cmp r12, 55
    jne .L686
    ; L1218: error_prev("falta ']' para cerrar el índice o tamaño de arreglo", 0, 0);
    lea rax, [rel str_89]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L685
.L686:
.L685:
    ; L1219: si t == 56:
    cmp r12, 56
    jne .L688
    ; L1220: error_prev("falta '{' para abrir el inicializador de estructura", 0, 0);
    lea rax, [rel str_90]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L687
.L688:
.L687:
    ; L1221: si t == 57:
    cmp r12, 57
    jne .L690
    ; L1222: error_prev("falta '}' para cerrar el inicializador de estructura", 0, 0);
    lea rax, [rel str_91]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L689
.L690:
.L689:
    ; L1223: si t == 1:
    cmp r12, 1
    jne .L692
    ; L1224: error_tok("se esperaba un bloque con sangría de espacios después de ':'");
    lea rdi, [rel str_92]
    call hu_error_tok
    jmp .L691
.L692:
.L691:
    ; L1225: error_tok("error de sintaxis");
    lea rdi, [rel str_93]
    call hu_error_tok
.Lret_676:
    pop r12
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    sub rsp, 8
    ; L1228: si tt() != 3:
    call hu_tt
    cmp rax, 3
    je .L695
    ; L1229: error_tok("se esperaba un nombre de identificador");
    lea rdi, [rel str_94]
    call hu_error_tok
    jmp .L694
.L695:
.L694:
    add rsp, 8
    ret

global hu_es_pendiente
hu_es_pendiente:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1233: retornar rango_igual_cstr(ini, len, "arena") || rango_igual_cstr(ini, len, "asm");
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
    jnz .L697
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
.L697:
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
    ; L1237: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L1238: variable prof: ent64 = 0;
    mov r13, 0
    ; L1239: variable comas: ent64 = 0;
    mov r14, 0
    ; L1240: variable algo: ent64 = 0;
    mov r15, 0
    ; L1241: mientras tok_tipo[p] != 0 && tok_tipo[p] != 51:
.L699:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L701
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L701:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L700
    ; L1242: variable k: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L1243: si k == 52 || k == 54:
    mov rax, [rbp - 8]
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L704
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L704:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L703
    ; L1244: prof += 1;
    add r13, 1
    jmp .L702
.L703:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L705
    ; L1246: prof -= 1;
    sub r13, 1
    jmp .L702
.L705:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L706
    ; L1248: si prof == 0:
    cmp r13, 0
    jne .L708
    ; L1249: romper;
    jmp .L700
.L708:
    ; L1250: prof -= 1;
    sub r13, 1
    jmp .L702
.L706:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L710
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L710:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L709
    ; L1252: comas += 1;
    add r14, 1
    jmp .L702
.L709:
.L702:
    ; L1253: algo = 1;
    mov rax, 1
    mov r15, rax
    ; L1254: p += 1;
    add r12, 1
    jmp .L699
.L700:
    ; L1255: si algo == 0:
    cmp r15, 0
    jne .L712
    ; L1256: retornar 0;
    mov rax, 0
    jmp .Lret_698
.L712:
    ; L1257: retornar comas + 1;
    mov rax, r14
    add rax, 1
.Lret_698:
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
    ; L1260: si rango_igual_cstr(ini, len, "consola"):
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
    jz .L715
    ; L1261: retornar 1;
    mov rax, 1
    jmp .Lret_713
.L715:
    ; L1262: si rango_igual_cstr(ini, len, "sistema"):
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
    jz .L717
    ; L1263: retornar 2;
    mov rax, 2
    jmp .Lret_713
.L717:
    ; L1264: si rango_igual_cstr(ini, len, "archivo"):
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
    jz .L719
    ; L1265: retornar 4;
    mov rax, 4
    jmp .Lret_713
.L719:
    ; L1266: si rango_igual_cstr(ini, len, "memoria"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_100]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L721
    ; L1267: retornar 8;
    mov rax, 8
    jmp .Lret_713
.L721:
    ; L1268: si rango_igual_cstr(ini, len, "mate"):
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
    jz .L723
    ; L1269: retornar 16;
    mov rax, 16
    jmp .Lret_713
.L723:
    ; L1270: si rango_igual_cstr(ini, len, "texto"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_102]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L725
    ; L1271: retornar 32;
    mov rax, 32
    jmp .Lret_713
.L725:
    ; L1272: retornar 0;
    mov rax, 0
.Lret_713:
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
    ; L1276: si mb == 1:
    cmp r12, 1
    jne .L728
    ; L1277: si rango_igual_cstr(ini, len, "escribir") || rango_igual_cstr(ini, len, "escribir_ent"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_103]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L731
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_104]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L730
    ; L1278: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L730:
    ; L1279: si rango_igual_cstr(ini, len, "tecla_sin_espera") || rango_igual_cstr(ini, len, "leer_ent") || rango
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_105]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L734
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_106]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L734:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L735
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_107]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L735:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L736
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_108]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L736:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L737
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_109]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L737:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L733
    ; L1280: retornar 0;
    mov rax, 0
    jmp .Lret_726
.L733:
    ; L1281: si rango_igual_cstr(ini, len, "escribir_real"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_110]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L739
    ; L1282: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L739:
    jmp .L727
.L728:
.L727:
    ; L1283: si mb == 2:
    cmp r12, 2
    jne .L741
    ; L1284: si rango_igual_cstr(ini, len, "queargumentos"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_111]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L743
    ; L1285: retornar 0;
    mov rax, 0
    jmp .Lret_726
.L743:
    ; L1286: si rango_igual_cstr(ini, len, "cualargumento") || rango_igual_cstr(ini, len, "terminalo") || rango_i
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_112]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L746
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_113]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L746:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L747
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_114]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L747:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L748
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_115]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L748:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L745
    ; L1287: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L745:
    jmp .L740
.L741:
.L740:
    ; L1288: si mb == 4:
    cmp r12, 4
    jne .L750
    ; L1289: si rango_igual_cstr(ini, len, "leelo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_116]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L752
    ; L1290: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L752:
    ; L1291: si rango_igual_cstr(ini, len, "escribelo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_117]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L754
    ; L1292: retornar 2;
    mov rax, 2
    jmp .Lret_726
.L754:
    ; L1293: si rango_igual_cstr(ini, len, "verificalo") || rango_igual_cstr(ini, len, "borralo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_118]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L757
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_119]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L757:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L756
    ; L1294: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_726
.L756:
    jmp .L749
.L750:
.L749:
    ; L1295: si mb == 8:
    cmp r12, 8
    jne .L759
    ; L1296: si rango_igual_cstr(ini, len, "creaarena") || rango_igual_cstr(ini, len, "terminaarena") || rango_ig
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_120]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L762
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_121]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L762:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L763
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_122]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L764
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_123]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L764:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L761
    ; L1297: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L761:
    ; L1298: si rango_igual_cstr(ini, len, "damebytes"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_124]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L766
    ; L1299: retornar 2;
    mov rax, 2
    jmp .Lret_726
.L766:
    ; L1300: si rango_igual_cstr(ini, len, "copialoya") || rango_igual_cstr(ini, len, "llenaloya"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_125]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L769
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_126]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L769:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L768
    ; L1301: retornar 3;
    mov rax, 3
    jmp .Lret_726
.L768:
    jmp .L758
.L759:
.L758:
    ; L1302: si mb == 16:
    cmp r12, 16
    jne .L771
    ; L1303: si rango_igual_cstr(ini, len, "raizcuadrada") || rango_igual_cstr(ini, len, "leytlatoani"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_127]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L774
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_128]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L774:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L773
    ; L1304: retornar 1;
    mov rax, 1
    jmp .Lret_726
.L773:
    ; L1305: si rango_igual_cstr(ini, len, "minimo") || rango_igual_cstr(ini, len, "maximo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_129]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L777
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_130]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L776
    ; L1306: retornar 2;
    mov rax, 2
    jmp .Lret_726
.L776:
    ; L1307: si rango_igual_cstr(ini, len, "potencia"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_131]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L779
    ; L1308: retornar 2;
    mov rax, 2
    jmp .Lret_726
.L779:
    jmp .L770
.L771:
.L770:
    ; L1309: si mb == 32:
    cmp r12, 32
    jne .L781
    ; L1310: si rango_igual_cstr(ini, len, "cuentaletra") || rango_igual_cstr(ini, len, "comparaletra") || rango_
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_132]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jnz .L784
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_133]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L784:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L785
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_134]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L785:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L786
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_135]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L786:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L787
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_136]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L787:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L783
    ; L1311: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_726
.L783:
    jmp .L780
.L781:
.L780:
    ; L1312: retornar -2;
    mov rax, 2
    neg rax
.Lret_726:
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
    ; L1316: avanzar();
    call hu_avanzar
    ; L1317: esperar_nombre();
    call hu_esperar_nombre
    ; L1318: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1319: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1320: avanzar();
    call hu_avanzar
    ; L1321: variable todo: ent64 = (m_ini + m_len) - n_ini;
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    ; L1322: variable mb: ent64 = bit_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_bit_modulo
    mov [rbp - 16], rax
    ; L1323: si mb == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L790
    ; L1324: variable um: ent64 = buscar_umod(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_umod
    mov [rbp - 24], rax
    ; L1325: si um != -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L792
    ; L1326: variable fm: ent64 = buscar_func_en_mod(um, m_ini, m_len);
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
    ; L1327: si fm == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L794
    ; L1328: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_137]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L793
.L794:
.L793:
    ; L1329: si func_pub[fm] == 0 && func_exp[fm] == 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_pub]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L797
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L797:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L796
    ; L1330: error_prev("la función es privada en el módulo; márcala con 'publico'", n_ini, todo);
    lea rax, [rel str_138]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L795
.L796:
.L795:
    ; L1331: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1332: parse_llamada_func_idx(fm, m_ini, m_len);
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
    ; L1333: retornar;
    jmp .Lret_788
.L792:
    ; L1334: error_prev("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)", n_ini, n_l
    lea rax, [rel str_139]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L789
.L790:
.L789:
    ; L1335: variable ar: ent64 = aridad_modulo(mb, m_ini, m_len);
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
    ; L1336: si ar == -2:
    mov rax, [rbp - 40]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L799
    ; L1337: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_140]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L798
.L799:
.L798:
    ; L1338: si (cod_mods / mb) % 2 == 0:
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
    jne .L801
    ; L1339: error_prev("falta importar el códice arriba (ejemplo: codice<tenoch.consola>;) para usar", n_ini, t
    lea rax, [rel str_141]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L800
.L801:
.L800:
    ; L1340: si ar == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L803
    ; L1341: error_prev("esta función aún no está implementada en Xochiquetzal", n_ini, todo);
    lea rax, [rel str_142]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L802
.L803:
.L802:
    ; L1342: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1343: si contar_args() != ar:
    call hu_contar_args
    cmp rax, [rbp - 40]
    je .L805
    ; L1344: error_prev("número de argumentos incorrecto en", n_ini, todo);
    lea rax, [rel str_143]
    push rax
    mov rax, r12
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L804
.L805:
.L804:
    ; L1345: si mb == 16:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L807
    ; L1346: llamada_mate(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_mate
    ; L1347: retornar;
    jmp .Lret_788
.L807:
    ; L1348: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1349: si mb == 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L809
    ; L1350: llamada_memoria(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_memoria
    jmp .L808
.L809:
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L810
    ; L1352: llamada_sin_args(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_sin_args
    jmp .L808
.L810:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L811
    ; L1354: llamada_escribelo();
    call hu_llamada_escribelo
    jmp .L808
.L811:
    ; L1356: llamada_un_arg(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_llamada_un_arg
.L808:
.Lret_788:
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
    ; L1359: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1360: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1361: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1362: si rango_igual_cstr(m_ini, m_len, "queargumentos"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_144]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L814
    ; L1363: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1364: em_texto("    call rt_sis_queargumentos\n");
    lea rdi, [rel str_145]
    call hu_em_texto
    jmp .L813
.L814:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_146]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L815
    ; L1366: usa_tecla = 1;
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    ; L1367: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1368: em_texto("    call rt_consola_tecla\n");
    lea rdi, [rel str_147]
    call hu_em_texto
    jmp .L813
.L815:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_148]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L816
    ; L1370: usa_lent = 1;
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    ; L1371: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1372: em_texto("    call rt_consola_leer_ent\n");
    lea rdi, [rel str_149]
    call hu_em_texto
    jmp .L813
.L816:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_150]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L817
    ; L1374: usa_lreal = 1;
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    ; L1375: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1376: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1377: em_texto("    call rt_consola_leer_real\n");
    lea rdi, [rel str_151]
    call hu_em_texto
    jmp .L813
.L817:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_152]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L818
    ; L1379: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1380: em_texto("    call rt_consola_leer_linea\n");
    lea rdi, [rel str_153]
    call hu_em_texto
    jmp .L813
.L818:
    ; L1382: usa_lcar = 1;
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    ; L1383: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1384: em_texto("    call rt_consola_leer_carac\n");
    lea rdi, [rel str_154]
    call hu_em_texto
.L813:
    ; L1385: em_shadow_post();
    call hu_em_shadow_post
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_llamada_escribelo
hu_llamada_escribelo:
    sub rsp, 8
    ; L1388: parse_expr();
    call hu_parse_expr
    ; L1389: exigir_puntero();
    call hu_exigir_puntero
    ; L1390: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1391: em_texto("    push rax\n");
    lea rdi, [rel str_155]
    call hu_em_texto
    ; L1392: parse_expr();
    call hu_parse_expr
    ; L1393: exigir_puntero();
    call hu_exigir_puntero
    ; L1394: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1395: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L821
    ; L1396: em_texto("    mov rdx, rax\n    pop rcx\n");
    lea rdi, [rel str_156]
    call hu_em_texto
    jmp .L820
.L821:
    ; L1398: em_texto("    mov rsi, rax\n    pop rdi\n");
    lea rdi, [rel str_157]
    call hu_em_texto
.L820:
    ; L1399: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1400: usa_arch_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    ; L1401: em_texto("    call rt_arch_escribelo\n");
    lea rdi, [rel str_158]
    call hu_em_texto
    ; L1402: em_shadow_post();
    call hu_em_shadow_post
    ; L1403: tipo_expr = 0;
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
    ; L1406: parse_expr();
    call hu_parse_expr
    ; L1407: si rango_igual_cstr(m_ini, m_len, "escribir_real"):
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
    jz .L824
    ; L1408: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    ; L1409: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1410: usa_esc_real = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    ; L1411: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1412: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1413: em_texto("    call rt_consola_escribir_real\n");
    lea rdi, [rel str_160]
    call hu_em_texto
    ; L1414: em_shadow_post();
    call hu_em_shadow_post
    ; L1415: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1416: retornar;
    jmp .Lret_822
.L824:
    ; L1417: variable es_nat: ent64 = 0;
    mov r14, 0
    ; L1418: si rango_igual_cstr(m_ini, m_len, "escribir") || rango_igual_cstr(m_ini, m_len, "leelo") || rango_ig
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
    jnz .L827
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
.L827:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L828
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
.L828:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L826
    ; L1419: exigir_puntero();
    call hu_exigir_puntero
    jmp .L825
.L826:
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
    jz .L830
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L830:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L829
    ; L1421: es_nat = 1;
    mov rax, 1
    mov r14, rax
    jmp .L825
.L829:
    ; L1423: convertir_a(0);
    mov rdi, 0
    call hu_convertir_a
.L825:
    ; L1424: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1425: em_poner_arg0();
    call hu_em_poner_arg0
    ; L1426: em_shadow_pre();
    call hu_em_shadow_pre
    ; L1427: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1428: si rango_igual_cstr(m_ini, m_len, "escribir"):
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
    jz .L832
    ; L1429: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1430: em_texto("    call rt_consola_escribir\n");
    lea rdi, [rel str_166]
    call hu_em_texto
    jmp .L831
.L832:
    cmp r14, 1
    jne .L833
    ; L1432: usa_esc_nat = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    ; L1433: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1434: em_texto("    call rt_consola_escribir_nat\n");
    lea rdi, [rel str_167]
    call hu_em_texto
    jmp .L831
.L833:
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
    jz .L834
    ; L1436: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1437: em_texto("    call rt_consola_escribir_ent\n");
    lea rdi, [rel str_169]
    call hu_em_texto
    jmp .L831
.L834:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_170]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L835
    ; L1439: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1440: em_texto("    call rt_sis_cualargumento\n");
    lea rdi, [rel str_171]
    call hu_em_texto
    jmp .L831
.L835:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_172]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L836
    ; L1442: usa_arch_leelo = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    ; L1443: em_texto("    call rt_arch_leelo\n");
    lea rdi, [rel str_173]
    call hu_em_texto
    jmp .L831
.L836:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_174]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L837
    ; L1445: usa_dormir = 1;
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    ; L1446: em_texto("    call rt_sis_dormir_ms\n");
    lea rdi, [rel str_175]
    call hu_em_texto
    jmp .L831
.L837:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_176]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L838
    ; L1448: usa_term = 1;
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    ; L1449: em_texto("    call rt_sis_terminalo\n");
    lea rdi, [rel str_177]
    call hu_em_texto
    jmp .L831
.L838:
    ; L1451: usa_quees = 1;
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    ; L1452: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1453: em_texto("    call rt_sis_quees\n");
    lea rdi, [rel str_178]
    call hu_em_texto
.L831:
    ; L1454: em_shadow_post();
    call hu_em_shadow_post
.Lret_822:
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
    ; L1458: parse_expr();
    call hu_parse_expr
    ; L1459: si rango_igual_cstr(m_ini, m_len, "raizcuadrada"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_179]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L841
    ; L1460: si es_flotante(tipo_expr) == 0:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 0
    jne .L843
    ; L1461: convertir_a(1);
    mov rdi, 1
    call hu_convertir_a
    jmp .L842
.L843:
.L842:
    ; L1462: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L845
    ; L1463: em_texto("    sqrtss xmm0, xmm0\n");
    lea rdi, [rel str_180]
    call hu_em_texto
    jmp .L844
.L845:
    ; L1465: em_texto("    sqrtsd xmm0, xmm0\n");
    lea rdi, [rel str_181]
    call hu_em_texto
    ; L1466: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L844:
    ; L1467: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1468: retornar;
    jmp .Lret_839
.L841:
    ; L1469: si rango_igual_cstr(m_ini, m_len, "leytlatoani"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_182]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L847
    ; L1470: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L849
    ; L1471: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L851
    ; L1472: em_texto("    movd eax, xmm0\n    btr eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_183]
    call hu_em_texto
    jmp .L850
.L851:
    ; L1474: em_texto("    movq rax, xmm0\n    btr rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_184]
    call hu_em_texto
    ; L1475: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L850:
    jmp .L848
.L849:
    ; L1477: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L853
    ; L1478: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L852
.L853:
.L852:
    ; L1479: si tipo_expr != 9:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L855
    ; L1480: em_texto("    mov rcx, rax\n    neg rax\n    cmovs rax, rcx\n");
    lea rdi, [rel str_185]
    call hu_em_texto
    ; L1481: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    jmp .L854
.L855:
.L854:
.L848:
    ; L1482: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1483: retornar;
    jmp .Lret_839
.L847:
    ; L1484: si rango_igual_cstr(m_ini, m_len, "potencia"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_186]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L857
    ; L1485: llamada_potencia();
    call hu_llamada_potencia
    ; L1486: retornar;
    jmp .Lret_839
.L857:
    ; L1488: variable es_min: ent64 = 0;
    mov r14, 0
    ; L1489: si rango_igual_cstr(m_ini, m_len, "minimo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_187]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L859
    ; L1490: es_min = 1;
    mov rax, 1
    mov r14, rax
    jmp .L858
.L859:
.L858:
    ; L1491: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L1492: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L1493: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1494: em_push(ta);
    mov rdi, r15
    call hu_em_push
    ; L1495: parse_expr();
    call hu_parse_expr
    ; L1496: variable r: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L1497: si r == 2:
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L861
    ; L1498: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L860
.L861:
.L860:
    ; L1499: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L863
    ; L1500: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L862
.L863:
.L862:
    ; L1501: si es_flotante(r) == 0:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 0
    jne .L865
    ; L1502: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L864
.L865:
.L864:
    ; L1503: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L1504: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1505: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L867
    ; L1506: em_pop_flotante(ta, r);
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L1507: si es_min == 1:
    cmp r14, 1
    jne .L869
    ; L1508: em_con_sufijo("    min", r);
    lea rax, [rel str_188]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L868
.L869:
    ; L1510: em_con_sufijo("    max", r);
    lea rax, [rel str_189]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L868:
    ; L1511: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_190]
    call hu_em_texto
    jmp .L866
.L867:
    ; L1513: em_texto("    pop rcx\n    cmp rax, rcx\n");
    lea rdi, [rel str_191]
    call hu_em_texto
    ; L1514: si r == 9:
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L871
    ; L1515: si es_min == 1:
    cmp r14, 1
    jne .L873
    ; L1516: em_texto("    cmova rax, rcx\n");
    lea rdi, [rel str_192]
    call hu_em_texto
    jmp .L872
.L873:
    ; L1518: em_texto("    cmovb rax, rcx\n");
    lea rdi, [rel str_193]
    call hu_em_texto
.L872:
    jmp .L870
.L871:
    ; L1520: si es_min == 1:
    cmp r14, 1
    jne .L875
    ; L1521: em_texto("    cmovg rax, rcx\n");
    lea rdi, [rel str_194]
    call hu_em_texto
    jmp .L874
.L875:
    ; L1523: em_texto("    cmovl rax, rcx\n");
    lea rdi, [rel str_195]
    call hu_em_texto
.L874:
.L870:
    ; L1524: marcar_sucio(r);
    mov rdi, [rbp - 16]
    call hu_marcar_sucio
.L866:
    ; L1525: tipo_expr = r;
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_839:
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
    ; L1529: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    ; L1530: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1531: em_push(ta);
    mov rdi, r12
    call hu_em_push
    ; L1532: parse_expr();
    call hu_parse_expr
    ; L1533: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1534: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1535: si es_flotante(ta) == 0 && es_flotante(tb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L879
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L879:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L878
    ; L1536: si tb == 2 && lit_val < 0:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L882
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L882:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L881
    ; L1537: error_prev("con exponente negativo usa reales, por ejemplo potencia(2.0, -1)", 0, 0);
    lea rax, [rel str_196]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L880
.L881:
.L880:
    ; L1538: usa_pot_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    ; L1539: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mate_potencia_ent\n");
    lea rdi, [rel str_197]
    call hu_em_texto
    ; L1540: si ta == 9:
    cmp r12, 9
    jne .L884
    ; L1541: tipo_expr = 9;
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L883
.L884:
    ; L1543: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L883:
    ; L1544: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1545: retornar;
    jmp .Lret_876
.L878:
    ; L1546: usa_pot = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    ; L1547: exponente_a_xmm1(tb);
    mov rdi, r13
    call hu_exponente_a_xmm1
    ; L1548: base_a_xmm0(ta);
    mov rdi, r12
    call hu_base_a_xmm0
    ; L1549: em_texto("    add rsp, 8\n    call rt_mate_potencia\n");
    lea rdi, [rel str_198]
    call hu_em_texto
    ; L1550: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1551: si es_simple32(ta) == 1 && es_simple32(tb) == 1 && (ta == 10 || tb == 10):
    mov rdi, r12
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L887
    mov rdi, r13
    call hu_es_simple32
    cmp rax, 1
    sete al
    movzx rax, al
.L887:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L888
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L889
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L889:
    test rax, rax
    setne al
    movzx rax, al
.L888:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L886
    ; L1552: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_199]
    call hu_em_texto
    ; L1553: tipo_expr = 10;
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L885
.L886:
.L885:
.Lret_876:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_es_simple32
hu_es_simple32:
    push r12
    mov r12, rdi
    ; L1556: si t == 2 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L893
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L893:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L894
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L894:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L892
    ; L1557: retornar 1;
    mov rax, 1
    jmp .Lret_890
.L892:
    ; L1558: retornar 0;
    mov rax, 0
.Lret_890:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rdi
    ; L1561: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L898
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L898:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L897
    ; L1562: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_200]
    call hu_em_texto
    jmp .L896
.L897:
    cmp r12, 10
    jne .L899
    ; L1564: em_texto("    cvtss2sd xmm1, xmm0\n");
    lea rdi, [rel str_201]
    call hu_em_texto
    jmp .L896
.L899:
    cmp r12, 9
    jne .L900
    ; L1566: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    ; L1567: em_texto("    movsd xmm1, xmm0\n");
    lea rdi, [rel str_202]
    call hu_em_texto
    jmp .L896
.L900:
    ; L1569: em_texto("    cvtsi2sd xmm1, rax\n");
    lea rdi, [rel str_203]
    call hu_em_texto
.L896:
    pop r12
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push r12
    mov r12, rdi
    ; L1572: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L904
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L904:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L903
    ; L1573: em_texto("    movsd xmm0, [rsp]\n");
    lea rdi, [rel str_204]
    call hu_em_texto
    jmp .L902
.L903:
    cmp r12, 10
    jne .L905
    ; L1575: em_texto("    cvtss2sd xmm0, dword [rsp]\n");
    lea rdi, [rel str_205]
    call hu_em_texto
    jmp .L902
.L905:
    cmp r12, 9
    jne .L906
    ; L1577: em_texto("    mov rax, [rsp]\n");
    lea rdi, [rel str_206]
    call hu_em_texto
    ; L1578: em_nat64_a_real(1);
    mov rdi, 1
    call hu_em_nat64_a_real
    jmp .L902
.L906:
    ; L1580: em_texto("    cvtsi2sd xmm0, qword [rsp]\n");
    lea rdi, [rel str_207]
    call hu_em_texto
.L902:
    pop r12
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1584: si rango_igual_cstr(m_ini, m_len, "creaarena"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_208]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L909
    ; L1585: usa_mem = usa_mem | 1;
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    ; L1586: arg_entero();
    call hu_arg_entero
    ; L1587: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1588: em_texto("    call rt_mem_creaarena\n");
    lea rdi, [rel str_209]
    call hu_em_texto
    jmp .L908
.L909:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_210]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L910
    ; L1590: usa_mem = usa_mem | 2;
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    ; L1591: arg_puntero();
    call hu_arg_puntero
    ; L1592: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1593: em_texto("    push rax\n");
    lea rdi, [rel str_211]
    call hu_em_texto
    ; L1594: arg_entero();
    call hu_arg_entero
    ; L1595: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1596: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mem_damebytes\n");
    lea rdi, [rel str_212]
    call hu_em_texto
    jmp .L908
.L910:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_213]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L911
    ; L1598: usa_mem = usa_mem | 4;
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    ; L1599: arg_puntero();
    call hu_arg_puntero
    ; L1600: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1601: em_texto("    call rt_mem_terminaarena\n");
    lea rdi, [rel str_214]
    call hu_em_texto
    jmp .L908
.L911:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_215]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L912
    ; L1603: usa_mem = usa_mem | 8;
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    ; L1604: arg_entero();
    call hu_arg_entero
    ; L1605: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1606: em_texto("    call rt_mem_damebloque\n");
    lea rdi, [rel str_216]
    call hu_em_texto
    jmp .L908
.L912:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_217]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L913
    ; L1608: usa_mem = usa_mem | 16;
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    ; L1609: arg_puntero();
    call hu_arg_puntero
    ; L1610: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1611: em_texto("    call rt_mem_adiosbloque\n");
    lea rdi, [rel str_218]
    call hu_em_texto
    jmp .L908
.L913:
    ; L1613: variable es_copia: ent64 = 0;
    mov r14, 0
    ; L1614: si rango_igual_cstr(m_ini, m_len, "copialoya"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_219]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L915
    ; L1615: es_copia = 1;
    mov rax, 1
    mov r14, rax
    jmp .L914
.L915:
.L914:
    ; L1616: arg_puntero();
    call hu_arg_puntero
    ; L1617: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1618: em_texto("    push rax\n");
    lea rdi, [rel str_220]
    call hu_em_texto
    ; L1619: si es_copia == 1:
    cmp r14, 1
    jne .L917
    ; L1620: arg_puntero();
    call hu_arg_puntero
    jmp .L916
.L917:
    ; L1622: arg_entero();
    call hu_arg_entero
.L916:
    ; L1623: esperar(58);
    mov rdi, 58
    call hu_esperar
    ; L1624: em_texto("    push rax\n");
    lea rdi, [rel str_221]
    call hu_em_texto
    ; L1625: arg_entero();
    call hu_arg_entero
    ; L1626: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L1627: em_texto("    mov rdx, rax\n    pop rcx\n    pop rax\n");
    lea rdi, [rel str_222]
    call hu_em_texto
    ; L1628: si es_copia == 1:
    cmp r14, 1
    jne .L919
    ; L1629: usa_mem = usa_mem | 32;
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    ; L1630: em_texto("    call rt_mem_copialoya\n");
    lea rdi, [rel str_223]
    call hu_em_texto
    jmp .L918
.L919:
    ; L1632: usa_mem = usa_mem | 64;
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    ; L1633: em_texto("    call rt_mem_llenaloya\n");
    lea rdi, [rel str_224]
    call hu_em_texto
.L918:
.L908:
    ; L1634: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1635: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    ; L1638: parse_expr();
    call hu_parse_expr
    ; L1639: exigir_entero();
    call hu_exigir_entero
    ; L1640: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    ; L1643: parse_expr();
    call hu_parse_expr
    ; L1644: exigir_puntero();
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
    ; L1648: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L1649: si t == 11:
    cmp r12, 11
    jne .L924
    ; L1650: avanzar();
    call hu_avanzar
    ; L1651: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L1652: variable par_f: ent64 = 1;
    mov r13, 1
    ; L1653: mientras par_f > 0 && tt() != 0:
.L925:
    mov rax, r13
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L927
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L926
    ; L1654: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L929
    ; L1655: par_f += 1;
    add r13, 1
    jmp .L928
.L929:
    call hu_tt
    cmp rax, 53
    jne .L930
    ; L1657: par_f -= 1;
    sub r13, 1
    jmp .L928
.L930:
.L928:
    ; L1658: avanzar();
    call hu_avanzar
    jmp .L925
.L926:
    ; L1659: variable ret_f: ent64 = 0;
    mov r14, 0
    ; L1660: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L932
    ; L1661: avanzar();
    call hu_avanzar
    ; L1662: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1663: ret_f = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov r14, rax
    jmp .L931
.L932:
.L931:
    ; L1664: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1665: tp_apunta = 200 + ret_f;
    mov rax, 200
    add rax, r14
    mov qword [rel glob_tp_apunta], rax
    ; L1666: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1667: retornar;
    jmp .Lret_922
.L924:
    ; L1668: si t == 33:
    cmp r12, 33
    jne .L934
    ; L1669: avanzar();
    call hu_avanzar
    ; L1670: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    ; L1671: tp_apunta = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    ; L1672: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1673: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1674: retornar;
    jmp .Lret_922
.L934:
    ; L1675: variable tipo: ent64 = tipo_de_token(t);
    mov rdi, r12
    call hu_tipo_de_token
    mov r15, rax
    ; L1676: si tipo == -1 && t == 3:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L937
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L937:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L936
    ; L1677: variable si_est: ent64 = buscar_estructura(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1678: si si_est != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L939
    ; L1679: tipo = 100 + si_est;
    mov rax, 100
    add rax, [rbp - 8]
    mov r15, rax
    jmp .L938
.L939:
    ; L1681: variable ei_t: ent64 = buscar_enum(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1682: si ei_t != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L941
    ; L1683: tipo = enum_base[ei_t];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    jmp .L940
.L941:
.L940:
.L938:
    jmp .L935
.L936:
.L935:
    ; L1684: si tipo == -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L943
    ; L1685: error_tok("tipo no reconocido (ejemplos: ent64, real64, texto, logico, puntero ent64)");
    lea rdi, [rel str_225]
    call hu_error_tok
    jmp .L942
.L943:
.L942:
    ; L1686: tp_tipo = tipo;
    mov rax, r15
    mov qword [rel glob_tp_tipo], rax
    ; L1687: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1688: si t == 32:
    cmp r12, 32
    jne .L945
    ; L1689: tp_apunta = 6;
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L944
.L945:
.L944:
    ; L1690: avanzar();
    call hu_avanzar
    ; L1691: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L947
    ; L1692: avanzar();
    call hu_avanzar
    ; L1693: si tt() == 4:
    call hu_tt
    cmp rax, 4
    jne .L949
    ; L1694: tp_count = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L948
.L949:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L951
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
.L951:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L950
    ; L1696: tp_count = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L948
.L950:
    ; L1698: error_tok("el tamaño del arreglo debe ser un número entero (ejemplo: ent64[10])");
    lea rdi, [rel str_226]
    call hu_error_tok
.L948:
    ; L1699: tp_es_arr = 1;
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    ; L1700: avanzar();
    call hu_avanzar
    ; L1701: esperar(55);
    mov rdi, 55
    call hu_esperar
    jmp .L946
.L947:
.L946:
.Lret_922:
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
    ; L1704: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1705: tp_count = 1;
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    ; L1706: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1707: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1708: saltar_tipo_rec();
    call hu_saltar_tipo_rec
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    ; L1711: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L955
    ; L1712: em_texto("    sub rsp, 32\n");
    lea rdi, [rel str_227]
    call hu_em_texto
    jmp .L954
.L955:
.L954:
    add rsp, 8
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    sub rsp, 8
    ; L1715: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L958
    ; L1716: em_texto("    add rsp, 32\n");
    lea rdi, [rel str_228]
    call hu_em_texto
    jmp .L957
.L958:
.L957:
    add rsp, 8
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    sub rsp, 8
    ; L1719: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L961
    ; L1720: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_229]
    call hu_em_texto
    jmp .L960
.L961:
    ; L1722: em_texto("    mov rdi, rax\n");
    lea rdi, [rel str_230]
    call hu_em_texto
.L960:
    add rsp, 8
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push r12
    mov r12, rdi
    ; L1735: si t == 28 || t == 32:
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L965
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L965:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L964
    ; L1736: retornar 0;
    mov rax, 0
    jmp .Lret_962
.L964:
    ; L1737: si t == 29 || t == 30 || t == 31:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L968
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L968:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L969
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L969:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L967
    ; L1738: retornar 6;
    mov rax, 6
    jmp .Lret_962
.L967:
    ; L1739: si t == 37:
    cmp r12, 37
    jne .L971
    ; L1740: retornar 1;
    mov rax, 1
    jmp .Lret_962
.L971:
    ; L1741: si t == 40:
    cmp r12, 40
    jne .L973
    ; L1742: retornar 3;
    mov rax, 3
    jmp .Lret_962
.L973:
    ; L1743: si t == 41:
    cmp r12, 41
    jne .L975
    ; L1744: retornar 4;
    mov rax, 4
    jmp .Lret_962
.L975:
    ; L1745: si t == 42:
    cmp r12, 42
    jne .L977
    ; L1746: retornar 5;
    mov rax, 5
    jmp .Lret_962
.L977:
    ; L1747: si t == 43:
    cmp r12, 43
    jne .L979
    ; L1748: retornar 7;
    mov rax, 7
    jmp .Lret_962
.L979:
    ; L1749: si t == 44:
    cmp r12, 44
    jne .L981
    ; L1750: retornar 8;
    mov rax, 8
    jmp .Lret_962
.L981:
    ; L1751: si t == 45:
    cmp r12, 45
    jne .L983
    ; L1752: retornar 9;
    mov rax, 9
    jmp .Lret_962
.L983:
    ; L1753: si t == 46:
    cmp r12, 46
    jne .L985
    ; L1754: retornar 10;
    mov rax, 10
    jmp .Lret_962
.L985:
    ; L1755: retornar -1;
    mov rax, 1
    neg rax
.Lret_962:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rdi
    ; L1758: si t == 12:
    cmp r12, 12
    jne .L988
    ; L1759: retornar "logico";
    lea rax, [rel str_231]
    jmp .Lret_986
.L988:
    ; L1760: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L991
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L991:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L990
    ; L1761: retornar "real64";
    lea rax, [rel str_232]
    jmp .Lret_986
.L990:
    ; L1762: si t == 3:
    cmp r12, 3
    jne .L993
    ; L1763: retornar "ent8";
    lea rax, [rel str_233]
    jmp .Lret_986
.L993:
    ; L1764: si t == 4:
    cmp r12, 4
    jne .L995
    ; L1765: retornar "ent16";
    lea rax, [rel str_234]
    jmp .Lret_986
.L995:
    ; L1766: si t == 5:
    cmp r12, 5
    jne .L997
    ; L1767: retornar "ent32";
    lea rax, [rel str_235]
    jmp .Lret_986
.L997:
    ; L1768: si t == 6:
    cmp r12, 6
    jne .L999
    ; L1769: retornar "nat8";
    lea rax, [rel str_236]
    jmp .Lret_986
.L999:
    ; L1770: si t == 7:
    cmp r12, 7
    jne .L1001
    ; L1771: retornar "nat16";
    lea rax, [rel str_237]
    jmp .Lret_986
.L1001:
    ; L1772: si t == 8:
    cmp r12, 8
    jne .L1003
    ; L1773: retornar "nat32";
    lea rax, [rel str_238]
    jmp .Lret_986
.L1003:
    ; L1774: si t == 9:
    cmp r12, 9
    jne .L1005
    ; L1775: retornar "nat64";
    lea rax, [rel str_239]
    jmp .Lret_986
.L1005:
    ; L1776: si t == 10:
    cmp r12, 10
    jne .L1007
    ; L1777: retornar "real32";
    lea rax, [rel str_240]
    jmp .Lret_986
.L1007:
    ; L1778: retornar "ent64";
    lea rax, [rel str_241]
.Lret_986:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rdi
    ; L1781: si t == 1 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1011
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L1011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1012
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L1012:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1010
    ; L1782: retornar 1;
    mov rax, 1
    jmp .Lret_1008
.L1010:
    ; L1783: retornar 0;
    mov rax, 0
.Lret_1008:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rdi
    ; L1786: si t >= 6 && t <= 9:
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L1016
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L1016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1015
    ; L1787: retornar 1;
    mov rax, 1
    jmp .Lret_1013
.L1015:
    ; L1788: retornar 0;
    mov rax, 0
.Lret_1013:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rdi
    ; L1791: si t >= 100:
    cmp r12, 100
    jl .L1019
    ; L1792: retornar est_tam[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1017
.L1019:
    ; L1793: si t == 3 || t == 6:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1022
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L1022:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1021
    ; L1794: retornar 1;
    mov rax, 1
    jmp .Lret_1017
.L1021:
    ; L1795: si t == 4 || t == 7:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1025
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L1025:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1024
    ; L1796: retornar 2;
    mov rax, 2
    jmp .Lret_1017
.L1024:
    ; L1797: si t == 5 || t == 8 || t == 10:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1028
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1028:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1029
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L1029:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1027
    ; L1798: retornar 4;
    mov rax, 4
    jmp .Lret_1017
.L1027:
    ; L1799: retornar 8;
    mov rax, 8
.Lret_1017:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rdi
    ; L1802: si t >= 100:
    cmp r12, 100
    jl .L1032
    ; L1803: retornar est_alin[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1030
.L1032:
    ; L1804: retornar tam_tipo(t);
    mov rdi, r12
    call hu_tam_tipo
.Lret_1030:
    pop r12
    ret

global hu_cabe_literal
hu_cabe_literal:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L1807: si t == 3 && (v < -128 || v > 127):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1036
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1037
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L1037:
    test rax, rax
    setne al
    movzx rax, al
.L1036:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1035
    ; L1808: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1035:
    ; L1809: si t == 4 && (v < -32768 || v > 32767):
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1040
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1041
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L1041:
    test rax, rax
    setne al
    movzx rax, al
.L1040:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1039
    ; L1810: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1039:
    ; L1811: si t == 5 && (v < -2147483648 || v > 2147483647):
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L1044
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1045
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1045:
    test rax, rax
    setne al
    movzx rax, al
.L1044:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1043
    ; L1812: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1043:
    ; L1813: si t == 6 && (v < 0 || v > 255):
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L1048
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1049
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L1049:
    test rax, rax
    setne al
    movzx rax, al
.L1048:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1047
    ; L1814: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1047:
    ; L1815: si t == 7 && (v < 0 || v > 65535):
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L1052
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1053
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L1053:
    test rax, rax
    setne al
    movzx rax, al
.L1052:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1051
    ; L1816: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1051:
    ; L1817: si t == 8 && (v < 0 || v > 4294967295):
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L1056
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1057
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L1057:
    test rax, rax
    setne al
    movzx rax, al
.L1056:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1055
    ; L1818: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1055:
    ; L1819: si t == 9 && lit_neg == 1:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L1060
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L1060:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1059
    ; L1820: retornar 0;
    mov rax, 0
    jmp .Lret_1033
.L1059:
    ; L1821: retornar 1;
    mov rax, 1
.Lret_1033:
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
    ; L1825: si s == d:
    cmp r12, r13
    jne .L1063
    ; L1826: retornar 1;
    mov rax, 1
    jmp .Lret_1061
.L1063:
    ; L1827: si s == 12:
    cmp r12, 12
    jne .L1065
    ; L1828: si es_flotante(d) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L1067
    ; L1829: retornar 0;
    mov rax, 0
    jmp .Lret_1061
.L1067:
    ; L1830: retornar 1;
    mov rax, 1
    jmp .Lret_1061
.L1065:
    ; L1831: si s == 10 && d == 1:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1070
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L1070:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1069
    ; L1832: retornar 1;
    mov rax, 1
    jmp .Lret_1061
.L1069:
    ; L1834: si d == 12:
    cmp r13, 12
    jne .L1072
    ; L1835: retornar 0;
    mov rax, 0
    jmp .Lret_1061
.L1072:
    ; L1836: si es_flotante(s) == 1 || es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1075
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1074
    ; L1837: retornar 0;
    mov rax, 0
    jmp .Lret_1061
.L1074:
    ; L1838: si sin_signo(s) == sin_signo(d):
    mov rdi, r12
    call hu_sin_signo
    push rax
    mov rdi, r13
    call hu_sin_signo
    pop rcx
    cmp rcx, rax
    jne .L1077
    ; L1839: si tam_tipo(s) <= tam_tipo(d):
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    jg .L1079
    ; L1840: retornar 1;
    mov rax, 1
    jmp .Lret_1061
.L1079:
    ; L1841: retornar 0;
    mov rax, 0
    jmp .Lret_1061
.L1077:
    ; L1842: si sin_signo(s) == 1 && tam_tipo(s) < tam_tipo(d):
    mov rdi, r12
    call hu_sin_signo
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1082
    mov rdi, r12
    call hu_tam_tipo
    push rax
    mov rdi, r13
    call hu_tam_tipo
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L1082:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1081
    ; L1843: retornar 1;
    mov rax, 1
    jmp .Lret_1061
.L1081:
    ; L1844: retornar 0;
    mov rax, 0
.Lret_1061:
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
    ; L1847: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1848: consola.escribir(":");
    lea rdi, [rel str_242]
    call rt_consola_escribir
    ; L1849: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1850: si p > 0:
    cmp r14, 0
    jle .L1085
    ; L1851: p -= 1;
    sub r14, 1
    jmp .L1084
.L1085:
.L1084:
    ; L1852: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1853: consola.escribir(": error: no se convierte solo de ");
    lea rdi, [rel str_243]
    call rt_consola_escribir
    ; L1854: consola.escribir(nombre_tipo(s));
    mov rdi, r12
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1855: consola.escribir(" a ");
    lea rdi, [rel str_244]
    call rt_consola_escribir
    ; L1856: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1857: consola.escribir("; usa ");
    lea rdi, [rel str_245]
    call rt_consola_escribir
    ; L1858: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1859: consola.escribir("(x)\n");
    lea rdi, [rel str_246]
    call rt_consola_escribir
    ; L1860: sistema.terminalo(1);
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
    ; L1863: consola.escribir(ruta_fuente);
    mov rdi, [rel glob_ruta_fuente]
    call rt_consola_escribir
    ; L1864: consola.escribir(":");
    lea rdi, [rel str_247]
    call rt_consola_escribir
    ; L1865: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1866: si p > 0:
    cmp r14, 0
    jle .L1088
    ; L1867: p -= 1;
    sub r14, 1
    jmp .L1087
.L1088:
.L1087:
    ; L1868: consola.escribir_ent(linea_de(tok_ini[p]));
    mov rax, r14
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_linea_de
    mov rdi, rax
    call rt_consola_escribir_ent
    ; L1869: consola.escribir(": error: el numero ");
    lea rdi, [rel str_248]
    call rt_consola_escribir
    ; L1870: consola.escribir_ent(v);
    mov rdi, r12
    call rt_consola_escribir_ent
    ; L1871: consola.escribir(" no cabe en ");
    lea rdi, [rel str_249]
    call rt_consola_escribir
    ; L1872: consola.escribir(nombre_tipo(d));
    mov rdi, r13
    call hu_nombre_tipo
    mov rdi, rax
    call rt_consola_escribir
    ; L1873: consola.escribir("\n");
    lea rdi, [rel str_250]
    call rt_consola_escribir
    ; L1874: sistema.terminalo(1);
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
    ; L1879: si a == 12 && b == 2:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1092
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L1092:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1091
    ; L1880: si vb == 0 || vb == 1:
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1095
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L1095:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1094
    ; L1881: retornar 12;
    mov rax, 12
    jmp .Lret_1089
.L1094:
    ; L1882: retornar 0;
    mov rax, 0
    jmp .Lret_1089
.L1091:
    ; L1883: si b == 12 && a == 2:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1098
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L1098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1097
    ; L1884: si va == 0 || va == 1:
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1101
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L1101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1100
    ; L1885: retornar 12;
    mov rax, 12
    jmp .Lret_1089
.L1100:
    ; L1886: retornar 0;
    mov rax, 0
    jmp .Lret_1089
.L1097:
    ; L1887: si a == 2:
    cmp r12, 2
    jne .L1103
    ; L1888: si b == 2:
    cmp r14, 2
    jne .L1105
    ; L1889: retornar 2;
    mov rax, 2
    jmp .Lret_1089
.L1105:
    ; L1890: si es_flotante(b) == 0 && b != 9 && cabe_literal(b, va) == 0:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1108
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L1108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1109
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
.L1109:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1107
    ; L1891: retornar 0;
    mov rax, 0
    jmp .Lret_1089
.L1107:
    ; L1892: retornar b;
    mov rax, r14
    jmp .Lret_1089
.L1103:
    ; L1893: si b == 2:
    cmp r14, 2
    jne .L1111
    ; L1894: si es_flotante(a) == 0 && a != 9 && cabe_literal(a, vb) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1114
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L1114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1115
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
.L1115:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1113
    ; L1895: retornar 0;
    mov rax, 0
    jmp .Lret_1089
.L1113:
    ; L1896: retornar a;
    mov rax, r12
    jmp .Lret_1089
.L1111:
    ; L1897: si a == 11 && es_flotante(b) == 1:
    mov rax, r12
    cmp rax, 11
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
    ; L1898: retornar b;
    mov rax, r14
    jmp .Lret_1089
.L1117:
    ; L1899: si b == 11 && es_flotante(a) == 1:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L1121
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1121:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1120
    ; L1900: retornar a;
    mov rax, r12
    jmp .Lret_1089
.L1120:
    ; L1901: si amplia(a, b) == 1:
    mov rax, r12
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L1123
    ; L1902: retornar b;
    mov rax, r14
    jmp .Lret_1089
.L1123:
    ; L1903: si amplia(b, a) == 1:
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 1
    jne .L1125
    ; L1904: retornar a;
    mov rax, r12
    jmp .Lret_1089
.L1125:
    ; L1906: si es_flotante(a) == 0 && es_flotante(b) == 0 && a != 9 && b != 9:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1128
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1128:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1129
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L1129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1130
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L1130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1127
    ; L1907: retornar 0;
    mov rax, 0
    jmp .Lret_1089
.L1127:
    ; L1908: error_prev("tipos incompatibles; convierte uno, por ejemplo con ent64(x) o real64(x)", 0, 0);
    lea rax, [rel str_251]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    ; L1909: retornar 0;
    mov rax, 0
.Lret_1089:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_exigir_entero
hu_exigir_entero:
    sub rsp, 8
    ; L1912: si es_flotante(tipo_expr) == 1:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L1133
    ; L1913: error_prev("se esperaba un entero; usa ent64(x) para convertir un real", 0, 0);
    lea rax, [rel str_252]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1132
.L1133:
.L1132:
    add rsp, 8
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    sub rsp, 8
    ; L1916: si tipo_expr != 0 && tipo_expr != 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L1137
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L1137:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1136
    ; L1917: error_prev("se esperaba un texto", 0, 0);
    lea rax, [rel str_253]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1135
.L1136:
.L1135:
    add rsp, 8
    ret

global hu_normalizar
hu_normalizar:
    push r12
    mov r12, rdi
    ; L1921: si t == 3:
    cmp r12, 3
    jne .L1140
    ; L1922: em_texto("    movsx rax, al\n");
    lea rdi, [rel str_254]
    call hu_em_texto
    jmp .L1139
.L1140:
    cmp r12, 4
    jne .L1141
    ; L1924: em_texto("    movsx rax, ax\n");
    lea rdi, [rel str_255]
    call hu_em_texto
    jmp .L1139
.L1141:
    cmp r12, 5
    jne .L1142
    ; L1926: em_texto("    movsxd rax, eax\n");
    lea rdi, [rel str_256]
    call hu_em_texto
    jmp .L1139
.L1142:
    cmp r12, 6
    jne .L1143
    ; L1928: em_texto("    movzx eax, al\n");
    lea rdi, [rel str_257]
    call hu_em_texto
    jmp .L1139
.L1143:
    cmp r12, 7
    jne .L1144
    ; L1930: em_texto("    movzx eax, ax\n");
    lea rdi, [rel str_258]
    call hu_em_texto
    jmp .L1139
.L1144:
    cmp r12, 8
    jne .L1145
    ; L1932: em_texto("    mov eax, eax\n");
    lea rdi, [rel str_259]
    call hu_em_texto
    jmp .L1139
.L1145:
.L1139:
    pop r12
    ret

global hu_em_carga
hu_em_carga:
    push r12
    mov r12, rdi
    ; L1936: si t == 1:
    cmp r12, 1
    jne .L1148
    ; L1937: em_texto("    movsd xmm0, ");
    lea rdi, [rel str_260]
    call hu_em_texto
    jmp .L1147
.L1148:
    cmp r12, 10
    jne .L1149
    ; L1939: em_texto("    movss xmm0, ");
    lea rdi, [rel str_261]
    call hu_em_texto
    jmp .L1147
.L1149:
    cmp r12, 3
    jne .L1150
    ; L1941: em_texto("    movsx rax, byte ");
    lea rdi, [rel str_262]
    call hu_em_texto
    jmp .L1147
.L1150:
    cmp r12, 4
    jne .L1151
    ; L1943: em_texto("    movsx rax, word ");
    lea rdi, [rel str_263]
    call hu_em_texto
    jmp .L1147
.L1151:
    cmp r12, 5
    jne .L1152
    ; L1945: em_texto("    movsxd rax, dword ");
    lea rdi, [rel str_264]
    call hu_em_texto
    jmp .L1147
.L1152:
    cmp r12, 6
    jne .L1153
    ; L1947: em_texto("    movzx eax, byte ");
    lea rdi, [rel str_265]
    call hu_em_texto
    jmp .L1147
.L1153:
    cmp r12, 7
    jne .L1154
    ; L1949: em_texto("    movzx eax, word ");
    lea rdi, [rel str_266]
    call hu_em_texto
    jmp .L1147
.L1154:
    cmp r12, 8
    jne .L1155
    ; L1951: em_texto("    mov eax, dword ");
    lea rdi, [rel str_267]
    call hu_em_texto
    jmp .L1147
.L1155:
    ; L1953: em_texto("    mov rax, ");
    lea rdi, [rel str_268]
    call hu_em_texto
.L1147:
    pop r12
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push r12
    mov r12, rdi
    ; L1957: si t == 1:
    cmp r12, 1
    jne .L1158
    ; L1958: em_texto("    movsd [rcx], xmm0\n");
    lea rdi, [rel str_269]
    call hu_em_texto
    jmp .L1157
.L1158:
    cmp r12, 10
    jne .L1159
    ; L1960: em_texto("    movss [rcx], xmm0\n");
    lea rdi, [rel str_270]
    call hu_em_texto
    jmp .L1157
.L1159:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 1
    jne .L1160
    ; L1962: em_texto("    mov [rcx], al\n");
    lea rdi, [rel str_271]
    call hu_em_texto
    jmp .L1157
.L1160:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 2
    jne .L1161
    ; L1964: em_texto("    mov [rcx], ax\n");
    lea rdi, [rel str_272]
    call hu_em_texto
    jmp .L1157
.L1161:
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 4
    jne .L1162
    ; L1966: em_texto("    mov [rcx], eax\n");
    lea rdi, [rel str_273]
    call hu_em_texto
    jmp .L1157
.L1162:
    ; L1968: em_texto("    mov [rcx], rax\n");
    lea rdi, [rel str_274]
    call hu_em_texto
.L1157:
    pop r12
    ret

global hu_em_escala
hu_em_escala:
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    ; L1971: variable b: ent64 = tam_tipo(t);
    mov rdi, r13
    call hu_tam_tipo
    mov r14, rax
    ; L1972: si b == 1:
    cmp r14, 1
    jne .L1165
    ; L1973: retornar;
    jmp .Lret_1163
.L1165:
    ; L1974: si b == 2 || b == 4 || b == 8:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1168
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L1168:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1169
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L1169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1167
    ; L1975: em_texto("    shl ");
    lea rdi, [rel str_275]
    call hu_em_texto
    ; L1976: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1977: si b == 2:
    cmp r14, 2
    jne .L1171
    ; L1978: em_texto(", 1\n");
    lea rdi, [rel str_276]
    call hu_em_texto
    jmp .L1170
.L1171:
    cmp r14, 4
    jne .L1172
    ; L1980: em_texto(", 2\n");
    lea rdi, [rel str_277]
    call hu_em_texto
    jmp .L1170
.L1172:
    ; L1982: em_texto(", 3\n");
    lea rdi, [rel str_278]
    call hu_em_texto
.L1170:
    jmp .L1166
.L1167:
    ; L1984: em_texto("    imul ");
    lea rdi, [rel str_279]
    call hu_em_texto
    ; L1985: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1986: em_texto(", ");
    lea rdi, [rel str_280]
    call hu_em_texto
    ; L1987: em_texto(reg);
    mov rdi, r12
    call hu_em_texto
    ; L1988: em_texto(", ");
    lea rdi, [rel str_281]
    call hu_em_texto
    ; L1989: em_ent(b);
    mov rdi, r14
    call hu_em_ent
    ; L1990: em_nl();
    call hu_em_nl
.L1166:
.Lret_1163:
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
    ; L1994: em_texto(mnem);
    mov rdi, r12
    call hu_em_texto
    ; L1995: si t == 10:
    cmp r13, 10
    jne .L1175
    ; L1996: em_texto("ss ");
    lea rdi, [rel str_282]
    call hu_em_texto
    jmp .L1174
.L1175:
    ; L1998: em_texto("sd ");
    lea rdi, [rel str_283]
    call hu_em_texto
.L1174:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_push
hu_em_push:
    push r12
    mov r12, rdi
    ; L2001: si es_flotante(t) == 0:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    jne .L1178
    ; L2002: em_texto("    push rax\n");
    lea rdi, [rel str_284]
    call hu_em_texto
    jmp .L1177
.L1178:
    cmp r12, 10
    jne .L1179
    ; L2004: em_texto("    sub rsp, 8\n    movss [rsp], xmm0\n");
    lea rdi, [rel str_285]
    call hu_em_texto
    jmp .L1177
.L1179:
    ; L2006: em_texto("    sub rsp, 8\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_286]
    call hu_em_texto
.L1177:
    pop r12
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2010: si r == 10:
    cmp r13, 10
    jne .L1182
    ; L2011: si a == 2:
    cmp r12, 2
    jne .L1184
    ; L2012: em_texto("    cvtsi2ss xmm1, qword [rsp]\n");
    lea rdi, [rel str_287]
    call hu_em_texto
    jmp .L1183
.L1184:
    cmp r12, 11
    jne .L1185
    ; L2014: em_texto("    cvtsd2ss xmm1, [rsp]\n");
    lea rdi, [rel str_288]
    call hu_em_texto
    jmp .L1183
.L1185:
    ; L2016: em_texto("    movss xmm1, [rsp]\n");
    lea rdi, [rel str_289]
    call hu_em_texto
.L1183:
    jmp .L1181
.L1182:
    ; L2018: si a == 2:
    cmp r12, 2
    jne .L1187
    ; L2019: em_texto("    cvtsi2sd xmm1, qword [rsp]\n");
    lea rdi, [rel str_290]
    call hu_em_texto
    jmp .L1186
.L1187:
    cmp r12, 10
    jne .L1188
    ; L2021: em_texto("    cvtss2sd xmm1, dword [rsp]\n");
    lea rdi, [rel str_291]
    call hu_em_texto
    jmp .L1186
.L1188:
    ; L2023: em_texto("    movsd xmm1, [rsp]\n");
    lea rdi, [rel str_292]
    call hu_em_texto
.L1186:
.L1181:
    ; L2024: em_texto("    add rsp, 8\n");
    lea rdi, [rel str_293]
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
    ; L2028: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L2029: si s == d:
    cmp r13, r12
    jne .L1191
    ; L2030: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
    ; L2031: retornar;
    jmp .Lret_1189
.L1191:
    ; L2032: si s == 2:
    cmp r13, 2
    jne .L1193
    ; L2033: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1195
    ; L2034: si d == 10:
    cmp r12, 10
    jne .L1197
    ; L2035: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_294]
    call hu_em_texto
    jmp .L1196
.L1197:
    ; L2037: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_295]
    call hu_em_texto
.L1196:
    jmp .L1194
.L1195:
    mov rax, r12
    push rax
    mov rax, [rel glob_lit_val]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L1198
    ; L2039: error_no_cabe(lit_val, d);
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L1194
.L1198:
.L1194:
    jmp .L1192
.L1193:
    cmp r13, 11
    jne .L1199
    ; L2041: si d == 10:
    cmp r12, 10
    jne .L1201
    ; L2042: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_296]
    call hu_em_texto
    jmp .L1200
.L1201:
    cmp r12, 1
    je .L1202
    ; L2044: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1200
.L1202:
.L1200:
    jmp .L1192
.L1199:
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_amplia
    cmp rax, 0
    jne .L1203
    ; L2046: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_error_conversion
    jmp .L1192
.L1203:
    cmp r13, 10
    jne .L1204
    ; L2048: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_297]
    call hu_em_texto
    jmp .L1192
.L1204:
    ; L2050: recortar_si_sucio(d);
    mov rdi, r12
    call hu_recortar_si_sucio
.L1192:
    ; L2051: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1189:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push r12
    mov r12, rdi
    ; L2054: si sucio == 1 && es_flotante(d) == 0 && tam_tipo(d) < 8:
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1208
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1208:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1209
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1207
    ; L2055: normalizar(d);
    mov rdi, r12
    call hu_normalizar
    ; L2056: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1206
.L1207:
.L1206:
    pop r12
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push r12
    mov r12, rdi
    ; L2060: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2061: si es_flotante(t) == 0 && tam_tipo(t) < 8:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1213
    mov rdi, r12
    call hu_tam_tipo
    cmp rax, 8
    setl al
    movzx rax, al
.L1213:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1212
    ; L2062: sucio = 1;
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1211
.L1212:
.L1211:
    pop r12
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    ; L2066: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L2067: si es_flotante(d) == 1:
    mov rdi, r12
    call hu_es_flotante
    cmp rax, 1
    jne .L1216
    ; L2068: si es_flotante(s) == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    jne .L1218
    ; L2069: si s == 9:
    cmp r13, 9
    jne .L1220
    ; L2070: em_nat64_a_real(d);
    mov rdi, r12
    call hu_em_nat64_a_real
    jmp .L1219
.L1220:
    cmp r12, 10
    jne .L1221
    ; L2072: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rdi, [rel str_298]
    call hu_em_texto
    jmp .L1219
.L1221:
    ; L2074: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rdi, [rel str_299]
    call hu_em_texto
.L1219:
    jmp .L1217
.L1218:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1223
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1223:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1222
    ; L2076: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rdi, [rel str_300]
    call hu_em_texto
    jmp .L1217
.L1222:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1225
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1225:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1224
    ; L2078: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rdi, [rel str_301]
    call hu_em_texto
    jmp .L1217
.L1224:
.L1217:
    jmp .L1215
.L1216:
    ; L2080: si s == 10:
    cmp r13, 10
    jne .L1227
    ; L2081: em_texto("    cvttss2si rax, xmm0\n");
    lea rdi, [rel str_302]
    call hu_em_texto
    jmp .L1226
.L1227:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L1228
    ; L2083: em_texto("    cvttsd2si rax, xmm0\n");
    lea rdi, [rel str_303]
    call hu_em_texto
    jmp .L1226
.L1228:
.L1226:
    ; L2084: normalizar(d);
    mov rdi, r12
    call hu_normalizar
.L1215:
    ; L2085: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    ; L2086: sucio = 0;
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
    ; L2090: variable l_grande: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L2091: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L2092: em_texto("    test rax, rax\n    js .L");
    lea rdi, [rel str_304]
    call hu_em_texto
    ; L2093: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L2094: em_nl();
    call hu_em_nl
    ; L2095: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_305]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2096: em_texto("xmm0, rax\n    jmp .L");
    lea rdi, [rel str_306]
    call hu_em_texto
    ; L2097: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L2098: em_texto("\n.L");
    lea rdi, [rel str_307]
    call hu_em_texto
    ; L2099: em_ent(l_grande);
    mov rdi, r13
    call hu_em_ent
    ; L2100: em_texto(":\n    mov rcx, rax\n    and ecx, 1\n    shr rax, 1\n    or  rax, rcx\n");
    lea rdi, [rel str_308]
    call hu_em_texto
    ; L2101: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_309]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2102: em_texto("xmm0, rax\n");
    lea rdi, [rel str_310]
    call hu_em_texto
    ; L2103: em_con_sufijo("    add", d);
    lea rax, [rel str_311]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2104: em_texto("xmm0, xmm0\n.L");
    lea rdi, [rel str_312]
    call hu_em_texto
    ; L2105: em_ent(l_fin);
    mov rdi, r14
    call hu_em_ent
    ; L2106: em_texto(":\n");
    lea rdi, [rel str_313]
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
    ; L2109: si num_cte >= 4096:
    mov rax, [rel glob_num_cte]
    cmp rax, 4096
    jl .L1232
    ; L2110: error_tok("demasiadas constantes reales");
    lea rdi, [rel str_314]
    call hu_error_tok
    jmp .L1231
.L1232:
.L1231:
    ; L2111: cte_ini[num_cte] = ini;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2112: cte_len[num_cte] = len;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2113: cte_val[num_cte] = val;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2114: cte_32[num_cte] = 0;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2115: num_cte += 1;
    add qword [rel glob_num_cte], 1
    ; L2116: retornar num_cte - 1;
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
    ; L2120: si t == 75:
    cmp r12, 75
    jne .L1235
    ; L2121: retornar 1;
    mov rax, 1
    jmp .Lret_1233
.L1235:
    ; L2122: si t == 74:
    cmp r12, 74
    jne .L1237
    ; L2123: retornar 2;
    mov rax, 2
    jmp .Lret_1233
.L1237:
    ; L2124: si t == 78:
    cmp r12, 78
    jne .L1239
    ; L2125: retornar 3;
    mov rax, 3
    jmp .Lret_1233
.L1239:
    ; L2126: si t == 79:
    cmp r12, 79
    jne .L1241
    ; L2127: retornar 4;
    mov rax, 4
    jmp .Lret_1233
.L1241:
    ; L2128: si t == 77:
    cmp r12, 77
    jne .L1243
    ; L2129: retornar 5;
    mov rax, 5
    jmp .Lret_1233
.L1243:
    ; L2130: si t == 64 || t == 65:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1246
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1245
    ; L2131: retornar 6;
    mov rax, 6
    jmp .Lret_1233
.L1245:
    ; L2132: si t >= 60 && t <= 63:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1249
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1248
    ; L2133: retornar 7;
    mov rax, 7
    jmp .Lret_1233
.L1248:
    ; L2134: si t == 81 || t == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1252
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1252:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1251
    ; L2135: retornar 8;
    mov rax, 8
    jmp .Lret_1233
.L1251:
    ; L2136: si t == 69 || t == 70:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1255
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1255:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1254
    ; L2137: retornar 9;
    mov rax, 9
    jmp .Lret_1233
.L1254:
    ; L2138: si t >= 71 && t <= 73:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1258
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1258:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1257
    ; L2139: retornar 10;
    mov rax, 10
    jmp .Lret_1233
.L1257:
    ; L2140: retornar 0;
    mov rax, 0
.Lret_1233:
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
    ; L2144: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1261
    ; L2145: retornar 0;
    mov rax, 0
    jmp .Lret_1259
.L1261:
    ; L2146: variable t0: ent64 = tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2147: variable t1: ent64 = tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2148: si precedencia(t1) > nivel:
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jle .L1263
    ; L2149: retornar 0;
    mov rax, 0
    jmp .Lret_1259
.L1263:
    ; L2150: si t0 == 4 || t0 == 6 || t0 == 7:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1266
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1266:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1267
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1267:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1265
    ; L2151: retornar 1;
    mov rax, 1
    jmp .Lret_1259
.L1265:
    ; L2152: si t0 == 3 && t1 != 52 && t1 != 54 && t1 != 59:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1270
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1270:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1271
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1271:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1272
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1272:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1269
    ; L2153: variable li: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2154: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1274
    ; L2155: si loc_es_arr[li] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1276
    ; L2156: retornar 0;
    mov rax, 0
    jmp .Lret_1259
.L1276:
    ; L2158: si loc_reg[li] > 0 || tam_tipo(loc_tipo[li]) == 8 || es_flotante(loc_tipo[li]) == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1279
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    cmp rax, 8
    sete al
    movzx rax, al
.L1279:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1280
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1280:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1278
    ; L2159: retornar 2;
    mov rax, 2
    jmp .Lret_1259
.L1278:
    ; L2160: retornar 0;
    mov rax, 0
    jmp .Lret_1259
.L1274:
    ; L2161: variable gi: ent64 = buscar_global(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2162: si gi != -1 && glob_es_arr[gi] == 0 && es_flotante(glob_tipo[gi]) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1283
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1283:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1284
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1282
    ; L2163: retornar 3;
    mov rax, 3
    jmp .Lret_1259
.L1282:
    jmp .L1268
.L1269:
.L1268:
    ; L2164: retornar 0;
    mov rax, 0
.Lret_1259:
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
    ; L2168: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2169: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1287
    ; L2170: em_texto("[rel ");
    lea rdi, [rel str_315]
    call hu_em_texto
    ; L2171: em_nombre_glob(buscar_global(ini, len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L2172: em_texto("]");
    lea rdi, [rel str_316]
    call hu_em_texto
    jmp .L1286
.L1287:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1288
    ; L2174: em_reg(loc_reg[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1286
.L1288:
    ; L2176: em_texto("[rbp - ");
    lea rdi, [rel str_317]
    call hu_em_texto
    ; L2177: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2178: em_texto("]");
    lea rdi, [rel str_318]
    call hu_em_texto
.L1286:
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
    ; L2182: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L2183: si k == 1 && es_flotante(t) == 1:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1292
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L1292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1291
    ; L2184: variable cid: ent64 = 0;
    mov r15, 0
    ; L2185: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1294
    ; L2186: cid = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    jmp .L1293
.L1294:
    ; L2188: cid = registrar_cte(0, 0, tok_val[idx_tok]);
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
.L1293:
    ; L2189: si t == 10:
    cmp r14, 10
    jne .L1296
    ; L2190: cte_32[cid] = 1;
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1295
.L1296:
.L1295:
    ; L2191: em_texto("[rel flt_");
    lea rdi, [rel str_319]
    call hu_em_texto
    ; L2192: em_ent(cid);
    mov rdi, r15
    call hu_em_ent
    ; L2193: em_texto("]");
    lea rdi, [rel str_320]
    call hu_em_texto
    jmp .L1290
.L1291:
    cmp r13, 1
    jne .L1297
    ; L2195: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L1290
.L1297:
    ; L2197: em_destino(tok_ini[idx_tok], tok_len[idx_tok]);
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
.L1290:
    ; L2198: em_nl();
    call hu_em_nl
    ; L2199: avanzar();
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
    ; L2203: si op == 64:
    cmp r12, 64
    jne .L1300
    ; L2204: em_texto("e");
    lea rdi, [rel str_321]
    call hu_em_texto
    jmp .L1299
.L1300:
    cmp r12, 65
    jne .L1301
    ; L2206: em_texto("ne");
    lea rdi, [rel str_322]
    call hu_em_texto
    jmp .L1299
.L1301:
    cmp r13, 1
    jne .L1302
    ; L2208: si op == 60:
    cmp r12, 60
    jne .L1304
    ; L2209: em_texto("b");
    lea rdi, [rel str_323]
    call hu_em_texto
    jmp .L1303
.L1304:
    cmp r12, 62
    jne .L1305
    ; L2211: em_texto("be");
    lea rdi, [rel str_324]
    call hu_em_texto
    jmp .L1303
.L1305:
    cmp r12, 61
    jne .L1306
    ; L2213: em_texto("a");
    lea rdi, [rel str_325]
    call hu_em_texto
    jmp .L1303
.L1306:
    ; L2215: em_texto("ae");
    lea rdi, [rel str_326]
    call hu_em_texto
.L1303:
    jmp .L1299
.L1302:
    ; L2217: si op == 60:
    cmp r12, 60
    jne .L1308
    ; L2218: em_texto("l");
    lea rdi, [rel str_327]
    call hu_em_texto
    jmp .L1307
.L1308:
    cmp r12, 62
    jne .L1309
    ; L2220: em_texto("le");
    lea rdi, [rel str_328]
    call hu_em_texto
    jmp .L1307
.L1309:
    cmp r12, 61
    jne .L1310
    ; L2222: em_texto("g");
    lea rdi, [rel str_329]
    call hu_em_texto
    jmp .L1307
.L1310:
    ; L2224: em_texto("ge");
    lea rdi, [rel str_330]
    call hu_em_texto
.L1307:
.L1299:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push r12
    mov r12, rdi
    ; L2227: si op == 60:
    cmp r12, 60
    jne .L1313
    ; L2228: retornar 63;
    mov rax, 63
    jmp .Lret_1311
.L1313:
    ; L2229: si op == 63:
    cmp r12, 63
    jne .L1315
    ; L2230: retornar 60;
    mov rax, 60
    jmp .Lret_1311
.L1315:
    ; L2231: si op == 61:
    cmp r12, 61
    jne .L1317
    ; L2232: retornar 62;
    mov rax, 62
    jmp .Lret_1311
.L1317:
    ; L2233: si op == 62:
    cmp r12, 62
    jne .L1319
    ; L2234: retornar 61;
    mov rax, 61
    jmp .Lret_1311
.L1319:
    ; L2235: si op == 64:
    cmp r12, 64
    jne .L1321
    ; L2236: retornar 65;
    mov rax, 65
    jmp .Lret_1311
.L1321:
    ; L2237: retornar 64;
    mov rax, 64
.Lret_1311:
    pop r12
    ret

global hu_em_set_entero
hu_em_set_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2240: em_texto("    set");
    lea rdi, [rel str_331]
    call hu_em_texto
    ; L2241: si t == 9:
    cmp r13, 9
    jne .L1324
    ; L2242: em_cc(op, 1);
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1323
.L1324:
    ; L2244: em_cc(op, 0);
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1323:
    ; L2245: em_texto(" al\n    movzx rax, al\n");
    lea rdi, [rel str_332]
    call hu_em_texto
    ; L2246: tipo_expr = 12;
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
    ; L2250: si t == 10:
    cmp r13, 10
    jne .L1327
    ; L2251: em_texto("    ucomiss ");
    lea rdi, [rel str_333]
    call hu_em_texto
    jmp .L1326
.L1327:
    ; L2253: em_texto("    ucomisd ");
    lea rdi, [rel str_334]
    call hu_em_texto
.L1326:
    ; L2254: si op == 60 || op == 62:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1330
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1330:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1329
    ; L2255: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_335]
    call hu_em_texto
    jmp .L1328
.L1329:
    ; L2257: em_texto("xmm1, xmm0\n");
    lea rdi, [rel str_336]
    call hu_em_texto
.L1328:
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
    ; L2260: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2261: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1334
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1334:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1333
    ; L2262: em_texto("    seta al\n");
    lea rdi, [rel str_337]
    call hu_em_texto
    jmp .L1332
.L1333:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1336
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1335
    ; L2264: em_texto("    setae al\n");
    lea rdi, [rel str_338]
    call hu_em_texto
    jmp .L1332
.L1335:
    cmp r12, 64
    jne .L1337
    ; L2266: em_texto("    sete al\n    setnp cl\n    and al, cl\n");
    lea rdi, [rel str_339]
    call hu_em_texto
    jmp .L1332
.L1337:
    ; L2268: em_texto("    setne al\n    setp cl\n    or  al, cl\n");
    lea rdi, [rel str_340]
    call hu_em_texto
.L1332:
    ; L2269: em_texto("    movzx rax, al\n");
    lea rdi, [rel str_341]
    call hu_em_texto
    ; L2270: tipo_expr = 12;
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
    ; L2274: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_ucomi
    ; L2275: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1341
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1340
    ; L2276: em_texto("    jbe .L");
    lea rdi, [rel str_342]
    call hu_em_texto
    jmp .L1339
.L1340:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1343
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1343:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1342
    ; L2278: em_texto("    jb .L");
    lea rdi, [rel str_343]
    call hu_em_texto
    jmp .L1339
.L1342:
    cmp r12, 64
    jne .L1344
    ; L2280: em_texto("    jp .L");
    lea rdi, [rel str_344]
    call hu_em_texto
    ; L2281: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2282: em_texto("\n    jne .L");
    lea rdi, [rel str_345]
    call hu_em_texto
    jmp .L1339
.L1344:
    ; L2284: variable si_v: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L2285: em_texto("    jp .L");
    lea rdi, [rel str_346]
    call hu_em_texto
    ; L2286: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2287: em_texto("\n    je .L");
    lea rdi, [rel str_347]
    call hu_em_texto
    ; L2288: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2289: em_texto("\n.L");
    lea rdi, [rel str_348]
    call hu_em_texto
    ; L2290: em_ent(si_v);
    mov rdi, r15
    call hu_em_ent
    ; L2291: em_texto(":\n");
    lea rdi, [rel str_349]
    call hu_em_texto
    ; L2292: retornar;
    jmp .Lret_1338
.L1339:
    ; L2293: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L2294: em_nl();
    call hu_em_nl
.Lret_1338:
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
    ; L2298: si op == 69:
    cmp r12, 69
    jne .L1347
    ; L2299: em_texto("    add rax, ");
    lea rdi, [rel str_350]
    call hu_em_texto
    jmp .L1346
.L1347:
    cmp r12, 70
    jne .L1348
    ; L2301: em_texto("    sub rax, ");
    lea rdi, [rel str_351]
    call hu_em_texto
    jmp .L1346
.L1348:
    cmp r12, 71
    jne .L1349
    ; L2303: em_texto("    imul rax, ");
    lea rdi, [rel str_352]
    call hu_em_texto
    jmp .L1346
.L1349:
    cmp r12, 77
    jne .L1350
    ; L2305: em_texto("    and rax, ");
    lea rdi, [rel str_353]
    call hu_em_texto
    jmp .L1346
.L1350:
    cmp r12, 78
    jne .L1351
    ; L2307: em_texto("    or  rax, ");
    lea rdi, [rel str_354]
    call hu_em_texto
    jmp .L1346
.L1351:
    cmp r12, 79
    jne .L1352
    ; L2309: em_texto("    xor rax, ");
    lea rdi, [rel str_355]
    call hu_em_texto
    jmp .L1346
.L1352:
    ; L2311: em_texto("    cmp rax, ");
    lea rdi, [rel str_356]
    call hu_em_texto
.L1346:
    pop r12
    ret

global hu_em_desplaza
hu_em_desplaza:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2314: si op == 81:
    cmp r12, 81
    jne .L1355
    ; L2315: em_texto("    shl rax, ");
    lea rdi, [rel str_357]
    call hu_em_texto
    jmp .L1354
.L1355:
    cmp r13, 9
    jne .L1356
    ; L2317: em_texto("    shr rax, ");
    lea rdi, [rel str_358]
    call hu_em_texto
    jmp .L1354
.L1356:
    ; L2319: em_texto("    sar rax, ");
    lea rdi, [rel str_359]
    call hu_em_texto
.L1354:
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
    ; L2322: si t == 9:
    cmp r13, 9
    jne .L1359
    ; L2323: em_texto("    xor edx, edx\n    div rcx\n");
    lea rdi, [rel str_360]
    call hu_em_texto
    jmp .L1358
.L1359:
    ; L2325: em_texto("    cqo\n    idiv rcx\n");
    lea rdi, [rel str_361]
    call hu_em_texto
.L1358:
    ; L2326: si op == 73:
    cmp r12, 73
    jne .L1361
    ; L2327: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_362]
    call hu_em_texto
    jmp .L1360
.L1361:
.L1360:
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
    ; L2331: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1365
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1365:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1364
    ; L2332: em_set_entero(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_entero
    ; L2333: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2334: retornar;
    jmp .Lret_1362
.L1364:
    ; L2335: marcar_sucio(r);
    mov rdi, r13
    call hu_marcar_sucio
    ; L2336: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2338: si r == 12 && op != 77 && op != 78 && op != 79:
    mov rax, r13
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1368
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1368:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1369
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1369:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1370
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1367
    ; L2339: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1366
.L1367:
.L1366:
.Lret_1362:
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
    ; L2342: si op == 69:
    cmp r12, 69
    jne .L1373
    ; L2343: lit_val = va + vb;
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1373:
    cmp r12, 70
    jne .L1374
    ; L2345: lit_val = va - vb;
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1374:
    cmp r12, 71
    jne .L1375
    ; L2347: lit_val = va * vb;
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1375:
    cmp r12, 77
    jne .L1376
    ; L2349: lit_val = va & vb;
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1376:
    cmp r12, 78
    jne .L1377
    ; L2351: lit_val = va | vb;
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1377:
    cmp r12, 79
    jne .L1378
    ; L2353: lit_val = va ^ vb;
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1378:
    cmp r12, 81
    jne .L1379
    ; L2355: lit_val = va << vb;
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1379:
    cmp r12, 82
    jne .L1380
    ; L2357: lit_val = va >> vb;
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1372
.L1380:
    ; L2359: lit_val = va;
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1372:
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
    mov r12, rdi
    ; L2362: variable two63: nat64 = nat64(1) << 63;
    mov rax, 1
    shl rax, 63
    mov r13, rax
    ; L2363: variable dn: nat64 = nat64(d);
    mov rax, r12
    mov r14, rax
    ; L2364: variable anc: nat64 = two63 - nat64(1) - (two63 % dn);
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
    ; L2365: variable p: ent64 = 63;
    mov rax, 63
    mov [rbp - 8], rax
    ; L2366: variable q1: nat64 = two63 / anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov [rbp - 16], rax
    ; L2367: variable r1: nat64 = two63 % anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 24], rax
    ; L2368: variable q2: nat64 = two63 / dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov [rbp - 32], rax
    ; L2369: variable r2: nat64 = two63 % dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 40], rax
    ; L2370: variable listo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L2371: mientras listo == 0:
.L1382:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L1383
    ; L2372: p += 1;
    add qword [rbp - 8], 1
    ; L2373: q1 = q1 + q1;
    mov rax, [rbp - 16]
    add rax, [rbp - 16]
    mov qword [rbp - 16], rax
    ; L2374: r1 = r1 + r1;
    mov rax, [rbp - 24]
    add rax, [rbp - 24]
    mov qword [rbp - 24], rax
    ; L2375: si r1 >= anc:
    mov rax, [rbp - 24]
    cmp rax, r15
    jb .L1385
    ; L2376: q1 += nat64(1);
    mov rax, 1
    add qword [rbp - 16], rax
    ; L2377: r1 -= anc;
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L1384
.L1385:
.L1384:
    ; L2378: q2 = q2 + q2;
    mov rax, [rbp - 32]
    add rax, [rbp - 32]
    mov qword [rbp - 32], rax
    ; L2379: r2 = r2 + r2;
    mov rax, [rbp - 40]
    add rax, [rbp - 40]
    mov qword [rbp - 40], rax
    ; L2380: si r2 >= dn:
    mov rax, [rbp - 40]
    cmp rax, r14
    jb .L1387
    ; L2381: q2 += nat64(1);
    mov rax, 1
    add qword [rbp - 32], rax
    ; L2382: r2 -= dn;
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L1386
.L1387:
.L1386:
    ; L2383: variable delta: nat64 = dn - r2;
    mov rax, r14
    sub rax, [rbp - 40]
    mov [rbp - 56], rax
    ; L2384: si !(q1 < delta || (q1 == delta && r1 == nat64(0))):
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    setb al
    movzx rax, al
    test rax, rax
    jnz .L1390
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    sete al
    movzx rax, al
    test rax, rax
    jz .L1391
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1391:
    test rax, rax
    setne al
    movzx rax, al
.L1390:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1389
    ; L2385: listo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L1388
.L1389:
.L1388:
    jmp .L1382
.L1383:
    ; L2386: variable m_u: nat64 = q2 + nat64(1);
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rcx
    add rax, rcx
    mov [rbp - 64], rax
    ; L2387: mag_M = ent64(m_u);
    mov rax, [rbp - 64]
    mov qword [rel glob_mag_M], rax
    ; L2388: mag_s = p - 64;
    mov rax, [rbp - 8]
    sub rax, 64
    mov qword [rel glob_mag_s], rax
    ; L2389: si m_u >= two63:
    mov rax, [rbp - 64]
    cmp rax, r13
    jb .L1393
    ; L2390: mag_add = 1;
    mov rax, 1
    mov qword [rel glob_mag_add], rax
    jmp .L1392
.L1393:
    ; L2392: mag_add = 0;
    mov rax, 0
    mov qword [rel glob_mag_add], rax
.L1392:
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
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    ; L2396: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1397
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1396
    ; L2397: si es_flotante(ti) == 0 && opt_activo == 0:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1400
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L1400:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1399
    ; L2398: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1399:
    jmp .L1395
.L1396:
.L1395:
    ; L2399: variable k: ent64 = operando_simple(nivel);
    mov rdi, r15
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L2400: si k == 0 || ti == 11:
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1403
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1403:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1402
    ; L2401: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1402:
    ; L2402: si ti == 1 || ti == 10:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1406
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1406:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1405
    ; L2403: retornar rapido_flotante(op, ti, k);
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
    jmp .Lret_1394
.L1405:
    ; L2404: si ti == 2 && k != 2:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1409
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1409:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1408
    ; L2406: si tok_tipo[idx_tok] != 4:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1411
    ; L2407: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1411:
    jmp .L1407
.L1408:
.L1407:
    ; L2408: variable tb: ent64 = 2;
    mov rax, 2
    mov [rbp - 16], rax
    ; L2409: variable vb: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2410: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1413
    ; L2411: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1415
    ; L2412: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1415:
    ; L2413: si tok_tipo[idx_tok] == 6:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1417
    ; L2414: tb = 6;
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1416
.L1417:
.L1416:
    ; L2415: vb = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    ; L2417: si vb < 0 || vb > 2147483647:
    mov rax, [rbp - 24]
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1420
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1420:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1419
    ; L2418: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1419:
    jmp .L1412
.L1413:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1421
    ; L2420: tb = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L1412
.L1421:
    ; L2422: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1412:
    ; L2423: si es_flotante(tb) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1423
    ; L2424: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1423:
    ; L2425: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2426: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1426
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1426:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1425
    ; L2427: r = ti;
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1424
.L1425:
    ; L2429: r = unir(ti, vi, tb, vb);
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
.L1424:
    ; L2430: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1429
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1428
    ; L2431: si opt_activo == 1 && k == 1 && vb >= 1 && r != 9:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1432
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1432:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1433
    mov rax, [rbp - 24]
    cmp rax, 1
    setge al
    movzx rax, al
.L1433:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1434
    mov rax, [rbp - 32]
    cmp rax, 9
    setne al
    movzx rax, al
.L1434:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1431
    ; L2432: avanzar();
    call hu_avanzar
    ; L2433: si vb == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1436
    ; L2434: si op == 73:
    cmp r12, 73
    jne .L1438
    ; L2435: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_363]
    call hu_em_texto
    jmp .L1437
.L1438:
.L1437:
    jmp .L1435
.L1436:
    ; L2437: calc_magico_sig(vb);
    mov rdi, [rbp - 24]
    call hu_calc_magico_sig
    ; L2438: em_texto("    mov r8, rax\n    mov rcx, ");
    lea rdi, [rel str_364]
    call hu_em_texto
    ; L2439: em_ent(mag_M);
    mov rdi, [rel glob_mag_M]
    call hu_em_ent
    ; L2440: em_texto("\n    imul rcx\n");
    lea rdi, [rel str_365]
    call hu_em_texto
    ; L2441: si mag_add == 1:
    mov rax, [rel glob_mag_add]
    cmp rax, 1
    jne .L1440
    ; L2442: em_texto("    add rdx, r8\n");
    lea rdi, [rel str_366]
    call hu_em_texto
    jmp .L1439
.L1440:
.L1439:
    ; L2443: si mag_s > 0:
    mov rax, [rel glob_mag_s]
    cmp rax, 0
    jle .L1442
    ; L2444: em_texto("    sar rdx, ");
    lea rdi, [rel str_367]
    call hu_em_texto
    ; L2445: em_ent(mag_s);
    mov rdi, [rel glob_mag_s]
    call hu_em_ent
    ; L2446: em_nl();
    call hu_em_nl
    jmp .L1441
.L1442:
.L1441:
    ; L2447: em_texto("    mov rcx, r8\n    sar rcx, 63\n    sub rdx, rcx\n");
    lea rdi, [rel str_368]
    call hu_em_texto
    ; L2448: si op == 72:
    cmp r12, 72
    jne .L1444
    ; L2449: em_texto("    mov rax, rdx\n");
    lea rdi, [rel str_369]
    call hu_em_texto
    jmp .L1443
.L1444:
    ; L2451: em_texto("    imul rdx, rdx, ");
    lea rdi, [rel str_370]
    call hu_em_texto
    ; L2452: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2453: em_texto("\n    sub r8, rdx\n    mov rax, r8\n");
    lea rdi, [rel str_371]
    call hu_em_texto
.L1443:
.L1435:
    jmp .L1430
.L1431:
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1446
    mov rax, [rbp - 24]
    cmp rax, 0
    setne al
    movzx rax, al
.L1446:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1445
    ; L2455: em_texto("    mov rcx, ");
    lea rdi, [rel str_372]
    call hu_em_texto
    ; L2456: em_ent(vb);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L2457: em_nl();
    call hu_em_nl
    ; L2458: avanzar();
    call hu_avanzar
    ; L2459: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1430
.L1445:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1447
    ; L2461: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_373]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2462: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1430
.L1447:
    ; L2464: retornar 0;
    mov rax, 0
    jmp .Lret_1394
.L1430:
    jmp .L1427
.L1428:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1449
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1449:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1448
    ; L2466: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1451
    ; L2467: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2468: em_ent(vb % 64);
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
    ; L2469: em_nl();
    call hu_em_nl
    ; L2470: avanzar();
    call hu_avanzar
    jmp .L1450
.L1451:
    ; L2472: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_374]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2473: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2474: em_texto("cl\n");
    lea rdi, [rel str_375]
    call hu_em_texto
.L1450:
    jmp .L1427
.L1448:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1453
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1453:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1454
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1455
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L1455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1456
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1457
    mov rax, [rbp - 24]
    cmp rax, 3
    sete al
    movzx rax, al
.L1457:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1458
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1458:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1459
    mov rax, [rbp - 24]
    cmp rax, 5
    sete al
    movzx rax, al
.L1459:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1460
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1460:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1461
    mov rax, [rbp - 24]
    cmp rax, 9
    sete al
    movzx rax, al
.L1461:
    test rax, rax
    setne al
    movzx rax, al
.L1454:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1452
    ; L2476: si vb == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1463
    ; L2477: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_376]
    call hu_em_texto
    jmp .L1462
.L1463:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1464
    ; L2479: em_texto("    shl rax, 1\n");
    lea rdi, [rel str_377]
    call hu_em_texto
    jmp .L1462
.L1464:
    mov rax, [rbp - 24]
    cmp rax, 3
    jne .L1465
    ; L2481: em_texto("    lea rax, [rax + rax*2]\n");
    lea rdi, [rel str_378]
    call hu_em_texto
    jmp .L1462
.L1465:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1466
    ; L2483: em_texto("    shl rax, 2\n");
    lea rdi, [rel str_379]
    call hu_em_texto
    jmp .L1462
.L1466:
    mov rax, [rbp - 24]
    cmp rax, 5
    jne .L1467
    ; L2485: em_texto("    lea rax, [rax + rax*4]\n");
    lea rdi, [rel str_380]
    call hu_em_texto
    jmp .L1462
.L1467:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1468
    ; L2487: em_texto("    shl rax, 3\n");
    lea rdi, [rel str_381]
    call hu_em_texto
    jmp .L1462
.L1468:
    mov rax, [rbp - 24]
    cmp rax, 9
    jne .L1469
    ; L2489: em_texto("    lea rax, [rax + rax*8]\n");
    lea rdi, [rel str_382]
    call hu_em_texto
    jmp .L1462
.L1469:
.L1462:
    ; L2490: avanzar();
    call hu_avanzar
    jmp .L1427
.L1452:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1471
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1471:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1472
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1472:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1473
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1473:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1470
    ; L2492: avanzar();
    call hu_avanzar
    jmp .L1427
.L1470:
    ; L2494: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2495: em_con_operando("", k, 0);
    lea rax, [rel str_383]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1427:
    ; L2496: plegar_literal(op, vi, vb);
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
    ; L2497: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2498: retornar 1;
    mov rax, 1
.Lret_1394:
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
    ; L2501: si k == 1:
    cmp r14, 1
    jne .L1476
    ; L2502: si tok_tipo[idx_tok] != 7 && (tok_tipo[idx_tok] != 4 || tok_val[idx_tok] < 0):
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1479
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1480
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1480:
    test rax, rax
    setne al
    movzx rax, al
.L1479:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1478
    ; L2503: retornar 0;
    mov rax, 0
    jmp .Lret_1474
.L1478:
    jmp .L1475
.L1476:
    cmp r14, 2
    jne .L1481
    ; L2505: si loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])] != t:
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
    je .L1483
    ; L2506: retornar 0;
    mov rax, 0
    jmp .Lret_1474
.L1483:
    jmp .L1475
.L1481:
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
    je .L1484
    ; L2508: retornar 0;
    mov rax, 0
    jmp .Lret_1474
.L1484:
.L1475:
    ; L2509: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1487
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1487:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1486
    ; L2510: si t == 10:
    cmp r13, 10
    jne .L1489
    ; L2511: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_384]
    call hu_em_texto
    ; L2512: em_con_operando("    movss xmm0, ", k, t);
    lea rax, [rel str_385]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    jmp .L1488
.L1489:
    ; L2514: em_texto("    movapd xmm1, xmm0\n");
    lea rdi, [rel str_386]
    call hu_em_texto
    ; L2515: em_con_operando("    movsd xmm0, ", k, t);
    lea rax, [rel str_387]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
.L1488:
    ; L2516: em_set_flotante(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2517: retornar 1;
    mov rax, 1
    jmp .Lret_1474
.L1486:
    ; L2518: si op == 69:
    cmp r12, 69
    jne .L1491
    ; L2519: em_con_sufijo("    add", t);
    lea rax, [rel str_388]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1490
.L1491:
    cmp r12, 70
    jne .L1492
    ; L2521: em_con_sufijo("    sub", t);
    lea rax, [rel str_389]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1490
.L1492:
    cmp r12, 71
    jne .L1493
    ; L2523: em_con_sufijo("    mul", t);
    lea rax, [rel str_390]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1490
.L1493:
    cmp r12, 72
    jne .L1494
    ; L2525: em_con_sufijo("    div", t);
    lea rax, [rel str_391]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1490
.L1494:
    ; L2527: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_392]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1490:
    ; L2528: em_con_operando("xmm0, ", k, t);
    lea rax, [rel str_393]
    push rax
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L2529: tipo_expr = t;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2530: retornar 1;
    mov rax, 1
.Lret_1474:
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
    ; L2534: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L2535: variable vb: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L2536: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1498
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1498:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1497
    ; L2537: exigir_entero();
    call hu_exigir_entero
    ; L2538: em_texto("    mov rcx, rax\n    pop rax\n");
    lea rdi, [rel str_394]
    call hu_em_texto
    ; L2539: em_desplaza(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L2540: em_texto("cl\n");
    lea rdi, [rel str_395]
    call hu_em_texto
    ; L2541: cerrar_entero(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
    ; L2542: retornar;
    jmp .Lret_1495
.L1497:
    ; L2543: variable r: ent64 = unir(ti, vi, tb, vb);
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
    ; L2544: si es_flotante(r) == 1:
    mov rdi, [rbp - 16]
    call hu_es_flotante
    cmp rax, 1
    jne .L1500
    ; L2545: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1502
    ; L2546: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1501
.L1502:
.L1501:
    ; L2547: convertir_a(r);
    mov rdi, [rbp - 16]
    call hu_convertir_a
    ; L2548: em_pop_flotante(ti, r);
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L2549: combinar_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_combinar_flotante
    ; L2550: retornar;
    jmp .Lret_1495
.L1500:
    ; L2551: em_texto("    pop rcx\n");
    lea rdi, [rel str_396]
    call hu_em_texto
    ; L2552: si op == 70:
    cmp r12, 70
    jne .L1504
    ; L2553: em_texto("    xchg rax, rcx\n    sub rax, rcx\n");
    lea rdi, [rel str_397]
    call hu_em_texto
    jmp .L1503
.L1504:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1506
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1506:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1505
    ; L2555: em_texto("    xchg rax, rcx\n");
    lea rdi, [rel str_398]
    call hu_em_texto
    ; L2556: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L1503
.L1505:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1508
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1508:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1507
    ; L2558: em_texto("    cmp rcx, rax\n");
    lea rdi, [rel str_399]
    call hu_em_texto
    jmp .L1503
.L1507:
    ; L2560: em_mnemonico(op);
    mov rdi, r12
    call hu_em_mnemonico
    ; L2561: em_texto("rcx\n");
    lea rdi, [rel str_400]
    call hu_em_texto
.L1503:
    ; L2562: plegar_literal(op, vi, vb);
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
    ; L2564: si r == 2 && (op == 72 || op == 73):
    mov rax, [rbp - 16]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1511
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1512
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1512:
    test rax, rax
    setne al
    movzx rax, al
.L1511:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1510
    ; L2565: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1509
.L1510:
.L1509:
    ; L2566: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_cerrar_entero
.Lret_1495:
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
    ; L2570: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rdi, r12
    call hu_precedencia
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1516
    mov rdi, r12
    call hu_precedencia
    cmp rax, 7
    sete al
    movzx rax, al
.L1516:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1515
    ; L2571: em_set_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_set_flotante
    ; L2572: retornar;
    jmp .Lret_1513
.L1515:
    ; L2573: si op == 69:
    cmp r12, 69
    jne .L1518
    ; L2574: em_con_sufijo("    add", r);
    lea rax, [rel str_401]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2575: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_402]
    call hu_em_texto
    jmp .L1517
.L1518:
    cmp r12, 71
    jne .L1519
    ; L2577: em_con_sufijo("    mul", r);
    lea rax, [rel str_403]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L2578: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_404]
    call hu_em_texto
    jmp .L1517
.L1519:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1521
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1521:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1520
    ; L2580: si op == 70:
    cmp r12, 70
    jne .L1523
    ; L2581: em_con_sufijo("    sub", r);
    lea rax, [rel str_405]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L1522
.L1523:
    ; L2583: em_con_sufijo("    div", r);
    lea rax, [rel str_406]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L1522:
    ; L2584: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_407]
    call hu_em_texto
    jmp .L1517
.L1520:
    ; L2586: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_408]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.L1517:
    ; L2587: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1513:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_expr
hu_parse_expr:
    sub rsp, 8
    ; L2590: parse_or();
    call hu_parse_or
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    ; L2593: parse_and();
    call hu_parse_and
    ; L2594: mientras tt() == 75:
.L1526:
    call hu_tt
    cmp rax, 75
    jne .L1527
    ; L2595: exigir_entero();
    call hu_exigir_entero
    ; L2596: avanzar();
    call hu_avanzar
    ; L2597: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2598: em_texto("    test rax, rax\n    jnz .L");
    lea rdi, [rel str_409]
    call hu_em_texto
    ; L2599: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2600: em_nl();
    call hu_em_nl
    ; L2601: parse_and();
    call hu_parse_and
    ; L2602: exigir_entero();
    call hu_exigir_entero
    ; L2603: em_texto(".L");
    lea rdi, [rel str_410]
    call hu_em_texto
    ; L2604: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2605: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_411]
    call hu_em_texto
    ; L2606: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2607: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1526
.L1527:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    ; L2610: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2611: mientras tt() == 74:
.L1529:
    call hu_tt
    cmp rax, 74
    jne .L1530
    ; L2612: exigir_entero();
    call hu_exigir_entero
    ; L2613: avanzar();
    call hu_avanzar
    ; L2614: variable etq: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L2615: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_412]
    call hu_em_texto
    ; L2616: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2617: em_nl();
    call hu_em_nl
    ; L2618: parse_binario(3);
    mov rdi, 3
    call hu_parse_binario
    ; L2619: exigir_entero();
    call hu_exigir_entero
    ; L2620: em_texto(".L");
    lea rdi, [rel str_413]
    call hu_em_texto
    ; L2621: em_ent(etq);
    mov rdi, r12
    call hu_em_ent
    ; L2622: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_414]
    call hu_em_texto
    ; L2623: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2624: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1529
.L1530:
    pop r12
    ret

global hu_parse_operando
hu_parse_operando:
    push r12
    mov r12, rdi
    ; L2627: si nivel >= 10:
    cmp r12, 10
    jl .L1533
    ; L2628: parse_unario();
    call hu_parse_unario
    jmp .L1532
.L1533:
    ; L2630: parse_binario(nivel + 1);
    mov rax, r12
    add rax, 1
    mov rdi, rax
    call hu_parse_binario
.L1532:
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
    ; L2634: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2635: mientras precedencia(tt()) == nivel:
.L1535:
    call hu_tt
    mov rdi, rax
    call hu_precedencia
    cmp rax, r12
    jne .L1536
    ; L2636: variable op: ent64 = tt();
    call hu_tt
    mov r13, rax
    ; L2637: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L2638: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L2640: si nivel == 3 || nivel == 4 || nivel == 5 || nivel == 8:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1539
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1539:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1540
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1540:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1541
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1541:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1538
    ; L2641: exigir_entero();
    call hu_exigir_entero
    jmp .L1537
.L1538:
.L1537:
    ; L2642: avanzar();
    call hu_avanzar
    ; L2643: si binario_rapido(op, ti, vi, nivel) == 0:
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
    jne .L1543
    ; L2644: em_push(ti);
    mov rdi, r14
    call hu_em_push
    ; L2645: parse_operando(nivel);
    mov rdi, r12
    call hu_parse_operando
    ; L2646: si nivel == 3 || nivel == 4 || nivel == 5:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1546
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1546:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1547
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1547:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1545
    ; L2647: exigir_entero();
    call hu_exigir_entero
    jmp .L1544
.L1545:
.L1544:
    ; L2648: combinar(op, ti, vi);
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
    jmp .L1542
.L1543:
.L1542:
    jmp .L1535
.L1536:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_unario
hu_parse_unario:
    sub rsp, 8
    ; L2651: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L1550
    ; L2652: avanzar();
    call hu_avanzar
    ; L2653: parse_unario();
    call hu_parse_unario
    ; L2654: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1552
    ; L2655: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
    lea rdi, [rel str_415]
    call hu_em_texto
    jmp .L1551
.L1552:
    mov rdi, [rel glob_tipo_expr]
    call hu_es_flotante
    cmp rax, 1
    jne .L1553
    ; L2657: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rdi, [rel str_416]
    call hu_em_texto
    jmp .L1551
.L1553:
    ; L2659: em_texto("    neg rax\n");
    lea rdi, [rel str_417]
    call hu_em_texto
    ; L2660: si tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1555
    ; L2661: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1554
.L1555:
.L1554:
    ; L2662: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1557
    ; L2663: lit_val = 0 - lit_val;
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    ; L2664: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1556
.L1557:
    ; L2666: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
.L1556:
.L1551:
    ; L2667: retornar;
    jmp .Lret_1548
.L1550:
    ; L2668: si tt() == 80:
    call hu_tt
    cmp rax, 80
    jne .L1559
    ; L2669: avanzar();
    call hu_avanzar
    ; L2670: parse_unario();
    call hu_parse_unario
    ; L2671: exigir_entero();
    call hu_exigir_entero
    ; L2672: em_texto("    not rax\n");
    lea rdi, [rel str_418]
    call hu_em_texto
    ; L2673: si tipo_expr == 2 || tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1562
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1562:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1561
    ; L2674: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1560
.L1561:
.L1560:
    ; L2675: marcar_sucio(tipo_expr);
    mov rdi, [rel glob_tipo_expr]
    call hu_marcar_sucio
    ; L2676: retornar;
    jmp .Lret_1548
.L1559:
    ; L2677: si tt() == 76:
    call hu_tt
    cmp rax, 76
    jne .L1564
    ; L2678: avanzar();
    call hu_avanzar
    ; L2679: parse_unario();
    call hu_parse_unario
    ; L2680: exigir_entero();
    call hu_exigir_entero
    ; L2681: em_texto("    test rax, rax\n    sete al\n    movzx rax, al\n");
    lea rdi, [rel str_419]
    call hu_em_texto
    ; L2682: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2683: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2684: retornar;
    jmp .Lret_1548
.L1564:
    ; L2685: parse_primario();
    call hu_parse_primario
.Lret_1548:
    add rsp, 8
    ret

global hu_parse_primario
hu_parse_primario:
    push r12
    push r13
    push r14
    ; L2688: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L2689: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2690: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L2691: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2692: si t == 4:
    cmp r12, 4
    jne .L1567
    ; L2693: lit_val = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    ; L2694: em_texto("    mov rax, ");
    lea rdi, [rel str_420]
    call hu_em_texto
    ; L2695: em_ent(lit_val);
    mov rdi, [rel glob_lit_val]
    call hu_em_ent
    ; L2696: em_nl();
    call hu_em_nl
    ; L2697: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    ; L2698: avanzar();
    call hu_avanzar
    ; L2699: retornar;
    jmp .Lret_1565
.L1567:
    ; L2700: si t == 6:
    cmp r12, 6
    jne .L1569
    ; L2701: em_texto("    mov rax, ");
    lea rdi, [rel str_421]
    call hu_em_texto
    ; L2702: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2703: em_nl();
    call hu_em_nl
    ; L2704: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L2705: avanzar();
    call hu_avanzar
    ; L2706: retornar;
    jmp .Lret_1565
.L1569:
    ; L2707: si t == 7:
    cmp r12, 7
    jne .L1571
    ; L2708: variable cid: ent64 = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    ; L2709: em_texto("    movsd xmm0, [rel flt_");
    lea rdi, [rel str_422]
    call hu_em_texto
    ; L2710: em_ent(cid);
    mov rdi, r13
    call hu_em_ent
    ; L2711: em_texto("]\n");
    lea rdi, [rel str_423]
    call hu_em_texto
    ; L2712: tipo_expr = 11;
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    ; L2713: avanzar();
    call hu_avanzar
    ; L2714: retornar;
    jmp .Lret_1565
.L1571:
    ; L2715: si t == 25:
    cmp r12, 25
    jne .L1573
    ; L2716: em_texto("    mov rax, 1\n");
    lea rdi, [rel str_424]
    call hu_em_texto
    ; L2717: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2718: avanzar();
    call hu_avanzar
    ; L2719: retornar;
    jmp .Lret_1565
.L1573:
    ; L2720: si t == 26:
    cmp r12, 26
    jne .L1575
    ; L2721: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_425]
    call hu_em_texto
    ; L2722: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2723: avanzar();
    call hu_avanzar
    ; L2724: retornar;
    jmp .Lret_1565
.L1575:
    ; L2725: si t == 27:
    cmp r12, 27
    jne .L1577
    ; L2726: em_texto("    xor rax, rax\n");
    lea rdi, [rel str_426]
    call hu_em_texto
    ; L2727: avanzar();
    call hu_avanzar
    ; L2728: retornar;
    jmp .Lret_1565
.L1577:
    ; L2729: si tipo_de_token(t) != -1 && t != 32:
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
    jz .L1580
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1580:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1579
    ; L2730: avanzar();
    call hu_avanzar
    ; L2731: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2732: parse_expr();
    call hu_parse_expr
    ; L2733: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2734: si t == 31:
    cmp r12, 31
    jne .L1582
    ; L2735: exigir_entero();
    call hu_exigir_entero
    ; L2736: em_texto("    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rdi, [rel str_427]
    call hu_em_texto
    ; L2737: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2738: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1581
.L1582:
    ; L2740: convertir_explicito(tipo_de_token(t));
    mov rdi, r12
    call hu_tipo_de_token
    mov rdi, rax
    call hu_convertir_explicito
.L1581:
    ; L2741: retornar;
    jmp .Lret_1565
.L1579:
    ; L2742: si t == 36:
    cmp r12, 36
    jne .L1584
    ; L2743: parse_dir();
    call hu_parse_dir
    ; L2744: retornar;
    jmp .Lret_1565
.L1584:
    ; L2745: si t == 5:
    cmp r12, 5
    jne .L1586
    ; L2746: variable sid: ent64 = registrar_cad(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2747: em_texto("    lea rax, [rel str_");
    lea rdi, [rel str_428]
    call hu_em_texto
    ; L2748: em_ent(sid);
    mov rdi, r14
    call hu_em_ent
    ; L2749: em_texto("]\n");
    lea rdi, [rel str_429]
    call hu_em_texto
    ; L2750: avanzar();
    call hu_avanzar
    ; L2751: retornar;
    jmp .Lret_1565
.L1586:
    ; L2752: si t == 52:
    cmp r12, 52
    jne .L1588
    ; L2753: avanzar();
    call hu_avanzar
    ; L2754: parse_expr();
    call hu_parse_expr
    ; L2755: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2756: retornar;
    jmp .Lret_1565
.L1588:
    ; L2757: si t == 3:
    cmp r12, 3
    jne .L1590
    ; L2758: parse_nombre();
    call hu_parse_nombre
    ; L2759: retornar;
    jmp .Lret_1565
.L1590:
    ; L2760: error_tok("error de sintaxis");
    lea rdi, [rel str_430]
    call hu_error_tok
.Lret_1565:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_dir
hu_parse_dir:
    push r12
    push r13
    push r14
    ; L2763: avanzar();
    call hu_avanzar
    ; L2764: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L2765: esperar_nombre();
    call hu_esperar_nombre
    ; L2766: variable d_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2767: variable d_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2768: avanzar();
    call hu_avanzar
    ; L2769: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L2770: variable li: ent64 = buscar_local_idx(d_ini, d_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2771: si li == -1 && buscar_global(d_ini, d_len) == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1594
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
.L1594:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1593
    ; L2772: error_prev("identificador no declarado", d_ini, d_len);
    lea rax, [rel str_431]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1592
.L1593:
.L1592:
    ; L2773: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1596
    ; L2774: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_432]
    call hu_em_texto
    ; L2775: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2776: em_texto("]\n");
    lea rdi, [rel str_433]
    call hu_em_texto
    jmp .L1595
.L1596:
    ; L2778: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_434]
    call hu_em_texto
    ; L2779: em_nombre_glob(buscar_global(d_ini, d_len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov rdi, rax
    call hu_em_nombre_glob
    ; L2780: em_texto("]\n");
    lea rdi, [rel str_435]
    call hu_em_texto
.L1595:
    ; L2781: tipo_expr = 0;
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
    ; L2784: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2785: em_texto("[rcx]\n");
    lea rdi, [rel str_436]
    call hu_em_texto
    ; L2786: si cam_bit_w[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1599
    ; L2787: si cam_bit_off[c_idx] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1601
    ; L2788: em_texto("    shr rax, ");
    lea rdi, [rel str_437]
    call hu_em_texto
    ; L2789: em_ent(cam_bit_off[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2790: em_nl();
    call hu_em_nl
    jmp .L1600
.L1601:
.L1600:
    ; L2791: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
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
    ; L2792: em_texto("    and rax, ");
    lea rdi, [rel str_438]
    call hu_em_texto
    ; L2793: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2794: em_nl();
    call hu_em_nl
    jmp .L1598
.L1599:
.L1598:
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
    ; L2797: si cam_bit_w[c_idx] == 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1604
    ; L2798: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
    ; L2799: retornar;
    jmp .Lret_1602
.L1604:
    ; L2800: variable mask: ent64 = (1 << cam_bit_w[c_idx]) - 1;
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
    ; L2801: variable boff: ent64 = cam_bit_off[c_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_bit_off]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2802: em_texto("    and rax, ");
    lea rdi, [rel str_439]
    call hu_em_texto
    ; L2803: em_ent(mask);
    mov rdi, r13
    call hu_em_ent
    ; L2804: em_nl();
    call hu_em_nl
    ; L2805: si boff > 0:
    cmp r14, 0
    jle .L1606
    ; L2806: em_texto("    shl rax, ");
    lea rdi, [rel str_440]
    call hu_em_texto
    ; L2807: em_ent(boff);
    mov rdi, r14
    call hu_em_ent
    ; L2808: em_nl();
    call hu_em_nl
    jmp .L1605
.L1606:
.L1605:
    ; L2809: variable clear_m: ent64 = ~(mask << boff);
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    not rax
    mov r15, rax
    ; L2810: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_441]
    call hu_em_texto
    ; L2811: em_carga(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2812: em_texto("[rcx]\n    mov r9, ");
    lea rdi, [rel str_442]
    call hu_em_texto
    ; L2813: em_ent(clear_m);
    mov rdi, r15
    call hu_em_ent
    ; L2814: em_texto("\n    and rax, r9\n    or  rax, r8\n");
    lea rdi, [rel str_443]
    call hu_em_texto
    ; L2815: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_guarda_en_rcx
.Lret_1602:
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
    ; L2818: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2819: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2820: avanzar();
    call hu_avanzar
    ; L2821: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L1609
    ; L2822: variable li_e: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L2823: variable gi_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov r15, rax
    ; L2824: variable te_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L2825: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1611
    ; L2826: si loc_es_arr[li_e] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1613
    ; L2827: te_e = loc_tipo[li_e];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1612
.L1613:
.L1612:
    jmp .L1610
.L1611:
    ; L2829: gi_e = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L2830: si gi_e != -1 && glob_es_arr[gi_e] == 0:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1616
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1616:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1615
    ; L2831: te_e = glob_tipo[gi_e];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1614
.L1615:
.L1614:
.L1610:
    ; L2832: si te_e >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1618
    ; L2833: avanzar();
    call hu_avanzar
    ; L2834: esperar_nombre();
    call hu_esperar_nombre
    ; L2835: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L2836: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L2837: avanzar();
    call hu_avanzar
    ; L2838: variable s_idx: ent64 = te_e - 100;
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    ; L2839: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1620
    ; L2840: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1622
    ; L2841: em_texto("    lea rax, [rbp - ");
    lea rdi, [rel str_444]
    call hu_em_texto
    ; L2842: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2843: em_texto("]\n");
    lea rdi, [rel str_445]
    call hu_em_texto
    jmp .L1621
.L1622:
    ; L2845: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_446]
    call hu_em_texto
    ; L2846: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2847: em_texto("]\n");
    lea rdi, [rel str_447]
    call hu_em_texto
.L1621:
    ; L2848: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L2849: retornar;
    jmp .Lret_1607
.L1620:
    ; L2850: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L2851: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1624
    ; L2852: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_448]
    push rax
    mov rax, [rbp - 16]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1623
.L1624:
.L1623:
    ; L2853: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1626
    ; L2854: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L2855: parse_expr();
    call hu_parse_expr
    ; L2856: exigir_entero();
    call hu_exigir_entero
    ; L2857: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L2858: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_449]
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
    ; L2859: em_texto("    push rax\n");
    lea rdi, [rel str_450]
    call hu_em_texto
    jmp .L1625
.L1626:
.L1625:
    ; L2860: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1628
    ; L2861: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_451]
    call hu_em_texto
    ; L2862: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2863: em_texto("]\n");
    lea rdi, [rel str_452]
    call hu_em_texto
    jmp .L1627
.L1628:
    ; L2865: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_453]
    call hu_em_texto
    ; L2866: em_nombre_glob(gi_e);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L2867: em_texto("]\n");
    lea rdi, [rel str_454]
    call hu_em_texto
.L1627:
    ; L2868: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1630
    ; L2869: em_texto("    add rcx, ");
    lea rdi, [rel str_455]
    call hu_em_texto
    ; L2870: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2871: em_nl();
    call hu_em_nl
    jmp .L1629
.L1630:
.L1629:
    ; L2872: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1632
    ; L2873: em_texto("    pop rax\n    add rcx, rax\n");
    lea rdi, [rel str_456]
    call hu_em_texto
    jmp .L1631
.L1632:
.L1631:
    ; L2874: em_leer_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_leer_campo
    ; L2875: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2876: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2877: retornar;
    jmp .Lret_1607
.L1618:
    ; L2878: variable ei_n: ent64 = buscar_enum(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_enum
    mov [rbp - 48], rax
    ; L2879: si ei_n != -1:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1634
    ; L2880: avanzar();
    call hu_avanzar
    ; L2881: esperar_nombre();
    call hu_esperar_nombre
    ; L2882: variable ev_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L2883: variable ev_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L2884: avanzar();
    call hu_avanzar
    ; L2885: variable ev_i: ent64 = buscar_eval(ei_n, ev_ini, ev_len);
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
    ; L2886: si ev_i == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1636
    ; L2887: error_prev("variante desconocida en la enumeración", ev_ini, ev_len);
    lea rax, [rel str_457]
    push rax
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 64]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1635
.L1636:
.L1635:
    ; L2888: variable ev_v: ent64 = eval_val[ev_i];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_eval_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L2889: si ev_v == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1638
    ; L2890: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_458]
    call hu_em_texto
    jmp .L1637
.L1638:
    ; L2892: em_texto("    mov rax, ");
    lea rdi, [rel str_459]
    call hu_em_texto
    ; L2893: em_ent(ev_v);
    mov rdi, [rbp - 80]
    call hu_em_ent
    ; L2894: em_nl();
    call hu_em_nl
.L1637:
    ; L2895: tipo_expr = enum_base[ei_n];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2896: lit_val = ev_v;
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    ; L2897: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2898: retornar;
    jmp .Lret_1607
.L1634:
    ; L2899: parse_llamada_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_modulo
    ; L2900: retornar;
    jmp .Lret_1607
.L1609:
    ; L2901: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1640
    ; L2902: parse_llamada_funcion(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_llamada_funcion
    ; L2903: retornar;
    jmp .Lret_1607
.L1640:
    ; L2904: si tt() == 54:
    call hu_tt
    cmp rax, 54
    jne .L1642
    ; L2905: parse_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_parse_elemento
    ; L2906: retornar;
    jmp .Lret_1607
.L1642:
    ; L2907: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 88], rax
    ; L2908: si li != -1:
    mov rax, [rbp - 88]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1644
    ; L2909: si loc_es_arr[li] == 1:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1646
    ; L2910: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_460]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1645
.L1646:
.L1645:
    ; L2911: si loc_reg[li] > 0:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1648
    ; L2912: em_texto("    mov rax, ");
    lea rdi, [rel str_461]
    call hu_em_texto
    ; L2913: em_reg(loc_reg[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L2914: em_nl();
    call hu_em_nl
    ; L2915: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1647
.L1648:
    ; L2917: em_carga(loc_tipo[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_carga
    ; L2918: em_texto("[rbp - ");
    lea rdi, [rel str_462]
    call hu_em_texto
    ; L2919: em_ent(loc_off[li]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L2920: em_texto("]\n");
    lea rdi, [rel str_463]
    call hu_em_texto
    ; L2921: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1647:
    ; L2922: retornar;
    jmp .Lret_1607
.L1644:
    ; L2923: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov [rbp - 96], rax
    ; L2924: si gi != -1:
    mov rax, [rbp - 96]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1650
    ; L2925: variable tg: ent64 = glob_tipo[gi];
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L2926: si glob_es_arr[gi] == 1:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1652
    ; L2927: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_464]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1651
.L1652:
.L1651:
    ; L2928: em_carga(tg);
    mov rdi, [rbp - 104]
    call hu_em_carga
    ; L2929: em_texto("[rel ");
    lea rdi, [rel str_465]
    call hu_em_texto
    ; L2930: em_nombre_glob(gi);
    mov rdi, [rbp - 96]
    call hu_em_nombre_glob
    ; L2931: em_texto("]\n");
    lea rdi, [rel str_466]
    call hu_em_texto
    ; L2932: tipo_expr = tg;
    mov rax, [rbp - 104]
    mov qword [rel glob_tipo_expr], rax
    ; L2933: retornar;
    jmp .Lret_1607
.L1650:
    ; L2934: variable ci: ent64 = buscar_cglob(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_cglob
    mov [rbp - 112], rax
    ; L2935: si ci != -1:
    mov rax, [rbp - 112]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1654
    ; L2936: variable cv: ent64 = cglob_val[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L2937: si cv == 0:
    mov rax, [rbp - 120]
    cmp rax, 0
    jne .L1656
    ; L2938: em_texto("    xor eax, eax\n");
    lea rdi, [rel str_467]
    call hu_em_texto
    jmp .L1655
.L1656:
    ; L2940: em_texto("    mov rax, ");
    lea rdi, [rel str_468]
    call hu_em_texto
    ; L2941: em_ent(cv);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L2942: em_nl();
    call hu_em_nl
.L1655:
    ; L2943: si cglob_tipo[ci] == 0:
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1658
    ; L2944: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1657
.L1658:
    ; L2946: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 112]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1657:
    ; L2947: lit_val = cv;
    mov rax, [rbp - 120]
    mov qword [rel glob_lit_val], rax
    ; L2948: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2949: retornar;
    jmp .Lret_1607
.L1654:
    ; L2950: si es_pendiente(n_ini, n_len):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_es_pendiente
    test rax, rax
    jz .L1660
    ; L2951: error_prev("aún no está implementado en Xochiquetzal:", n_ini, n_len);
    lea rax, [rel str_469]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1659
.L1660:
.L1659:
    ; L2952: variable fj_p: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov [rbp - 128], rax
    ; L2953: si fj_p != -1:
    mov rax, [rbp - 128]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1662
    ; L2954: em_texto("    lea rax, [rel ");
    lea rdi, [rel str_470]
    call hu_em_texto
    ; L2955: em_nombre_func(fj_p);
    mov rdi, [rbp - 128]
    call hu_em_nombre_func
    ; L2956: em_texto("]\n");
    lea rdi, [rel str_471]
    call hu_em_texto
    ; L2957: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2958: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2959: retornar;
    jmp .Lret_1607
.L1662:
    ; L2960: error_prev("identificador no declarado (decláralo con 'variable' o 'global')", n_ini, n_len);
    lea rax, [rel str_472]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
.Lret_1607:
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
    ; L2963: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1665
    ; L2964: si k == 0:
    cmp r12, 0
    jne .L1667
    ; L2965: em_texto("    pop rcx\n");
    lea rdi, [rel str_473]
    call hu_em_texto
    jmp .L1666
.L1667:
    cmp r12, 1
    jne .L1668
    ; L2967: em_texto("    pop rdx\n");
    lea rdi, [rel str_474]
    call hu_em_texto
    jmp .L1666
.L1668:
    cmp r12, 2
    jne .L1669
    ; L2969: em_texto("    pop r8\n");
    lea rdi, [rel str_475]
    call hu_em_texto
    jmp .L1666
.L1669:
    ; L2971: em_texto("    pop r9\n");
    lea rdi, [rel str_476]
    call hu_em_texto
.L1666:
    jmp .L1664
.L1665:
    ; L2973: si k == 0:
    cmp r12, 0
    jne .L1671
    ; L2974: em_texto("    pop rdi\n");
    lea rdi, [rel str_477]
    call hu_em_texto
    jmp .L1670
.L1671:
    cmp r12, 1
    jne .L1672
    ; L2976: em_texto("    pop rsi\n");
    lea rdi, [rel str_478]
    call hu_em_texto
    jmp .L1670
.L1672:
    cmp r12, 2
    jne .L1673
    ; L2978: em_texto("    pop rdx\n");
    lea rdi, [rel str_479]
    call hu_em_texto
    jmp .L1670
.L1673:
    cmp r12, 3
    jne .L1674
    ; L2980: em_texto("    pop rcx\n");
    lea rdi, [rel str_480]
    call hu_em_texto
    jmp .L1670
.L1674:
    cmp r12, 4
    jne .L1675
    ; L2982: em_texto("    pop r8\n");
    lea rdi, [rel str_481]
    call hu_em_texto
    jmp .L1670
.L1675:
    ; L2984: em_texto("    pop r9\n");
    lea rdi, [rel str_482]
    call hu_em_texto
.L1670:
.L1664:
    pop r12
    ret

global hu_em_cargar_arg_reg_desde_pila
hu_em_cargar_arg_reg_desde_pila:
    push r12
    push r13
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; L2987: em_texto("    mov ");
    lea rdi, [rel str_483]
    call hu_em_texto
    ; L2988: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1678
    ; L2989: si k == 0:
    cmp r12, 0
    jne .L1680
    ; L2990: em_texto("rcx");
    lea rdi, [rel str_484]
    call hu_em_texto
    jmp .L1679
.L1680:
    cmp r12, 1
    jne .L1681
    ; L2992: em_texto("rdx");
    lea rdi, [rel str_485]
    call hu_em_texto
    jmp .L1679
.L1681:
    cmp r12, 2
    jne .L1682
    ; L2994: em_texto("r8");
    lea rdi, [rel str_486]
    call hu_em_texto
    jmp .L1679
.L1682:
    ; L2996: em_texto("r9");
    lea rdi, [rel str_487]
    call hu_em_texto
.L1679:
    jmp .L1677
.L1678:
    ; L2998: si k == 0:
    cmp r12, 0
    jne .L1684
    ; L2999: em_texto("rdi");
    lea rdi, [rel str_488]
    call hu_em_texto
    jmp .L1683
.L1684:
    cmp r12, 1
    jne .L1685
    ; L3001: em_texto("rsi");
    lea rdi, [rel str_489]
    call hu_em_texto
    jmp .L1683
.L1685:
    cmp r12, 2
    jne .L1686
    ; L3003: em_texto("rdx");
    lea rdi, [rel str_490]
    call hu_em_texto
    jmp .L1683
.L1686:
    cmp r12, 3
    jne .L1687
    ; L3005: em_texto("rcx");
    lea rdi, [rel str_491]
    call hu_em_texto
    jmp .L1683
.L1687:
    cmp r12, 4
    jne .L1688
    ; L3007: em_texto("r8");
    lea rdi, [rel str_492]
    call hu_em_texto
    jmp .L1683
.L1688:
    ; L3009: em_texto("r9");
    lea rdi, [rel str_493]
    call hu_em_texto
.L1683:
.L1677:
    ; L3010: em_texto(", [rsp + ");
    lea rdi, [rel str_494]
    call hu_em_texto
    ; L3011: em_ent(off);
    mov rdi, r13
    call hu_em_ent
    ; L3012: em_texto("]\n");
    lea rdi, [rel str_495]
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
    ; L3015: variable reg_max: ent64 = 6;
    mov r13, 6
    ; L3016: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1691
    ; L3017: reg_max = 4;
    mov rax, 4
    mov r13, rax
    jmp .L1690
.L1691:
.L1690:
    ; L3018: si nargs <= reg_max:
    cmp r12, r13
    jg .L1693
    ; L3019: variable k: ent64 = nargs;
    mov rax, r12
    mov r14, rax
    ; L3020: mientras k > 0:
.L1694:
    cmp r14, 0
    jle .L1695
    ; L3021: k -= 1;
    sub r14, 1
    ; L3022: em_pop_arg(k);
    mov rdi, r14
    call hu_em_pop_arg
    jmp .L1694
.L1695:
    ; L3023: retornar 0;
    mov rax, 0
    jmp .Lret_1689
.L1693:
    ; L3024: variable n_stk: ent64 = nargs - reg_max;
    mov rax, r12
    sub rax, r13
    mov r15, rax
    ; L3025: variable extra_pad: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3026: si ((nargs + n_stk) % 2) == 1:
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
    jne .L1697
    ; L3027: extra_pad = 8;
    mov rax, 8
    mov qword [rbp - 8], rax
    ; L3028: em_texto("    sub rsp, 8\n");
    lea rdi, [rel str_496]
    call hu_em_texto
    jmp .L1696
.L1697:
.L1696:
    ; L3029: variable j: ent64 = nargs - 1;
    mov rax, r12
    sub rax, 1
    mov [rbp - 16], rax
    ; L3030: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3031: mientras j >= reg_max:
.L1698:
    mov rax, [rbp - 16]
    cmp rax, r13
    jl .L1699
    ; L3032: em_texto("    mov rax, [rsp + ");
    lea rdi, [rel str_497]
    call hu_em_texto
    ; L3033: em_ent(extra_pad + 2 * p * 8);
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    imul rax, [rbp - 24]
    shl rax, 3
    pop rcx
    add rax, rcx
    mov rdi, rax
    call hu_em_ent
    ; L3034: em_texto("]\n    push rax\n");
    lea rdi, [rel str_498]
    call hu_em_texto
    ; L3035: p += 1;
    add qword [rbp - 24], 1
    ; L3036: j -= 1;
    sub qword [rbp - 16], 1
    jmp .L1698
.L1699:
    ; L3037: variable k: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3038: mientras k < reg_max:
.L1700:
    mov rax, [rbp - 32]
    cmp rax, r13
    jge .L1701
    ; L3039: variable off_reg: ent64 = extra_pad + (n_stk + (nargs - 1 - k)) * 8;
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
    ; L3040: em_cargar_arg_reg_desde_pila(k, off_reg);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_cargar_arg_reg_desde_pila
    ; L3041: k += 1;
    add qword [rbp - 32], 1
    jmp .L1700
.L1701:
    ; L3042: retornar (nargs + n_stk) * 8 + extra_pad;
    mov rax, r12
    add rax, r15
    shl rax, 3
    add rax, [rbp - 8]
.Lret_1689:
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
    ; L3045: si contar_args() != func_npar[fj]:
    call hu_contar_args
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1704
    ; L3046: error_prev("número de argumentos incorrecto en", n_ini, n_len);
    lea rax, [rel str_499]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1703
.L1704:
.L1703:
    ; L3047: si opt_activo == 1 && func_npar[fj] == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1707
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L1707:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1706
    ; L3048: parse_expr();
    call hu_parse_expr
    ; L3049: convertir_a(func_ptipo[fj * 12]);
    mov rax, r12
    imul rax, 12
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3050: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1709
    ; L3051: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_500]
    call hu_em_texto
    jmp .L1708
.L1709:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1710
    ; L3053: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_501]
    call hu_em_texto
    jmp .L1708
.L1710:
.L1708:
    ; L3054: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3055: em_poner_arg0();
    call hu_em_poner_arg0
    ; L3056: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3057: em_texto("    call ");
    lea rdi, [rel str_502]
    call hu_em_texto
    ; L3058: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L3059: em_nl();
    call hu_em_nl
    ; L3060: em_shadow_post();
    call hu_em_shadow_post
    ; L3061: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3062: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3063: retornar;
    jmp .Lret_1702
.L1706:
    ; L3064: variable nargs: ent64 = 0;
    mov r15, 0
    ; L3065: mientras tt() != 53 && tt() != 0:
.L1711:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1713
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1713:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1712
    ; L3066: parse_expr();
    call hu_parse_expr
    ; L3067: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r12
    imul rax, 12
    add rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3069: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1715
    ; L3070: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_503]
    call hu_em_texto
    jmp .L1714
.L1715:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1716
    ; L3072: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_504]
    call hu_em_texto
    jmp .L1714
.L1716:
.L1714:
    ; L3073: em_texto("    push rax\n");
    lea rdi, [rel str_505]
    call hu_em_texto
    ; L3074: nargs += 1;
    add r15, 1
    ; L3075: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1718
    ; L3076: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1717
.L1718:
.L1717:
    jmp .L1711
.L1712:
    ; L3077: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3078: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, r15
    call hu_em_preparar_args_pila
    mov [rbp - 8], rax
    ; L3079: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3080: em_texto("    call ");
    lea rdi, [rel str_506]
    call hu_em_texto
    ; L3081: em_nombre_func(fj);
    mov rdi, r12
    call hu_em_nombre_func
    ; L3082: em_nl();
    call hu_em_nl
    ; L3083: em_shadow_post();
    call hu_em_shadow_post
    ; L3084: si limpiar_rsp > 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1720
    ; L3085: em_texto("    add rsp, ");
    lea rdi, [rel str_507]
    call hu_em_texto
    ; L3086: em_ent(limpiar_rsp);
    mov rdi, [rbp - 8]
    call hu_em_ent
    ; L3087: em_nl();
    call hu_em_nl
    jmp .L1719
.L1720:
.L1719:
    ; L3088: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3089: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1702:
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
    ; L3092: avanzar();
    call hu_avanzar
    ; L3093: variable fj: ent64 = buscar_func(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_func
    mov r14, rax
    ; L3094: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1723
    ; L3095: variable li_pf: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L3096: variable gi_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L3097: variable ap_pf: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3098: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1725
    ; L3099: ap_pf = loc_apunta[li_pf];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1724
.L1725:
    ; L3101: gi_pf = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 8], rax
    ; L3102: si gi_pf != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1727
    ; L3103: ap_pf = glob_apunta[gi_pf];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 16], rax
    jmp .L1726
.L1727:
.L1726:
.L1724:
    ; L3104: si ap_pf < 200:
    mov rax, [rbp - 16]
    cmp rax, 200
    jge .L1729
    ; L3105: error_prev("función no declarada", n_ini, n_len);
    lea rax, [rel str_508]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1728
.L1729:
.L1728:
    ; L3106: variable nargs_pf: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3107: mientras tt() != 53 && tt() != 0:
.L1730:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1732
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1732:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1731
    ; L3108: parse_expr();
    call hu_parse_expr
    ; L3109: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1734
    ; L3110: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_509]
    call hu_em_texto
    jmp .L1733
.L1734:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1735
    ; L3112: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_510]
    call hu_em_texto
    jmp .L1733
.L1735:
.L1733:
    ; L3113: em_texto("    push rax\n");
    lea rdi, [rel str_511]
    call hu_em_texto
    ; L3114: nargs_pf += 1;
    add qword [rbp - 24], 1
    ; L3115: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1737
    ; L3116: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1736
.L1737:
.L1736:
    jmp .L1730
.L1731:
    ; L3117: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3118: variable limpiar_pf: ent64 = em_preparar_args_pila(nargs_pf);
    mov rdi, [rbp - 24]
    call hu_em_preparar_args_pila
    mov [rbp - 32], rax
    ; L3119: si li_pf != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1739
    ; L3120: em_texto("    mov r10, ");
    lea rdi, [rel str_512]
    call hu_em_texto
    ; L3121: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3122: em_nl();
    call hu_em_nl
    jmp .L1738
.L1739:
    ; L3124: em_texto("    mov r10, [rel ");
    lea rdi, [rel str_513]
    call hu_em_texto
    ; L3125: em_nombre_glob(gi_pf);
    mov rdi, [rbp - 8]
    call hu_em_nombre_glob
    ; L3126: em_texto("]\n");
    lea rdi, [rel str_514]
    call hu_em_texto
.L1738:
    ; L3127: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3128: em_texto("    call r10\n");
    lea rdi, [rel str_515]
    call hu_em_texto
    ; L3129: em_shadow_post();
    call hu_em_shadow_post
    ; L3130: si limpiar_pf > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L1741
    ; L3131: em_texto("    add rsp, ");
    lea rdi, [rel str_516]
    call hu_em_texto
    ; L3132: em_ent(limpiar_pf);
    mov rdi, [rbp - 32]
    call hu_em_ent
    ; L3133: em_nl();
    call hu_em_nl
    jmp .L1740
.L1741:
.L1740:
    ; L3134: tipo_expr = ap_pf - 200;
    mov rax, [rbp - 16]
    sub rax, 200
    mov qword [rel glob_tipo_expr], rax
    ; L3135: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3136: retornar;
    jmp .Lret_1721
.L1723:
    ; L3137: parse_llamada_func_idx(fj, n_ini, n_len);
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
.Lret_1721:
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
    ; L3140: avanzar();
    call hu_avanzar
    ; L3141: variable fj: ent64 = buscar_metodo(s_idx, m_ini, m_len);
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
    ; L3142: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1744
    ; L3143: error_prev("método no declarado en la estructura", m_ini, m_len);
    lea rax, [rel str_517]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1743
.L1744:
.L1743:
    ; L3144: si (1 + contar_args()) != func_npar[fj]:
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
    je .L1746
    ; L3145: error_prev("número de argumentos incorrecto en", m_ini, m_len);
    lea rax, [rel str_518]
    push rax
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1745
.L1746:
.L1745:
    ; L3146: em_texto("    push rax\n");
    lea rdi, [rel str_519]
    call hu_em_texto
    ; L3147: variable nargs: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L3148: mientras tt() != 53 && tt() != 0:
.L1747:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1749
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1748
    ; L3149: parse_expr();
    call hu_parse_expr
    ; L3150: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r15
    imul rax, 12
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3151: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1751
    ; L3152: em_texto("    movd eax, xmm0\n");
    lea rdi, [rel str_520]
    call hu_em_texto
    jmp .L1750
.L1751:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1752
    ; L3154: em_texto("    movq rax, xmm0\n");
    lea rdi, [rel str_521]
    call hu_em_texto
    jmp .L1750
.L1752:
.L1750:
    ; L3155: em_texto("    push rax\n");
    lea rdi, [rel str_522]
    call hu_em_texto
    ; L3156: nargs += 1;
    add qword [rbp - 8], 1
    ; L3157: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L1754
    ; L3158: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L1753
.L1754:
.L1753:
    jmp .L1747
.L1748:
    ; L3159: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L3160: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rdi, [rbp - 8]
    call hu_em_preparar_args_pila
    mov [rbp - 16], rax
    ; L3161: em_shadow_pre();
    call hu_em_shadow_pre
    ; L3162: em_texto("    call hu_");
    lea rdi, [rel str_523]
    call hu_em_texto
    ; L3163: em_rango(est_ini[s_idx], est_len[s_idx]);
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
    ; L3164: em_texto("__");
    lea rdi, [rel str_524]
    call hu_em_texto
    ; L3165: em_rango(m_ini, m_len);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L3166: em_nl();
    call hu_em_nl
    ; L3167: em_shadow_post();
    call hu_em_shadow_post
    ; L3168: si limpiar_rsp > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1756
    ; L3169: em_texto("    add rsp, ");
    lea rdi, [rel str_525]
    call hu_em_texto
    ; L3170: em_ent(limpiar_rsp);
    mov rdi, [rbp - 16]
    call hu_em_ent
    ; L3171: em_nl();
    call hu_em_nl
    jmp .L1755
.L1756:
.L1755:
    ; L3172: tipo_expr = func_rtipo[fj];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3173: sucio = 0;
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
    ; L3177: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3178: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1759
    ; L3179: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1761
    ; L3180: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_526]
    call hu_em_texto
    ; L3181: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3182: em_texto("]\n");
    lea rdi, [rel str_527]
    call hu_em_texto
    ; L3183: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1757
.L1761:
    ; L3184: em_texto("    mov rcx, ");
    lea rdi, [rel str_528]
    call hu_em_texto
    ; L3185: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L3186: em_nl();
    call hu_em_nl
    ; L3187: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1757
.L1759:
    ; L3188: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L3189: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1763
    ; L3190: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_529]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1762
.L1763:
.L1762:
    ; L3191: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1765
    ; L3192: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_530]
    call hu_em_texto
    jmp .L1764
.L1765:
    ; L3194: em_texto("    mov rcx, [rel ");
    lea rdi, [rel str_531]
    call hu_em_texto
.L1764:
    ; L3195: em_nombre_glob(gi);
    mov rdi, r15
    call hu_em_nombre_glob
    ; L3196: em_texto("]\n");
    lea rdi, [rel str_532]
    call hu_em_texto
    ; L3197: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1767
    ; L3198: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1757
.L1767:
    ; L3199: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1757:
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
    ; L3202: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3203: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1770
    ; L3204: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1772
    ; L3205: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1768
.L1772:
    ; L3206: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1768
.L1770:
    ; L3207: variable gi: ent64 = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov r15, rax
    ; L3208: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1774
    ; L3209: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_533]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1773
.L1774:
.L1773:
    ; L3210: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1776
    ; L3211: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1768
.L1776:
    ; L3212: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1768:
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
    ; L3215: avanzar();
    call hu_avanzar
    ; L3216: parse_expr();
    call hu_parse_expr
    ; L3217: exigir_entero();
    call hu_exigir_entero
    ; L3218: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3219: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L3220: em_escala("rax", te);
    lea rax, [rel str_534]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3221: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3222: em_texto("    add rcx, rax\n");
    lea rdi, [rel str_535]
    call hu_em_texto
    ; L3223: si te >= 100:
    cmp r14, 100
    jl .L1779
    ; L3224: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1781
    ; L3225: avanzar();
    call hu_avanzar
    ; L3226: em_escala("rax", te);
    lea rax, [rel str_536]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3227: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3228: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_537]
    call hu_em_texto
    ; L3229: parse_init_estructura(te - 100, -2, -1);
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
    ; L3230: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_538]
    call hu_em_texto
    ; L3231: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3232: retornar;
    jmp .Lret_1777
.L1781:
    ; L3233: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3234: esperar_nombre();
    call hu_esperar_nombre
    ; L3235: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3236: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3237: avanzar();
    call hu_avanzar
    ; L3238: variable s_idx: ent64 = te - 100;
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    ; L3239: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L1783
    ; L3240: em_texto("    mov rax, rcx\n");
    lea rdi, [rel str_539]
    call hu_em_texto
    ; L3241: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L3242: retornar;
    jmp .Lret_1777
.L1783:
    ; L3243: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L3244: si c_idx == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1785
    ; L3245: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_540]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L1784
.L1785:
.L1784:
    ; L3246: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1787
    ; L3247: em_texto("    push rcx\n");
    lea rdi, [rel str_541]
    call hu_em_texto
    ; L3248: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3249: parse_expr();
    call hu_parse_expr
    ; L3250: exigir_entero();
    call hu_exigir_entero
    ; L3251: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3252: em_escala("rax", cam_tipo[c_idx]);
    lea rax, [rel str_542]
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
    ; L3253: em_texto("    pop rcx\n    add rcx, rax\n");
    lea rdi, [rel str_543]
    call hu_em_texto
    jmp .L1786
.L1787:
.L1786:
    ; L3254: si cam_off[c_idx] > 0:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1789
    ; L3255: em_texto("    add rcx, ");
    lea rdi, [rel str_544]
    call hu_em_texto
    ; L3256: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3257: em_nl();
    call hu_em_nl
    jmp .L1788
.L1789:
.L1788:
    ; L3258: em_leer_campo(c_idx);
    mov rdi, [rbp - 24]
    call hu_em_leer_campo
    ; L3259: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3260: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3261: retornar;
    jmp .Lret_1777
.L1779:
    ; L3262: em_carga(te);
    mov rdi, r14
    call hu_em_carga
    ; L3263: em_texto("[rcx]\n");
    lea rdi, [rel str_545]
    call hu_em_texto
    ; L3264: tipo_expr = te;
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    ; L3265: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1777:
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
    ; L3269: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1792
    ; L3270: variable op_tok: ent64 = comparacion_unica();
    call hu_comparacion_unica
    mov r13, rax
    ; L3271: si op_tok != 0:
    cmp r13, 0
    je .L1794
    ; L3272: si tt() == 3 && tt_sig() == op_tok:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1797
    call hu_tt_sig
    cmp rax, r13
    sete al
    movzx rax, al
.L1797:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1796
    ; L3273: variable li_c: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3274: si li_c != -1 && loc_reg[li_c] > 0 && loc_es_arr[li_c] == 0 && loc_tipo[li_c] < 100 && es_flotante(l
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1800
    mov rax, r14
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
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1801:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1802
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1802:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1803
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1799
    ; L3275: variable t2: ent64 = tok_tipo[idx_tok + 2];
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3276: variable t3: ent64 = tok_tipo[idx_tok + 3];
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3277: si t2 == 4 && t3 == 50 && tok_val[idx_tok + 2] >= 0 && tok_val[idx_tok + 2] <= 2147483647:
    mov rax, r15
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1806
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1806:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1807
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1807:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1808
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1808:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1805
    ; L3278: em_texto("    cmp ");
    lea rdi, [rel str_546]
    call hu_em_texto
    ; L3279: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3280: em_texto(", ");
    lea rdi, [rel str_547]
    call hu_em_texto
    ; L3281: em_ent(tok_val[idx_tok + 2]);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3282: em_nl();
    call hu_em_nl
    ; L3283: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3284: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3285: retornar;
    jmp .Lret_1790
.L1805:
    ; L3286: si t2 == 3 && t3 == 50:
    mov rax, r15
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1811
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1811:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1810
    ; L3287: variable cg_c: ent64 = buscar_cglob(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3288: si cg_c != -1 && cglob_val[cg_c] >= 0 && cglob_val[cg_c] <= 2147483647:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1814
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1814:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1815
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1815:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1813
    ; L3289: em_texto("    cmp ");
    lea rdi, [rel str_548]
    call hu_em_texto
    ; L3290: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3291: em_texto(", ");
    lea rdi, [rel str_549]
    call hu_em_texto
    ; L3292: em_ent(cglob_val[cg_c]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3293: em_nl();
    call hu_em_nl
    ; L3294: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3295: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3296: retornar;
    jmp .Lret_1790
.L1813:
    ; L3297: variable li_d: ent64 = buscar_local_idx(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3298: si li_d != -1 && loc_reg[li_d] > 0 && loc_es_arr[li_d] == 0 && loc_tipo[li_d] < 100 && es_flotante(l
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1818
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1818:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1819
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1819:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1820
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1820:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1821
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1821:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1822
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
.L1822:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1817
    ; L3299: em_texto("    cmp ");
    lea rdi, [rel str_550]
    call hu_em_texto
    ; L3300: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3301: em_texto(", ");
    lea rdi, [rel str_551]
    call hu_em_texto
    ; L3302: em_reg(loc_reg[li_d]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3303: em_nl();
    call hu_em_nl
    ; L3304: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3305: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3306: retornar;
    jmp .Lret_1790
.L1817:
    jmp .L1809
.L1810:
.L1809:
    jmp .L1798
.L1799:
.L1798:
    jmp .L1795
.L1796:
.L1795:
    ; L3307: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3308: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    ; L3309: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    ; L3310: esperar(op_tok);
    mov rdi, r13
    call hu_esperar
    ; L3311: salto_comparando(op_tok, ti, vi, etq_falso);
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
    ; L3312: retornar;
    jmp .Lret_1790
.L1794:
    jmp .L1791
.L1792:
.L1791:
    ; L3313: parse_expr();
    call hu_parse_expr
    ; L3314: exigir_entero();
    call hu_exigir_entero
    ; L3315: em_texto("    test rax, rax\n    jz .L");
    lea rdi, [rel str_552]
    call hu_em_texto
    ; L3316: em_ent(etq_falso);
    mov rdi, r12
    call hu_em_ent
    ; L3317: em_nl();
    call hu_em_nl
.Lret_1790:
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
    ; L3321: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L3322: variable par: ent64 = 0;
    mov r13, 0
    ; L3323: variable op_tok: ent64 = 0;
    mov r14, 0
    ; L3324: mientras tok_tipo[p] != 50 && tok_tipo[p] != 0:
.L1824:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1826
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1826:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1825
    ; L3325: variable pt: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3326: si pt == 52 || pt == 54:
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1829
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1829:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1828
    ; L3327: par += 1;
    add r13, 1
    jmp .L1827
.L1828:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1831
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1831:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1830
    ; L3329: par -= 1;
    sub r13, 1
    jmp .L1827
.L1830:
    cmp r13, 0
    jne .L1832
    ; L3331: variable pr: ent64 = precedencia(pt);
    mov rdi, r15
    call hu_precedencia
    mov [rbp - 8], rax
    ; L3332: si pr >= 1 && pr <= 5:
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1835
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1835:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1834
    ; L3333: retornar 0;
    mov rax, 0
    jmp .Lret_1823
.L1834:
    ; L3334: si pr == 6 || pr == 7:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1838
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1838:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1837
    ; L3335: si op_tok != 0:
    cmp r14, 0
    je .L1840
    ; L3336: retornar 0;
    mov rax, 0
    jmp .Lret_1823
.L1840:
    ; L3337: op_tok = pt;
    mov rax, r15
    mov r14, rax
    jmp .L1836
.L1837:
.L1836:
    jmp .L1827
.L1832:
.L1827:
    ; L3338: p += 1;
    add r12, 1
    jmp .L1824
.L1825:
    ; L3339: retornar op_tok;
    mov rax, r14
.Lret_1823:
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
    ; L3342: em_texto("    j");
    lea rdi, [rel str_553]
    call hu_em_texto
    ; L3343: si t == 9:
    cmp r13, 9
    jne .L1843
    ; L3344: em_cc(negar_comparacion(op), 1);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 1
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
    jmp .L1842
.L1843:
    ; L3346: em_cc(negar_comparacion(op), 0);
    mov rdi, r12
    call hu_negar_comparacion
    push rax
    mov rax, 0
    push rax
    pop rsi
    pop rdi
    call hu_em_cc
.L1842:
    ; L3347: em_texto(" .L");
    lea rdi, [rel str_554]
    call hu_em_texto
    ; L3348: em_ent(etq);
    mov rdi, r14
    call hu_em_ent
    ; L3349: em_nl();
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
    ; L3352: variable k: ent64 = operando_simple(7);
    mov rdi, 7
    call hu_operando_simple
    mov [rbp - 8], rax
    ; L3353: si k == 1 && es_flotante(ti) == 0 && tok_tipo[idx_tok] == 4 && tok_val[idx_tok] >= 0 && tok_val[idx_
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1847
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1847:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1848
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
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
    mov rcx, [rel glob_tok_val]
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
    mov rcx, [rel glob_tok_val]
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
    jz .L1846
    ; L3354: variable r: ent64 = unir(ti, vi, 2, tok_val[idx_tok]);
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
    ; L3355: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_555]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3356: em_salto_si_falso(op, r, etq);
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
    ; L3357: retornar;
    jmp .Lret_1844
.L1846:
    ; L3358: si k == 2 && es_flotante(ti) == 0:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1853
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1853:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1852
    ; L3359: variable tb: ent64 = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L3360: si es_flotante(tb) == 0:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 0
    jne .L1855
    ; L3361: variable r2: ent64 = unir(ti, vi, tb, 0);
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
    ; L3362: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_556]
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_em_con_operando
    ; L3363: em_salto_si_falso(op, r2, etq);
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
    ; L3364: retornar;
    jmp .Lret_1844
.L1855:
    jmp .L1851
.L1852:
.L1851:
    ; L3365: em_push(ti);
    mov rdi, r13
    call hu_em_push
    ; L3366: parse_binario(8);
    mov rdi, 8
    call hu_parse_binario
    ; L3367: variable rg: ent64 = unir(ti, vi, tipo_expr, lit_val);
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
    ; L3368: si es_flotante(rg) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L1857
    ; L3369: si rg == 11:
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1859
    ; L3370: rg = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1858
.L1859:
.L1858:
    ; L3371: convertir_a(rg);
    mov rdi, [rbp - 40]
    call hu_convertir_a
    ; L3372: em_pop_flotante(ti, rg);
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_pop_flotante
    ; L3373: em_salto_flotante(op, rg, etq);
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
    ; L3374: retornar;
    jmp .Lret_1844
.L1857:
    ; L3375: em_texto("    pop rcx\n    cmp rcx, rax\n");
    lea rdi, [rel str_557]
    call hu_em_texto
    ; L3376: em_salto_si_falso(op, rg, etq);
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
.Lret_1844:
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
    ; L3379: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L3380: variable base: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r12, rax
    ; L3381: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3382: mientras tt() != 2 && tt() != 0:
.L1861:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1863
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L1863:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1862
    ; L3383: parse_sentencia();
    call hu_parse_sentencia
    jmp .L1861
.L1862:
    ; L3384: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L3386: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1865
    ; L3387: emitir_diferidos(base);
    mov rdi, r12
    call hu_emitir_diferidos
    jmp .L1864
.L1865:
.L1864:
    ; L3388: num_dif = base;
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    ; L3389: ult_salta = 0;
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
    ; L3393: variable k: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r13, rax
    ; L3394: mientras k > hasta:
.L1867:
    cmp r13, r12
    jle .L1868
    ; L3395: k -= 1;
    sub r13, 1
    ; L3396: variable vuelve: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L3397: variable nl: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r15, rax
    ; L3398: idx_tok = dif_tok[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L3399: num_loc = dif_nloc[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    ; L3400: en_diferido = 1;
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    ; L3401: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1870
    ; L3402: parse_bloque();
    call hu_parse_bloque
    jmp .L1869
.L1870:
    ; L3404: parse_sentencia();
    call hu_parse_sentencia
.L1869:
    ; L3405: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L3406: idx_tok = vuelve;
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    ; L3407: num_loc = nl;
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1867
.L1868:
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
    ; L3410: si num_dif >= 64:
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1873
    ; L3411: error_tok("demasiados al_salir");
    lea rdi, [rel str_558]
    call hu_error_tok
    jmp .L1872
.L1873:
.L1872:
    ; L3412: avanzar();
    call hu_avanzar
    ; L3413: variable es_bloque: ent64 = 0;
    mov r12, 0
    ; L3414: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L1875
    ; L3415: avanzar();
    call hu_avanzar
    ; L3416: es_bloque = 1;
    mov rax, 1
    mov r12, rax
    ; L3417: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L1877
    ; L3418: error_tok("se esperaba un bloque con sangría de espacios después de 'al_salir:'");
    lea rdi, [rel str_559]
    call hu_error_tok
    jmp .L1876
.L1877:
.L1876:
    jmp .L1874
.L1875:
.L1874:
    ; L3419: dif_tok[num_dif] = idx_tok;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3420: dif_nloc[num_dif] = num_loc;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3421: num_dif += 1;
    add qword [rel glob_num_dif], 1
    ; L3423: variable prof: ent64 = 0;
    mov r13, 0
    ; L3424: variable sigue: ent64 = 1;
    mov r14, 1
    ; L3425: mientras sigue == 1:
.L1878:
    cmp r14, 1
    jne .L1879
    ; L3426: si tt() == 0:
    call hu_tt
    cmp rax, 0
    jne .L1881
    ; L3427: error_tok("'al_salir' sin terminar");
    lea rdi, [rel str_560]
    call hu_error_tok
    jmp .L1880
.L1881:
.L1880:
    ; L3428: validar_diferido();
    call hu_validar_diferido
    ; L3429: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L1883
    ; L3430: prof += 1;
    add r13, 1
    jmp .L1882
.L1883:
    call hu_tt
    cmp rax, 2
    jne .L1884
    ; L3432: prof -= 1;
    sub r13, 1
    ; L3433: si prof == 0:
    cmp r13, 0
    jne .L1886
    ; L3434: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1885
.L1886:
.L1885:
    jmp .L1882
.L1884:
    call hu_tt
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1888
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1888:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1887
    ; L3436: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1882
.L1887:
.L1882:
    ; L3437: avanzar();
    call hu_avanzar
    jmp .L1878
.L1879:
    pop r14
    pop r13
    pop r12
    ret

global hu_validar_diferido
hu_validar_diferido:
    push r12
    ; L3440: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L3441: si t == 12 || t == 13 || t == 38:
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1892
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1892:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1893
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1893:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1891
    ; L3442: error_tok("dentro de al_salir no se declaran variables ni ciclos 'para'");
    lea rdi, [rel str_561]
    call hu_error_tok
    jmp .L1890
.L1891:
.L1890:
    ; L3443: si t == 22 || t == 23 || t == 24:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1896
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1897
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1897:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1895
    ; L3444: error_tok("dentro de al_salir no se puede salir del bloque");
    lea rdi, [rel str_562]
    call hu_error_tok
    jmp .L1894
.L1895:
.L1894:
    ; L3445: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1900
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
    lea rax, [rel str_563]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L1900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1899
    ; L3446: error_tok("un al_salir no puede ir dentro de otro");
    lea rdi, [rel str_564]
    call hu_error_tok
    jmp .L1898
.L1899:
.L1898:
    pop r12
    ret

global hu_parse_si
hu_parse_si:
    push r12
    push r13
    push r14
    ; L3449: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3450: variable seguir: ent64 = 1;
    mov r13, 1
    ; L3451: mientras seguir == 1:
.L1902:
    cmp r13, 1
    jne .L1903
    ; L3452: avanzar();
    call hu_avanzar
    ; L3453: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L3454: parse_cond_y_salto(l_sig);
    mov rdi, rax
    call hu_parse_cond_y_salto
    ; L3455: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3456: parse_bloque();
    call hu_parse_bloque
    ; L3457: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1905
    ; L3458: em_texto("    jmp .L");
    lea rdi, [rel str_565]
    call hu_em_texto
    ; L3459: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3460: em_nl();
    call hu_em_nl
    jmp .L1904
.L1905:
.L1904:
    ; L3461: em_texto(".L");
    lea rdi, [rel str_566]
    call hu_em_texto
    ; L3462: em_ent(l_sig);
    mov rdi, r14
    call hu_em_ent
    ; L3463: em_texto(":\n");
    lea rdi, [rel str_567]
    call hu_em_texto
    ; L3464: si tt() == 19:
    call hu_tt
    cmp rax, 19
    jne .L1907
    ; L3465: seguir = 1;
    mov rax, 1
    mov r13, rax
    jmp .L1906
.L1907:
    ; L3467: seguir = 0;
    mov rax, 0
    mov r13, rax
.L1906:
    jmp .L1902
.L1903:
    ; L3468: si tt() == 20:
    call hu_tt
    cmp rax, 20
    jne .L1909
    ; L3469: avanzar();
    call hu_avanzar
    ; L3470: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3471: parse_bloque();
    call hu_parse_bloque
    jmp .L1908
.L1909:
.L1908:
    ; L3472: em_texto(".L");
    lea rdi, [rel str_568]
    call hu_em_texto
    ; L3473: em_ent(l_fin);
    mov rdi, r12
    call hu_em_ent
    ; L3474: em_texto(":\n");
    lea rdi, [rel str_569]
    call hu_em_texto
    pop r14
    pop r13
    pop r12
    ret

global hu_em_etiqueta
hu_em_etiqueta:
    push r12
    mov r12, rdi
    ; L3477: em_texto(".L");
    lea rdi, [rel str_570]
    call hu_em_texto
    ; L3478: em_ent(e);
    mov rdi, r12
    call hu_em_ent
    ; L3479: em_texto(":\n");
    lea rdi, [rel str_571]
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
    ; L3482: em_texto(instr);
    mov rdi, r12
    call hu_em_texto
    ; L3483: em_texto(" .L");
    lea rdi, [rel str_572]
    call hu_em_texto
    ; L3484: em_ent(e);
    mov rdi, r13
    call hu_em_ent
    ; L3485: em_nl();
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
    ; L3488: avanzar();
    call hu_avanzar
    ; L3489: variable l_ini: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r12, rax
    ; L3490: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L3491: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1914
    ; L3492: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_573]
    call hu_error_tok
    jmp .L1913
.L1914:
.L1913:
    ; L3493: bucle_ini[prof_bucle] = l_ini;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3494: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3495: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3496: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3497: em_etiqueta(l_ini);
    mov rdi, r12
    call hu_em_etiqueta
    ; L3498: parse_cond_y_salto(l_fin);
    mov rdi, r13
    call hu_parse_cond_y_salto
    ; L3499: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3500: parse_bloque();
    call hu_parse_bloque
    ; L3501: em_salto("    jmp", l_ini);
    lea rax, [rel str_574]
    push rax
    mov rax, r12
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L3502: em_etiqueta(l_fin);
    mov rdi, r13
    call hu_em_etiqueta
    ; L3503: prof_bucle -= 1;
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
    ; L3507: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1917
    ; L3508: em_texto("    cmp ");
    lea rdi, [rel str_575]
    call hu_em_texto
    ; L3509: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3510: em_texto(", ");
    lea rdi, [rel str_576]
    call hu_em_texto
    jmp .L1916
.L1917:
    ; L3512: em_texto("    mov rax, [rbp - ");
    lea rdi, [rel str_577]
    call hu_em_texto
    ; L3513: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3514: em_texto("]\n    cmp rax, ");
    lea rdi, [rel str_578]
    call hu_em_texto
.L1916:
    ; L3515: si lim == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1919
    ; L3516: em_ent(valor);
    mov rdi, r14
    call hu_em_ent
    jmp .L1918
.L1919:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1920
    ; L3518: em_reg(loc_reg[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    jmp .L1918
.L1920:
    ; L3520: em_texto("[rbp - ");
    lea rdi, [rel str_579]
    call hu_em_texto
    ; L3521: em_ent(loc_off[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3522: em_texto("]");
    lea rdi, [rel str_580]
    call hu_em_texto
.L1918:
    ; L3523: em_nl();
    call hu_em_nl
    pop r14
    pop r13
    pop r12
    ret

global hu_em_guarda_local
hu_em_guarda_local:
    push r12
    mov r12, rdi
    ; L3526: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1923
    ; L3527: em_texto("    mov ");
    lea rdi, [rel str_581]
    call hu_em_texto
    ; L3528: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3529: em_texto(", rax\n");
    lea rdi, [rel str_582]
    call hu_em_texto
    jmp .L1922
.L1923:
    ; L3531: em_texto("    mov [rbp - ");
    lea rdi, [rel str_583]
    call hu_em_texto
    ; L3532: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3533: em_texto("], rax\n");
    lea rdi, [rel str_584]
    call hu_em_texto
.L1922:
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
    ; L3537: avanzar();
    call hu_avanzar
    ; L3538: esperar_nombre();
    call hu_esperar_nombre
    ; L3539: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3540: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3541: avanzar();
    call hu_avanzar
    ; L3542: si tt() != 3 || !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "en"):
    call hu_tt
    cmp rax, 3
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1927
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
    lea rax, [rel str_585]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    sete al
    movzx rax, al
.L1927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1926
    ; L3543: error_tok("se esperaba 'en'");
    lea rdi, [rel str_586]
    call hu_error_tok
    jmp .L1925
.L1926:
.L1925:
    ; L3544: avanzar();
    call hu_avanzar
    ; L3545: parse_expr();
    call hu_parse_expr
    ; L3546: exigir_entero();
    call hu_exigir_entero
    ; L3547: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L3548: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L3549: variable sa: ent64 = sucio;
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    ; L3550: variable incl: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L3551: si tt() == 95:
    call hu_tt
    cmp rax, 95
    jne .L1929
    ; L3552: incl = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1928
.L1929:
    call hu_tt
    cmp rax, 94
    je .L1930
    ; L3554: error_tok("se esperaba '..' o '..='");
    lea rdi, [rel str_587]
    call hu_error_tok
    jmp .L1928
.L1930:
.L1928:
    ; L3555: avanzar();
    call hu_avanzar
    ; L3556: em_texto("    push rax\n");
    lea rdi, [rel str_588]
    call hu_em_texto
    ; L3557: variable es_cte: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3558: variable valor: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3559: si opt_activo == 1 && tt() == 4 && tt_sig() == 50 && tok_val[idx_tok] >= 0 && tok_val[idx_tok] <= 21
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1933
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1933:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1934
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1934:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1935
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1935:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1936
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1936:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1932
    ; L3560: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3561: valor = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1931
.L1932:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1938
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
.L1938:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1939
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L1939:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1937
    ; L3563: variable cg_lim: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3564: si cg_lim != -1 && cglob_val[cg_lim] >= 0 && cglob_val[cg_lim] <= 2147483647:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1942
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1942:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1943
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1943:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1941
    ; L3565: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3566: valor = cglob_val[cg_lim];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1940
.L1941:
.L1940:
    jmp .L1931
.L1937:
.L1931:
    ; L3567: parse_expr();
    call hu_parse_expr
    ; L3568: exigir_entero();
    call hu_exigir_entero
    ; L3569: variable tipo: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L3570: si tipo == 2 || sa == 1 || sucio == 1:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1946
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1946:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1947
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1947:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1945
    ; L3571: tipo = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1944
.L1945:
.L1944:
    ; L3572: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3573: tp_tipo = tipo;
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    ; L3574: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3575: agregar_local_tam(v_ini, v_len, 8, 0);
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
    ; L3576: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    ; L3577: variable lim: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    ; L3578: si es_cte == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1949
    ; L3579: agregar_local_tam(0, 0, 8, 0);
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
    ; L3580: lim = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    ; L3581: em_guarda_local(lim);
    mov rdi, [rbp - 64]
    call hu_em_guarda_local
    jmp .L1948
.L1949:
.L1948:
    ; L3582: em_texto("    pop rax\n");
    lea rdi, [rel str_589]
    call hu_em_texto
    ; L3583: em_guarda_local(v);
    mov rdi, [rbp - 56]
    call hu_em_guarda_local
    ; L3584: cuerpo_para(v, lim, valor, incl);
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
    ; L3585: loc_len[v] = 0;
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
    ; L3588: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 8], rax
    ; L3589: variable l_sigue: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 16], rax
    ; L3590: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov [rbp - 24], rax
    ; L3591: variable unsig: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3592: si loc_tipo[v] == 9:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1952
    ; L3593: unsig = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1951
.L1952:
.L1951:
    ; L3594: em_cmp_limite(v, lim, valor);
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
    ; L3595: si incl == 1:
    cmp r15, 1
    jne .L1954
    ; L3596: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1956
    ; L3597: em_salto("    ja", l_fin);
    lea rax, [rel str_590]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1955
.L1956:
    ; L3599: em_salto("    jg", l_fin);
    lea rax, [rel str_591]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1955:
    jmp .L1953
.L1954:
    ; L3601: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1958
    ; L3602: em_salto("    jae", l_fin);
    lea rax, [rel str_592]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1957
.L1958:
    ; L3604: em_salto("    jge", l_fin);
    lea rax, [rel str_593]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1957:
.L1953:
    ; L3605: em_etiqueta(l_cuerpo);
    mov rdi, [rbp - 8]
    call hu_em_etiqueta
    ; L3606: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1960
    ; L3607: error_tok("demasiados ciclos anidados");
    lea rdi, [rel str_594]
    call hu_error_tok
    jmp .L1959
.L1960:
.L1959:
    ; L3608: bucle_ini[prof_bucle] = l_sigue;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3609: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3610: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3611: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3612: parse_bloque();
    call hu_parse_bloque
    ; L3613: prof_bucle -= 1;
    sub qword [rel glob_prof_bucle], 1
    ; L3614: em_etiqueta(l_sigue);
    mov rdi, [rbp - 16]
    call hu_em_etiqueta
    ; L3615: si incl == 1:
    cmp r15, 1
    jne .L1962
    ; L3617: em_cmp_limite(v, lim, valor);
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
    ; L3618: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1964
    ; L3619: em_salto("    jae", l_fin);
    lea rax, [rel str_595]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1963
.L1964:
    ; L3621: em_salto("    jge", l_fin);
    lea rax, [rel str_596]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1963:
    ; L3622: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3623: em_salto("    jmp", l_cuerpo);
    lea rax, [rel str_597]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1961
.L1962:
    ; L3625: em_inc_local(v);
    mov rdi, r12
    call hu_em_inc_local
    ; L3626: em_cmp_limite(v, lim, valor);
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
    ; L3627: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1966
    ; L3628: em_salto("    jb", l_cuerpo);
    lea rax, [rel str_598]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L1965
.L1966:
    ; L3630: em_salto("    jl", l_cuerpo);
    lea rax, [rel str_599]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
.L1965:
.L1961:
    ; L3631: em_etiqueta(l_fin);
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
    ; L3634: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1969
    ; L3635: em_texto("    inc ");
    lea rdi, [rel str_600]
    call hu_em_texto
    ; L3636: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3637: em_nl();
    call hu_em_nl
    jmp .L1968
.L1969:
    ; L3639: em_texto("    inc qword [rbp - ");
    lea rdi, [rel str_601]
    call hu_em_texto
    ; L3640: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3641: em_texto("]\n");
    lea rdi, [rel str_602]
    call hu_em_texto
.L1968:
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
    ; L3644: variable es_fija: ent64 = 0;
    mov r12, 0
    ; L3645: si tt() == 13:
    call hu_tt
    cmp rax, 13
    jne .L1972
    ; L3646: es_fija = 1;
    mov rax, 1
    mov r12, rax
    jmp .L1971
.L1972:
.L1971:
    ; L3647: avanzar();
    call hu_avanzar
    ; L3648: esperar_nombre();
    call hu_esperar_nombre
    ; L3649: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3650: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3651: avanzar();
    call hu_avanzar
    ; L3652: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L3653: saltar_tipo();
    call hu_saltar_tipo
    ; L3654: variable es_arr: ent64 = tp_es_arr;
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    ; L3655: variable tipo: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    ; L3656: agregar_local_tam(v_ini, v_len, tp_count * tam_tipo(tipo), es_arr);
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
    ; L3657: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    ; L3658: loc_fija[v] = es_fija;
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3659: si es_fija == 1 && es_arr == 0 && tt() != 66:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1975
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1975:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1976
    call hu_tt
    cmp rax, 66
    setne al
    movzx rax, al
.L1976:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1974
    ; L3660: error_tok("una constante necesita su valor");
    lea rdi, [rel str_603]
    call hu_error_tok
    jmp .L1973
.L1974:
.L1973:
    ; L3661: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L1978
    ; L3662: si es_arr == 1:
    cmp r15, 1
    jne .L1980
    ; L3663: error_tok("los arreglos aun no aceptan valor inicial");
    lea rdi, [rel str_604]
    call hu_error_tok
    jmp .L1979
.L1980:
.L1979:
    ; L3664: avanzar();
    call hu_avanzar
    ; L3665: si tipo >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1982
    ; L3666: parse_init_estructura(tipo - 100, v, -1);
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
    ; L3667: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3668: retornar;
    jmp .Lret_1970
.L1982:
    ; L3669: si opt_activo == 1 && es_arr == 0 && es_flotante(tipo) == 0 && loc_reg[v] > 0 && tt() == 4 && tt_sig
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1985
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1985:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1986
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 0
    sete al
    movzx rax, al
.L1986:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1987
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1987:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1988
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
.L1988:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1989
    call hu_tt_sig
    cmp rax, 51
    sete al
    movzx rax, al
.L1989:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1990
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1990:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1991
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1991:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1992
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
.L1992:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1984
    ; L3670: em_texto("    mov ");
    lea rdi, [rel str_605]
    call hu_em_texto
    ; L3671: em_reg(loc_reg[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L3672: em_texto(", ");
    lea rdi, [rel str_606]
    call hu_em_texto
    ; L3673: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3674: em_nl();
    call hu_em_nl
    ; L3675: avanzar();
    call hu_avanzar
    ; L3676: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3677: retornar;
    jmp .Lret_1970
.L1984:
    ; L3678: parse_expr();
    call hu_parse_expr
    ; L3679: convertir_a(tipo);
    mov rdi, [rbp - 8]
    call hu_convertir_a
    ; L3680: si es_flotante(tipo) == 1:
    mov rdi, [rbp - 8]
    call hu_es_flotante
    cmp rax, 1
    jne .L1994
    ; L3681: si tipo == 10:
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1996
    ; L3682: em_texto("    movss ");
    lea rdi, [rel str_607]
    call hu_em_texto
    jmp .L1995
.L1996:
    ; L3684: em_texto("    movsd ");
    lea rdi, [rel str_608]
    call hu_em_texto
.L1995:
    ; L3685: em_texto("[rbp - ");
    lea rdi, [rel str_609]
    call hu_em_texto
    ; L3686: em_ent(loc_off[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3687: em_texto("], xmm0\n");
    lea rdi, [rel str_610]
    call hu_em_texto
    jmp .L1993
.L1994:
    ; L3689: em_guarda_local(v);
    mov rdi, [rbp - 16]
    call hu_em_guarda_local
.L1993:
    jmp .L1977
.L1978:
.L1977:
    ; L3690: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_1970:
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
    ; L3693: esperar_nombre();
    call hu_esperar_nombre
    ; L3694: variable t_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3695: variable t_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3696: si buscar_estructura(t_ini, t_len) != s_idx:
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_buscar_estructura
    cmp rax, r12
    je .L1999
    ; L3697: error_tok("el tipo del inicializador no coincide con la estructura");
    lea rdi, [rel str_611]
    call hu_error_tok
    jmp .L1998
.L1999:
.L1998:
    ; L3698: avanzar();
    call hu_avanzar
    ; L3699: esperar(56);
    mov rdi, 56
    call hu_esperar
    ; L3700: variable tam_z: ent64 = redondear8(est_tam[s_idx]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rdi, [rcx]
    call hu_redondear8
    mov [rbp - 16], rax
    ; L3701: variable z_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3702: mientras z_off < tam_z:
.L2000:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L2001
    ; L3703: si li >= 0:
    cmp r13, 0
    jl .L2003
    ; L3704: em_texto("    mov qword [rbp - ");
    lea rdi, [rel str_612]
    call hu_em_texto
    ; L3705: em_ent(loc_off[li] - z_off);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    sub rax, [rbp - 24]
    mov rdi, rax
    call hu_em_ent
    ; L3706: em_texto("], 0\n");
    lea rdi, [rel str_613]
    call hu_em_texto
    jmp .L2002
.L2003:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2004
    ; L3708: em_texto("    mov rcx, [rsp]\n    mov qword [rcx + ");
    lea rdi, [rel str_614]
    call hu_em_texto
    ; L3709: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    ; L3710: em_texto("], 0\n");
    lea rdi, [rel str_615]
    call hu_em_texto
    jmp .L2002
.L2004:
    ; L3712: em_texto("    mov qword [rel ");
    lea rdi, [rel str_616]
    call hu_em_texto
    ; L3713: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3714: si z_off > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L2006
    ; L3715: em_texto(" + ");
    lea rdi, [rel str_617]
    call hu_em_texto
    ; L3716: em_ent(z_off);
    mov rdi, [rbp - 24]
    call hu_em_ent
    jmp .L2005
.L2006:
.L2005:
    ; L3717: em_texto("], 0\n");
    lea rdi, [rel str_618]
    call hu_em_texto
.L2002:
    ; L3718: z_off += 8;
    add qword [rbp - 24], 8
    jmp .L2000
.L2001:
    ; L3719: variable pos_c: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3720: mientras tt() != 57 && tt() != 0:
.L2007:
    call hu_tt
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L2009
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2009:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2008
    ; L3721: variable c_idx: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    ; L3722: si tt() == 3 && tt_sig() == 50:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2012
    call hu_tt_sig
    cmp rax, 50
    sete al
    movzx rax, al
.L2012:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2011
    ; L3723: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3724: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L3725: avanzar();
    call hu_avanzar
    ; L3726: avanzar();
    call hu_avanzar
    ; L3727: c_idx = buscar_campo(s_idx, f_ini, f_len);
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
    ; L3728: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2014
    ; L3729: error_prev("campo desconocido en estructura", f_ini, f_len);
    lea rax, [rel str_619]
    push rax
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 56]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2013
.L2014:
.L2013:
    jmp .L2010
.L2011:
    ; L3731: si pos_c >= est_cam_num[s_idx]:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L2016
    ; L3732: error_tok("demasiados valores en inicializador de estructura");
    lea rdi, [rel str_620]
    call hu_error_tok
    jmp .L2015
.L2016:
.L2015:
    ; L3733: c_idx = est_cam_ini[s_idx] + pos_c;
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L2010:
    ; L3734: pos_c += 1;
    add qword [rbp - 32], 1
    ; L3735: parse_expr();
    call hu_parse_expr
    ; L3736: convertir_a(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_convertir_a
    ; L3737: si li >= 0:
    cmp r13, 0
    jl .L2018
    ; L3738: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_621]
    call hu_em_texto
    ; L3739: em_ent(loc_off[li]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3740: em_texto("]\n");
    lea rdi, [rel str_622]
    call hu_em_texto
    jmp .L2017
.L2018:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2019
    ; L3742: em_texto("    mov rcx, [rsp]\n");
    lea rdi, [rel str_623]
    call hu_em_texto
    jmp .L2017
.L2019:
    ; L3744: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_624]
    call hu_em_texto
    ; L3745: em_nombre_glob(gi);
    mov rdi, r14
    call hu_em_nombre_glob
    ; L3746: em_texto("]\n");
    lea rdi, [rel str_625]
    call hu_em_texto
.L2017:
    ; L3747: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2021
    ; L3748: em_texto("    add rcx, ");
    lea rdi, [rel str_626]
    call hu_em_texto
    ; L3749: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3750: em_nl();
    call hu_em_nl
    jmp .L2020
.L2021:
.L2020:
    ; L3751: em_escribir_campo(c_idx);
    mov rdi, [rbp - 40]
    call hu_em_escribir_campo
    ; L3752: si tt() != 57:
    call hu_tt
    cmp rax, 57
    je .L2023
    ; L3753: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L2022
.L2023:
.L2022:
    jmp .L2007
.L2008:
    ; L3754: esperar(57);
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
    ; L3757: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3758: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3759: avanzar();
    call hu_avanzar
    ; L3760: avanzar();
    call hu_avanzar
    ; L3761: esperar_nombre();
    call hu_esperar_nombre
    ; L3762: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3763: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3764: avanzar();
    call hu_avanzar
    ; L3765: variable li: ent64 = buscar_local_idx(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov [rbp - 8], rax
    ; L3766: variable gi: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3767: variable te: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    ; L3768: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2026
    ; L3769: si loc_es_arr[li] == 0:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2028
    ; L3770: te = loc_tipo[li];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L2027
.L2028:
.L2027:
    jmp .L2025
.L2026:
    ; L3772: gi = buscar_global(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3773: si gi != -1 && glob_es_arr[gi] == 0:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2031
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2031:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2030
    ; L3774: te = glob_tipo[gi];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    jmp .L2029
.L2030:
.L2029:
.L2025:
    ; L3775: si te < 100:
    mov rax, [rbp - 24]
    cmp rax, 100
    jge .L2033
    ; L3776: error_prev("no es una estructura", n_ini, n_len);
    lea rax, [rel str_627]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2032
.L2033:
.L2032:
    ; L3777: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3778: si c_idx == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2035
    ; L3779: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_628]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2034
.L2035:
.L2034:
    ; L3780: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L3781: variable tiene_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L3782: si cam_es_arr[c_idx] == 1:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2037
    ; L3783: tiene_idx = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L3784: esperar(54);
    mov rdi, 54
    call hu_esperar
    ; L3785: parse_expr();
    call hu_parse_expr
    ; L3786: exigir_entero();
    call hu_exigir_entero
    ; L3787: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3788: em_texto("    push rax\n");
    lea rdi, [rel str_629]
    call hu_em_texto
    jmp .L2036
.L2037:
.L2036:
    ; L3789: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 56], rax
    ; L3790: si es_asignacion(op) == 0:
    mov rdi, [rbp - 56]
    call hu_es_asignacion
    cmp rax, 0
    jne .L2039
    ; L3791: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L2038
.L2039:
.L2038:
    ; L3792: avanzar();
    call hu_avanzar
    ; L3793: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2042
    mov rax, [rbp - 56]
    cmp rax, 66
    setne al
    movzx rax, al
.L2042:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2043
    mov rax, [rbp - 56]
    cmp rax, 67
    setne al
    movzx rax, al
.L2043:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2044
    mov rax, [rbp - 56]
    cmp rax, 68
    setne al
    movzx rax, al
.L2044:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2045
    mov rax, [rbp - 56]
    cmp rax, 84
    setne al
    movzx rax, al
.L2045:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2046
    mov rax, [rbp - 56]
    cmp rax, 85
    setne al
    movzx rax, al
.L2046:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2041
    ; L3794: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_630]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2040
.L2041:
.L2040:
    ; L3795: parse_expr();
    call hu_parse_expr
    ; L3796: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3797: si op == 90 || op == 91:
    mov rax, [rbp - 56]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2049
    mov rax, [rbp - 56]
    cmp rax, 91
    sete al
    movzx rax, al
.L2049:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2048
    ; L3798: exigir_entero();
    call hu_exigir_entero
    jmp .L2047
.L2048:
    ; L3800: convertir_a(tc);
    mov rdi, [rbp - 40]
    call hu_convertir_a
.L2047:
    ; L3801: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3802: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L2051
    ; L3803: si es_flotante(tc) == 1:
    mov rdi, [rbp - 40]
    call hu_es_flotante
    cmp rax, 1
    jne .L2053
    ; L3804: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_631]
    call hu_em_texto
    jmp .L2052
.L2053:
    ; L3806: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_632]
    call hu_em_texto
.L2052:
    jmp .L2050
.L2051:
.L2050:
    ; L3807: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2055
    ; L3808: em_texto("    pop rdx\n");
    lea rdi, [rel str_633]
    call hu_em_texto
    ; L3809: em_escala("rdx", tc);
    lea rax, [rel str_634]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    jmp .L2054
.L2055:
.L2054:
    ; L3810: si li != -1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2057
    ; L3811: em_texto("    lea rcx, [rbp - ");
    lea rdi, [rel str_635]
    call hu_em_texto
    ; L3812: em_ent(loc_off[li]);
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3813: em_texto("]\n");
    lea rdi, [rel str_636]
    call hu_em_texto
    jmp .L2056
.L2057:
    ; L3815: em_texto("    lea rcx, [rel ");
    lea rdi, [rel str_637]
    call hu_em_texto
    ; L3816: em_nombre_glob(gi);
    mov rdi, [rbp - 16]
    call hu_em_nombre_glob
    ; L3817: em_texto("]\n");
    lea rdi, [rel str_638]
    call hu_em_texto
.L2056:
    ; L3818: si cam_off[c_idx] > 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2059
    ; L3819: em_texto("    add rcx, ");
    lea rdi, [rel str_639]
    call hu_em_texto
    ; L3820: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3821: em_nl();
    call hu_em_nl
    jmp .L2058
.L2059:
.L2058:
    ; L3822: si tiene_idx == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2061
    ; L3823: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_640]
    call hu_em_texto
    jmp .L2060
.L2061:
.L2060:
    ; L3824: si op != 66:
    mov rax, [rbp - 56]
    cmp rax, 66
    je .L2063
    ; L3825: operar_elemento(op, tc);
    mov rax, [rbp - 56]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L2062
.L2063:
.L2062:
    ; L3826: em_escribir_campo(c_idx);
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
    ; L3829: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3830: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3831: variable te: ent64 = tipo_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_tipo_elemento
    mov r14, rax
    ; L3832: avanzar();
    call hu_avanzar
    ; L3833: avanzar();
    call hu_avanzar
    ; L3834: parse_expr();
    call hu_parse_expr
    ; L3835: exigir_entero();
    call hu_exigir_entero
    ; L3836: esperar(55);
    mov rdi, 55
    call hu_esperar
    ; L3837: si te >= 100:
    cmp r14, 100
    jl .L2066
    ; L3838: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2068
    ; L3839: avanzar();
    call hu_avanzar
    ; L3840: em_escala("rax", te);
    lea rax, [rel str_641]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3841: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3842: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rdi, [rel str_642]
    call hu_em_texto
    ; L3843: parse_init_estructura(te - 100, -2, -1);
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
    ; L3844: em_texto("    add rsp, 16\n");
    lea rdi, [rel str_643]
    call hu_em_texto
    ; L3845: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3846: retornar;
    jmp .Lret_2064
.L2068:
    ; L3847: esperar(59);
    mov rdi, 59
    call hu_esperar
    ; L3848: esperar_nombre();
    call hu_esperar_nombre
    ; L3849: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3850: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3851: avanzar();
    call hu_avanzar
    ; L3852: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L2070
    ; L3853: em_escala("rax", te);
    lea rax, [rel str_644]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3854: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3855: em_texto("    add rcx, rax\n    mov rax, rcx\n");
    lea rdi, [rel str_645]
    call hu_em_texto
    ; L3856: parse_llamada_metodo(te - 100, c_ini, c_len);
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
    ; L3857: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3858: retornar;
    jmp .Lret_2064
.L2070:
    ; L3859: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3860: si c_idx == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2072
    ; L3861: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_646]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2071
.L2072:
.L2071:
    ; L3862: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3863: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 32], rax
    ; L3864: si es_asignacion(op) == 0:
    mov rdi, [rbp - 32]
    call hu_es_asignacion
    cmp rax, 0
    jne .L2074
    ; L3865: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L2073
.L2074:
.L2073:
    ; L3866: avanzar();
    call hu_avanzar
    ; L3867: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2077
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L2077:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2078
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L2078:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2079
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L2079:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2080
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L2080:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2081
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L2081:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2076
    ; L3868: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_647]
    push rax
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2075
.L2076:
.L2075:
    ; L3869: em_texto("    push rax\n");
    lea rdi, [rel str_648]
    call hu_em_texto
    ; L3870: parse_expr();
    call hu_parse_expr
    ; L3871: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3872: si op == 90 || op == 91:
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2084
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L2084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2083
    ; L3873: exigir_entero();
    call hu_exigir_entero
    jmp .L2082
.L2083:
    ; L3875: convertir_a(tc);
    mov rdi, [rbp - 24]
    call hu_convertir_a
.L2082:
    ; L3876: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3877: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L2086
    ; L3878: si es_flotante(tc) == 1:
    mov rdi, [rbp - 24]
    call hu_es_flotante
    cmp rax, 1
    jne .L2088
    ; L3879: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_649]
    call hu_em_texto
    jmp .L2087
.L2088:
    ; L3881: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_650]
    call hu_em_texto
.L2087:
    jmp .L2085
.L2086:
.L2085:
    ; L3882: em_texto("    pop rdx\n");
    lea rdi, [rel str_651]
    call hu_em_texto
    ; L3883: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3884: em_escala("rdx", te);
    lea rax, [rel str_652]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3885: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_653]
    call hu_em_texto
    ; L3886: si cam_off[c_idx] > 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2090
    ; L3887: em_texto("    add rcx, ");
    lea rdi, [rel str_654]
    call hu_em_texto
    ; L3888: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L3889: em_nl();
    call hu_em_nl
    jmp .L2089
.L2090:
.L2089:
    ; L3890: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L2092
    ; L3891: operar_elemento(op, tc);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L2091
.L2092:
.L2091:
    ; L3892: em_guarda_en_rcx(tc);
    mov rdi, [rbp - 24]
    call hu_em_guarda_en_rcx
    ; L3893: retornar;
    jmp .Lret_2064
.L2066:
    ; L3894: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 40], rax
    ; L3895: si es_asignacion(op) == 0:
    mov rdi, [rbp - 40]
    call hu_es_asignacion
    cmp rax, 0
    jne .L2094
    ; L3896: esperar(66);
    mov rdi, 66
    call hu_esperar
    jmp .L2093
.L2094:
.L2093:
    ; L3897: avanzar();
    call hu_avanzar
    ; L3898: si es_flotante(te) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2097
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L2097:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2098
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L2098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2099
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L2099:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2100
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L2100:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2101
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L2101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2096
    ; L3899: error_prev("operador de asignación no válido para un real", n_ini, n_len);
    lea rax, [rel str_655]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2095
.L2096:
.L2095:
    ; L3900: em_texto("    push rax\n");
    lea rdi, [rel str_656]
    call hu_em_texto
    ; L3901: parse_expr();
    call hu_parse_expr
    ; L3903: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3904: si op == 90 || op == 91:
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2104
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L2104:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2103
    ; L3905: exigir_entero();
    call hu_exigir_entero
    jmp .L2102
.L2103:
    ; L3907: convertir_a(te);
    mov rdi, r14
    call hu_convertir_a
.L2102:
    ; L3908: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3909: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2106
    ; L3910: si es_flotante(te) == 1:
    mov rdi, r14
    call hu_es_flotante
    cmp rax, 1
    jne .L2108
    ; L3911: em_texto("    movaps xmm1, xmm0\n");
    lea rdi, [rel str_657]
    call hu_em_texto
    jmp .L2107
.L2108:
    ; L3913: em_texto("    mov r8, rax\n");
    lea rdi, [rel str_658]
    call hu_em_texto
.L2107:
    jmp .L2105
.L2106:
.L2105:
    ; L3914: em_texto("    pop rdx\n");
    lea rdi, [rel str_659]
    call hu_em_texto
    ; L3915: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_base
    ; L3916: em_escala("rdx", te);
    lea rax, [rel str_660]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_em_escala
    ; L3917: em_texto("    add rcx, rdx\n");
    lea rdi, [rel str_661]
    call hu_em_texto
    ; L3918: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2110
    ; L3919: operar_elemento(op, te);
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rsi
    pop rdi
    call hu_operar_elemento
    jmp .L2109
.L2110:
.L2109:
    ; L3920: em_guarda_en_rcx(te);
    mov rdi, r14
    call hu_em_guarda_en_rcx
.Lret_2064:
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
    ; L3924: variable bop: ent64 = operador_de(op);
    mov rdi, r12
    call hu_operador_de
    mov r14, rax
    ; L3925: em_carga(te);
    mov rdi, r13
    call hu_em_carga
    ; L3926: em_texto("[rcx]\n");
    lea rdi, [rel str_662]
    call hu_em_texto
    ; L3927: si es_flotante(te) == 1:
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    jne .L2113
    ; L3928: si bop == 69:
    cmp r14, 69
    jne .L2115
    ; L3929: em_con_sufijo("    add", te);
    lea rax, [rel str_663]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2114
.L2115:
    cmp r14, 70
    jne .L2116
    ; L3931: em_con_sufijo("    sub", te);
    lea rax, [rel str_664]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2114
.L2116:
    cmp r14, 71
    jne .L2117
    ; L3933: em_con_sufijo("    mul", te);
    lea rax, [rel str_665]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2114
.L2117:
    ; L3935: em_con_sufijo("    div", te);
    lea rax, [rel str_666]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2114:
    ; L3936: em_texto("xmm0, xmm1\n");
    lea rdi, [rel str_667]
    call hu_em_texto
    ; L3937: retornar;
    jmp .Lret_2111
.L2113:
    ; L3938: em_texto("    push rcx\n    mov rcx, r8\n");
    lea rdi, [rel str_668]
    call hu_em_texto
    ; L3939: si bop == 72 || bop == 73:
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2120
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L2120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2119
    ; L3940: em_division(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L2118
.L2119:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2122
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L2122:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2121
    ; L3942: em_desplaza(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L3943: em_texto("cl\n");
    lea rdi, [rel str_669]
    call hu_em_texto
    jmp .L2118
.L2121:
    ; L3945: em_mnemonico(bop);
    mov rdi, r14
    call hu_em_mnemonico
    ; L3946: em_texto("rcx\n");
    lea rdi, [rel str_670]
    call hu_em_texto
.L2118:
    ; L3947: normalizar(te);
    mov rdi, r13
    call hu_normalizar
    ; L3948: em_texto("    pop rcx\n");
    lea rdi, [rel str_671]
    call hu_em_texto
.Lret_2111:
    pop r14
    pop r13
    pop r12
    ret

global hu_es_asignacion
hu_es_asignacion:
    push r12
    mov r12, rdi
    ; L3951: si t == 66 || t == 67 || t == 68:
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2126
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L2126:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2127
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L2127:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2125
    ; L3952: retornar 1;
    mov rax, 1
    jmp .Lret_2123
.L2125:
    ; L3953: si t >= 84 && t <= 91:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2130
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L2130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2129
    ; L3954: retornar 1;
    mov rax, 1
    jmp .Lret_2123
.L2129:
    ; L3955: retornar 0;
    mov rax, 0
.Lret_2123:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rdi
    ; L3959: si op == 67:
    cmp r12, 67
    jne .L2133
    ; L3960: retornar 69;
    mov rax, 69
    jmp .Lret_2131
.L2133:
    ; L3961: si op == 68:
    cmp r12, 68
    jne .L2135
    ; L3962: retornar 70;
    mov rax, 70
    jmp .Lret_2131
.L2135:
    ; L3963: si op >= 84 && op <= 86:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2138
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L2138:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2137
    ; L3964: retornar 71 + (op - 84);
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_2131
.L2137:
    ; L3965: si op >= 87 && op <= 89:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2141
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L2141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2140
    ; L3966: retornar 77 + (op - 87);
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_2131
.L2140:
    ; L3967: retornar 81 + (op - 90);
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
.Lret_2131:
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
    ; L3970: variable ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3971: variable len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3972: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r14, rax
    ; L3973: variable tipo: ent64 = 0;
    mov r15, 0
    ; L3974: variable es_arr: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3975: variable gi_a: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3976: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2144
    ; L3977: si loc_fija[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2146
    ; L3978: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_672]
    call hu_error_tok
    jmp .L2145
.L2146:
.L2145:
    ; L3979: tipo = loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3980: es_arr = loc_es_arr[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L2143
.L2144:
    ; L3982: gi_a = buscar_global(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_global
    mov qword [rbp - 16], rax
    ; L3983: si gi_a == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2148
    ; L3984: si buscar_cglob(ini, len) != -1:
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
    je .L2150
    ; L3985: error_tok("es una constante y no se puede cambiar:");
    lea rdi, [rel str_673]
    call hu_error_tok
    jmp .L2149
.L2150:
.L2149:
    ; L3986: error_tok("identificador no declarado");
    lea rdi, [rel str_674]
    call hu_error_tok
    jmp .L2147
.L2148:
.L2147:
    ; L3987: tipo = glob_tipo[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3988: es_arr = glob_es_arr[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L2143:
    ; L3989: si es_arr == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2152
    ; L3990: error_tok("no se puede asignar a un arreglo completo:");
    lea rdi, [rel str_675]
    call hu_error_tok
    jmp .L2151
.L2152:
.L2151:
    ; L3991: avanzar();
    call hu_avanzar
    ; L3992: variable op: ent64 = tt();
    call hu_tt
    mov [rbp - 24], rax
    ; L3993: avanzar();
    call hu_avanzar
    ; L3994: si tipo >= 100:
    cmp r15, 100
    jl .L2154
    ; L3995: si op != 66:
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L2156
    ; L3996: error_prev("las estructuras solo aceptan '='", ini, len);
    lea rax, [rel str_676]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2155
.L2156:
.L2155:
    ; L3997: parse_init_estructura(tipo - 100, li, gi_a);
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
    ; L3998: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L3999: retornar;
    jmp .Lret_2142
.L2154:
    ; L4000: si es_flotante(tipo) == 1:
    mov rdi, r15
    call hu_es_flotante
    cmp rax, 1
    jne .L2158
    ; L4001: asignar_flotante(ini, len, op, tipo);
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
    jmp .L2157
.L2158:
    ; L4003: asignar_entero(ini, len, op, tipo);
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
.L2157:
.Lret_2142:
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
    ; L4007: si op == 66:
    cmp r14, 66
    jne .L2161
    ; L4008: em_texto("    mov ");
    lea rdi, [rel str_677]
    call hu_em_texto
    jmp .L2160
.L2161:
    cmp r14, 67
    jne .L2162
    ; L4010: em_texto("    add ");
    lea rdi, [rel str_678]
    call hu_em_texto
    jmp .L2160
.L2162:
    cmp r14, 68
    jne .L2163
    ; L4012: em_texto("    sub ");
    lea rdi, [rel str_679]
    call hu_em_texto
    jmp .L2160
.L2163:
    cmp r14, 87
    jne .L2164
    ; L4014: em_texto("    and ");
    lea rdi, [rel str_680]
    call hu_em_texto
    jmp .L2160
.L2164:
    cmp r14, 88
    jne .L2165
    ; L4016: em_texto("    or  ");
    lea rdi, [rel str_681]
    call hu_em_texto
    jmp .L2160
.L2165:
    ; L4018: em_texto("    xor ");
    lea rdi, [rel str_682]
    call hu_em_texto
.L2160:
    ; L4019: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L4020: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2167
    ; L4021: em_texto("qword ");
    lea rdi, [rel str_683]
    call hu_em_texto
    jmp .L2166
.L2167:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2168
    ; L4023: em_texto("qword ");
    lea rdi, [rel str_684]
    call hu_em_texto
    jmp .L2166
.L2168:
.L2166:
    ; L4024: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4025: em_texto(", ");
    lea rdi, [rel str_685]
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
    ; L4028: variable li: ent64 = buscar_local_idx(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_buscar_local_idx
    mov r15, rax
    ; L4029: variable en_reg: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4030: si li != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2171
    ; L4031: si loc_reg[li] > 0:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2173
    ; L4032: en_reg = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2172
.L2173:
.L2172:
    jmp .L2170
.L2171:
.L2170:
    ; L4033: si en_reg == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2175
    ; L4034: em_texto("    mov rax, ");
    lea rdi, [rel str_686]
    call hu_em_texto
    jmp .L2174
.L2175:
    ; L4036: em_carga(tipo);
    mov rdi, r14
    call hu_em_carga
.L2174:
    ; L4037: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4038: em_nl();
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
    ; L4042: variable directo: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4043: si (tipo == 0 || tipo == 9) && (op == 67 || op == 68 || (op >= 87 && op <= 89)):
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2179
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L2179:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2180
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2181
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L2181:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2182
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2183
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L2183:
    test rax, rax
    setne al
    movzx rax, al
.L2182:
    test rax, rax
    setne al
    movzx rax, al
.L2180:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2178
    ; L4044: directo = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2177
.L2178:
.L2177:
    ; L4045: si opt_activo == 1 && directo == 1 && tok_tipo[idx_tok] == 4 && tok_tipo[idx_tok + 1] == 51 && tok_v
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2186
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2186:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2187
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2187:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2188
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L2188:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2189
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2189:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2190
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2190:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2185
    ; L4046: em_sobre_destino(ini, len, op);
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
    ; L4047: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4048: em_nl();
    call hu_em_nl
    ; L4049: avanzar();
    call hu_avanzar
    ; L4050: avanzar();
    call hu_avanzar
    ; L4051: retornar;
    jmp .Lret_2176
.L2185:
    ; L4052: parse_expr();
    call hu_parse_expr
    ; L4053: si op != 66:
    cmp r14, 66
    je .L2192
    ; L4054: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L2191
.L2192:
.L2191:
    ; L4055: si op == 90 || op == 91:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2195
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L2195:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2194
    ; L4056: exigir_entero();
    call hu_exigir_entero
    jmp .L2193
.L2194:
    ; L4058: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
.L2193:
    ; L4059: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4060: si op == 66 || directo == 1:
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2198
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2198:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2197
    ; L4061: em_sobre_destino(ini, len, op);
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
    ; L4062: em_texto("rax\n");
    lea rdi, [rel str_687]
    call hu_em_texto
    ; L4063: retornar;
    jmp .Lret_2176
.L2197:
    ; L4064: variable bop: ent64 = operador_de(op);
    mov rdi, r14
    call hu_operador_de
    mov [rbp - 16], rax
    ; L4065: em_texto("    mov rcx, rax\n");
    lea rdi, [rel str_688]
    call hu_em_texto
    ; L4066: em_lee_destino(ini, len, tipo);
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
    ; L4067: si bop == 72 || bop == 73:
    mov rax, [rbp - 16]
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2201
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L2201:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2200
    ; L4068: em_division(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_division
    jmp .L2199
.L2200:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2203
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L2203:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2202
    ; L4070: em_desplaza(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_desplaza
    ; L4071: em_texto("cl\n");
    lea rdi, [rel str_689]
    call hu_em_texto
    jmp .L2199
.L2202:
    ; L4073: em_mnemonico(bop);
    mov rdi, [rbp - 16]
    call hu_em_mnemonico
    ; L4074: em_texto("rcx\n");
    lea rdi, [rel str_690]
    call hu_em_texto
.L2199:
    ; L4075: normalizar(tipo);
    mov rdi, r15
    call hu_normalizar
    ; L4076: em_sobre_destino(ini, len, 66);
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
    ; L4077: em_texto("rax\n");
    lea rdi, [rel str_691]
    call hu_em_texto
.Lret_2176:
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
    ; L4080: si op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, r14
    cmp rax, 66
    setne al
    movzx rax, al
    test rax, rax
    jz .L2207
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L2207:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2208
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L2208:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2209
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L2209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2210
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L2210:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2206
    ; L4081: error_prev("operador de asignación no válido para un real", ini, len);
    lea rax, [rel str_692]
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L2205
.L2206:
.L2205:
    ; L4082: parse_expr();
    call hu_parse_expr
    ; L4083: convertir_a(tipo);
    mov rdi, r15
    call hu_convertir_a
    ; L4084: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4085: si op == 67 || op == 84:
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2213
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L2213:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2212
    ; L4086: si op == 67:
    cmp r14, 67
    jne .L2215
    ; L4087: em_con_sufijo("    add", tipo);
    lea rax, [rel str_693]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2214
.L2215:
    ; L4089: em_con_sufijo("    mul", tipo);
    lea rax, [rel str_694]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2214:
    ; L4090: em_texto("xmm0, ");
    lea rdi, [rel str_695]
    call hu_em_texto
    ; L4091: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4092: em_nl();
    call hu_em_nl
    jmp .L2211
.L2212:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2217
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L2217:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2216
    ; L4094: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_696]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L4095: em_texto("xmm1, ");
    lea rdi, [rel str_697]
    call hu_em_texto
    ; L4096: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4097: em_nl();
    call hu_em_nl
    ; L4098: si op == 68:
    cmp r14, 68
    jne .L2219
    ; L4099: em_con_sufijo("    sub", tipo);
    lea rax, [rel str_698]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    jmp .L2218
.L2219:
    ; L4101: em_con_sufijo("    div", tipo);
    lea rax, [rel str_699]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
.L2218:
    ; L4102: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rdi, [rel str_700]
    call hu_em_texto
    jmp .L2211
.L2216:
.L2211:
    ; L4103: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_701]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_con_sufijo
    ; L4104: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_destino
    ; L4105: em_texto(", xmm0\n");
    lea rdi, [rel str_702]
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
    ; L4108: avanzar();
    call hu_avanzar
    ; L4109: si tt() != 51:
    call hu_tt
    cmp rax, 51
    je .L2222
    ; L4110: parse_expr();
    call hu_parse_expr
    ; L4111: convertir_a(fun_tipo);
    mov rdi, [rel glob_fun_tipo]
    call hu_convertir_a
    jmp .L2221
.L2222:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2223
    ; L4113: error_tok("esta función debe retornar un valor real");
    lea rdi, [rel str_703]
    call hu_error_tok
    jmp .L2221
.L2223:
.L2221:
    ; L4114: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4115: si num_dif > 0:
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L2225
    ; L4116: diferidos_al_retornar();
    call hu_diferidos_al_retornar
    jmp .L2224
.L2225:
.L2224:
    ; L4117: em_texto("    jmp .Lret_");
    lea rdi, [rel str_704]
    call hu_em_texto
    ; L4118: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L4119: em_nl();
    call hu_em_nl
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    ; L4123: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2228
    ; L4124: em_texto("    sub rsp, 16\n    movsd [rsp], xmm0\n");
    lea rdi, [rel str_705]
    call hu_em_texto
    jmp .L2227
.L2228:
    ; L4126: em_texto("    sub rsp, 16\n    mov [rsp], rax\n");
    lea rdi, [rel str_706]
    call hu_em_texto
.L2227:
    ; L4127: emitir_diferidos(0);
    mov rdi, 0
    call hu_emitir_diferidos
    ; L4128: si es_flotante(fun_tipo) == 1:
    mov rdi, [rel glob_fun_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L2230
    ; L4129: em_texto("    movsd xmm0, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_707]
    call hu_em_texto
    jmp .L2229
.L2230:
    ; L4131: em_texto("    mov rax, [rsp]\n    add rsp, 16\n");
    lea rdi, [rel str_708]
    call hu_em_texto
.L2229:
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
    ; L4134: si pos < 0 || fuente_src[0] == '\0':
    mov rax, r12
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L2234
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2234:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2233
    ; L4135: retornar;
    jmp .Lret_2231
.L2233:
    ; L4136: variable ln: ent64 = linea_de(pos);
    mov rdi, r12
    call hu_linea_de
    mov r13, rax
    ; L4137: si ln == ult_linea_asm:
    push rax
    mov rax, [rel glob_ult_linea_asm]
    pop rcx
    cmp rcx, rax
    jne .L2236
    ; L4138: retornar;
    jmp .Lret_2231
.L2236:
    ; L4139: ult_linea_asm = ln;
    mov rax, r13
    mov qword [rel glob_ult_linea_asm], rax
    ; L4140: variable l_ini: ent64 = pos;
    mov rax, r12
    mov r14, rax
    ; L4141: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L2237:
    mov rax, r14
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2239
    mov rax, r14
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2239:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2238
    ; L4142: l_ini -= 1;
    sub r14, 1
    jmp .L2237
.L2238:
    ; L4143: variable l_fin: ent64 = pos;
    mov rax, r12
    mov r15, rax
    ; L4144: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L2240:
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L2242
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2243
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L2243:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2241
    ; L4145: l_fin += 1;
    add r15, 1
    jmp .L2240
.L2241:
    ; L4146: mientras l_ini < l_fin && (fuente_src[l_ini] == ' ' || fuente_src[l_ini] == '\t'):
.L2244:
    mov rax, r14
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L2246
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2247
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
.L2247:
    test rax, rax
    setne al
    movzx rax, al
.L2246:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2245
    ; L4147: l_ini += 1;
    add r14, 1
    jmp .L2244
.L2245:
    ; L4148: si l_fin <= l_ini:
    cmp r15, r14
    jg .L2249
    ; L4149: retornar;
    jmp .Lret_2231
.L2249:
    ; L4150: variable l_len: ent64 = l_fin - l_ini;
    mov rax, r15
    sub rax, r14
    mov [rbp - 8], rax
    ; L4151: si l_len > 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jle .L2251
    ; L4152: l_len = 100;
    mov rax, 100
    mov qword [rbp - 8], rax
    jmp .L2250
.L2251:
.L2250:
    ; L4153: mientras l_len > 0 && fuente_src[l_ini + l_len - 1] == '\\':
.L2252:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2254
    mov rax, r14
    add rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L2254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2253
    ; L4154: l_len -= 1;
    sub qword [rbp - 8], 1
    jmp .L2252
.L2253:
    ; L4155: si l_len <= 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jg .L2256
    ; L4156: retornar;
    jmp .Lret_2231
.L2256:
    ; L4157: em_texto("    ; L");
    lea rdi, [rel str_709]
    call hu_em_texto
    ; L4158: em_ent(ln);
    mov rdi, r13
    call hu_em_ent
    ; L4159: em_texto(": ");
    lea rdi, [rel str_710]
    call hu_em_texto
    ; L4160: em_rango(l_ini, l_len);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    ; L4161: em_nl();
    call hu_em_nl
.Lret_2231:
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
    ; L4164: avanzar();
    call hu_avanzar
    ; L4165: parse_expr();
    call hu_parse_expr
    ; L4166: exigir_entero();
    call hu_exigir_entero
    ; L4167: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4168: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L4169: tp_tipo = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov qword [rel glob_tp_tipo], rax
    ; L4170: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L4171: si tp_tipo == 2 || tp_tipo == 12:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2260
    mov rax, [rel glob_tp_tipo]
    cmp rax, 12
    sete al
    movzx rax, al
.L2260:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2259
    ; L4172: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    jmp .L2258
.L2259:
.L2258:
    ; L4173: variable tmp_off: ent64 = agregar_local_tam(0, 0, 8, 2);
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
    ; L4174: variable l_fin: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r13, rax
    ; L4175: em_texto("    mov [rbp - ");
    lea rdi, [rel str_711]
    call hu_em_texto
    ; L4176: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L4177: em_texto("], rax\n");
    lea rdi, [rel str_712]
    call hu_em_texto
    ; L4178: mientras tt() != 2 && tt() != 0:
.L2261:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2263
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2262
    ; L4179: si tt() == 98:
    call hu_tt
    cmp rax, 98
    jne .L2265
    ; L4180: avanzar();
    call hu_avanzar
    ; L4181: variable l_cuerpo: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r14, rax
    ; L4182: variable l_sig: ent64 = nueva_etq();
    call hu_nueva_etq
    mov r15, rax
    ; L4183: variable mas: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L4184: mientras mas == 1:
.L2266:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2267
    ; L4185: parse_expr();
    call hu_parse_expr
    ; L4186: exigir_entero();
    call hu_exigir_entero
    ; L4187: em_texto("    mov rcx, [rbp - ");
    lea rdi, [rel str_713]
    call hu_em_texto
    ; L4188: em_ent(tmp_off);
    mov rdi, r12
    call hu_em_ent
    ; L4189: em_texto("]\n    cmp rcx, rax\n    je .L");
    lea rdi, [rel str_714]
    call hu_em_texto
    ; L4190: em_ent(l_cuerpo);
    mov rdi, r14
    call hu_em_ent
    ; L4191: em_nl();
    call hu_em_nl
    ; L4192: si tt() == 58:
    call hu_tt
    cmp rax, 58
    jne .L2269
    ; L4193: avanzar();
    call hu_avanzar
    jmp .L2268
.L2269:
    ; L4195: mas = 0;
    mov rax, 0
    mov qword [rbp - 8], rax
.L2268:
    jmp .L2266
.L2267:
    ; L4196: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4197: em_salto("    jmp", l_sig);
    lea rax, [rel str_715]
    push rax
    mov rax, r15
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    ; L4198: em_etiqueta(l_cuerpo);
    mov rdi, r14
    call hu_em_etiqueta
    ; L4199: parse_bloque();
    call hu_parse_bloque
    ; L4200: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2271
    ; L4201: em_salto("    jmp", l_fin);
    lea rax, [rel str_716]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2270
.L2271:
.L2270:
    ; L4202: em_etiqueta(l_sig);
    mov rdi, r15
    call hu_em_etiqueta
    jmp .L2264
.L2265:
    call hu_tt
    cmp rax, 99
    jne .L2272
    ; L4204: avanzar();
    call hu_avanzar
    ; L4205: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4206: parse_bloque();
    call hu_parse_bloque
    ; L4207: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L2274
    ; L4208: em_salto("    jmp", l_fin);
    lea rax, [rel str_717]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_em_salto
    jmp .L2273
.L2274:
.L2273:
    jmp .L2264
.L2272:
    ; L4210: error_tok("se esperaba 'caso' o 'defecto' dentro de 'segun'");
    lea rdi, [rel str_718]
    call hu_error_tok
.L2264:
    jmp .L2261
.L2262:
    ; L4211: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L4212: em_etiqueta(l_fin);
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
    ; L4215: em_comentario_linea(tok_ini[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_comentario_linea
    ; L4216: variable t: ent64 = tt();
    call hu_tt
    mov r12, rax
    ; L4217: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L4218: si t == 97:
    cmp r12, 97
    jne .L2277
    ; L4219: parse_segun();
    call hu_parse_segun
    ; L4220: retornar;
    jmp .Lret_2275
.L2277:
    ; L4221: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2280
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
    lea rax, [rel str_719]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2280:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2279
    ; L4222: parse_al_salir();
    call hu_parse_al_salir
    ; L4223: retornar;
    jmp .Lret_2275
.L2279:
    ; L4224: si t == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2283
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
.L2283:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2282
    ; L4225: si buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]) == -1 && buscar_global(tok_ini[idx_tok], tok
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
    jz .L2286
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
.L2286:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2285
    ; L4226: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_720]
    call hu_error_tok
    jmp .L2284
.L2285:
.L2284:
    jmp .L2281
.L2282:
.L2281:
    ; L4227: si t == 12 || t == 13:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2289
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2289:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2288
    ; L4228: parse_declaracion();
    call hu_parse_declaracion
    ; L4229: retornar;
    jmp .Lret_2275
.L2288:
    ; L4230: si t == 18:
    cmp r12, 18
    jne .L2291
    ; L4231: parse_si();
    call hu_parse_si
    ; L4232: retornar;
    jmp .Lret_2275
.L2291:
    ; L4233: si t == 21:
    cmp r12, 21
    jne .L2293
    ; L4234: parse_mientras();
    call hu_parse_mientras
    ; L4235: retornar;
    jmp .Lret_2275
.L2293:
    ; L4236: si t == 38:
    cmp r12, 38
    jne .L2295
    ; L4237: parse_para();
    call hu_parse_para
    ; L4238: retornar;
    jmp .Lret_2275
.L2295:
    ; L4239: si t == 22 || t == 23:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2298
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2297
    ; L4240: si prof_bucle == 0:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2300
    ; L4241: si t == 22:
    cmp r12, 22
    jne .L2302
    ; L4242: error_tok("'romper' fuera de un ciclo");
    lea rdi, [rel str_721]
    call hu_error_tok
    jmp .L2301
.L2302:
.L2301:
    ; L4243: error_tok("'continuar' fuera de un ciclo");
    lea rdi, [rel str_722]
    call hu_error_tok
    jmp .L2299
.L2300:
.L2299:
    ; L4244: avanzar();
    call hu_avanzar
    ; L4245: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L4246: emitir_diferidos(bucle_dif[prof_bucle - 1]);
    mov rax, [rel glob_prof_bucle]
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_bucle_dif]
    add rcx, rax
    mov rdi, [rcx]
    call hu_emitir_diferidos
    ; L4247: si t == 22:
    cmp r12, 22
    jne .L2304
    ; L4248: em_salto("    jmp", bucle_fin[prof_bucle - 1]);
    lea rax, [rel str_723]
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
    jmp .L2303
.L2304:
    ; L4250: em_salto("    jmp", bucle_ini[prof_bucle - 1]);
    lea rax, [rel str_724]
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
.L2303:
    ; L4251: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4252: retornar;
    jmp .Lret_2275
.L2297:
    ; L4253: si t == 24:
    cmp r12, 24
    jne .L2306
    ; L4254: parse_retorno();
    call hu_parse_retorno
    ; L4255: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L4256: retornar;
    jmp .Lret_2275
.L2306:
    ; L4257: si t == 3 && tt_sig() == 54:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2309
    call hu_tt_sig
    cmp rax, 54
    sete al
    movzx rax, al
.L2309:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2308
    ; L4258: parse_asigna_elemento();
    call hu_parse_asigna_elemento
    ; L4259: retornar;
    jmp .Lret_2275
.L2308:
    ; L4260: si t == 3 && tt_sig() == 59 && tok_tipo[idx_tok + 2] == 3 && (es_asignacion(tok_tipo[idx_tok + 3]) =
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2312
    call hu_tt_sig
    cmp rax, 59
    sete al
    movzx rax, al
.L2312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2313
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2313:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2314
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
    jnz .L2315
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2315:
    test rax, rax
    setne al
    movzx rax, al
.L2314:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2311
    ; L4261: parse_asigna_campo();
    call hu_parse_asigna_campo
    ; L4262: retornar;
    jmp .Lret_2275
.L2311:
    ; L4263: si t == 3 && es_asignacion(tt_sig()) == 1:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2318
    call hu_tt_sig
    mov rdi, rax
    call hu_es_asignacion
    cmp rax, 1
    sete al
    movzx rax, al
.L2318:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2317
    ; L4264: parse_asignacion();
    call hu_parse_asignacion
    ; L4265: retornar;
    jmp .Lret_2275
.L2317:
    ; L4266: parse_expr();
    call hu_parse_expr
    ; L4267: esperar(51);
    mov rdi, 51
    call hu_esperar
.Lret_2275:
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
    ; L4271: num_dir = 0;
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    ; L4272: func_hace_call = 0;
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    ; L4273: variable bytes_pila: ent64 = 0;
    mov r14, 0
    ; L4274: variable n_regs_cand: ent64 = 0;
    mov r15, 0
    ; L4275: variable i: ent64 = pos_ini;
    mov rax, r12
    mov [rbp - 8], rax
    ; L4278: mientras i < pos_fin:
.L2320:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2321
    ; L4279: si tok_tipo[i] == 36 && tok_tipo[i + 1] == 52 && tok_tipo[i + 2] == 3:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2324
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2324:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2325
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2325:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2323
    ; L4280: si num_dir < 512:
    mov rax, [rel glob_num_dir]
    cmp rax, 512
    jge .L2327
    ; L4281: dir_ini[num_dir] = tok_ini[i + 2];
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
    ; L4282: dir_len[num_dir] = tok_len[i + 2];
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
    ; L4283: num_dir += 1;
    add qword [rel glob_num_dir], 1
    jmp .L2326
.L2327:
.L2326:
    jmp .L2322
.L2323:
.L2322:
    ; L4284: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2330
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2330:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2329
    ; L4285: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2328
.L2329:
.L2328:
    ; L4286: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 59:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2333
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2333:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2332
    ; L4287: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2331
.L2332:
.L2331:
    ; L4288: i += 1;
    add qword [rbp - 8], 1
    jmp .L2320
.L2321:
    ; L4292: i = pos_ini;
    mov rax, r12
    mov qword [rbp - 8], rax
    ; L4293: mientras i < pos_fin && tok_tipo[i] != 52:
.L2334:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2336
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2336:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2335
    ; L4294: i += 1;
    add qword [rbp - 8], 1
    jmp .L2334
.L2335:
    ; L4295: variable par_p1: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L4296: i += 1;
    add qword [rbp - 8], 1
    ; L4297: mientras i < pos_fin && par_p1 > 0:
.L2337:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2339
    mov rax, [rbp - 16]
    cmp rax, 0
    setg al
    movzx rax, al
.L2339:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2338
    ; L4298: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2341
    ; L4299: par_p1 += 1;
    add qword [rbp - 16], 1
    jmp .L2340
.L2341:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2342
    ; L4301: par_p1 -= 1;
    sub qword [rbp - 16], 1
    jmp .L2340
.L2342:
    mov rax, [rbp - 16]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2344
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2344:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2345
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2345:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2343
    ; L4303: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2347
    ; L4304: n_regs_cand += 1;
    add r15, 1
    jmp .L2346
.L2347:
    ; L4306: bytes_pila += 8;
    add r14, 8
.L2346:
    jmp .L2340
.L2343:
.L2340:
    ; L4307: i += 1;
    add qword [rbp - 8], 1
    jmp .L2337
.L2338:
    ; L4308: si tok_tipo[pos_ini + 1] == 52:
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2349
    ; L4309: mientras i < pos_fin && tok_tipo[i] != 52:
.L2350:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2352
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2352:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2351
    ; L4310: i += 1;
    add qword [rbp - 8], 1
    jmp .L2350
.L2351:
    ; L4311: variable par_p2: ent64 = 1;
    mov rax, 1
    mov [rbp - 24], rax
    ; L4312: i += 1;
    add qword [rbp - 8], 1
    ; L4313: mientras i < pos_fin && par_p2 > 0:
.L2353:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2355
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L2355:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2354
    ; L4314: si tok_tipo[i] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2357
    ; L4315: par_p2 += 1;
    add qword [rbp - 24], 1
    jmp .L2356
.L2357:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    jne .L2358
    ; L4317: par_p2 -= 1;
    sub qword [rbp - 24], 1
    jmp .L2356
.L2358:
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2360
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2361
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2361:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2359
    ; L4319: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2363
    ; L4320: n_regs_cand += 1;
    add r15, 1
    jmp .L2362
.L2363:
    ; L4322: bytes_pila += 8;
    add r14, 8
.L2362:
    jmp .L2356
.L2359:
.L2356:
    ; L4323: i += 1;
    add qword [rbp - 8], 1
    jmp .L2353
.L2354:
    jmp .L2348
.L2349:
.L2348:
    ; L4326: mientras i < pos_fin:
.L2364:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2365
    ; L4327: si tok_tipo[i] == 12 || tok_tipo[i] == 13:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2368
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2368:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2367
    ; L4328: variable j: ent64 = i + 3;
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 32], rax
    ; L4329: variable es_ptr: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4330: mientras j < pos_fin && tok_tipo[j] == 33:
.L2369:
    mov rax, [rbp - 32]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2371
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2371:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2370
    ; L4331: es_ptr = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4332: j += 1;
    add qword [rbp - 32], 1
    jmp .L2369
.L2370:
    ; L4333: variable el: ent64 = tipo_de_token(tok_tipo[j]);
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_token
    mov [rbp - 48], rax
    ; L4334: si el == -1 && tok_tipo[j] == 3:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2374
    mov rax, [rbp - 32]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2374:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2373
    ; L4335: variable se_idx: ent64 = buscar_estructura(tok_ini[j], tok_len[j]);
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
    ; L4336: si se_idx != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2376
    ; L4337: el = 100 + se_idx;
    mov rax, 100
    add rax, [rbp - 56]
    mov qword [rbp - 48], rax
    jmp .L2375
.L2376:
    ; L4339: variable ee_idx: ent64 = buscar_enum(tok_ini[j], tok_len[j]);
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
    ; L4340: si ee_idx != -1:
    mov rax, [rbp - 64]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2378
    ; L4341: el = enum_base[ee_idx];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2377
.L2378:
.L2377:
.L2375:
    jmp .L2372
.L2373:
.L2372:
    ; L4342: si es_ptr == 1:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2380
    ; L4343: el = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L2379
.L2380:
.L2379:
    ; L4344: si es_ptr == 0 && tok_tipo[j + 1] == 54:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2383
    mov rax, [rbp - 32]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2383:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2382
    ; L4345: variable cnt_arr: ent64 = tok_val[j + 2];
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4346: si tok_tipo[j + 2] == 3:
    mov rax, [rbp - 32]
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2385
    ; L4347: variable cg_a: ent64 = buscar_cglob(tok_ini[j + 2], tok_len[j + 2]);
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
    ; L4348: si cg_a != -1:
    mov rax, [rbp - 80]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2387
    ; L4349: cnt_arr = cglob_val[cg_a];
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 72], rax
    jmp .L2386
.L2387:
.L2386:
    jmp .L2384
.L2385:
.L2384:
    ; L4350: bytes_pila += redondear8(cnt_arr * tam_tipo(el));
    mov rax, [rbp - 72]
    push rax
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    pop rcx
    imul rax, rcx
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2381
.L2382:
    mov rax, [rbp - 40]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2389
    mov rax, [rbp - 48]
    cmp rax, 100
    setge al
    movzx rax, al
.L2389:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2388
    ; L4352: bytes_pila += redondear8(tam_tipo(el));
    mov rdi, [rbp - 48]
    call hu_tam_tipo
    mov rdi, rax
    call hu_redondear8
    add r14, rax
    jmp .L2381
.L2388:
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
    jne .L2390
    ; L4354: n_regs_cand += 1;
    add r15, 1
    jmp .L2381
.L2390:
    ; L4356: bytes_pila += 8;
    add r14, 8
.L2381:
    jmp .L2366
.L2367:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 97
    jne .L2391
    ; L4358: bytes_pila += 8;
    add r14, 8
    jmp .L2366
.L2391:
    mov rax, [rbp - 8]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2392
    ; L4360: si cabe_en_registro(i + 1, 0, n_regs_cand) == 1:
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
    jne .L2394
    ; L4361: n_regs_cand += 1;
    add r15, 1
    jmp .L2393
.L2394:
    ; L4363: bytes_pila += 8;
    add r14, 8
.L2393:
    ; L4364: si limite_es_constante(i, pos_fin) == 0:
    mov rax, [rbp - 8]
    push rax
    mov rax, r13
    push rax
    pop rsi
    pop rdi
    call hu_limite_es_constante
    cmp rax, 0
    jne .L2396
    ; L4365: si opt_activo == 1 && n_regs_cand < 4:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2399
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2399:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2398
    ; L4366: n_regs_cand += 1;
    add r15, 1
    jmp .L2397
.L2398:
    ; L4368: bytes_pila += 8;
    add r14, 8
.L2397:
    jmp .L2395
.L2396:
.L2395:
    jmp .L2366
.L2392:
.L2366:
    ; L4369: i += 1;
    add qword [rbp - 8], 1
    jmp .L2364
.L2365:
    ; L4371: est_regs_usados = n_regs_cand;
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    ; L4372: retornar bytes_pila;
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
    ; L4375: si b < 8:
    cmp r12, 8
    jge .L2402
    ; L4376: retornar 8;
    mov rax, 8
    jmp .Lret_2400
.L2402:
    ; L4377: retornar ((b + 7) / 8) * 8;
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
.Lret_2400:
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
    ; L4381: si opt_activo == 0 || usados >= 4 || es_flotante(tipo) == 1 || tipo >= 100:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2406
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2406:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2407
    mov rdi, r13
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L2407:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2408
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2408:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2405
    ; L4382: retornar 0;
    mov rax, 0
    jmp .Lret_2403
.L2405:
    ; L4383: si tiene_dir_tomado(tok_ini[p], tok_len[p]):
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
    jz .L2410
    ; L4384: retornar 0;
    mov rax, 0
    jmp .Lret_2403
.L2410:
    ; L4385: retornar 1;
    mov rax, 1
.Lret_2403:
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
    ; L4389: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2413
    ; L4390: retornar 0;
    mov rax, 0
    jmp .Lret_2411
.L2413:
    ; L4391: mientras p < pos_fin && tok_tipo[p] != 94 && tok_tipo[p] != 95:
.L2414:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2416
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2416:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2417
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2417:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2415
    ; L4392: p += 1;
    add r12, 1
    jmp .L2414
.L2415:
    ; L4393: si tok_tipo[p + 1] == 4 && tok_tipo[p + 2] == 50 && tok_val[p + 1] >= 0 && tok_val[p + 1] <= 2147483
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
    jz .L2420
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2420:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2421
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2421:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2422
    mov rax, r12
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2422:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2419
    ; L4394: retornar 1;
    mov rax, 1
    jmp .Lret_2411
.L2419:
    ; L4395: si tok_tipo[p + 1] == 3 && tok_tipo[p + 2] == 50:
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
    jz .L2425
    mov rax, r12
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2425:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2424
    ; L4396: variable cg_l: ent64 = buscar_cglob(tok_ini[p + 1], tok_len[p + 1]);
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
    ; L4397: si cg_l != -1 && cglob_val[cg_l] >= 0 && cglob_val[cg_l] <= 2147483647:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2428
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2428:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2429
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2427
    ; L4398: retornar 1;
    mov rax, 1
    jmp .Lret_2411
.L2427:
    jmp .L2423
.L2424:
.L2423:
    ; L4399: retornar 0;
    mov rax, 0
.Lret_2411:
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
    ; L4402: variable i: ent64 = 0;
    mov r15, 0
    ; L4403: mientras pref[i] != '\0':
.L2431:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2432
    ; L4404: si i >= len || buf_ir[ini + i] != pref[i]:
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2435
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
.L2435:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2434
    ; L4405: retornar falso;
    xor rax, rax
    jmp .Lret_2430
.L2434:
    ; L4406: i += 1;
    add r15, 1
    jmp .L2431
.L2432:
    ; L4407: retornar verdadero;
    mov rax, 1
.Lret_2430:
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
    ; L4410: variable i: ent64 = 0;
    mov r15, 0
    ; L4411: mientras i < len:
.L2437:
    cmp r15, r13
    jge .L2438
    ; L4412: si s[i] == '\0' || buf_ir[ini + i] != s[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2441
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
.L2441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2440
    ; L4413: retornar falso;
    xor rax, rax
    jmp .Lret_2436
.L2440:
    ; L4414: i += 1;
    add r15, 1
    jmp .L2437
.L2438:
    ; L4415: retornar s[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2436:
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
    ; L4418: variable v: ent64 = 0;
    mov r15, 0
    ; L4419: variable i: ent64 = off;
    mov rax, r14
    mov [rbp - 8], rax
    ; L4420: mientras i < len && buf_ir[ini + i] >= '0' && buf_ir[ini + i] <= '9':
.L2443:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2445
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2445:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2446
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2446:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2444
    ; L4421: v = v * 10 + (ent64(buf_ir[ini + i]) - 48);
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
    ; L4422: i += 1;
    add qword [rbp - 8], 1
    jmp .L2443
.L2444:
    ; L4423: retornar v;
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
    ; L4426: variable i: ent64 = 0;
    mov r14, 0
    ; L4427: mientras (i + 1) < len:
.L2448:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2449
    ; L4428: si buf_ir[ini + i] == '.' && buf_ir[ini + i + 1] == 'L':
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2452
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2452:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2451
    ; L4429: si (i + 6) < len && buf_ir[ini + i + 2] == 'r' && buf_ir[ini + i + 3] == 'e' && buf_ir[ini + i + 4] 
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2455
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2456
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2457
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2457:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2458
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2458:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2454
    ; L4430: retornar -ir_parse_num(ini, len, i + 6);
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
    jmp .Lret_2447
.L2454:
    ; L4431: si buf_ir[ini + i + 2] >= '0' && buf_ir[ini + i + 2] <= '9':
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
    jz .L2461
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2461:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2460
    ; L4432: retornar ir_parse_num(ini, len, i + 2);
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
    jmp .Lret_2447
.L2460:
    jmp .L2450
.L2451:
.L2450:
    ; L4433: i += 1;
    add r14, 1
    jmp .L2448
.L2449:
    ; L4434: retornar 0;
    mov rax, 0
.Lret_2447:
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
    ; L4437: variable fn_len: ent64 = pos_asm - fn_ini;
    mov rax, [rel glob_pos_asm]
    sub rax, r12
    mov r13, rax
    ; L4438: si fn_len <= 0 || fn_len >= 2097140 || (opt_activo == 0 && ver_ir == 0):
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2465
    mov rax, r13
    cmp rax, 2097140
    setge al
    movzx rax, al
.L2465:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2466
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2467
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2467:
    test rax, rax
    setne al
    movzx rax, al
.L2466:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2464
    ; L4439: retornar;
    jmp .Lret_2462
.L2464:
    ; L4440: variable k: ent64 = 0;
    mov r14, 0
    ; L4441: mientras k < fn_len:
.L2468:
    cmp r14, r13
    jge .L2469
    ; L4442: buf_ir[k] = buf_asm[fn_ini + k];
    mov rax, r14
    push rax
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_buf_asm]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_ir]
    add rcx, rdx
    mov [rcx], al
    ; L4443: k += 1;
    add r14, 1
    jmp .L2468
.L2469:
    ; L4444: num_ir = 0;
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    ; L4445: variable pos: ent64 = 0;
    mov r15, 0
    ; L4446: mientras pos < fn_len:
.L2470:
    cmp r15, r13
    jge .L2471
    ; L4447: variable l_ini: ent64 = pos;
    mov rax, r15
    mov [rbp - 8], rax
    ; L4448: mientras pos < fn_len && buf_ir[pos] != '\n':
.L2472:
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2474
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2474:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2473
    ; L4449: pos += 1;
    add r15, 1
    jmp .L2472
.L2473:
    ; L4450: variable l_len: ent64 = pos - l_ini;
    mov rax, r15
    sub rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L4451: si pos < fn_len && buf_ir[pos] == '\n':
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2477
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2477:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2476
    ; L4452: pos += 1;
    add r15, 1
    jmp .L2475
.L2476:
.L2475:
    ; L4453: si l_len > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2479
    ; L4454: si num_ir >= 32760:
    mov rax, [rel glob_num_ir]
    cmp rax, 32760
    jl .L2481
    ; L4455: retornar;
    jmp .Lret_2462
.L2481:
    ; L4456: variable op: ent64 = 5;
    mov rax, 5
    mov [rbp - 24], rax
    ; L4457: variable etq: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L4458: si ir_es_prefijo(l_ini, l_len, ";") || ir_es_prefijo(l_ini, l_len, "    ;"):
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_725]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2484
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_726]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2484:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2483
    ; L4459: op = 7;
    mov rax, 7
    mov qword [rbp - 24], rax
    jmp .L2482
.L2483:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_727]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2486
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2486:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2485
    ; L4461: op = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L4462: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 32], rax
    jmp .L2482
.L2485:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_728]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2487
    ; L4464: op = 2;
    mov rax, 2
    mov qword [rbp - 24], rax
    ; L4465: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 32], rax
    jmp .L2482
.L2487:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_729]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jz .L2488
    ; L4467: etq = ir_etq_de_linea(l_ini, l_len);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rsi
    pop rdi
    call hu_ir_etq_de_linea
    mov qword [rbp - 32], rax
    ; L4468: si etq != 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    je .L2490
    ; L4469: op = 3;
    mov rax, 3
    mov qword [rbp - 24], rax
    jmp .L2489
.L2490:
.L2489:
    jmp .L2482
.L2488:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_730]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jz .L2491
    ; L4471: op = 4;
    mov rax, 4
    mov qword [rbp - 24], rax
    jmp .L2482
.L2491:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_731]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2493
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2493:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2492
    ; L4473: op = 6;
    mov rax, 6
    mov qword [rbp - 24], rax
    jmp .L2482
.L2492:
.L2482:
    ; L4474: ir_op[num_ir] = op;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4475: ir_ini[num_ir] = l_ini;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4476: ir_len[num_ir] = l_len;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4477: ir_etq[num_ir] = etq;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4478: ir_vivo[num_ir] = 1;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4479: num_ir += 1;
    add qword [rel glob_num_ir], 1
    jmp .L2478
.L2479:
.L2478:
    jmp .L2470
.L2471:
    ; L4481: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2495
    ; L4482: variable cambio: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L4483: mientras cambio == 1:
.L2496:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2497
    ; L4484: cambio = 0;
    mov rax, 0
    mov qword [rbp - 40], rax
    ; L4486: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4487: mientras i < num_ir:
.L2498:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2499
    ; L4488: si ir_vivo[i] == 1 && ir_op[i] == 2:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2502
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2502:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2501
    ; L4489: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 56], rax
    ; L4490: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2503:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2505
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2506
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2506:
    test rax, rax
    setne al
    movzx rax, al
.L2505:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2504
    ; L4491: j += 1;
    add qword [rbp - 56], 1
    jmp .L2503
.L2504:
    ; L4492: si j < num_ir && ir_op[j] == 1 && ir_etq[j] == ir_etq[i]:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2509
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2509:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2510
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
.L2510:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2508
    ; L4493: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4494: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2507
.L2508:
.L2507:
    jmp .L2500
.L2501:
.L2500:
    ; L4495: i += 1;
    add qword [rbp - 48], 1
    jmp .L2498
.L2499:
    ; L4497: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4498: mientras i < num_ir:
.L2511:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2512
    ; L4499: si ir_vivo[i] == 1 && (ir_op[i] == 2 || ir_op[i] == 4):
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2515
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2516
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2516:
    test rax, rax
    setne al
    movzx rax, al
.L2515:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2514
    ; L4500: variable d: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 64], rax
    ; L4501: mientras d < num_ir:
.L2517:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2518
    ; L4502: si ir_vivo[d] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2520
    ; L4503: si ir_op[d] == 1 || ir_op[d] == 6:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2523
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2523:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2522
    ; L4504: romper;
    jmp .L2518
.L2522:
    ; L4505: ir_vivo[d] = 0;
    mov rax, [rbp - 64]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4506: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2519
.L2520:
.L2519:
    ; L4507: d += 1;
    add qword [rbp - 64], 1
    jmp .L2517
.L2518:
    jmp .L2513
.L2514:
.L2513:
    ; L4508: i += 1;
    add qword [rbp - 48], 1
    jmp .L2511
.L2512:
    ; L4510: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4511: mientras i < num_ir:
.L2524:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2525
    ; L4512: si ir_vivo[i] == 1 && ir_op[i] == 1:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2528
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2528:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2527
    ; L4513: variable usada: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L4514: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4515: mientras r < num_ir:
.L2529:
    mov rax, [rbp - 80]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2530
    ; L4516: si ir_vivo[r] == 1 && (ir_op[r] == 2 || ir_op[r] == 3) && ir_etq[r] == ir_etq[i]:
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2533
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2534
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2534:
    test rax, rax
    setne al
    movzx rax, al
.L2533:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2535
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
.L2535:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2532
    ; L4517: usada = 1;
    mov rax, 1
    mov qword [rbp - 72], rax
    ; L4518: romper;
    jmp .L2530
.L2532:
    ; L4519: r += 1;
    add qword [rbp - 80], 1
    jmp .L2529
.L2530:
    ; L4520: si usada == 0:
    mov rax, [rbp - 72]
    cmp rax, 0
    jne .L2537
    ; L4521: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4522: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2536
.L2537:
.L2536:
    jmp .L2526
.L2527:
.L2526:
    ; L4523: i += 1;
    add qword [rbp - 48], 1
    jmp .L2524
.L2525:
    ; L4525: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4526: mientras i < num_ir:
.L2538:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2539
    ; L4527: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2542
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2542:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2541
    ; L4528: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 88], rax
    ; L4529: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2543:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2545
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2546
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2546:
    test rax, rax
    setne al
    movzx rax, al
.L2545:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2544
    ; L4530: j += 1;
    add qword [rbp - 88], 1
    jmp .L2543
.L2544:
    ; L4531: si j < num_ir && ir_op[j] == 5:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2549
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2549:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2548
    ; L4532: variable li: ent64 = ir_ini[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L4533: variable ll: ent64 = ir_len[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4534: variable ji: ent64 = ir_ini[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4535: variable jl: ent64 = ir_len[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L4537: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov rax, r1") && ir_es_prefijo(ji, jl, "    mo
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2552
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2552:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2553
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_732]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2553:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2554
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_733]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2554:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2551
    ; L4538: si buf_ir[li + 15] == buf_ir[ji + 10] && buf_ir[ji + 11] == ',' && buf_ir[ji + 13] == 'r' && buf_ir[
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
    jz .L2557
    mov rax, [rbp - 112]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2558
    mov rax, [rbp - 112]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2558:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2559
    mov rax, [rbp - 112]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2559:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2560
    mov rax, [rbp - 112]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2560:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2556
    ; L4539: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4540: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4541: i += 1;
    add qword [rbp - 48], 1
    ; L4542: continuar;
    jmp .L2538
.L2556:
    jmp .L2550
.L2551:
.L2550:
    ; L4544: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov r1") && ir_es_prefijo(ji, jl, "    mov rax
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2563
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2563:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2564
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_734]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2564:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2565
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_735]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2565:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2562
    ; L4545: si buf_ir[li + 10] == buf_ir[ji + 15] && buf_ir[li + 11] == ',' && buf_ir[li + 13] == 'r' && buf_ir[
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
    jz .L2568
    mov rax, [rbp - 96]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2568:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2569
    mov rax, [rbp - 96]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2569:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2570
    mov rax, [rbp - 96]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2570:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2571
    mov rax, [rbp - 96]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2571:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2567
    ; L4546: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4547: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4548: i += 1;
    add qword [rbp - 48], 1
    ; L4549: continuar;
    jmp .L2538
.L2567:
    jmp .L2561
.L2562:
.L2561:
    ; L4551: si (ir_igual(ji, jl, "    mov rdi, rax") || ir_igual(ji, jl, "    mov rcx, rax")) && (ir_es_prefijo(
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_736]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
    test rax, rax
    jnz .L2574
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_737]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_igual
.L2574:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2575
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_738]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
    test rax, rax
    jnz .L2576
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_739]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2576:
    test rax, rax
    setne al
    movzx rax, al
.L2575:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2573
    ; L4552: variable c: ent64 = j + 1;
    mov rax, [rbp - 88]
    add rax, 1
    mov [rbp - 128], rax
    ; L4553: mientras c < num_ir && (ir_vivo[c] == 0 || ir_op[c] == 7):
.L2577:
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2579
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2580
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2580:
    test rax, rax
    setne al
    movzx rax, al
.L2579:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2578
    ; L4554: c += 1;
    add qword [rbp - 128], 1
    jmp .L2577
.L2578:
    ; L4555: si c < num_ir && ir_op[c] == 5 && ir_es_prefijo(ir_ini[c], ir_len[c], "    call "):
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2583
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2583:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2584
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
    lea rax, [rel str_740]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_ir_es_prefijo
.L2584:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2582
    ; L4556: buf_ir[li + 8] = buf_ir[ji + 8];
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
    ; L4557: buf_ir[li + 9] = buf_ir[ji + 9];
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
    ; L4558: buf_ir[li + 10] = buf_ir[ji + 10];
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
    ; L4559: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4560: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2581
.L2582:
.L2581:
    jmp .L2572
.L2573:
.L2572:
    jmp .L2547
.L2548:
.L2547:
    jmp .L2540
.L2541:
.L2540:
    ; L4561: i += 1;
    add qword [rbp - 48], 1
    jmp .L2538
.L2539:
    jmp .L2496
.L2497:
    jmp .L2494
.L2495:
.L2494:
    ; L4563: si ver_ir == 1:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2586
    ; L4564: consola.escribir("; === IR ===\n");
    lea rdi, [rel str_741]
    call rt_consola_escribir
    ; L4565: variable vi: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4566: mientras vi < num_ir:
.L2587:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2588
    ; L4567: si ir_vivo[vi] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2590
    ; L4568: variable vo: ent64 = ir_op[vi];
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L4569: si vo == 6:
    mov rax, [rbp - 144]
    cmp rax, 6
    jne .L2592
    ; L4570: consola.escribir("[HDR] ");
    lea rdi, [rel str_742]
    call rt_consola_escribir
    jmp .L2591
.L2592:
    mov rax, [rbp - 144]
    cmp rax, 1
    jne .L2593
    ; L4572: consola.escribir("[LAB] ");
    lea rdi, [rel str_743]
    call rt_consola_escribir
    jmp .L2591
.L2593:
    mov rax, [rbp - 144]
    cmp rax, 2
    jne .L2594
    ; L4574: consola.escribir("[JMP] ");
    lea rdi, [rel str_744]
    call rt_consola_escribir
    jmp .L2591
.L2594:
    mov rax, [rbp - 144]
    cmp rax, 3
    jne .L2595
    ; L4576: consola.escribir("[JCC] ");
    lea rdi, [rel str_745]
    call rt_consola_escribir
    jmp .L2591
.L2595:
    mov rax, [rbp - 144]
    cmp rax, 4
    jne .L2596
    ; L4578: consola.escribir("[RET] ");
    lea rdi, [rel str_746]
    call rt_consola_escribir
    jmp .L2591
.L2596:
    mov rax, [rbp - 144]
    cmp rax, 7
    jne .L2597
    ; L4580: consola.escribir("[COM] ");
    lea rdi, [rel str_747]
    call rt_consola_escribir
    jmp .L2591
.L2597:
    ; L4582: consola.escribir("[INS] ");
    lea rdi, [rel str_748]
    call rt_consola_escribir
.L2591:
    ; L4583: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 152], rax
    ; L4584: mientras p < ir_len[vi] && p < 254:
.L2598:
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
    jz .L2600
    mov rax, [rbp - 152]
    cmp rax, 254
    setl al
    movzx rax, al
.L2600:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2599
    ; L4585: msg_buf[p] = buf_ir[ir_ini[vi] + p];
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
    ; L4586: p += 1;
    add qword [rbp - 152], 1
    jmp .L2598
.L2599:
    ; L4587: msg_buf[p] = '\0';
    mov rax, [rbp - 152]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4588: consola.escribir(dir(msg_buf));
    lea rdi, [rel glob_msg_buf]
    call rt_consola_escribir
    ; L4589: consola.escribir("\n");
    lea rdi, [rel str_749]
    call rt_consola_escribir
    jmp .L2589
.L2590:
.L2589:
    ; L4590: vi += 1;
    add qword [rbp - 136], 1
    jmp .L2587
.L2588:
    jmp .L2585
.L2586:
.L2585:
    ; L4592: pos_asm = fn_ini;
    mov rax, r12
    mov qword [rel glob_pos_asm], rax
    ; L4593: variable oi: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L4594: mientras oi < num_ir:
.L2601:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2602
    ; L4595: si ir_vivo[oi] == 1:
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2604
    ; L4596: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L4597: mientras p < ir_len[oi]:
.L2605:
    mov rax, [rbp - 168]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2606
    ; L4598: em_carac(buf_ir[ir_ini[oi] + p]);
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 168]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rdi, rax
    call hu_em_carac
    ; L4599: p += 1;
    add qword [rbp - 168], 1
    jmp .L2605
.L2606:
    ; L4600: em_nl();
    call hu_em_nl
    jmp .L2603
.L2604:
.L2603:
    ; L4601: oi += 1;
    add qword [rbp - 160], 1
    jmp .L2601
.L2602:
    ; L4602: em_nl();
    call hu_em_nl
.Lret_2462:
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
    ; L4605: variable fn_ini_asm: ent64 = pos_asm;
    mov rax, [rel glob_pos_asm]
    mov r13, rax
    ; L4606: cur_mod = func_mod[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4607: idx_tok = func_tok_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L4608: avanzar();
    call hu_avanzar
    ; L4609: variable rec_s: ent64 = func_rec_est[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L4610: variable f_ini: ent64 = func_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4611: variable f_len: ent64 = func_len[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4612: si rec_s == -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2609
    ; L4613: avanzar();
    call hu_avanzar
    jmp .L2608
.L2609:
.L2608:
    ; L4615: fun_tipo = func_rtipo[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    ; L4616: num_loc = 0;
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    ; L4617: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4618: tam_pila = 0;
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    ; L4619: regs_usados = 0;
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    ; L4620: ult_linea_asm = 0;
    mov rax, 0
    mov qword [rel glob_ult_linea_asm], rax
    ; L4621: func_etq = nueva_etq();
    call hu_nueva_etq
    mov qword [rel glob_func_etq], rax
    ; L4624: variable est_pila: ent64 = preescanear_funcion(func_tok_ini[f_idx], func_tok_fin[f_idx]);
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
    ; L4625: variable n_regs_pres: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4626: variable usa_rbp: ent64 = 1;
    mov rax, 1
    mov [rbp - 32], rax
    ; L4627: variable reg_max_f: ent64 = 6;
    mov rax, 6
    mov [rbp - 40], rax
    ; L4628: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2611
    ; L4629: reg_max_f = 4;
    mov rax, 4
    mov qword [rbp - 40], rax
    jmp .L2610
.L2611:
.L2610:
    ; L4630: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2613
    ; L4631: n_regs_pres = est_regs_usados;
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    ; L4632: si est_pila == 0 && func_npar[f_idx] <= reg_max_f:
    mov rax, [rbp - 16]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2616
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, [rbp - 40]
    setle al
    movzx rax, al
.L2616:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2615
    ; L4633: usa_rbp = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2614
.L2615:
.L2614:
    jmp .L2612
.L2613:
.L2612:
    ; L4636: variable total_pushes: ent64 = usa_rbp + n_regs_pres;
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 48], rax
    ; L4637: variable pila_sub: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4638: si est_pila > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2618
    ; L4639: pila_sub = ((est_pila + 15) / 16) * 16;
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
    ; L4640: si (total_pushes % 2) == 0:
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
    jne .L2620
    ; L4641: pila_sub += 8;
    add qword [rbp - 56], 8
    jmp .L2619
.L2620:
.L2619:
    jmp .L2617
.L2618:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2622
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
.L2622:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2621
    ; L4643: pila_sub = 8;
    mov rax, 8
    mov qword [rbp - 56], rax
    jmp .L2617
.L2621:
.L2617:
    ; L4645: em_texto("global ");
    lea rdi, [rel str_750]
    call hu_em_texto
    ; L4646: si rec_s >= 0:
    cmp r14, 0
    jl .L2624
    ; L4647: em_texto("hu_");
    lea rdi, [rel str_751]
    call hu_em_texto
    ; L4648: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4649: em_texto("__");
    lea rdi, [rel str_752]
    call hu_em_texto
    ; L4650: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2623
.L2624:
    ; L4652: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2623:
    ; L4653: em_nl();
    call hu_em_nl
    ; L4654: si rec_s >= 0:
    cmp r14, 0
    jl .L2626
    ; L4655: em_texto("hu_");
    lea rdi, [rel str_753]
    call hu_em_texto
    ; L4656: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4657: em_texto("__");
    lea rdi, [rel str_754]
    call hu_em_texto
    ; L4658: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rsi
    pop rdi
    call hu_em_rango
    jmp .L2625
.L2626:
    ; L4660: em_nombre_func(f_idx);
    mov rdi, r12
    call hu_em_nombre_func
.L2625:
    ; L4661: em_texto(":\n");
    lea rdi, [rel str_755]
    call hu_em_texto
    ; L4662: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2628
    ; L4663: em_texto("    push rbp\n");
    lea rdi, [rel str_756]
    call hu_em_texto
    jmp .L2627
.L2628:
.L2627:
    ; L4664: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2630
    ; L4665: em_texto("    push r12\n");
    lea rdi, [rel str_757]
    call hu_em_texto
    jmp .L2629
.L2630:
.L2629:
    ; L4666: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2632
    ; L4667: em_texto("    push r13\n");
    lea rdi, [rel str_758]
    call hu_em_texto
    jmp .L2631
.L2632:
.L2631:
    ; L4668: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2634
    ; L4669: em_texto("    push r14\n");
    lea rdi, [rel str_759]
    call hu_em_texto
    jmp .L2633
.L2634:
.L2633:
    ; L4670: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2636
    ; L4671: em_texto("    push r15\n");
    lea rdi, [rel str_760]
    call hu_em_texto
    jmp .L2635
.L2636:
.L2635:
    ; L4672: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2638
    ; L4673: em_texto("    mov rbp, rsp\n");
    lea rdi, [rel str_761]
    call hu_em_texto
    jmp .L2637
.L2638:
.L2637:
    ; L4674: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2640
    ; L4675: em_texto("    sub rsp, ");
    lea rdi, [rel str_762]
    call hu_em_texto
    ; L4676: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4677: em_nl();
    call hu_em_nl
    jmp .L2639
.L2640:
.L2639:
    ; L4679: variable p_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4680: si rec_s >= 0:
    cmp r14, 0
    jl .L2642
    ; L4681: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4682: esperar_nombre();
    call hu_esperar_nombre
    ; L4683: variable r_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4684: variable r_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L4685: avanzar();
    call hu_avanzar
    ; L4686: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4687: saltar_tipo();
    call hu_saltar_tipo
    ; L4688: variable r_off: ent64 = agregar_local_tam(r_ini, r_len, 8, 0);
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
    ; L4689: variable r_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 96], rax
    ; L4690: si loc_reg[r_loc_i] > 0:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2644
    ; L4691: em_texto("    mov ");
    lea rdi, [rel str_763]
    call hu_em_texto
    ; L4692: em_reg(loc_reg[r_loc_i]);
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4693: em_texto(", ");
    lea rdi, [rel str_764]
    call hu_em_texto
    jmp .L2643
.L2644:
    ; L4695: em_texto("    mov [rbp - ");
    lea rdi, [rel str_765]
    call hu_em_texto
    ; L4696: em_ent(r_off);
    mov rdi, [rbp - 88]
    call hu_em_ent
    ; L4697: em_texto("], ");
    lea rdi, [rel str_766]
    call hu_em_texto
.L2643:
    ; L4698: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2646
    ; L4699: em_texto("rcx\n");
    lea rdi, [rel str_767]
    call hu_em_texto
    jmp .L2645
.L2646:
    ; L4701: em_texto("rdi\n");
    lea rdi, [rel str_768]
    call hu_em_texto
.L2645:
    ; L4702: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4703: avanzar();
    call hu_avanzar
    ; L4704: p_idx = 1;
    mov rax, 1
    mov qword [rbp - 64], rax
    jmp .L2641
.L2642:
.L2641:
    ; L4706: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L4707: mientras tt() != 53 && tt() != 0:
.L2647:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2649
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2649:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2648
    ; L4708: esperar_nombre();
    call hu_esperar_nombre
    ; L4709: variable p_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4710: variable p_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4711: avanzar();
    call hu_avanzar
    ; L4712: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4713: saltar_tipo();
    call hu_saltar_tipo
    ; L4714: variable p_off: ent64 = agregar_local_tam(p_ini, p_len, 8, 0);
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
    ; L4715: variable p_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 128], rax
    ; L4716: si p_idx >= reg_max_f:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 40]
    jl .L2651
    ; L4717: variable off_arg: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4718: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2653
    ; L4719: off_arg = (6 + n_regs_pres + (p_idx - 4)) * 8;
    mov rax, 6
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 4
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
    jmp .L2652
.L2653:
    ; L4721: off_arg = (2 + n_regs_pres + (p_idx - 6)) * 8;
    mov rax, 2
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 6
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
.L2652:
    ; L4722: em_texto("    mov rax, [rbp + ");
    lea rdi, [rel str_769]
    call hu_em_texto
    ; L4723: em_ent(off_arg);
    mov rdi, [rbp - 136]
    call hu_em_ent
    ; L4724: em_texto("]\n");
    lea rdi, [rel str_770]
    call hu_em_texto
    ; L4725: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2655
    ; L4726: em_texto("    mov ");
    lea rdi, [rel str_771]
    call hu_em_texto
    ; L4727: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4728: em_texto(", rax\n");
    lea rdi, [rel str_772]
    call hu_em_texto
    jmp .L2654
.L2655:
    ; L4730: em_texto("    mov [rbp - ");
    lea rdi, [rel str_773]
    call hu_em_texto
    ; L4731: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4732: em_texto("], rax\n");
    lea rdi, [rel str_774]
    call hu_em_texto
.L2654:
    jmp .L2650
.L2651:
    ; L4734: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2657
    ; L4735: em_texto("    mov ");
    lea rdi, [rel str_775]
    call hu_em_texto
    ; L4736: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_reg
    ; L4737: em_texto(", ");
    lea rdi, [rel str_776]
    call hu_em_texto
    jmp .L2656
.L2657:
    ; L4739: em_texto("    mov [rbp - ");
    lea rdi, [rel str_777]
    call hu_em_texto
    ; L4740: em_ent(p_off);
    mov rdi, [rbp - 120]
    call hu_em_ent
    ; L4741: em_texto("], ");
    lea rdi, [rel str_778]
    call hu_em_texto
.L2656:
    ; L4742: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2659
    ; L4743: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2661
    ; L4744: em_texto("rcx\n");
    lea rdi, [rel str_779]
    call hu_em_texto
    jmp .L2660
.L2661:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2662
    ; L4746: em_texto("rdx\n");
    lea rdi, [rel str_780]
    call hu_em_texto
    jmp .L2660
.L2662:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2663
    ; L4748: em_texto("r8\n");
    lea rdi, [rel str_781]
    call hu_em_texto
    jmp .L2660
.L2663:
    ; L4750: em_texto("r9\n");
    lea rdi, [rel str_782]
    call hu_em_texto
.L2660:
    jmp .L2658
.L2659:
    ; L4752: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2665
    ; L4753: em_texto("rdi\n");
    lea rdi, [rel str_783]
    call hu_em_texto
    jmp .L2664
.L2665:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2666
    ; L4755: em_texto("rsi\n");
    lea rdi, [rel str_784]
    call hu_em_texto
    jmp .L2664
.L2666:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2667
    ; L4757: em_texto("rdx\n");
    lea rdi, [rel str_785]
    call hu_em_texto
    jmp .L2664
.L2667:
    mov rax, [rbp - 64]
    cmp rax, 3
    jne .L2668
    ; L4759: em_texto("rcx\n");
    lea rdi, [rel str_786]
    call hu_em_texto
    jmp .L2664
.L2668:
    mov rax, [rbp - 64]
    cmp rax, 4
    jne .L2669
    ; L4761: em_texto("r8\n");
    lea rdi, [rel str_787]
    call hu_em_texto
    jmp .L2664
.L2669:
    ; L4763: em_texto("r9\n");
    lea rdi, [rel str_788]
    call hu_em_texto
.L2664:
.L2658:
.L2650:
    ; L4764: p_idx += 1;
    add qword [rbp - 64], 1
    ; L4765: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L2671
    ; L4766: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L2670
.L2671:
.L2670:
    jmp .L2647
.L2648:
    ; L4767: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L4769: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L2673
    ; L4770: avanzar();
    call hu_avanzar
    ; L4771: saltar_tipo();
    call hu_saltar_tipo
    jmp .L2672
.L2673:
.L2672:
    ; L4772: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L4773: parse_bloque();
    call hu_parse_bloque
    ; L4775: em_texto(".Lret_");
    lea rdi, [rel str_789]
    call hu_em_texto
    ; L4776: em_ent(func_etq);
    mov rdi, [rel glob_func_etq]
    call hu_em_ent
    ; L4777: em_texto(":\n");
    lea rdi, [rel str_790]
    call hu_em_texto
    ; L4778: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2675
    ; L4779: em_texto("    add rsp, ");
    lea rdi, [rel str_791]
    call hu_em_texto
    ; L4780: em_ent(pila_sub);
    mov rdi, [rbp - 56]
    call hu_em_ent
    ; L4781: em_nl();
    call hu_em_nl
    jmp .L2674
.L2675:
.L2674:
    ; L4782: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2677
    ; L4783: em_texto("    pop r15\n");
    lea rdi, [rel str_792]
    call hu_em_texto
    jmp .L2676
.L2677:
.L2676:
    ; L4784: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2679
    ; L4785: em_texto("    pop r14\n");
    lea rdi, [rel str_793]
    call hu_em_texto
    jmp .L2678
.L2679:
.L2678:
    ; L4786: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2681
    ; L4787: em_texto("    pop r13\n");
    lea rdi, [rel str_794]
    call hu_em_texto
    jmp .L2680
.L2681:
.L2680:
    ; L4788: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2683
    ; L4789: em_texto("    pop r12\n");
    lea rdi, [rel str_795]
    call hu_em_texto
    jmp .L2682
.L2683:
.L2682:
    ; L4790: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2685
    ; L4791: em_texto("    pop rbp\n");
    lea rdi, [rel str_796]
    call hu_em_texto
    jmp .L2684
.L2685:
.L2684:
    ; L4792: em_texto("    ret\n\n");
    lea rdi, [rel str_797]
    call hu_em_texto
    ; L4793: optimizar_funcion_ir(fn_ini_asm);
    mov rdi, r13
    call hu_optimizar_funcion_ir
    ; L4794: cur_mod = 0;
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
    ; L4798: si usa_pot_ent == 1:
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2688
    ; L4799: em_texto("rt_mate_potencia_ent:\n    mov rdx, rax\n    mov rax, 1\n    test rcx, rcx\n    js .neg_pe
    lea rdi, [rel str_798]
    call hu_em_texto
    jmp .L2687
.L2688:
.L2687:
    ; L4800: si usa_pot == 1:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2690
    ; L4801: em_texto("rt_mate_potencia:\n    sub rsp, 40\n    xor ecx, ecx\n    xorpd xmm2, xmm2\n    ucomisd xm
    lea rdi, [rel str_799]
    call hu_em_texto
    jmp .L2689
.L2690:
.L2689:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    ; L4804: si (usa_mem & 9) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2693
    ; L4805: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2695
    ; L4806: em_texto("extern VirtualAlloc\nrt_mem_pide:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    s
    lea rdi, [rel str_800]
    call hu_em_texto
    jmp .L2694
.L2695:
    ; L4808: em_texto("rt_mem_pide:\n    push rdi\n    push rsi\n    mov rsi, rax\n    xor edi, edi\n    mov edx,
    lea rdi, [rel str_801]
    call hu_em_texto
.L2694:
    jmp .L2692
.L2693:
.L2692:
    ; L4809: si (usa_mem & 20) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2697
    ; L4810: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2699
    ; L4811: em_texto("extern VirtualFree\nrt_mem_suelta:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    
    lea rdi, [rel str_802]
    call hu_em_texto
    jmp .L2698
.L2699:
    ; L4813: em_texto("rt_mem_suelta:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov ea
    lea rdi, [rel str_803]
    call hu_em_texto
.L2698:
    jmp .L2696
.L2697:
.L2696:
    ; L4814: si (usa_mem & 1) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2701
    ; L4815: em_texto("rt_mem_creaarena:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_ca\n    add r
    lea rdi, [rel str_804]
    call hu_em_texto
    jmp .L2700
.L2701:
.L2700:
    ; L4816: si (usa_mem & 2) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2703
    ; L4817: em_texto("rt_mem_damebytes:\n    test rax, rax\n    jz .fin_db\n    mov rdx, [rax]\n    mov r8, [rax
    lea rdi, [rel str_805]
    call hu_em_texto
    jmp .L2702
.L2703:
.L2702:
    ; L4818: si (usa_mem & 4) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2705
    ; L4819: em_texto("rt_mem_terminaarena:\n    test rax, rax\n    jz .fin_ta\n    mov rcx, [rax + 8]\n    jmp r
    lea rdi, [rel str_806]
    call hu_em_texto
    jmp .L2704
.L2705:
.L2704:
    ; L4820: si (usa_mem & 8) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2707
    ; L4821: em_texto("rt_mem_damebloque:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_dq\n    add 
    lea rdi, [rel str_807]
    call hu_em_texto
    jmp .L2706
.L2707:
.L2706:
    ; L4822: si (usa_mem & 16) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2709
    ; L4823: em_texto("rt_mem_adiosbloque:\n    test rax, rax\n    jz .fin_ab\n    sub rax, 16\n    mov rcx, [rax
    lea rdi, [rel str_808]
    call hu_em_texto
    jmp .L2708
.L2709:
.L2708:
    ; L4824: si (usa_mem & 24) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2711
    ; L4825: em_texto("section .bss\n    alignb 8\n    rt_libres: resq 8\n    rt_trozo_pos: resq 1\n    rt_trozo_
    lea rdi, [rel str_809]
    call hu_em_texto
    jmp .L2710
.L2711:
.L2710:
    ; L4826: si (usa_mem & 32) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2713
    ; L4827: em_texto("rt_mem_copialoya:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov
    lea rdi, [rel str_810]
    call hu_em_texto
    jmp .L2712
.L2713:
.L2712:
    ; L4828: si (usa_mem & 64) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2715
    ; L4829: em_texto("rt_mem_llenaloya:\n    push rdi\n    mov rdi, rax\n    mov rax, rcx\n    mov rcx, rdx\n   
    lea rdi, [rel str_811]
    call hu_em_texto
    jmp .L2714
.L2715:
.L2714:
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
    ; L4832: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2718
    ; L4833: variable usa_win_out: ent64 = 0;
    mov r12, 0
    ; L4834: variable usa_win_in: ent64 = 0;
    mov r13, 0
    ; L4835: si usa_esc == 1 || usa_esc_ent == 1 || usa_esc_nat == 1 || usa_esc_real == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2721
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2722
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2722:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2723
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2723:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2720
    ; L4836: usa_win_out = 1;
    mov rax, 1
    mov r12, rax
    ; L4837: em_texto("extern SetConsoleOutputCP\n");
    lea rdi, [rel str_812]
    call hu_em_texto
    jmp .L2719
.L2720:
.L2719:
    ; L4838: si usa_llin == 1 || usa_lcar == 1 || usa_lent == 1 || usa_lreal == 1 || usa_tecla == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2726
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2727
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2727:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2728
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2728:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2729
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2729:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2725
    ; L4839: usa_win_in = 1;
    mov rax, 1
    mov r13, rax
    ; L4840: em_texto("extern SetConsoleCP\n");
    lea rdi, [rel str_813]
    call hu_em_texto
    jmp .L2724
.L2725:
.L2724:
    ; L4841: em_texto("global mainCRTStartup\nmainCRTStartup:\n    sub rsp, 40\n");
    lea rdi, [rel str_814]
    call hu_em_texto
    ; L4842: si usa_win_out == 1:
    cmp r12, 1
    jne .L2731
    ; L4843: em_texto("    mov ecx, 65001\n    call SetConsoleOutputCP\n");
    lea rdi, [rel str_815]
    call hu_em_texto
    jmp .L2730
.L2731:
.L2730:
    ; L4844: si usa_win_in == 1:
    cmp r13, 1
    jne .L2733
    ; L4845: em_texto("    mov ecx, 65001\n    call SetConsoleCP\n");
    lea rdi, [rel str_816]
    call hu_em_texto
    jmp .L2732
.L2733:
.L2732:
    ; L4846: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2735
    ; L4847: em_texto("    call rt_init_args_win\n");
    lea rdi, [rel str_817]
    call hu_em_texto
    jmp .L2734
.L2735:
.L2734:
    ; L4848: em_texto("    call hu_principal\n    mov ecx, eax\n    call ExitProcess\n\n");
    lea rdi, [rel str_818]
    call hu_em_texto
    jmp .L2717
.L2718:
    ; L4850: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2737
    ; L4851: em_texto("global _start\n_start:\n    mov rax, [rsp]\n    mov [rel rt_argc], rax\n    lea rax, [rsp 
    lea rdi, [rel str_819]
    call hu_em_texto
    ; L4852: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2739
    ; L4853: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_820]
    call hu_em_texto
    jmp .L2738
.L2739:
.L2738:
    ; L4854: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_821]
    call hu_em_texto
    jmp .L2736
.L2737:
    ; L4856: em_texto("global _start\n_start:\n    call hu_principal\n");
    lea rdi, [rel str_822]
    call hu_em_texto
    ; L4857: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2741
    ; L4858: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_823]
    call hu_em_texto
    jmp .L2740
.L2741:
.L2740:
    ; L4859: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_824]
    call hu_em_texto
.L2736:
.L2717:
    ; L4861: emitir_runtime_mate();
    call hu_emitir_runtime_mate
    ; L4862: emitir_runtime_memoria();
    call hu_emitir_runtime_memoria
    ; L4864: si usa_esc == 1 || usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2744
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2743
    ; L4865: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2746
    ; L4866: em_texto("rt_consola_escribir:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n 
    lea rdi, [rel str_825]
    call hu_em_texto
    jmp .L2745
.L2746:
    ; L4868: em_texto("rt_consola_escribir:\n    xor rdx, rdx\n.ll:\n    cmp byte [rdi + rdx], 0\n    je .el\n   
    lea rdi, [rel str_826]
    call hu_em_texto
.L2745:
    jmp .L2742
.L2743:
.L2742:
    ; L4870: si usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2748
    ; L4871: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2750
    ; L4872: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_827]
    call hu_em_texto
    jmp .L2749
.L2750:
    ; L4874: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_828]
    call hu_em_texto
.L2749:
    jmp .L2747
.L2748:
.L2747:
    ; L4876: si usa_esc_nat == 1:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2752
    ; L4877: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2754
    ; L4878: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rdi, [rel str_829]
    call hu_em_texto
    jmp .L2753
.L2754:
    ; L4880: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rdi, [rel str_830]
    call hu_em_texto
.L2753:
    jmp .L2751
.L2752:
.L2751:
    ; L4882: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2756
    ; L4883: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2758
    ; L4884: em_texto("rt_init_args_win:\n    push rbx\n    push r12\n    sub rsp, 40\n    call GetCommandLineA\n
    lea rdi, [rel str_831]
    call hu_em_texto
    ; L4885: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_832]
    call hu_em_texto
    jmp .L2757
.L2758:
    ; L4887: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rdi, [rel str_833]
    call hu_em_texto
.L2757:
    jmp .L2755
.L2756:
.L2755:
    ; L4889: si usa_arch_leelo == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2760
    ; L4890: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2762
    ; L4891: em_texto("rt_arch_leelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n    cal
    lea rdi, [rel str_834]
    call hu_em_texto
    jmp .L2761
.L2762:
    ; L4893: em_texto("rt_arch_leelo:\n    push rbx\n    mov rax, 2\n    xor rsi, rsi\n    xor rdx, rdx\n    sysc
    lea rdi, [rel str_835]
    call hu_em_texto
.L2761:
    jmp .L2759
.L2760:
.L2759:
    ; L4895: si usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2764
    ; L4896: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2766
    ; L4897: em_texto("rt_arch_escribelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n   
    lea rdi, [rel str_836]
    call hu_em_texto
    jmp .L2765
.L2766:
    ; L4899: em_texto("rt_arch_escribelo:\n    push rbx\n    push r12\n    mov r12, rsi\n    mov rax, 2\n    mov 
    lea rdi, [rel str_837]
    call hu_em_texto
.L2765:
    jmp .L2763
.L2764:
.L2763:
    ; L4901: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2768
    ; L4902: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2770
    ; L4903: em_texto("extern GetFileType\nextern PeekNamedPipe\nextern GetNumberOfConsoleInputEvents\nextern Rea
    lea rdi, [rel str_838]
    call hu_em_texto
    jmp .L2769
.L2770:
    ; L4905: em_texto("rt_consola_tecla:\n    cmp qword [rel rt_tty_estado], 0\n    jne .listo_tl\n    call rt_tt
    lea rdi, [rel str_839]
    call hu_em_texto
.L2769:
    jmp .L2767
.L2768:
.L2767:
    ; L4907: si usa_dormir == 1:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2772
    ; L4908: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2774
    ; L4909: em_texto("extern Sleep\nrt_sis_dormir_ms:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub
    lea rdi, [rel str_840]
    call hu_em_texto
    jmp .L2773
.L2774:
    ; L4911: em_texto("rt_sis_dormir_ms:\n    test rdi, rdi\n    jle .fin_dl\n    mov rax, rdi\n    xor rdx, rdx
    lea rdi, [rel str_841]
    call hu_em_texto
.L2773:
    jmp .L2771
.L2772:
.L2771:
    ; L4913: si usa_quees == 1:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2776
    ; L4914: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2778
    ; L4915: em_texto("extern GetEnvironmentVariableA\nrt_sis_quees:\n    push rbp\n    mov rbp, rsp\n    push rb
    lea rdi, [rel str_842]
    call hu_em_texto
    jmp .L2777
.L2778:
    ; L4917: em_texto("rt_sis_quees:\n    mov rax, [rel rt_argc]\n    mov rsi, [rel rt_argv]\n    lea rsi, [rsi +
    lea rdi, [rel str_843]
    call hu_em_texto
.L2777:
    jmp .L2775
.L2776:
.L2775:
    ; L4919: si usa_term == 1:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2780
    ; L4920: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2782
    ; L4921: em_texto("rt_sis_terminalo:\n    and rsp, -16\n    sub rsp, 32\n    call ExitProcess\n\n");
    lea rdi, [rel str_844]
    call hu_em_texto
    jmp .L2781
.L2782:
    ; L4923: em_texto("rt_sis_terminalo:\n");
    lea rdi, [rel str_845]
    call hu_em_texto
    ; L4924: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2784
    ; L4925: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_846]
    call hu_em_texto
    jmp .L2783
.L2784:
.L2783:
    ; L4926: em_texto("    mov rax, 60\n    syscall\n\n");
    lea rdi, [rel str_847]
    call hu_em_texto
.L2781:
    jmp .L2779
.L2780:
.L2779:
    ; L4928: si usa_esc_real == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2786
    ; L4929: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2788
    ; L4930: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_848]
    call hu_em_texto
    jmp .L2787
.L2788:
    ; L4932: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rdi, [rel str_849]
    call hu_em_texto
.L2787:
    jmp .L2785
.L2786:
.L2785:
    ; L4934: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2790
    ; L4935: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2792
    ; L4936: em_texto("rt_consola_leer_linea:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_850]
    call hu_em_texto
    jmp .L2791
.L2792:
    ; L4939: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2794
    ; L4940: em_texto("rt_consola_leer_linea:\n    call rt_tty_restaurar\n    jmp rt_consola_leer_linea_i\n\nrt_c
    lea rdi, [rel str_851]
    call hu_em_texto
    jmp .L2793
.L2794:
    ; L4942: em_texto("rt_consola_leer_linea:\n");
    lea rdi, [rel str_852]
    call hu_em_texto
.L2793:
    ; L4943: em_texto("    push rbx\n    push r12\n    sub rsp, 16\n    mov rbx, [rel rt_pos_in]\n    cmp rbx, 76
    lea rdi, [rel str_853]
    call hu_em_texto
.L2791:
    jmp .L2789
.L2790:
.L2789:
    ; L4945: si usa_lcar == 1:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2796
    ; L4946: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2798
    ; L4947: em_texto("rt_consola_leer_carac:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rdi, [rel str_854]
    call hu_em_texto
    jmp .L2797
.L2798:
    ; L4949: em_texto("rt_consola_leer_carac:\n");
    lea rdi, [rel str_855]
    call hu_em_texto
    ; L4950: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2800
    ; L4951: em_texto("    call rt_tty_restaurar\n");
    lea rdi, [rel str_856]
    call hu_em_texto
    jmp .L2799
.L2800:
.L2799:
    ; L4952: em_texto("    sub rsp, 16\n    xor rax, rax\n    xor rdi, rdi\n    mov rsi, rsp\n    mov rdx, 1\n   
    lea rdi, [rel str_857]
    call hu_em_texto
.L2797:
    jmp .L2795
.L2796:
.L2795:
    ; L4954: si usa_lent == 1:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2802
    ; L4955: em_texto("rt_consola_leer_ent:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n 
    lea rdi, [rel str_858]
    call hu_em_texto
    jmp .L2801
.L2802:
.L2801:
    ; L4956: si usa_lreal == 1:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2804
    ; L4957: em_texto("rt_consola_leer_real:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n
    lea rdi, [rel str_859]
    call hu_em_texto
    jmp .L2803
.L2804:
.L2803:
    ; L4959: si usa_esc_real == 1 || usa_lreal == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2807
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2807:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2806
    ; L4960: em_texto("\nsection .rodata\n    align 16\n    rt_f_neg_mask: dq 0x8000000000000000, 0\n    rt_f_1e6
    lea rdi, [rel str_860]
    call hu_em_texto
    jmp .L2805
.L2806:
.L2805:
    ; L4962: si num_cte > 0:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2809
    ; L4963: em_texto("\nsection .rodata\n    align 8\n");
    lea rdi, [rel str_861]
    call hu_em_texto
    ; L4964: variable c: ent64 = 0;
    mov r14, 0
    ; L4965: mientras c < num_cte:
.L2810:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2811
    ; L4966: em_texto("    flt_");
    lea rdi, [rel str_862]
    call hu_em_texto
    ; L4967: em_ent(c);
    mov rdi, r14
    call hu_em_ent
    ; L4968: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2813
    ; L4969: em_texto(": dd ");
    lea rdi, [rel str_863]
    call hu_em_texto
    jmp .L2812
.L2813:
    ; L4971: em_texto(": dq ");
    lea rdi, [rel str_864]
    call hu_em_texto
.L2812:
    ; L4972: si cte_len[c] > 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2815
    ; L4973: em_rango(cte_ini[c], cte_len[c]);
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
    jmp .L2814
.L2815:
    ; L4975: em_ent(cte_val[c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L4976: em_texto(".0");
    lea rdi, [rel str_865]
    call hu_em_texto
.L2814:
    ; L4977: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2817
    ; L4978: em_texto(", 0");
    lea rdi, [rel str_866]
    call hu_em_texto
    jmp .L2816
.L2817:
.L2816:
    ; L4979: em_nl();
    call hu_em_nl
    ; L4980: c += 1;
    add r14, 1
    jmp .L2810
.L2811:
    jmp .L2808
.L2809:
.L2808:
    ; L4982: si num_cad > 0:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2819
    ; L4983: em_texto("\nsection .rodata\n");
    lea rdi, [rel str_867]
    call hu_em_texto
    ; L4984: variable i: ent64 = 0;
    mov r15, 0
    ; L4985: mientras i < num_cad:
.L2820:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2821
    ; L4986: em_texto("    str_");
    lea rdi, [rel str_868]
    call hu_em_texto
    ; L4987: em_ent(i);
    mov rdi, r15
    call hu_em_ent
    ; L4988: em_texto(": db ");
    lea rdi, [rel str_869]
    call hu_em_texto
    ; L4989: variable j: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4990: variable ini: ent64 = cad_ini[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L4991: variable len: ent64 = cad_len[i];
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L4992: mientras j < len:
.L2822:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2823
    ; L4993: variable b: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L4994: si b == '\\' && (j + 1) < len:
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2826
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2826:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2825
    ; L4995: j += 1;
    add qword [rbp - 8], 1
    ; L4996: variable esc: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    ; L4997: si esc == 'n':
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2828
    ; L4998: em_ent(10);
    mov rdi, 10
    call hu_em_ent
    jmp .L2827
.L2828:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2829
    ; L5000: em_ent(9);
    mov rdi, 9
    call hu_em_ent
    jmp .L2827
.L2829:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2830
    ; L5002: em_ent(0);
    mov rdi, 0
    call hu_em_ent
    jmp .L2827
.L2830:
    ; L5004: em_ent(ent64(esc));
    movzx eax, byte [rbp - 40]
    mov rdi, rax
    call hu_em_ent
.L2827:
    jmp .L2824
.L2825:
    ; L5006: em_ent(ent64(b));
    movzx eax, byte [rbp - 32]
    mov rdi, rax
    call hu_em_ent
.L2824:
    ; L5007: em_texto(", ");
    lea rdi, [rel str_870]
    call hu_em_texto
    ; L5008: j += 1;
    add qword [rbp - 8], 1
    jmp .L2822
.L2823:
    ; L5009: em_texto("0\n");
    lea rdi, [rel str_871]
    call hu_em_texto
    ; L5010: i += 1;
    add r15, 1
    jmp .L2820
.L2821:
    jmp .L2818
.L2819:
.L2818:
    ; L5012: variable hay_data: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L5013: variable hay_bss: ent64 = usa_sis_args + usa_arch_leelo + usa_arch_esc + usa_llin;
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
    ; L5014: variable g: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L5015: mientras g < num_glob:
.L2831:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2832
    ; L5016: si glob_usada[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2834
    ; L5017: si glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2837
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2837:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2836
    ; L5018: hay_data = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2835
.L2836:
    ; L5020: hay_bss += 1;
    add qword [rbp - 56], 1
.L2835:
    jmp .L2833
.L2834:
.L2833:
    ; L5021: g += 1;
    add qword [rbp - 64], 1
    jmp .L2831
.L2832:
    ; L5023: si hay_data == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2839
    ; L5024: em_texto("\nsection .data\n");
    lea rdi, [rel str_872]
    call hu_em_texto
    ; L5025: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L5026: mientras g < num_glob:
.L2840:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2841
    ; L5027: si glob_usada[g] == 1 && glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2844
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2844:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2845
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2845:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2843
    ; L5028: em_texto("    ");
    lea rdi, [rel str_873]
    call hu_em_texto
    ; L5029: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L5030: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2847
    ; L5031: em_texto(": dd ");
    lea rdi, [rel str_874]
    call hu_em_texto
    jmp .L2846
.L2847:
    ; L5033: em_texto(": dq ");
    lea rdi, [rel str_875]
    call hu_em_texto
.L2846:
    ; L5034: si es_flotante(glob_tipo[g]) == 0:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_es_flotante
    cmp rax, 0
    jne .L2849
    ; L5035: em_ent(glob_val[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    jmp .L2848
.L2849:
    ; L5037: si glob_fneg[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2851
    ; L5038: em_texto("-");
    lea rdi, [rel str_876]
    call hu_em_texto
    jmp .L2850
.L2851:
.L2850:
    ; L5039: variable ft: ent64 = glob_ftok[g];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L5040: si ft == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2853
    ; L5041: em_texto("0.0");
    lea rdi, [rel str_877]
    call hu_em_texto
    jmp .L2852
.L2853:
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2854
    ; L5043: em_rango(tok_ini[ft], tok_len[ft]);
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
    jmp .L2852
.L2854:
    ; L5045: em_ent(tok_val[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L5046: em_texto(".0");
    lea rdi, [rel str_878]
    call hu_em_texto
.L2852:
.L2848:
    ; L5047: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2856
    ; L5048: em_texto(", 0");
    lea rdi, [rel str_879]
    call hu_em_texto
    jmp .L2855
.L2856:
.L2855:
    ; L5049: em_nl();
    call hu_em_nl
    jmp .L2842
.L2843:
.L2842:
    ; L5050: g += 1;
    add qword [rbp - 64], 1
    jmp .L2840
.L2841:
    jmp .L2838
.L2839:
.L2838:
    ; L5052: si hay_bss > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2858
    ; L5053: em_texto("\nsection .bss\n");
    lea rdi, [rel str_880]
    call hu_em_texto
    ; L5054: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2860
    ; L5055: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2862
    ; L5056: em_texto("    rt_argc: resq 1\n    rt_argv: resq 64\n    rt_cmd_buf: resb 4096\n    rt_arg_vacio: re
    lea rdi, [rel str_881]
    call hu_em_texto
    jmp .L2861
.L2862:
    ; L5058: em_texto("    rt_argc: resq 1\n    rt_argv: resq 1\n    rt_arg_vacio: resb 1\n");
    lea rdi, [rel str_882]
    call hu_em_texto
.L2861:
    jmp .L2859
.L2860:
.L2859:
    ; L5059: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2864
    ; L5060: em_texto("    rt_buf_in: resb 8192\n    rt_pos_in: resq 1\n");
    lea rdi, [rel str_883]
    call hu_em_texto
    jmp .L2863
.L2864:
.L2863:
    ; L5061: si usa_arch_leelo == 1 || usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2867
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2867:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2866
    ; L5062: em_texto("    rt_buf_arch: resb 524288\n    rt_arch_io: resd 1\n");
    lea rdi, [rel str_884]
    call hu_em_texto
    jmp .L2865
.L2866:
.L2865:
    ; L5063: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L5064: mientras g < num_glob:
.L2868:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2869
    ; L5065: si glob_usada[g] == 1 && (glob_es_arr[g] == 1 || glob_tipo[g] >= 100):
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2872
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2873
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2873:
    test rax, rax
    setne al
    movzx rax, al
.L2872:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2871
    ; L5066: em_texto("    alignb 8\n    ");
    lea rdi, [rel str_885]
    call hu_em_texto
    ; L5067: em_nombre_glob(g);
    mov rdi, [rbp - 64]
    call hu_em_nombre_glob
    ; L5068: em_texto(": resb ");
    lea rdi, [rel str_886]
    call hu_em_texto
    ; L5069: em_ent(glob_bytes[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rdi, [rcx]
    call hu_em_ent
    ; L5070: em_nl();
    call hu_em_nl
    jmp .L2870
.L2871:
.L2870:
    ; L5071: g += 1;
    add qword [rbp - 64], 1
    jmp .L2868
.L2869:
    jmp .L2857
.L2858:
.L2857:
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
    ; L5075: variable i: ent64 = 0;
    mov r12, 0
    ; L5076: mientras i < num_func:
.L2875:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2876
    ; L5077: si func_exp[i] == 1 || (func_mod[i] == 0 && rango_igual_cstr(func_ini[i], func_len[i], "principal"))
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2879
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2880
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
    lea rax, [rel str_887]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2880:
    test rax, rax
    setne al
    movzx rax, al
.L2879:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2881
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2881:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2878
    ; L5078: func_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2877
.L2878:
.L2877:
    ; L5079: i += 1;
    add r12, 1
    jmp .L2875
.L2876:
    ; L5081: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2883
    ; L5082: i = 0;
    mov rax, 0
    mov r12, rax
    ; L5083: mientras i < num_glob:
.L2884:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2885
    ; L5084: glob_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5085: i += 1;
    add r12, 1
    jmp .L2884
.L2885:
    ; L5086: retornar;
    jmp .Lret_2874
.L2883:
    ; L5089: variable cambio: ent64 = 1;
    mov r13, 1
    ; L5090: mientras cambio == 1:
.L2886:
    cmp r13, 1
    jne .L2887
    ; L5091: cambio = 0;
    mov rax, 0
    mov r13, rax
    ; L5092: variable fi: ent64 = 0;
    mov r14, 0
    ; L5093: mientras fi < num_func:
.L2888:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2889
    ; L5094: si func_usada[fi] == 1 && func_ext[fi] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2892
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2892:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2891
    ; L5095: cur_mod = func_mod[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L5096: variable p: ent64 = func_tok_ini[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L5097: variable fin_p: ent64 = func_tok_fin[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L5098: mientras p < fin_p:
.L2893:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2894
    ; L5099: si tok_tipo[p] == 3:
    mov rax, r15
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2896
    ; L5100: si (p + 2) < fin_p && tok_tipo[p + 1] == 59 && tok_tipo[p + 2] == 3:
    mov rax, r15
    add rax, 2
    cmp rax, [rbp - 8]
    setl al
    movzx rax, al
    test rax, rax
    jz .L2899
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2899:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2900
    mov rax, r15
    add rax, 2
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2898
    ; L5101: variable um: ent64 = buscar_umod(tok_ini[p], tok_len[p]);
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
    ; L5102: si um != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2902
    ; L5103: variable fm: ent64 = buscar_func_en_mod(um, tok_ini[p + 2], tok_len[p + 2]);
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
    ; L5104: si fm != -1 && func_usada[fm] == 0:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2905
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2904
    ; L5105: func_usada[fm] = 1;
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5106: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2903
.L2904:
.L2903:
    jmp .L2901
.L2902:
.L2901:
    jmp .L2897
.L2898:
.L2897:
    ; L5107: variable fj: ent64 = buscar_func(tok_ini[p], tok_len[p]);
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
    ; L5108: si fj != -1 && func_usada[fj] == 0:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2908
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2908:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2907
    ; L5109: func_usada[fj] = 1;
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5110: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2906
.L2907:
.L2906:
    ; L5111: si p > 0 && tok_tipo[p - 1] == 59 && tok_tipo[p + 1] == 52:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2911
    mov rax, r15
    sub rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2911:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2912
    mov rax, r15
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2912:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2910
    ; L5112: variable mk: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L5113: mientras mk < num_func:
.L2913:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2914
    ; L5114: si func_rec_est[mk] >= 0 && func_usada[mk] == 0 && rangos_iguales(func_ini[mk], func_len[mk], tok_in
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2917
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2917:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2918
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
.L2918:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2916
    ; L5115: func_usada[mk] = 1;
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5116: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2915
.L2916:
.L2915:
    ; L5117: mk += 1;
    add qword [rbp - 40], 1
    jmp .L2913
.L2914:
    jmp .L2909
.L2910:
.L2909:
    ; L5118: variable gi: ent64 = buscar_global(tok_ini[p], tok_len[p]);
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
    ; L5119: si gi != -1 && glob_usada[gi] == 0:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2921
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2921:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2920
    ; L5120: glob_usada[gi] = 1;
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5121: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2919
.L2920:
.L2919:
    jmp .L2895
.L2896:
.L2895:
    ; L5122: p += 1;
    add r15, 1
    jmp .L2893
.L2894:
    jmp .L2890
.L2891:
.L2890:
    ; L5123: fi += 1;
    add r14, 1
    jmp .L2888
.L2889:
    jmp .L2886
.L2887:
    ; L5124: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
.Lret_2874:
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
    ; L5130: copia[0] = pos_asm;
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_asm]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5131: copia[1] = num_cad;
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5132: copia[2] = cont_etq;
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5133: copia[3] = usa_esc;
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5134: copia[4] = usa_esc_ent;
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5135: copia[5] = usa_sis_args;
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5136: copia[6] = usa_arch_leelo;
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5137: copia[7] = usa_arch_esc;
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5138: copia[8] = usa_tecla;
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5139: copia[9] = usa_dormir;
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5140: copia[10] = usa_quees;
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5141: copia[11] = usa_term;
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5142: copia[12] = usa_esc_real;
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5143: copia[13] = usa_lent;
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5144: copia[14] = usa_lreal;
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5145: copia[15] = usa_llin;
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5146: copia[16] = usa_lcar;
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5147: copia[17] = num_cte;
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5148: copia[18] = usa_esc_nat;
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5149: copia[19] = usa_pot;
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5150: copia[20] = usa_pot_ent;
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5151: copia[21] = usa_mem;
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5152: parse_funcion(f_idx);
    mov rdi, r12
    call hu_parse_funcion
    ; L5153: pos_asm = copia[0];
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_pos_asm], rax
    ; L5154: num_cad = copia[1];
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    ; L5155: cont_etq = copia[2];
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    ; L5156: usa_esc = copia[3];
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    ; L5157: usa_esc_ent = copia[4];
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    ; L5158: usa_sis_args = copia[5];
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    ; L5159: usa_arch_leelo = copia[6];
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    ; L5160: usa_arch_esc = copia[7];
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    ; L5161: usa_tecla = copia[8];
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    ; L5162: usa_dormir = copia[9];
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    ; L5163: usa_quees = copia[10];
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    ; L5164: usa_term = copia[11];
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    ; L5165: usa_esc_real = copia[12];
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    ; L5166: usa_lent = copia[13];
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    ; L5167: usa_lreal = copia[14];
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    ; L5168: usa_llin = copia[15];
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    ; L5169: usa_lcar = copia[16];
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    ; L5170: num_cte = copia[17];
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    ; L5171: usa_esc_nat = copia[18];
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    ; L5172: usa_pot = copia[19];
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    ; L5173: usa_pot_ent = copia[20];
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    ; L5174: usa_mem = copia[21];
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
    ; L5178: variable r: ent64 = tipo_de_token(tk);
    mov rdi, r12
    call hu_tipo_de_token
    mov r13, rax
    ; L5179: si r == -1 || tk == 32:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2926
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2926:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2925
    ; L5180: retornar 0;
    mov rax, 0
    jmp .Lret_2923
.L2925:
    ; L5181: retornar r;
    mov rax, r13
.Lret_2923:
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
    ; L5184: si tok_tipo[p] == 3:
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2929
    ; L5185: variable ei: ent64 = buscar_enum(tok_ini[p], tok_len[p]);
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
    ; L5186: si ei != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2931
    ; L5187: retornar enum_base[ei];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_enum_base]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_2927
.L2931:
    jmp .L2928
.L2929:
.L2928:
    ; L5188: retornar tipo_de_firma(tok_tipo[p]);
    mov rax, r12
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tipo_de_firma
.Lret_2927:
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
    ; L5191: pos_asm = 0;
    mov rax, 0
    mov qword [rel glob_pos_asm], rax
    ; L5192: idx_tok = 0;
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    ; L5193: num_cad = 0;
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    ; L5194: num_glob = 0;
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    ; L5195: num_cglob = 0;
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    ; L5196: num_func = 0;
    mov rax, 0
    mov qword [rel glob_num_func], rax
    ; L5197: num_est = 0;
    mov rax, 0
    mov qword [rel glob_num_est], rax
    ; L5198: num_cam = 0;
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    ; L5199: num_enum = 0;
    mov rax, 0
    mov qword [rel glob_num_enum], rax
    ; L5200: num_eval = 0;
    mov rax, 0
    mov qword [rel glob_num_eval], rax
    ; L5201: cont_etq = 1;
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    ; L5202: usa_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    ; L5203: usa_esc_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    ; L5204: usa_sis_args = 0;
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    ; L5205: usa_arch_leelo = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    ; L5206: usa_arch_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    ; L5207: usa_tecla = 0;
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    ; L5208: usa_dormir = 0;
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    ; L5209: usa_quees = 0;
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    ; L5210: usa_term = 0;
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    ; L5211: usa_esc_real = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    ; L5212: usa_lent = 0;
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    ; L5213: usa_lreal = 0;
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    ; L5214: usa_llin = 0;
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    ; L5215: usa_lcar = 0;
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    ; L5216: num_cte = 0;
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    ; L5217: usa_esc_nat = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    ; L5218: usa_pot = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    ; L5219: usa_pot_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    ; L5220: usa_mem = 0;
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    ; L5221: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L5222: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L5223: fun_tipo = 0;
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    ; L5224: cod_mods = 0;
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    ; L5225: prof_bucle = 0;
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    ; L5226: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5227: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5229: em_texto("; Generado por Xochiquetzal v0.6 (optimizador en .hu)\nbits 64\ndefault rel\n\n");
    lea rdi, [rel str_888]
    call hu_em_texto
    ; L5230: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2934
    ; L5231: em_texto("extern GetStdHandle\nextern WriteFile\nextern ReadFile\nextern GetCommandLineA\nextern Cre
    lea rdi, [rel str_889]
    call hu_em_texto
    jmp .L2933
.L2934:
.L2933:
    ; L5232: em_texto("section .text\n");
    lea rdi, [rel str_890]
    call hu_em_texto
    ; L5235: variable prox_exp: ent64 = 0;
    mov r12, 0
    ; L5236: mientras tt() != 0:
.L2935:
    call hu_tt
    cmp rax, 0
    je .L2936
    ; L5237: si tt() == 48:
    call hu_tt
    cmp rax, 48
    jne .L2938
    ; L5238: cur_mod = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L5239: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5240: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5241: avanzar();
    call hu_avanzar
    jmp .L2937
.L2938:
    call hu_tt
    cmp rax, 49
    jne .L2939
    ; L5243: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L5244: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L5245: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5246: avanzar();
    call hu_avanzar
    jmp .L2937
.L2939:
    call hu_tt
    cmp rax, 10
    jne .L2940
    ; L5248: avanzar();
    call hu_avanzar
    ; L5249: esperar(60);
    mov rdi, 60
    call hu_esperar
    ; L5250: si rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "tenoch"):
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
    lea rax, [rel str_891]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L2942
    ; L5251: avanzar();
    call hu_avanzar
    ; L5252: si tt() == 59:
    call hu_tt
    cmp rax, 59
    jne .L2944
    ; L5253: avanzar();
    call hu_avanzar
    ; L5254: variable mb: ent64 = bit_modulo(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L5255: si mb == 0:
    cmp r13, 0
    jne .L2946
    ; L5256: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rdi, [rel str_892]
    call hu_error_tok
    jmp .L2945
.L2946:
.L2945:
    ; L5257: si (cod_mods / mb) % 2 == 0:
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
    jne .L2948
    ; L5258: cod_mods += mb;
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2947
.L2948:
.L2947:
    ; L5259: avanzar();
    call hu_avanzar
    jmp .L2943
.L2944:
    ; L5261: cod_mods = 63;
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2943:
    jmp .L2941
.L2942:
    ; L5263: mientras tt() != 61 && tt() != 0:
.L2949:
    call hu_tt
    cmp rax, 61
    setne al
    movzx rax, al
    test rax, rax
    jz .L2951
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2951:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2950
    ; L5264: avanzar();
    call hu_avanzar
    jmp .L2949
.L2950:
.L2941:
    ; L5265: esperar(61);
    mov rdi, 61
    call hu_esperar
    ; L5266: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2937
.L2940:
    call hu_tt
    cmp rax, 15
    jne .L2952
    ; L5268: prox_pub = 1;
    mov rax, 1
    mov qword [rel glob_prox_pub], rax
    ; L5269: avanzar();
    call hu_avanzar
    jmp .L2937
.L2952:
    call hu_tt
    cmp rax, 16
    jne .L2953
    ; L5271: prox_exp = 1;
    mov rax, 1
    mov r12, rax
    ; L5272: avanzar();
    call hu_avanzar
    jmp .L2937
.L2953:
    call hu_tt
    cmp rax, 96
    jne .L2954
    ; L5274: avanzar();
    call hu_avanzar
    ; L5275: esperar_nombre();
    call hu_esperar_nombre
    ; L5276: variable en_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L5277: variable en_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L5278: si buscar_enum(en_ini, en_len) != -1:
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
    je .L2956
    ; L5279: error_tok("enumeración declarada dos veces");
    lea rdi, [rel str_893]
    call hu_error_tok
    jmp .L2955
.L2956:
.L2955:
    ; L5280: si num_enum >= 512:
    mov rax, [rel glob_num_enum]
    cmp rax, 512
    jl .L2958
    ; L5281: error_tok("demasiadas enumeraciones");
    lea rdi, [rel str_894]
    call hu_error_tok
    jmp .L2957
.L2958:
.L2957:
    ; L5282: avanzar();
    call hu_avanzar
    ; L5283: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5284: variable base_t: ent64 = 5;
    mov rax, 5
    mov [rbp - 8], rax
    ; L5285: si tt() != 1:
    call hu_tt
    cmp rax, 1
    je .L2960
    ; L5286: saltar_tipo();
    call hu_saltar_tipo
    ; L5287: base_t = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rbp - 8], rax
    ; L5288: esperar(50);
    mov rdi, 50
    call hu_esperar
    jmp .L2959
.L2960:
.L2959:
    ; L5289: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5290: variable next_v: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L5291: mientras tt() != 2 && tt() != 0:
.L2961:
    call hu_tt
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2963
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L2963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2962
    ; L5292: esperar_nombre();
    call hu_esperar_nombre
    ; L5293: variable vi_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L5294: variable vi_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L5295: avanzar();
    call hu_avanzar
    ; L5296: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L2965
    ; L5297: avanzar();
    call hu_avanzar
    ; L5298: variable v_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L5299: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L2967
    ; L5300: v_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 40], rax
    ; L5301: avanzar();
    call hu_avanzar
    jmp .L2966
.L2967:
.L2966:
    ; L5302: si tt() != 4:
    call hu_tt
    cmp rax, 4
    je .L2969
    ; L5303: error_tok("el valor de una variante debe ser un número entero");
    lea rdi, [rel str_895]
    call hu_error_tok
    jmp .L2968
.L2969:
.L2968:
    ; L5304: next_v = tok_val[idx_tok] * v_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 40]
    mov qword [rbp - 16], rax
    ; L5305: avanzar();
    call hu_avanzar
    jmp .L2964
.L2965:
.L2964:
    ; L5306: si num_eval >= 4096:
    mov rax, [rel glob_num_eval]
    cmp rax, 4096
    jl .L2971
    ; L5307: error_tok("demasiadas variantes de enumeración");
    lea rdi, [rel str_896]
    call hu_error_tok
    jmp .L2970
.L2971:
.L2970:
    ; L5308: eval_enum[num_eval] = num_enum;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rel glob_num_enum]
    pop rdx
    lea rcx, [rel glob_eval_enum]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5309: eval_ini[num_eval] = vi_ini;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_eval_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5310: eval_len[num_eval] = vi_len;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_eval_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5311: eval_val[num_eval] = next_v;
    mov rax, [rel glob_num_eval]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_eval_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5312: num_eval += 1;
    add qword [rel glob_num_eval], 1
    ; L5313: next_v += 1;
    add qword [rbp - 16], 1
    ; L5314: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2961
.L2962:
    ; L5315: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5316: enum_ini[num_enum] = en_ini;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_enum_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5317: enum_len[num_enum] = en_len;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_enum_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5318: enum_base[num_enum] = base_t;
    mov rax, [rel glob_num_enum]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_enum_base]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5319: num_enum += 1;
    add qword [rel glob_num_enum], 1
    ; L5320: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5321: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2937
.L2954:
    call hu_tt
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2973
    call hu_tt
    cmp rax, 100
    sete al
    movzx rax, al
.L2973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2972
    ; L5323: variable e_modo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L5324: si tt() == 100:
    call hu_tt
    cmp rax, 100
    jne .L2975
    ; L5325: e_modo = 3;
    mov rax, 3
    mov qword [rbp - 48], rax
    jmp .L2974
.L2975:
.L2974:
    ; L5326: avanzar();
    call hu_avanzar
    ; L5327: si e_modo == 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L2977
    ; L5328: si tt() == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "fija"):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2980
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
    lea rax, [rel str_897]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2980:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2979
    ; L5329: e_modo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    ; L5330: avanzar();
    call hu_avanzar
    jmp .L2978
.L2979:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2982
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
    lea rax, [rel str_898]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L2982:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2981
    ; L5332: e_modo = 2;
    mov rax, 2
    mov qword [rbp - 48], rax
    ; L5333: avanzar();
    call hu_avanzar
    jmp .L2978
.L2981:
.L2978:
    jmp .L2976
.L2977:
.L2976:
    ; L5334: esperar_nombre();
    call hu_esperar_nombre
    ; L5335: variable e_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L5336: variable e_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L5337: si buscar_estructura(e_ini, e_len) != -1:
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
    je .L2984
    ; L5338: error_tok("estructura declarada dos veces");
    lea rdi, [rel str_899]
    call hu_error_tok
    jmp .L2983
.L2984:
.L2983:
    ; L5339: si num_est >= 1024:
    mov rax, [rel glob_num_est]
    cmp rax, 1024
    jl .L2986
    ; L5340: error_tok("demasiadas estructuras");
    lea rdi, [rel str_900]
    call hu_error_tok
    jmp .L2985
.L2986:
.L2985:
    ; L5341: avanzar();
    call hu_avanzar
    ; L5342: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5343: esperar(1);
    mov rdi, 1
    call hu_esperar
    ; L5344: variable c_ini: ent64 = num_cam;
    mov rax, [rel glob_num_cam]
    mov [rbp - 72], rax
    ; L5345: variable c_num: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L5346: mientras tt() != 2 && tt() != 0:
.L2987:
    call hu_tt
    cmp rax, 2
    setne al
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
    jz .L2988
    ; L5347: esperar_nombre();
    call hu_esperar_nombre
    ; L5348: variable fn_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 88], rax
    ; L5349: variable fn_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L5350: avanzar();
    call hu_avanzar
    ; L5351: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5352: saltar_tipo();
    call hu_saltar_tipo
    ; L5353: variable bw: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L5354: si tt() == 50:
    call hu_tt
    cmp rax, 50
    jne .L2991
    ; L5355: avanzar();
    call hu_avanzar
    ; L5356: si tt() != 4 || tok_val[idx_tok] <= 0 || tok_val[idx_tok] > tam_tipo(tp_tipo) * 8:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2994
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setle al
    movzx rax, al
.L2994:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2995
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
.L2995:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2993
    ; L5357: error_tok("ancho de campo de bits inválido");
    lea rdi, [rel str_901]
    call hu_error_tok
    jmp .L2992
.L2993:
.L2992:
    ; L5358: bw = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 104], rax
    ; L5359: avanzar();
    call hu_avanzar
    jmp .L2990
.L2991:
.L2990:
    ; L5360: si num_cam >= 8192:
    mov rax, [rel glob_num_cam]
    cmp rax, 8192
    jl .L2997
    ; L5361: error_tok("demasiados campos de estructura");
    lea rdi, [rel str_902]
    call hu_error_tok
    jmp .L2996
.L2997:
.L2996:
    ; L5362: cam_ini[num_cam] = fn_ini;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 88]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5363: cam_len[num_cam] = fn_len;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 96]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5364: cam_tipo[num_cam] = tp_tipo;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5365: cam_apunta[num_cam] = tp_apunta;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5366: cam_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5367: cam_es_arr[num_cam] = tp_es_arr;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_cam_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5368: cam_count[num_cam] = tp_count;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_count]
    pop rdx
    lea rcx, [rel glob_cam_count]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5369: cam_bit_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5370: cam_bit_w[num_cam] = bw;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 104]
    pop rdx
    lea rcx, [rel glob_cam_bit_w]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5371: num_cam += 1;
    add qword [rel glob_num_cam], 1
    ; L5372: c_num += 1;
    add qword [rbp - 80], 1
    ; L5373: esperar(51);
    mov rdi, 51
    call hu_esperar
    jmp .L2987
.L2988:
    ; L5374: esperar(2);
    mov rdi, 2
    call hu_esperar
    ; L5375: variable max_al: ent64 = 1;
    mov rax, 1
    mov [rbp - 112], rax
    ; L5376: variable off_cur: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L5377: si e_modo == 3:
    mov rax, [rbp - 48]
    cmp rax, 3
    jne .L2999
    ; L5378: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L5379: mientras ci < c_num:
.L3000:
    mov rax, [rbp - 128]
    cmp rax, [rbp - 80]
    jge .L3001
    ; L5380: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 128]
    mov [rbp - 136], rax
    ; L5381: cam_off[idx_c] = 0;
    mov rax, [rbp - 136]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5382: variable tc_u: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 144], rax
    ; L5383: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3003
    ; L5384: tc_u = tc_u * cam_count[idx_c];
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
    jmp .L3002
.L3003:
.L3002:
    ; L5385: variable al_u: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 152], rax
    ; L5386: si al_u > max_al:
    mov rax, [rbp - 152]
    cmp rax, [rbp - 112]
    jle .L3005
    ; L5387: max_al = al_u;
    mov rax, [rbp - 152]
    mov qword [rbp - 112], rax
    jmp .L3004
.L3005:
.L3004:
    ; L5388: si tc_u > off_cur:
    mov rax, [rbp - 144]
    cmp rax, [rbp - 120]
    jle .L3007
    ; L5389: off_cur = tc_u;
    mov rax, [rbp - 144]
    mov qword [rbp - 120], rax
    jmp .L3006
.L3007:
.L3006:
    ; L5390: ci += 1;
    add qword [rbp - 128], 1
    jmp .L3000
.L3001:
    ; L5391: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L2998
.L2999:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3009
    mov rax, [rbp - 48]
    cmp rax, 1
    sete al
    movzx rax, al
.L3009:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3008
    ; L5393: variable bf_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L5394: variable bf_bits: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L5395: variable bf_utam: ent64 = 0;
    mov rax, 0
    mov [rbp - 176], rax
    ; L5396: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L5397: mientras ci < c_num:
.L3010:
    mov rax, [rbp - 184]
    cmp rax, [rbp - 80]
    jge .L3011
    ; L5398: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 184]
    mov [rbp - 192], rax
    ; L5399: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 200], rax
    ; L5400: si e_modo == 2:
    mov rax, [rbp - 48]
    cmp rax, 2
    jne .L3013
    ; L5401: al_c = 1;
    mov rax, 1
    mov qword [rbp - 200], rax
    jmp .L3012
.L3013:
.L3012:
    ; L5402: si al_c > max_al:
    mov rax, [rbp - 200]
    cmp rax, [rbp - 112]
    jle .L3015
    ; L5403: max_al = al_c;
    mov rax, [rbp - 200]
    mov qword [rbp - 112], rax
    jmp .L3014
.L3015:
.L3014:
    ; L5404: si cam_bit_w[idx_c] > 0:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L3017
    ; L5405: variable ut: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 208], rax
    ; L5406: si bf_utam != ut || (bf_bits + cam_bit_w[idx_c]) > ut * 8:
    mov rax, [rbp - 176]
    cmp rax, [rbp - 208]
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3020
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
.L3020:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3019
    ; L5407: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L3022
    ; L5408: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L3021
.L3022:
.L3021:
    ; L5409: bf_off = off_cur;
    mov rax, [rbp - 120]
    mov qword [rbp - 160], rax
    ; L5410: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5411: bf_utam = ut;
    mov rax, [rbp - 208]
    mov qword [rbp - 176], rax
    ; L5412: off_cur += ut;
    mov rax, [rbp - 208]
    add qword [rbp - 120], rax
    jmp .L3018
.L3019:
.L3018:
    ; L5413: cam_off[idx_c] = bf_off;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 160]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5414: cam_bit_off[idx_c] = bf_bits;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_cam_bit_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5415: bf_bits += cam_bit_w[idx_c];
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_bit_w]
    add rcx, rax
    mov rax, [rcx]
    add qword [rbp - 168], rax
    jmp .L3016
.L3017:
    ; L5417: bf_utam = 0;
    mov rax, 0
    mov qword [rbp - 176], rax
    ; L5418: bf_bits = 0;
    mov rax, 0
    mov qword [rbp - 168], rax
    ; L5419: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L3024
    ; L5420: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 200]
    sub rax, 1
    mov rcx, [rbp - 200]
    cqo
    idiv rcx
    imul rax, [rbp - 200]
    mov qword [rbp - 120], rax
    jmp .L3023
.L3024:
.L3023:
    ; L5421: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5422: variable tc_s: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 216], rax
    ; L5423: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 192]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3026
    ; L5424: tc_s = tc_s * cam_count[idx_c];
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
    jmp .L3025
.L3026:
.L3025:
    ; L5425: off_cur += tc_s;
    mov rax, [rbp - 216]
    add qword [rbp - 120], rax
.L3016:
    ; L5426: ci += 1;
    add qword [rbp - 184], 1
    jmp .L3010
.L3011:
    ; L5427: si e_modo == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L3028
    ; L5428: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
    jmp .L3027
.L3028:
.L3027:
    jmp .L2998
.L3008:
    ; L5430: variable p_al: ent64 = 8;
    mov rax, 8
    mov [rbp - 224], rax
    ; L5431: mientras p_al >= 1:
.L3029:
    mov rax, [rbp - 224]
    cmp rax, 1
    jl .L3030
    ; L5432: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 232], rax
    ; L5433: mientras ci < c_num:
.L3031:
    mov rax, [rbp - 232]
    cmp rax, [rbp - 80]
    jge .L3032
    ; L5434: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 72]
    add rax, [rbp - 232]
    mov [rbp - 240], rax
    ; L5435: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_alin_tipo
    mov [rbp - 248], rax
    ; L5436: si (p_al == 8 && al_c >= 8) || al_c == p_al:
    mov rax, [rbp - 224]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L3035
    mov rax, [rbp - 248]
    cmp rax, 8
    setge al
    movzx rax, al
.L3035:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3036
    mov rax, [rbp - 248]
    cmp rax, [rbp - 224]
    sete al
    movzx rax, al
.L3036:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3034
    ; L5437: si al_c > max_al:
    mov rax, [rbp - 248]
    cmp rax, [rbp - 112]
    jle .L3038
    ; L5438: max_al = al_c;
    mov rax, [rbp - 248]
    mov qword [rbp - 112], rax
    jmp .L3037
.L3038:
.L3037:
    ; L5439: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 120]
    add rax, [rbp - 248]
    sub rax, 1
    mov rcx, [rbp - 248]
    cqo
    idiv rcx
    imul rax, [rbp - 248]
    mov qword [rbp - 120], rax
    ; L5440: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 240]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5441: variable tc_r: ent64 = tam_tipo(cam_tipo[idx_c]);
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rdi, [rcx]
    call hu_tam_tipo
    mov [rbp - 256], rax
    ; L5442: si cam_es_arr[idx_c] == 1:
    mov rax, [rbp - 240]
    shl rax, 3
    lea rcx, [rel glob_cam_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3040
    ; L5443: tc_r = tc_r * cam_count[idx_c];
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
    jmp .L3039
.L3040:
.L3039:
    ; L5444: off_cur += tc_r;
    mov rax, [rbp - 256]
    add qword [rbp - 120], rax
    jmp .L3033
.L3034:
.L3033:
    ; L5445: ci += 1;
    add qword [rbp - 232], 1
    jmp .L3031
.L3032:
    ; L5446: p_al /= 2;
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 224]
    cqo
    idiv rcx
    mov qword [rbp - 224], rax
    jmp .L3029
.L3030:
    ; L5447: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 120]
    add rax, [rbp - 112]
    sub rax, 1
    mov rcx, [rbp - 112]
    cqo
    idiv rcx
    imul rax, [rbp - 112]
    mov qword [rbp - 120], rax
.L2998:
    ; L5448: si off_cur == 0:
    mov rax, [rbp - 120]
    cmp rax, 0
    jne .L3042
    ; L5449: off_cur = 1;
    mov rax, 1
    mov qword [rbp - 120], rax
    jmp .L3041
.L3042:
.L3041:
    ; L5450: est_ini[num_est] = e_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5451: est_len[num_est] = e_len;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 64]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5452: est_tam[num_est] = off_cur;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 120]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5453: est_alin[num_est] = max_al;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 112]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5454: est_cam_ini[num_est] = c_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 72]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5455: est_cam_num[num_est] = c_num;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 80]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5456: num_est += 1;
    add qword [rel glob_num_est], 1
    ; L5457: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2937
.L2972:
    call hu_tt
    cmp rax, 14
    jne .L3043
    ; L5459: avanzar();
    call hu_avanzar
    ; L5460: esperar_nombre();
    call hu_esperar_nombre
    ; L5461: variable g_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 264], rax
    ; L5462: variable g_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 272], rax
    ; L5463: si buscar_global(g_ini, g_len) != -1:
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
    je .L3045
    ; L5464: error_tok("global declarada dos veces");
    lea rdi, [rel str_903]
    call hu_error_tok
    jmp .L3044
.L3045:
.L3044:
    ; L5465: si num_glob >= 4096:
    mov rax, [rel glob_num_glob]
    cmp rax, 4096
    jl .L3047
    ; L5466: error_tok("demasiadas globales");
    lea rdi, [rel str_904]
    call hu_error_tok
    jmp .L3046
.L3047:
.L3046:
    ; L5467: avanzar();
    call hu_avanzar
    ; L5468: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5469: saltar_tipo();
    call hu_saltar_tipo
    ; L5470: glob_ini[num_glob] = g_ini;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 264]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5471: glob_len[num_glob] = g_len;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 272]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5472: glob_es_arr[num_glob] = tp_es_arr;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5473: glob_bytes[num_glob] = tp_count * tam_tipo(tp_tipo);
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
    ; L5474: glob_tipo[num_glob] = tp_tipo;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5475: glob_apunta[num_glob] = tp_apunta;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5476: glob_usada[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5477: variable gv: ent64 = 0;
    mov rax, 0
    mov [rbp - 280], rax
    ; L5478: glob_ftok[num_glob] = -1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5479: glob_fneg[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5480: si tt() == 66:
    call hu_tt
    cmp rax, 66
    jne .L3049
    ; L5481: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L3051
    ; L5482: error_tok("los arreglos aún no aceptan valor inicial");
    lea rdi, [rel str_905]
    call hu_error_tok
    jmp .L3050
.L3051:
.L3050:
    ; L5483: avanzar();
    call hu_avanzar
    ; L5484: variable sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 288], rax
    ; L5485: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L5486: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L3053
    ; L5487: sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 288], rax
    ; L5488: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    ; L5489: glob_fneg[num_glob] = 1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5490: avanzar();
    call hu_avanzar
    jmp .L3052
.L3053:
.L3052:
    ; L5491: si es_flotante(tp_tipo) == 1:
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    jne .L3055
    ; L5492: si tt() != 4 && tt() != 7:
    call hu_tt
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L3058
    call hu_tt
    cmp rax, 7
    setne al
    movzx rax, al
.L3058:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3057
    ; L5493: error_tok("el valor inicial de una global real debe ser un número");
    lea rdi, [rel str_906]
    call hu_error_tok
    jmp .L3056
.L3057:
.L3056:
    ; L5494: glob_ftok[num_glob] = idx_tok;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3054
.L3055:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3060
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L3060:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3059
    ; L5496: gv = tok_val[idx_tok] * sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 288]
    mov qword [rbp - 280], rax
    ; L5497: si cabe_literal(tp_tipo, gv) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 280]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L3062
    ; L5498: error_no_cabe(gv, tp_tipo);
    mov rax, [rbp - 280]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L3061
.L3062:
.L3061:
    jmp .L3054
.L3059:
    call hu_tt
    cmp rax, 25
    jne .L3063
    ; L5500: gv = 1;
    mov rax, 1
    mov qword [rbp - 280], rax
    jmp .L3054
.L3063:
    call hu_tt
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L3065
    call hu_tt
    cmp rax, 27
    setne al
    movzx rax, al
.L3065:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3064
    ; L5502: error_tok("el valor inicial de una global debe ser una constante entera");
    lea rdi, [rel str_907]
    call hu_error_tok
    jmp .L3054
.L3064:
.L3054:
    ; L5503: avanzar();
    call hu_avanzar
    jmp .L3048
.L3049:
.L3048:
    ; L5504: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5505: glob_val[num_glob] = gv;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 280]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5506: glob_mod[num_glob] = cur_mod;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_glob_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5507: num_glob += 1;
    add qword [rel glob_num_glob], 1
    ; L5508: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5509: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2937
.L3043:
    call hu_tt
    cmp rax, 11
    jne .L3066
    ; L5511: variable f_tok_ini: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov [rbp - 296], rax
    ; L5512: avanzar();
    call hu_avanzar
    ; L5513: variable rec_est: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 304], rax
    ; L5514: variable np: ent64 = 0;
    mov rax, 0
    mov [rbp - 312], rax
    ; L5515: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L3068
    ; L5516: avanzar();
    call hu_avanzar
    ; L5517: esperar_nombre();
    call hu_esperar_nombre
    ; L5518: avanzar();
    call hu_avanzar
    ; L5519: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5520: saltar_tipo();
    call hu_saltar_tipo
    ; L5521: si tp_tipo != 0 || tp_apunta < 100:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3071
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L3071:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3070
    ; L5522: error_tok("el receptor de un método debe ser puntero a una estructura (ejemplo: puntero Vector2D)")
    lea rdi, [rel str_908]
    call hu_error_tok
    jmp .L3069
.L3070:
.L3069:
    ; L5523: rec_est = tp_apunta - 100;
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 304], rax
    ; L5524: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5525: func_ptipo[num_func * 12] = 0;
    mov rax, [rel glob_num_func]
    imul rax, 12
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5526: np = 1;
    mov rax, 1
    mov qword [rbp - 312], rax
    jmp .L3067
.L3068:
.L3067:
    ; L5527: esperar_nombre();
    call hu_esperar_nombre
    ; L5528: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 320], rax
    ; L5529: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 328], rax
    ; L5530: si rec_est == -1 && buscar_func(f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3074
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
.L3074:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3073
    ; L5531: error_tok("función declarada dos veces");
    lea rdi, [rel str_909]
    call hu_error_tok
    jmp .L3072
.L3073:
.L3072:
    ; L5532: si rec_est >= 0 && buscar_metodo(rec_est, f_ini, f_len) != -1:
    mov rax, [rbp - 304]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L3077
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
.L3077:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3076
    ; L5533: error_tok("método declarado dos veces en la estructura");
    lea rdi, [rel str_910]
    call hu_error_tok
    jmp .L3075
.L3076:
.L3075:
    ; L5534: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L3079
    ; L5535: error_tok("demasiadas funciones");
    lea rdi, [rel str_911]
    call hu_error_tok
    jmp .L3078
.L3079:
.L3078:
    ; L5536: avanzar();
    call hu_avanzar
    ; L5537: si tt() != 52:
    call hu_tt
    cmp rax, 52
    je .L3081
    ; L5538: error_tok("falta '('");
    lea rdi, [rel str_912]
    call hu_error_tok
    jmp .L3080
.L3081:
.L3080:
    ; L5539: avanzar();
    call hu_avanzar
    ; L5540: variable par_f1: ent64 = 1;
    mov rax, 1
    mov [rbp - 336], rax
    ; L5541: mientras par_f1 > 0 && tt() != 0 && tt() != 1:
.L3082:
    mov rax, [rbp - 336]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L3084
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3084:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3085
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
.L3085:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3083
    ; L5542: si tt() == 52:
    call hu_tt
    cmp rax, 52
    jne .L3087
    ; L5543: par_f1 += 1;
    add qword [rbp - 336], 1
    jmp .L3086
.L3087:
    call hu_tt
    cmp rax, 53
    jne .L3088
    ; L5545: par_f1 -= 1;
    sub qword [rbp - 336], 1
    ; L5546: si par_f1 == 0:
    mov rax, [rbp - 336]
    cmp rax, 0
    jne .L3090
    ; L5547: romper;
    jmp .L3083
.L3090:
    jmp .L3086
.L3088:
    mov rax, [rbp - 336]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L3092
    call hu_tt
    cmp rax, 50
    sete al
    movzx rax, al
.L3092:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3091
    ; L5549: si np < 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jge .L3094
    ; L5550: func_ptipo[num_func * 12 + np] = tipo_de_firma_en(idx_tok + 1);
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
    jmp .L3093
.L3094:
.L3093:
    ; L5551: np += 1;
    add qword [rbp - 312], 1
    jmp .L3086
.L3091:
.L3086:
    ; L5552: avanzar();
    call hu_avanzar
    jmp .L3082
.L3083:
    ; L5553: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5554: si tt() == 53 && tok_tipo[idx_tok + 1] == 83:
    call hu_tt
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L3097
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    mov rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L3097:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3096
    ; L5555: variable rt: ent64 = tipo_de_firma_en(idx_tok + 2);
    mov rax, [rel glob_idx_tok]
    add rax, 2
    mov rdi, rax
    call hu_tipo_de_firma_en
    mov [rbp - 344], rax
    ; L5556: si es_flotante(rt) == 1 && rec_est == -1 && rango_igual_cstr(f_ini, f_len, "principal"):
    mov rdi, [rbp - 344]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L3100
    mov rax, [rbp - 304]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L3100:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3101
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    lea rax, [rel str_913]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
.L3101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3099
    ; L5557: error_tok("'principal' debe retornar un entero (ejemplo: funcion principal() -> ent64:)");
    lea rdi, [rel str_914]
    call hu_error_tok
    jmp .L3098
.L3099:
.L3098:
    ; L5558: func_rtipo[num_func] = rt;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 344]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3095
.L3096:
.L3095:
    ; L5559: si np > 12:
    mov rax, [rbp - 312]
    cmp rax, 12
    jle .L3103
    ; L5560: error_prev("máximo 12 parámetros en", f_ini, f_len);
    lea rax, [rel str_915]
    push rax
    mov rax, [rbp - 320]
    push rax
    mov rax, [rbp - 328]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3102
.L3103:
.L3102:
    ; L5561: func_npar[num_func] = np;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 312]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5562: func_rec_est[num_func] = rec_est;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 304]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5564: mientras tt() != 1 && tt() != 0:
.L3104:
    call hu_tt
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L3106
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3106:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3105
    ; L5565: avanzar();
    call hu_avanzar
    jmp .L3104
.L3105:
    ; L5566: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L3108
    ; L5567: variable prof: ent64 = 1;
    mov rax, 1
    mov [rbp - 352], rax
    ; L5568: avanzar();
    call hu_avanzar
    ; L5569: mientras prof > 0 && tt() != 0:
.L3109:
    mov rax, [rbp - 352]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L3111
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3111:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3110
    ; L5570: si tt() == 1:
    call hu_tt
    cmp rax, 1
    jne .L3113
    ; L5571: prof += 1;
    add qword [rbp - 352], 1
    jmp .L3112
.L3113:
    call hu_tt
    cmp rax, 2
    jne .L3114
    ; L5573: prof -= 1;
    sub qword [rbp - 352], 1
    jmp .L3112
.L3114:
.L3112:
    ; L5574: avanzar();
    call hu_avanzar
    jmp .L3109
.L3110:
    jmp .L3107
.L3108:
.L3107:
    ; L5575: func_ini[num_func] = f_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 320]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5576: func_len[num_func] = f_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 328]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5577: func_tok_ini[num_func] = f_tok_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 296]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5578: func_tok_fin[num_func] = idx_tok;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5579: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5580: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5581: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5582: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5583: func_ext[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5584: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5585: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5586: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2937
.L3066:
    call hu_tt
    cmp rax, 17
    jne .L3115
    ; L5588: avanzar();
    call hu_avanzar
    ; L5589: si tt() != 11:
    call hu_tt
    cmp rax, 11
    je .L3117
    ; L5590: error_tok("se esperaba 'funcion' después de 'externa'");
    lea rdi, [rel str_916]
    call hu_error_tok
    jmp .L3116
.L3117:
.L3116:
    ; L5591: avanzar();
    call hu_avanzar
    ; L5592: esperar_nombre();
    call hu_esperar_nombre
    ; L5593: variable ef_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 360], rax
    ; L5594: variable ef_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 368], rax
    ; L5595: si buscar_func(ef_ini, ef_len) != -1:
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
    je .L3119
    ; L5596: error_tok("función declarada dos veces");
    lea rdi, [rel str_917]
    call hu_error_tok
    jmp .L3118
.L3119:
.L3118:
    ; L5597: si num_func >= 4096:
    mov rax, [rel glob_num_func]
    cmp rax, 4096
    jl .L3121
    ; L5598: error_tok("demasiadas funciones");
    lea rdi, [rel str_918]
    call hu_error_tok
    jmp .L3120
.L3121:
.L3120:
    ; L5599: avanzar();
    call hu_avanzar
    ; L5600: esperar(52);
    mov rdi, 52
    call hu_esperar
    ; L5601: variable enp: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L5602: mientras tt() != 53 && tt() != 0:
.L3122:
    call hu_tt
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L3124
    call hu_tt
    cmp rax, 0
    setne al
    movzx rax, al
.L3124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3123
    ; L5603: esperar_nombre();
    call hu_esperar_nombre
    ; L5604: avanzar();
    call hu_avanzar
    ; L5605: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5606: saltar_tipo();
    call hu_saltar_tipo
    ; L5607: si enp < 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jge .L3126
    ; L5608: variable eft: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 384], rax
    ; L5609: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3129
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L3129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3128
    ; L5610: eft = 0;
    mov rax, 0
    mov qword [rbp - 384], rax
    jmp .L3127
.L3128:
.L3127:
    ; L5611: func_ptipo[num_func * 12 + enp] = eft;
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
    jmp .L3125
.L3126:
.L3125:
    ; L5612: enp += 1;
    add qword [rbp - 376], 1
    ; L5613: si tt() != 53:
    call hu_tt
    cmp rax, 53
    je .L3131
    ; L5614: esperar(58);
    mov rdi, 58
    call hu_esperar
    jmp .L3130
.L3131:
.L3130:
    jmp .L3122
.L3123:
    ; L5615: esperar(53);
    mov rdi, 53
    call hu_esperar
    ; L5616: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5617: si tt() == 83:
    call hu_tt
    cmp rax, 83
    jne .L3133
    ; L5618: avanzar();
    call hu_avanzar
    ; L5619: saltar_tipo();
    call hu_saltar_tipo
    ; L5620: variable ert: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 392], rax
    ; L5621: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3136
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L3136:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3135
    ; L5622: ert = 0;
    mov rax, 0
    mov qword [rbp - 392], rax
    jmp .L3134
.L3135:
.L3134:
    ; L5623: func_rtipo[num_func] = ert;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 392]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L3132
.L3133:
.L3132:
    ; L5624: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5625: si enp > 12:
    mov rax, [rbp - 376]
    cmp rax, 12
    jle .L3138
    ; L5626: error_prev("máximo 12 parámetros en", ef_ini, ef_len);
    lea rax, [rel str_919]
    push rax
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3137
.L3138:
.L3137:
    ; L5627: func_ini[num_func] = ef_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5628: func_len[num_func] = ef_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5629: func_tok_ini[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5630: func_tok_fin[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5631: func_npar[num_func] = enp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 376]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5632: func_rec_est[num_func] = -1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5633: func_ext[num_func] = 1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5634: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5635: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5636: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5637: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5638: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5639: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5640: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2937
.L3115:
    call hu_tt
    cmp rax, 13
    jne .L3139
    ; L5642: avanzar();
    call hu_avanzar
    ; L5643: esperar_nombre();
    call hu_esperar_nombre
    ; L5644: variable cg_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 400], rax
    ; L5645: variable cg_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 408], rax
    ; L5646: si buscar_global(cg_ini, cg_len) != -1 || buscar_cglob(cg_ini, cg_len) != -1:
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
    jnz .L3142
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
.L3142:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3141
    ; L5647: error_tok("constante declarada dos veces");
    lea rdi, [rel str_920]
    call hu_error_tok
    jmp .L3140
.L3141:
.L3140:
    ; L5648: si num_cglob >= 4096:
    mov rax, [rel glob_num_cglob]
    cmp rax, 4096
    jl .L3144
    ; L5649: error_tok("demasiadas constantes globales");
    lea rdi, [rel str_921]
    call hu_error_tok
    jmp .L3143
.L3144:
.L3143:
    ; L5650: avanzar();
    call hu_avanzar
    ; L5651: esperar(50);
    mov rdi, 50
    call hu_esperar
    ; L5652: saltar_tipo();
    call hu_saltar_tipo
    ; L5653: si tp_es_arr == 1 || tp_tipo >= 100 || es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3147
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L3147:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L3148
    mov rdi, [rel glob_tp_tipo]
    call hu_es_flotante
    cmp rax, 1
    sete al
    movzx rax, al
.L3148:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3146
    ; L5654: error_tok("una constante global debe ser de tipo entero, carac o logico");
    lea rdi, [rel str_922]
    call hu_error_tok
    jmp .L3145
.L3146:
.L3145:
    ; L5655: esperar(66);
    mov rdi, 66
    call hu_esperar
    ; L5656: variable cg_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 416], rax
    ; L5657: si tt() == 70:
    call hu_tt
    cmp rax, 70
    jne .L3150
    ; L5658: cg_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 416], rax
    ; L5659: avanzar();
    call hu_avanzar
    jmp .L3149
.L3150:
.L3149:
    ; L5660: variable cg_val: ent64 = 0;
    mov rax, 0
    mov [rbp - 424], rax
    ; L5661: si tt() == 4 || tt() == 6:
    call hu_tt
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L3153
    call hu_tt
    cmp rax, 6
    sete al
    movzx rax, al
.L3153:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3152
    ; L5662: cg_val = tok_val[idx_tok] * cg_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    mov rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 416]
    mov qword [rbp - 424], rax
    jmp .L3151
.L3152:
    call hu_tt
    cmp rax, 25
    jne .L3154
    ; L5664: cg_val = 1;
    mov rax, 1
    mov qword [rbp - 424], rax
    jmp .L3151
.L3154:
    call hu_tt
    cmp rax, 26
    jne .L3155
    ; L5666: cg_val = 0;
    mov rax, 0
    mov qword [rbp - 424], rax
    jmp .L3151
.L3155:
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L3157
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
.L3157:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3156
    ; L5668: cg_val = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])] * cg_sig;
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
    jmp .L3151
.L3156:
    ; L5670: error_tok("el valor de una constante global debe ser una constante entera");
    lea rdi, [rel str_923]
    call hu_error_tok
.L3151:
    ; L5671: si cabe_literal(tp_tipo, cg_val) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 424]
    push rax
    pop rsi
    pop rdi
    call hu_cabe_literal
    cmp rax, 0
    jne .L3159
    ; L5672: error_no_cabe(cg_val, tp_tipo);
    mov rax, [rbp - 424]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rsi
    pop rdi
    call hu_error_no_cabe
    jmp .L3158
.L3159:
.L3158:
    ; L5673: avanzar();
    call hu_avanzar
    ; L5674: esperar(51);
    mov rdi, 51
    call hu_esperar
    ; L5675: cglob_ini[num_cglob] = cg_ini;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 400]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5676: cglob_len[num_cglob] = cg_len;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 408]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5677: cglob_val[num_cglob] = cg_val;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 424]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5678: cglob_tipo[num_cglob] = tp_tipo;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5679: num_cglob += 1;
    add qword [rel glob_num_cglob], 1
    ; L5680: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2937
.L3139:
    ; L5682: si tt() == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    call hu_tt
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L3162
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
.L3162:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3161
    ; L5683: error_tok("aún no está implementado en Xochiquetzal:");
    lea rdi, [rel str_924]
    call hu_error_tok
    jmp .L3160
.L3161:
.L3160:
    ; L5684: error_tok("error de sintaxis");
    lea rdi, [rel str_925]
    call hu_error_tok
.L2937:
    jmp .L2935
.L2936:
    ; L5686: variable hay_principal: ent64 = 0;
    mov rax, 0
    mov [rbp - 432], rax
    ; L5687: variable h: ent64 = 0;
    mov rax, 0
    mov [rbp - 440], rax
    ; L5688: mientras h < num_func:
.L3163:
    mov rax, [rbp - 440]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3164
    ; L5689: si rango_igual_cstr(func_ini[h], func_len[h], "principal"):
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
    lea rax, [rel str_926]
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_rango_igual_cstr
    test rax, rax
    jz .L3166
    ; L5690: hay_principal = 1;
    mov rax, 1
    mov qword [rbp - 432], rax
    jmp .L3165
.L3166:
.L3165:
    ; L5691: h += 1;
    add qword [rbp - 440], 1
    jmp .L3163
.L3164:
    ; L5692: si hay_principal == 0:
    mov rax, [rbp - 432]
    cmp rax, 0
    jne .L3168
    ; L5693: error_prev("falta la función 'principal' (ejemplo: funcion principal() -> ent64:)", 0, 0);
    lea rax, [rel str_927]
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rsi
    pop rdi
    call hu_error_prev
    jmp .L3167
.L3168:
.L3167:
    ; L5696: ejecutar_purga();
    call hu_ejecutar_purga
    ; L5699: variable fi: ent64 = 0;
    mov rax, 0
    mov [rbp - 448], rax
    ; L5700: mientras fi < num_func:
.L3169:
    mov rax, [rbp - 448]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3170
    ; L5701: si func_usada[fi] == 0 && func_ext[fi] == 0:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L3173
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L3173:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L3172
    ; L5702: revisar_funcion(fi);
    mov rdi, [rbp - 448]
    call hu_revisar_funcion
    jmp .L3171
.L3172:
.L3171:
    ; L5703: fi += 1;
    add qword [rbp - 448], 1
    jmp .L3169
.L3170:
    ; L5706: fi = 0;
    mov rax, 0
    mov qword [rbp - 448], rax
    ; L5707: mientras fi < num_func:
.L3174:
    mov rax, [rbp - 448]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L3175
    ; L5708: si func_usada[fi] == 1:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3177
    ; L5709: si func_ext[fi] == 1:
    mov rax, [rbp - 448]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L3179
    ; L5710: em_texto("extern ");
    lea rdi, [rel str_928]
    call hu_em_texto
    ; L5711: em_rango(func_ini[fi], func_len[fi]);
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
    ; L5712: em_nl();
    call hu_em_nl
    jmp .L3178
.L3179:
    ; L5714: parse_funcion(fi);
    mov rdi, [rbp - 448]
    call hu_parse_funcion
.L3178:
    jmp .L3176
.L3177:
.L3176:
    ; L5715: fi += 1;
    add qword [rbp - 448], 1
    jmp .L3174
.L3175:
    ; L5717: emitir_runtime_y_datos();
    call hu_emitir_runtime_y_datos
    ; L5718: buf_asm[pos_asm] = '\0';
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, 0
    pop rdx
    mov rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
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
    ; L5724: variable nargs: ent64 = sistema.queargumentos();
    call rt_sis_queargumentos
    mov r12, rax
    ; L5725: si nargs < 3:
    cmp r12, 3
    jge .L3182
    ; L5726: consola.escribir("Xochiquetzal v0.6 (.hu)\nUso: xochiquetzal <entrada.hu> <salida.asm> [windows-x64]
    lea rdi, [rel str_929]
    call rt_consola_escribir
    ; L5727: retornar 1;
    mov rax, 1
    jmp .Lret_3180
.L3182:
    ; L5729: variable ruta_in: texto = sistema.cualargumento(1);
    mov rdi, 1
    call rt_sis_cualargumento
    mov r13, rax
    ; L5730: variable ruta_out: texto = sistema.cualargumento(2);
    mov rdi, 2
    call rt_sis_cualargumento
    mov r14, rax
    ; L5731: destino_win = 0;
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    ; L5732: opt_activo = 1;
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    ; L5733: ver_ir = 0;
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    ; L5735: variable ai: ent64 = 3;
    mov r15, 3
    ; L5736: mientras ai < nargs:
.L3183:
    cmp r15, r12
    jge .L3184
    ; L5737: variable arg: texto = sistema.cualargumento(ai);
    mov rdi, r15
    call rt_sis_cualargumento
    mov [rbp - 8], rax
    ; L5738: si texto_igual(arg, "windows-x64"):
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_930]
    push rax
    pop rsi
    pop rdi
    call hu_texto_igual
    test rax, rax
    jz .L3186
    ; L5739: destino_win = 1;
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L3185
.L3186:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_931]
    push rax
    pop rsi
    pop rdi
    call hu_texto_igual
    test rax, rax
    jz .L3187
    ; L5741: opt_activo = 0;
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L3185
.L3187:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_932]
    push rax
    pop rsi
    pop rdi
    call hu_texto_igual
    test rax, rax
    jz .L3188
    ; L5743: ver_ir = 1;
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L3185
.L3188:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_933]
    push rax
    pop rsi
    pop rdi
    call hu_texto_igual
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L3189
    ; L5745: consola.escribir("Error: opcion no reconocida: ");
    lea rdi, [rel str_934]
    call rt_consola_escribir
    ; L5746: consola.escribir(arg);
    mov rdi, [rbp - 8]
    call rt_consola_escribir
    ; L5747: consola.escribir("\n");
    lea rdi, [rel str_935]
    call rt_consola_escribir
    ; L5748: retornar 1;
    mov rax, 1
    jmp .Lret_3180
.L3189:
.L3185:
    ; L5749: ai += 1;
    add r15, 1
    jmp .L3183
.L3184:
    ; L5751: ruta_fuente = ruta_in;
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    ; L5752: init_tablas();
    call hu_init_tablas
    ; L5753: cargar_fuente_y_modulos(ruta_in);
    mov rdi, r13
    call hu_cargar_fuente_y_modulos
    ; L5754: compilar_programa();
    call hu_compilar_programa
    ; L5756: si archivo.escribelo(ruta_out, buf_asm) != 0:
    mov rax, r14
    push rax
    mov rax, [rel glob_buf_asm]
    mov rsi, rax
    pop rdi
    call rt_arch_escribelo
    cmp rax, 0
    je .L3191
    ; L5757: consola.escribir("Error: no se pudo escribir salida\n");
    lea rdi, [rel str_936]
    call rt_consola_escribir
    ; L5758: retornar 1;
    mov rax, 1
    jmp .Lret_3180
.L3191:
    ; L5760: retornar 0;
    mov rax, 0
.Lret_3180:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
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
    str_0: db 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 98, 195, 186, 102, 101, 114, 0
    str_1: db 115, 105, 110, 32, 109, 101, 109, 111, 114, 105, 97, 32, 97, 108, 32, 97, 109, 112, 108, 105, 97, 114, 32, 116, 97, 98, 108, 97, 0
    str_2: db 57, 50, 50, 51, 51, 55, 50, 48, 51, 54, 56, 53, 52, 55, 55, 53, 56, 48, 56, 0
    str_3: db 114, 49, 50, 0
    str_4: db 114, 49, 51, 0
    str_5: db 114, 49, 52, 0
    str_6: db 114, 49, 53, 0
    str_7: db 58, 0
    str_8: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 0
    str_9: db 32, 39, 0
    str_10: db 39, 0
    str_11: db 10, 0
    str_12: db 32, 32, 0
    str_13: db 10, 32, 32, 0
    str_14: db 9, 0
    str_15: db 32, 0
    str_16: db 94, 10, 0
    str_17: db 99, 111, 100, 105, 99, 101, 0
    str_18: db 99, 195, 179, 100, 105, 99, 101, 0
    str_19: db 102, 117, 110, 99, 105, 111, 110, 0
    str_20: db 102, 117, 110, 99, 105, 195, 179, 110, 0
    str_21: db 118, 97, 114, 105, 97, 98, 108, 101, 0
    str_22: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 0
    str_23: db 103, 108, 111, 98, 97, 108, 0
    str_24: db 112, 117, 98, 108, 105, 99, 111, 0
    str_25: db 112, 195, 186, 98, 108, 105, 99, 111, 0
    str_26: db 101, 120, 112, 111, 114, 116, 97, 114, 0
    str_27: db 101, 120, 116, 101, 114, 110, 97, 0
    str_28: db 115, 105, 0
    str_29: db 115, 105, 110, 111, 95, 115, 105, 0
    str_30: db 115, 105, 110, 111, 0
    str_31: db 109, 105, 101, 110, 116, 114, 97, 115, 0
    str_32: db 114, 111, 109, 112, 101, 114, 0
    str_33: db 99, 111, 110, 116, 105, 110, 117, 97, 114, 0
    str_34: db 114, 101, 116, 111, 114, 110, 97, 114, 0
    str_35: db 118, 101, 114, 100, 97, 100, 101, 114, 111, 0
    str_36: db 102, 97, 108, 115, 111, 0
    str_37: db 110, 117, 108, 111, 0
    str_38: db 101, 110, 116, 54, 52, 0
    str_39: db 110, 97, 116, 56, 0
    str_40: db 99, 97, 114, 97, 99, 0
    str_41: db 108, 111, 103, 105, 99, 111, 0
    str_42: db 108, 195, 179, 103, 105, 99, 111, 0
    str_43: db 116, 101, 120, 116, 111, 0
    str_44: db 112, 117, 110, 116, 101, 114, 111, 0
    str_45: db 100, 105, 114, 0
    str_46: db 114, 101, 97, 108, 54, 52, 0
    str_47: db 112, 97, 114, 97, 0
    str_48: db 101, 110, 116, 56, 0
    str_49: db 101, 110, 116, 49, 54, 0
    str_50: db 101, 110, 116, 51, 50, 0
    str_51: db 110, 97, 116, 49, 54, 0
    str_52: db 110, 97, 116, 51, 50, 0
    str_53: db 110, 97, 116, 54, 52, 0
    str_54: db 114, 101, 97, 108, 51, 50, 0
    str_55: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_56: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_57: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_58: db 115, 101, 103, 117, 110, 0
    str_59: db 115, 101, 103, 195, 186, 110, 0
    str_60: db 99, 97, 115, 111, 0
    str_61: db 100, 101, 102, 101, 99, 116, 111, 0
    str_62: db 117, 110, 105, 111, 110, 0
    str_63: db 117, 110, 105, 195, 179, 110, 0
    str_64: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 35, 35, 35, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_65: db 99, 111, 109, 101, 110, 116, 97, 114, 105, 111, 32, 39, 47, 42, 39, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_66: db 116, 97, 98, 117, 108, 97, 100, 111, 114, 32, 112, 114, 111, 104, 105, 98, 105, 100, 111, 32, 101, 110, 32, 108, 97, 32, 115, 97, 110, 103, 114, 195, 173, 97, 59, 32, 117, 115, 97, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 52, 32, 101, 115, 112, 97, 99, 105, 111, 115, 41, 0
    str_67: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 110, 105, 118, 101, 108, 101, 115, 32, 100, 101, 32, 115, 97, 110, 103, 114, 195, 173, 97, 0
    str_68: db 115, 97, 110, 103, 114, 195, 173, 97, 32, 105, 110, 99, 111, 110, 115, 105, 115, 116, 101, 110, 116, 101, 59, 32, 97, 108, 105, 110, 101, 97, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 101, 108, 32, 109, 105, 115, 109, 111, 32, 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 0
    str_69: db 99, 97, 100, 101, 110, 97, 32, 100, 101, 32, 116, 101, 120, 116, 111, 32, 115, 105, 110, 32, 99, 101, 114, 114, 97, 114, 0
    str_70: db 108, 105, 116, 101, 114, 97, 108, 32, 100, 101, 32, 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 39, 97, 39, 32, 111, 32, 39, 92, 110, 39, 41, 0
    str_71: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_72: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_73: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_74: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_75: db 110, 195, 186, 109, 101, 114, 111, 32, 109, 97, 108, 32, 102, 111, 114, 109, 97, 100, 111, 0
    str_76: db 99, 97, 114, 195, 161, 99, 116, 101, 114, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 0
    str_77: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_78: db 116, 101, 110, 111, 99, 104, 0
    str_79: db 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_80: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 109, 195, 179, 100, 117, 108, 111, 115, 32, 105, 109, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_81: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 101, 110, 32, 117, 110, 97, 32, 102, 117, 110, 99, 105, 111, 110, 0
    str_82: db 104, 117, 95, 109, 0
    str_83: db 104, 117, 95, 0
    str_84: db 103, 108, 111, 98, 95, 109, 0
    str_85: db 103, 108, 111, 98, 95, 0
    str_86: db 102, 97, 108, 116, 97, 32, 39, 59, 39, 32, 97, 108, 32, 102, 105, 110, 97, 108, 32, 100, 101, 32, 108, 97, 32, 115, 101, 110, 116, 101, 110, 99, 105, 97, 0
    str_87: db 102, 97, 108, 116, 97, 32, 39, 58, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 115, 105, 32, 120, 32, 62, 32, 48, 58, 41, 0
    str_88: db 102, 97, 108, 116, 97, 32, 39, 41, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 108, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 111, 32, 108, 108, 97, 109, 97, 100, 97, 0
    str_89: db 102, 97, 108, 116, 97, 32, 39, 93, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 195, 173, 110, 100, 105, 99, 101, 32, 111, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 32, 97, 114, 114, 101, 103, 108, 111, 0
    str_90: db 102, 97, 108, 116, 97, 32, 39, 123, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_91: db 102, 97, 108, 116, 97, 32, 39, 125, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_92: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 58, 39, 0
    str_93: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_94: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 110, 111, 109, 98, 114, 101, 32, 100, 101, 32, 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 0
    str_95: db 97, 114, 101, 110, 97, 0
    str_96: db 97, 115, 109, 0
    str_97: db 99, 111, 110, 115, 111, 108, 97, 0
    str_98: db 115, 105, 115, 116, 101, 109, 97, 0
    str_99: db 97, 114, 99, 104, 105, 118, 111, 0
    str_100: db 109, 101, 109, 111, 114, 105, 97, 0
    str_101: db 109, 97, 116, 101, 0
    str_102: db 116, 101, 120, 116, 111, 0
    str_103: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_104: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_105: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_106: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_107: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_108: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_109: db 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 0
    str_110: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_111: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_112: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_113: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_114: db 113, 117, 101, 101, 115, 0
    str_115: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_116: db 108, 101, 101, 108, 111, 0
    str_117: db 101, 115, 99, 114, 105, 98, 101, 108, 111, 0
    str_118: db 118, 101, 114, 105, 102, 105, 99, 97, 108, 111, 0
    str_119: db 98, 111, 114, 114, 97, 108, 111, 0
    str_120: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_121: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_122: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_123: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_124: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_125: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_126: db 108, 108, 101, 110, 97, 108, 111, 121, 97, 0
    str_127: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_128: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_129: db 109, 105, 110, 105, 109, 111, 0
    str_130: db 109, 97, 120, 105, 109, 111, 0
    str_131: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_132: db 99, 117, 101, 110, 116, 97, 108, 101, 116, 114, 97, 0
    str_133: db 99, 111, 109, 112, 97, 114, 97, 108, 101, 116, 114, 97, 0
    str_134: db 98, 117, 115, 99, 97, 108, 101, 116, 114, 97, 0
    str_135: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 108, 101, 116, 114, 97, 0
    str_136: db 99, 111, 110, 118, 105, 101, 114, 116, 101, 97, 101, 110, 116, 0
    str_137: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_138: db 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 101, 115, 32, 112, 114, 105, 118, 97, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 59, 32, 109, 195, 161, 114, 99, 97, 108, 97, 32, 99, 111, 110, 32, 39, 112, 117, 98, 108, 105, 99, 111, 39, 0
    str_139: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_140: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_141: db 102, 97, 108, 116, 97, 32, 105, 109, 112, 111, 114, 116, 97, 114, 32, 101, 108, 32, 99, 195, 179, 100, 105, 99, 101, 32, 97, 114, 114, 105, 98, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 99, 111, 100, 105, 99, 101, 60, 116, 101, 110, 111, 99, 104, 46, 99, 111, 110, 115, 111, 108, 97, 62, 59, 41, 32, 112, 97, 114, 97, 32, 117, 115, 97, 114, 0
    str_142: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 0
    str_143: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_144: db 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 0
    str_145: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 10, 0
    str_146: db 116, 101, 99, 108, 97, 95, 115, 105, 110, 95, 101, 115, 112, 101, 114, 97, 0
    str_147: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 10, 0
    str_148: db 108, 101, 101, 114, 95, 101, 110, 116, 0
    str_149: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 10, 0
    str_150: db 108, 101, 101, 114, 95, 114, 101, 97, 108, 0
    str_151: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 10, 0
    str_152: db 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 0
    str_153: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 0
    str_154: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 10, 0
    str_155: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_156: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_157: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_158: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 10, 0
    str_159: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 0
    str_160: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 10, 0
    str_161: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_162: db 108, 101, 101, 108, 111, 0
    str_163: db 113, 117, 101, 101, 115, 0
    str_164: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_165: db 101, 115, 99, 114, 105, 98, 105, 114, 0
    str_166: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 0
    str_167: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 10, 0
    str_168: db 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 0
    str_169: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 0
    str_170: db 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 0
    str_171: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 10, 0
    str_172: db 108, 101, 101, 108, 111, 0
    str_173: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 10, 0
    str_174: db 100, 111, 114, 109, 105, 114, 95, 109, 115, 0
    str_175: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 10, 0
    str_176: db 116, 101, 114, 109, 105, 110, 97, 108, 111, 0
    str_177: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 10, 0
    str_178: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 10, 0
    str_179: db 114, 97, 105, 122, 99, 117, 97, 100, 114, 97, 100, 97, 0
    str_180: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_181: db 32, 32, 32, 32, 115, 113, 114, 116, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_182: db 108, 101, 121, 116, 108, 97, 116, 111, 97, 110, 105, 0
    str_183: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_184: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_185: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 115, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_186: db 112, 111, 116, 101, 110, 99, 105, 97, 0
    str_187: db 109, 105, 110, 105, 109, 111, 0
    str_188: db 32, 32, 32, 32, 109, 105, 110, 0
    str_189: db 32, 32, 32, 32, 109, 97, 120, 0
    str_190: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_191: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_192: db 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_193: db 32, 32, 32, 32, 99, 109, 111, 118, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_194: db 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_195: db 32, 32, 32, 32, 99, 109, 111, 118, 108, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_196: db 99, 111, 110, 32, 101, 120, 112, 111, 110, 101, 110, 116, 101, 32, 110, 101, 103, 97, 116, 105, 118, 111, 32, 117, 115, 97, 32, 114, 101, 97, 108, 101, 115, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 112, 111, 116, 101, 110, 99, 105, 97, 40, 50, 46, 48, 44, 32, 45, 49, 41, 0
    str_197: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 10, 0
    str_198: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 10, 0
    str_199: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_200: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_201: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_202: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_203: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 97, 120, 10, 0
    str_204: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_205: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_206: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_207: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_208: db 99, 114, 101, 97, 97, 114, 101, 110, 97, 0
    str_209: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 10, 0
    str_210: db 100, 97, 109, 101, 98, 121, 116, 101, 115, 0
    str_211: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_212: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 10, 0
    str_213: db 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 0
    str_214: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 10, 0
    str_215: db 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 0
    str_216: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 10, 0
    str_217: db 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 0
    str_218: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 10, 0
    str_219: db 99, 111, 112, 105, 97, 108, 111, 121, 97, 0
    str_220: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_221: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_222: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_223: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 10, 0
    str_224: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 10, 0
    str_225: db 116, 105, 112, 111, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 115, 58, 32, 101, 110, 116, 54, 52, 44, 32, 114, 101, 97, 108, 54, 52, 44, 32, 116, 101, 120, 116, 111, 44, 32, 108, 111, 103, 105, 99, 111, 44, 32, 112, 117, 110, 116, 101, 114, 111, 32, 101, 110, 116, 54, 52, 41, 0
    str_226: db 101, 108, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 108, 32, 97, 114, 114, 101, 103, 108, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 101, 110, 116, 54, 52, 91, 49, 48, 93, 41, 0
    str_227: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_228: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 0
    str_229: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_230: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 0
    str_231: db 108, 111, 103, 105, 99, 111, 0
    str_232: db 114, 101, 97, 108, 54, 52, 0
    str_233: db 101, 110, 116, 56, 0
    str_234: db 101, 110, 116, 49, 54, 0
    str_235: db 101, 110, 116, 51, 50, 0
    str_236: db 110, 97, 116, 56, 0
    str_237: db 110, 97, 116, 49, 54, 0
    str_238: db 110, 97, 116, 51, 50, 0
    str_239: db 110, 97, 116, 54, 52, 0
    str_240: db 114, 101, 97, 108, 51, 50, 0
    str_241: db 101, 110, 116, 54, 52, 0
    str_242: db 58, 0
    str_243: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 115, 111, 108, 111, 32, 100, 101, 32, 0
    str_244: db 32, 97, 32, 0
    str_245: db 59, 32, 117, 115, 97, 32, 0
    str_246: db 40, 120, 41, 10, 0
    str_247: db 58, 0
    str_248: db 58, 32, 101, 114, 114, 111, 114, 58, 32, 101, 108, 32, 110, 117, 109, 101, 114, 111, 32, 0
    str_249: db 32, 110, 111, 32, 99, 97, 98, 101, 32, 101, 110, 32, 0
    str_250: db 10, 0
    str_251: db 116, 105, 112, 111, 115, 32, 105, 110, 99, 111, 109, 112, 97, 116, 105, 98, 108, 101, 115, 59, 32, 99, 111, 110, 118, 105, 101, 114, 116, 101, 32, 117, 110, 111, 44, 32, 112, 111, 114, 32, 101, 106, 101, 109, 112, 108, 111, 32, 99, 111, 110, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 111, 32, 114, 101, 97, 108, 54, 52, 40, 120, 41, 0
    str_252: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 59, 32, 117, 115, 97, 32, 101, 110, 116, 54, 52, 40, 120, 41, 32, 112, 97, 114, 97, 32, 99, 111, 110, 118, 101, 114, 116, 105, 114, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_253: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 116, 101, 120, 116, 111, 0
    str_254: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_255: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 97, 120, 10, 0
    str_256: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_257: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 108, 10, 0
    str_258: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 97, 120, 10, 0
    str_259: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_260: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_261: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_262: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_263: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 32, 114, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_264: db 32, 32, 32, 32, 109, 111, 118, 115, 120, 100, 32, 114, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_265: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 98, 121, 116, 101, 32, 0
    str_266: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 101, 97, 120, 44, 32, 119, 111, 114, 100, 32, 0
    str_267: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 100, 119, 111, 114, 100, 32, 0
    str_268: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_269: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_270: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 99, 120, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_271: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 108, 10, 0
    str_272: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 97, 120, 10, 0
    str_273: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 101, 97, 120, 10, 0
    str_274: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 93, 44, 32, 114, 97, 120, 10, 0
    str_275: db 32, 32, 32, 32, 115, 104, 108, 32, 0
    str_276: db 44, 32, 49, 10, 0
    str_277: db 44, 32, 50, 10, 0
    str_278: db 44, 32, 51, 10, 0
    str_279: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 0
    str_280: db 44, 32, 0
    str_281: db 44, 32, 0
    str_282: db 115, 115, 32, 0
    str_283: db 115, 100, 32, 0
    str_284: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_285: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_286: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_287: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_288: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_289: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_290: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_291: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 0
    str_292: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_293: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_294: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_295: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_296: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_297: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_298: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_299: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_300: db 32, 32, 32, 32, 99, 118, 116, 115, 100, 50, 115, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_301: db 32, 32, 32, 32, 99, 118, 116, 115, 115, 50, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 0
    str_302: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 115, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_303: db 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_304: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 76, 0
    str_305: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_306: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_307: db 10, 46, 76, 0
    str_308: db 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_309: db 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 0
    str_310: db 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_311: db 32, 32, 32, 32, 97, 100, 100, 0
    str_312: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 46, 76, 0
    str_313: db 58, 10, 0
    str_314: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 114, 101, 97, 108, 101, 115, 0
    str_315: db 91, 114, 101, 108, 32, 0
    str_316: db 93, 0
    str_317: db 91, 114, 98, 112, 32, 45, 32, 0
    str_318: db 93, 0
    str_319: db 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_320: db 93, 0
    str_321: db 101, 0
    str_322: db 110, 101, 0
    str_323: db 98, 0
    str_324: db 98, 101, 0
    str_325: db 97, 0
    str_326: db 97, 101, 0
    str_327: db 108, 0
    str_328: db 108, 101, 0
    str_329: db 103, 0
    str_330: db 103, 101, 0
    str_331: db 32, 32, 32, 32, 115, 101, 116, 0
    str_332: db 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_333: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 115, 32, 0
    str_334: db 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 0
    str_335: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_336: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_337: db 32, 32, 32, 32, 115, 101, 116, 97, 32, 97, 108, 10, 0
    str_338: db 32, 32, 32, 32, 115, 101, 116, 97, 101, 32, 97, 108, 10, 0
    str_339: db 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 110, 112, 32, 99, 108, 10, 32, 32, 32, 32, 97, 110, 100, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_340: db 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 115, 101, 116, 112, 32, 99, 108, 10, 32, 32, 32, 32, 111, 114, 32, 32, 97, 108, 44, 32, 99, 108, 10, 0
    str_341: db 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_342: db 32, 32, 32, 32, 106, 98, 101, 32, 46, 76, 0
    str_343: db 32, 32, 32, 32, 106, 98, 32, 46, 76, 0
    str_344: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_345: db 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 76, 0
    str_346: db 32, 32, 32, 32, 106, 112, 32, 46, 76, 0
    str_347: db 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_348: db 10, 46, 76, 0
    str_349: db 58, 10, 0
    str_350: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 0
    str_351: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 0
    str_352: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 0
    str_353: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_354: db 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 0
    str_355: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 0
    str_356: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_357: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_358: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_359: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 97, 120, 44, 32, 0
    str_360: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_361: db 32, 32, 32, 32, 99, 113, 111, 10, 32, 32, 32, 32, 105, 100, 105, 118, 32, 114, 99, 120, 10, 0
    str_362: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_363: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_364: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_365: db 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 99, 120, 10, 0
    str_366: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 56, 10, 0
    str_367: db 32, 32, 32, 32, 115, 97, 114, 32, 114, 100, 120, 44, 32, 0
    str_368: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 115, 97, 114, 32, 114, 99, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 100, 120, 44, 32, 114, 99, 120, 10, 0
    str_369: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 0
    str_370: db 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 0
    str_371: db 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_372: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_373: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_374: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_375: db 99, 108, 10, 0
    str_376: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_377: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_378: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 50, 93, 10, 0
    str_379: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 50, 10, 0
    str_380: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 52, 93, 10, 0
    str_381: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 51, 10, 0
    str_382: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 97, 120, 42, 56, 93, 10, 0
    str_383: db 0
    str_384: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_385: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 120, 109, 109, 48, 44, 32, 0
    str_386: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_387: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 0
    str_388: db 32, 32, 32, 32, 97, 100, 100, 0
    str_389: db 32, 32, 32, 32, 115, 117, 98, 0
    str_390: db 32, 32, 32, 32, 109, 117, 108, 0
    str_391: db 32, 32, 32, 32, 100, 105, 118, 0
    str_392: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_393: db 120, 109, 109, 48, 44, 32, 0
    str_394: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_395: db 99, 108, 10, 0
    str_396: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_397: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_398: db 32, 32, 32, 32, 120, 99, 104, 103, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_399: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_400: db 114, 99, 120, 10, 0
    str_401: db 32, 32, 32, 32, 97, 100, 100, 0
    str_402: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_403: db 32, 32, 32, 32, 109, 117, 108, 0
    str_404: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_405: db 32, 32, 32, 32, 115, 117, 98, 0
    str_406: db 32, 32, 32, 32, 100, 105, 118, 0
    str_407: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_408: db 101, 115, 116, 101, 32, 111, 112, 101, 114, 97, 100, 111, 114, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 32, 101, 110, 116, 101, 114, 111, 115, 0
    str_409: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 76, 0
    str_410: db 46, 76, 0
    str_411: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_412: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_413: db 46, 76, 0
    str_414: db 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_415: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 101, 97, 120, 44, 32, 51, 49, 10, 32, 32, 32, 32, 109, 111, 118, 100, 32, 120, 109, 109, 48, 44, 32, 101, 97, 120, 10, 0
    str_416: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 0
    str_417: db 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 0
    str_418: db 32, 32, 32, 32, 110, 111, 116, 32, 114, 97, 120, 10, 0
    str_419: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_420: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_421: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_422: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 102, 108, 116, 95, 0
    str_423: db 93, 10, 0
    str_424: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 0
    str_425: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_426: db 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 0
    str_427: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 101, 116, 110, 101, 32, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 97, 108, 10, 0
    str_428: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 115, 116, 114, 95, 0
    str_429: db 93, 10, 0
    str_430: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_431: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_432: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_433: db 93, 10, 0
    str_434: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_435: db 93, 10, 0
    str_436: db 91, 114, 99, 120, 93, 10, 0
    str_437: db 32, 32, 32, 32, 115, 104, 114, 32, 114, 97, 120, 44, 32, 0
    str_438: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_439: db 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 0
    str_440: db 32, 32, 32, 32, 115, 104, 108, 32, 114, 97, 120, 44, 32, 0
    str_441: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_442: db 91, 114, 99, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 44, 32, 0
    str_443: db 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 97, 120, 44, 32, 114, 57, 10, 32, 32, 32, 32, 111, 114, 32, 32, 114, 97, 120, 44, 32, 114, 56, 10, 0
    str_444: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_445: db 93, 10, 0
    str_446: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_447: db 93, 10, 0
    str_448: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_449: db 114, 97, 120, 0
    str_450: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_451: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_452: db 93, 10, 0
    str_453: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_454: db 93, 10, 0
    str_455: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_456: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_457: db 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 97, 32, 101, 110, 32, 108, 97, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_458: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_459: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_460: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_461: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_462: db 91, 114, 98, 112, 32, 45, 32, 0
    str_463: db 93, 10, 0
    str_464: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_465: db 91, 114, 101, 108, 32, 0
    str_466: db 93, 10, 0
    str_467: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_468: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_469: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_470: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_471: db 93, 10, 0
    str_472: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_473: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_474: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_475: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_476: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_477: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_478: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_479: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_480: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_481: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_482: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_483: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_484: db 114, 99, 120, 0
    str_485: db 114, 100, 120, 0
    str_486: db 114, 56, 0
    str_487: db 114, 57, 0
    str_488: db 114, 100, 105, 0
    str_489: db 114, 115, 105, 0
    str_490: db 114, 100, 120, 0
    str_491: db 114, 99, 120, 0
    str_492: db 114, 56, 0
    str_493: db 114, 57, 0
    str_494: db 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_495: db 93, 10, 0
    str_496: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_497: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_498: db 93, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_499: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_500: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_501: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_502: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_503: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_504: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_505: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_506: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_507: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_508: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_509: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_510: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_511: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_512: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 0
    str_513: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 91, 114, 101, 108, 32, 0
    str_514: db 93, 10, 0
    str_515: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 49, 48, 10, 0
    str_516: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_517: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_518: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_519: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_520: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_521: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_522: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_523: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_524: db 95, 95, 0
    str_525: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_526: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_527: db 93, 10, 0
    str_528: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_529: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_530: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_531: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_532: db 93, 10, 0
    str_533: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_534: db 114, 97, 120, 0
    str_535: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_536: db 114, 97, 120, 0
    str_537: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_538: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_539: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_540: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_541: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 0
    str_542: db 114, 97, 120, 0
    str_543: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_544: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_545: db 91, 114, 99, 120, 93, 10, 0
    str_546: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_547: db 44, 32, 0
    str_548: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_549: db 44, 32, 0
    str_550: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_551: db 44, 32, 0
    str_552: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_553: db 32, 32, 32, 32, 106, 0
    str_554: db 32, 46, 76, 0
    str_555: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_556: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_557: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_558: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_559: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_560: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_561: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_562: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_563: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_564: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_565: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_566: db 46, 76, 0
    str_567: db 58, 10, 0
    str_568: db 46, 76, 0
    str_569: db 58, 10, 0
    str_570: db 46, 76, 0
    str_571: db 58, 10, 0
    str_572: db 32, 46, 76, 0
    str_573: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_574: db 32, 32, 32, 32, 106, 109, 112, 0
    str_575: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_576: db 44, 32, 0
    str_577: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_578: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_579: db 91, 114, 98, 112, 32, 45, 32, 0
    str_580: db 93, 0
    str_581: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_582: db 44, 32, 114, 97, 120, 10, 0
    str_583: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_584: db 93, 44, 32, 114, 97, 120, 10, 0
    str_585: db 101, 110, 0
    str_586: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_587: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_588: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_589: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_590: db 32, 32, 32, 32, 106, 97, 0
    str_591: db 32, 32, 32, 32, 106, 103, 0
    str_592: db 32, 32, 32, 32, 106, 97, 101, 0
    str_593: db 32, 32, 32, 32, 106, 103, 101, 0
    str_594: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_595: db 32, 32, 32, 32, 106, 97, 101, 0
    str_596: db 32, 32, 32, 32, 106, 103, 101, 0
    str_597: db 32, 32, 32, 32, 106, 109, 112, 0
    str_598: db 32, 32, 32, 32, 106, 98, 0
    str_599: db 32, 32, 32, 32, 106, 108, 0
    str_600: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_601: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_602: db 93, 10, 0
    str_603: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_604: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_605: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_606: db 44, 32, 0
    str_607: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_608: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_609: db 91, 114, 98, 112, 32, 45, 32, 0
    str_610: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_611: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_612: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_613: db 93, 44, 32, 48, 10, 0
    str_614: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_615: db 93, 44, 32, 48, 10, 0
    str_616: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 0
    str_617: db 32, 43, 32, 0
    str_618: db 93, 44, 32, 48, 10, 0
    str_619: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_620: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_621: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_622: db 93, 10, 0
    str_623: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_624: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_625: db 93, 10, 0
    str_626: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_627: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_628: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_629: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_630: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_631: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_632: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_633: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_634: db 114, 100, 120, 0
    str_635: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_636: db 93, 10, 0
    str_637: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_638: db 93, 10, 0
    str_639: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_640: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_641: db 114, 97, 120, 0
    str_642: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_643: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_644: db 114, 97, 120, 0
    str_645: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_646: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_647: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_648: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_649: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_650: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_651: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_652: db 114, 100, 120, 0
    str_653: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_654: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_655: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_656: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_657: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_658: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_659: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_660: db 114, 100, 120, 0
    str_661: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_662: db 91, 114, 99, 120, 93, 10, 0
    str_663: db 32, 32, 32, 32, 97, 100, 100, 0
    str_664: db 32, 32, 32, 32, 115, 117, 98, 0
    str_665: db 32, 32, 32, 32, 109, 117, 108, 0
    str_666: db 32, 32, 32, 32, 100, 105, 118, 0
    str_667: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_668: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_669: db 99, 108, 10, 0
    str_670: db 114, 99, 120, 10, 0
    str_671: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_672: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_673: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_674: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_675: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_676: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_677: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_678: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_679: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_680: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_681: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_682: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_683: db 113, 119, 111, 114, 100, 32, 0
    str_684: db 113, 119, 111, 114, 100, 32, 0
    str_685: db 44, 32, 0
    str_686: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_687: db 114, 97, 120, 10, 0
    str_688: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_689: db 99, 108, 10, 0
    str_690: db 114, 99, 120, 10, 0
    str_691: db 114, 97, 120, 10, 0
    str_692: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_693: db 32, 32, 32, 32, 97, 100, 100, 0
    str_694: db 32, 32, 32, 32, 109, 117, 108, 0
    str_695: db 120, 109, 109, 48, 44, 32, 0
    str_696: db 32, 32, 32, 32, 109, 111, 118, 0
    str_697: db 120, 109, 109, 49, 44, 32, 0
    str_698: db 32, 32, 32, 32, 115, 117, 98, 0
    str_699: db 32, 32, 32, 32, 100, 105, 118, 0
    str_700: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_701: db 32, 32, 32, 32, 109, 111, 118, 0
    str_702: db 44, 32, 120, 109, 109, 48, 10, 0
    str_703: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_704: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_705: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_706: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_707: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_708: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_709: db 32, 32, 32, 32, 59, 32, 76, 0
    str_710: db 58, 32, 0
    str_711: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_712: db 93, 44, 32, 114, 97, 120, 10, 0
    str_713: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_714: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 76, 0
    str_715: db 32, 32, 32, 32, 106, 109, 112, 0
    str_716: db 32, 32, 32, 32, 106, 109, 112, 0
    str_717: db 32, 32, 32, 32, 106, 109, 112, 0
    str_718: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 99, 97, 115, 111, 39, 32, 111, 32, 39, 100, 101, 102, 101, 99, 116, 111, 39, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 39, 115, 101, 103, 117, 110, 39, 0
    str_719: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_720: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_721: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_722: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_723: db 32, 32, 32, 32, 106, 109, 112, 0
    str_724: db 32, 32, 32, 32, 106, 109, 112, 0
    str_725: db 59, 0
    str_726: db 32, 32, 32, 32, 59, 0
    str_727: db 46, 76, 0
    str_728: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_729: db 32, 32, 32, 32, 106, 0
    str_730: db 32, 32, 32, 32, 114, 101, 116, 0
    str_731: db 103, 108, 111, 98, 97, 108, 32, 0
    str_732: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_733: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_734: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_735: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_736: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_737: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_738: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_739: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_740: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_741: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_742: db 91, 72, 68, 82, 93, 32, 0
    str_743: db 91, 76, 65, 66, 93, 32, 0
    str_744: db 91, 74, 77, 80, 93, 32, 0
    str_745: db 91, 74, 67, 67, 93, 32, 0
    str_746: db 91, 82, 69, 84, 93, 32, 0
    str_747: db 91, 67, 79, 77, 93, 32, 0
    str_748: db 91, 73, 78, 83, 93, 32, 0
    str_749: db 10, 0
    str_750: db 103, 108, 111, 98, 97, 108, 32, 0
    str_751: db 104, 117, 95, 0
    str_752: db 95, 95, 0
    str_753: db 104, 117, 95, 0
    str_754: db 95, 95, 0
    str_755: db 58, 10, 0
    str_756: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_757: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_758: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_759: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_760: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_761: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_762: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_763: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_764: db 44, 32, 0
    str_765: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_766: db 93, 44, 32, 0
    str_767: db 114, 99, 120, 10, 0
    str_768: db 114, 100, 105, 10, 0
    str_769: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 43, 32, 0
    str_770: db 93, 10, 0
    str_771: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_772: db 44, 32, 114, 97, 120, 10, 0
    str_773: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_774: db 93, 44, 32, 114, 97, 120, 10, 0
    str_775: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_776: db 44, 32, 0
    str_777: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_778: db 93, 44, 32, 0
    str_779: db 114, 99, 120, 10, 0
    str_780: db 114, 100, 120, 10, 0
    str_781: db 114, 56, 10, 0
    str_782: db 114, 57, 10, 0
    str_783: db 114, 100, 105, 10, 0
    str_784: db 114, 115, 105, 10, 0
    str_785: db 114, 100, 120, 10, 0
    str_786: db 114, 99, 120, 10, 0
    str_787: db 114, 56, 10, 0
    str_788: db 114, 57, 10, 0
    str_789: db 46, 76, 114, 101, 116, 95, 0
    str_790: db 58, 10, 0
    str_791: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_792: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_793: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_794: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_795: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_796: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_797: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_798: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_799: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_800: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_801: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_802: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_803: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_804: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_805: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_806: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_807: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_808: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_809: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_810: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_811: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_812: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_813: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_814: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_815: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_816: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_817: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_818: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_819: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_820: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_821: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_822: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_823: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_824: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_825: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_826: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_827: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_828: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_829: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_830: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_831: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_832: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_833: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_834: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_835: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_836: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_837: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_838: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_839: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_840: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_841: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_842: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_843: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_844: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_845: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_846: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_847: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_848: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_849: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_850: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_851: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_852: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_853: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_854: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_855: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_856: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_857: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_858: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_859: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_860: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_861: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_862: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_863: db 58, 32, 100, 100, 32, 0
    str_864: db 58, 32, 100, 113, 32, 0
    str_865: db 46, 48, 0
    str_866: db 44, 32, 48, 0
    str_867: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_868: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_869: db 58, 32, 100, 98, 32, 0
    str_870: db 44, 32, 0
    str_871: db 48, 10, 0
    str_872: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_873: db 32, 32, 32, 32, 0
    str_874: db 58, 32, 100, 100, 32, 0
    str_875: db 58, 32, 100, 113, 32, 0
    str_876: db 45, 0
    str_877: db 48, 46, 48, 0
    str_878: db 46, 48, 0
    str_879: db 44, 32, 48, 0
    str_880: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_881: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_882: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_883: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_884: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_885: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 0
    str_886: db 58, 32, 114, 101, 115, 98, 32, 0
    str_887: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_888: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_889: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_890: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_891: db 116, 101, 110, 111, 99, 104, 0
    str_892: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_893: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_894: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 101, 115, 0
    str_895: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 118, 97, 114, 105, 97, 110, 116, 101, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 32, 101, 110, 116, 101, 114, 111, 0
    str_896: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 110, 116, 101, 115, 32, 100, 101, 32, 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_897: db 102, 105, 106, 97, 0
    str_898: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_899: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_900: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_901: db 97, 110, 99, 104, 111, 32, 100, 101, 32, 99, 97, 109, 112, 111, 32, 100, 101, 32, 98, 105, 116, 115, 32, 105, 110, 118, 195, 161, 108, 105, 100, 111, 0
    str_902: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_903: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_904: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_905: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_906: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_907: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_908: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_909: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_910: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_911: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_912: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_913: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_914: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_915: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_916: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 102, 117, 110, 99, 105, 111, 110, 39, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 101, 120, 116, 101, 114, 110, 97, 39, 0
    str_917: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_918: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_919: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_920: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_921: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_922: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_923: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_924: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_925: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_926: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_927: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_928: db 101, 120, 116, 101, 114, 110, 32, 0
    str_929: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_930: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_931: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_932: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_933: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_934: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_935: db 10, 0
    str_936: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

section .data
    glob_buf_asm: dq 0
    glob_cap_asm: dq 0
    glob_pos_asm: dq 0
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
    glob_mag_M: dq 0
    glob_mag_s: dq 0
    glob_mag_add: dq 0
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
