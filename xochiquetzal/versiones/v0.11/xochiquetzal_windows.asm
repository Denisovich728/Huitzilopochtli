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
    ; L181: si pos_asm >= 2097150:
    mov rax, [rel glob_pos_asm]
    cmp rax, 2097150
    jl .L3
    ; L182: error_en(0, "el ensamblador generado es demasiado grande", 0, 0);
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
    ; L183: buf_asm[pos_asm] = c;
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    ; L184: pos_asm += 1;
    add qword [rel glob_pos_asm], 1
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    ; L187: em_carac('\n');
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
    ; L190: variable i: ent64 = 0;
    mov r13, 0
    ; L191: mientras s[i] != '\0':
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
    ; L192: em_carac(s[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L193: i += 1;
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
    ; L196: variable i: ent64 = 0;
    mov r14, 0
    ; L197: mientras i < len:
.L9:
    cmp r14, r13
    jge .L10
    ; L198: em_carac(fuente_src[ini + i]);
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L199: i += 1;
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
    ; L202: si n < 0:
    cmp r12, 0
    jge .L13
    ; L203: em_carac('-');
    mov rax, 45
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L204: n = -n;
    mov rax, r12
    neg rax
    mov r12, rax
    ; L206: si n < 0:
    cmp r12, 0
    jge .L15
    ; L207: em_texto("9223372036854775808");
    lea rax, [rel str_1]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L208: retornar;
    jmp .Lret_11
.L15:
    jmp .L12
.L13:
.L12:
    ; L209: si n == 0:
    cmp r12, 0
    jne .L17
    ; L210: em_carac('0');
    mov rax, 48
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L211: retornar;
    jmp .Lret_11
.L17:
    ; L212: variable dig: carac[24];
    ; L213: variable k: ent64 = 0;
    mov r13, 0
    ; L214: mientras n > 0:
.L18:
    cmp r12, 0
    jle .L19
    ; L215: dig[k] = carac((n % 10) + 48);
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
    ; L216: n /= 10;
    mov rax, 10
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    ; L217: k += 1;
    add r13, 1
    jmp .L18
.L19:
    ; L218: mientras k > 0:
.L20:
    cmp r13, 0
    jle .L21
    ; L219: k -= 1;
    sub r13, 1
    ; L220: em_carac(dig[k]);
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
    ; L223: si r == 12:
    cmp r12, 12
    jne .L24
    ; L224: em_texto("r12");
    lea rax, [rel str_2]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L24:
    cmp r12, 13
    jne .L25
    ; L226: em_texto("r13");
    lea rax, [rel str_3]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L25:
    cmp r12, 14
    jne .L26
    ; L228: em_texto("r14");
    lea rax, [rel str_4]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L26:
    ; L230: em_texto("r15");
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
    ; L236: variable i: ent64 = 0;
    mov r14, 0
    ; L237: mientras i < len && i < 255:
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
    ; L238: msg_buf[i] = fuente_src[ini + i];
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
    ; L239: i += 1;
    add r14, 1
    jmp .L28
.L29:
    ; L240: msg_buf[i] = '\0';
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L241: consola.escribir(dir(msg_buf));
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
    push r15
    sub rsp, 8
    mov r12, rcx
    ; L244: variable i: ent64 = 0;
    mov r13, 0
    ; L245: variable m: ent64 = 0;
    mov r14, 0
    ; L246: mientras m < num_umod:
.L32:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L33
    ; L247: si pos >= umod_src_ini[m] && pos < umod_src_fin[m]:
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
    jz .L36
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
.L36:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L35
    ; L248: i = umod_src_ini[m];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_umod_src_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L249: romper;
    jmp .L33
.L35:
    ; L250: m += 1;
    add r14, 1
    jmp .L32
.L33:
    ; L251: variable linea: ent64 = 1;
    mov r15, 1
    ; L252: mientras i < pos && fuente_src[i] != '\0':
.L37:
    mov rax, r13
    cmp rax, r12
    setl al
    movzx rax, al
    test rax, rax
    jz .L39
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L39:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L38
    ; L253: si fuente_src[i] == '\n':
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L41
    ; L254: linea += 1;
    add r15, 1
    jmp .L40
.L41:
.L40:
    ; L255: i += 1;
    add r13, 1
    jmp .L37
.L38:
    ; L256: retornar linea;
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
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    mov r15, r9
    ; L259: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L260: consola.escribir(":");
    lea rax, [rel str_6]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L261: consola.escribir_ent(linea_de(pos));
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    ; L262: consola.escribir(": error: ");
    lea rax, [rel str_7]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L263: consola.escribir(msg);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L264: si len > 0:
    cmp r15, 0
    jle .L44
    ; L265: consola.escribir(" '");
    lea rax, [rel str_8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L266: escribir_rango(ini, len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_escribir_rango
    add rsp, 32
    ; L267: consola.escribir("'");
    lea rax, [rel str_9]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L43
.L44:
.L43:
    ; L268: consola.escribir("\n");
    lea rax, [rel str_10]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L269: si pos >= 0 && fuente_src[0] != '\0':
    mov rax, r12
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L47
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L47:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L46
    ; L270: variable l_ini: ent64 = pos;
    mov rax, r12
    mov [rbp - 8], rax
    ; L271: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L48:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L50
    mov rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L50:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L49
    ; L272: l_ini -= 1;
    sub qword [rbp - 8], 1
    jmp .L48
.L49:
    ; L273: variable l_fin: ent64 = pos;
    mov rax, r12
    mov [rbp - 16], rax
    ; L274: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L51:
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L53
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L53:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L54
    mov rax, [rbp - 16]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L54:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L52
    ; L275: l_fin += 1;
    add qword [rbp - 16], 1
    jmp .L51
.L52:
    ; L276: si l_fin > l_ini:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L56
    ; L277: consola.escribir("  ");
    lea rax, [rel str_11]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L278: escribir_rango(l_ini, l_fin - l_ini);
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
    ; L279: consola.escribir("\n  ");
    lea rax, [rel str_12]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L280: variable k: ent64 = l_ini;
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
    ; L281: mientras k < pos:
.L57:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L58
    ; L282: variable ch: ent64 = ent64(fuente_src[k]);
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L283: si ch == 9:
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L60
    ; L284: consola.escribir("\t");
    lea rax, [rel str_13]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L59
.L60:
    mov rax, [rbp - 32]
    cmp rax, 128
    setl al
    movzx rax, al
    test rax, rax
    jnz .L62
    mov rax, [rbp - 32]
    cmp rax, 192
    setge al
    movzx rax, al
.L62:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L61
    ; L286: consola.escribir(" ");
    lea rax, [rel str_14]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L59
.L61:
.L59:
    ; L287: k += 1;
    add qword [rbp - 24], 1
    jmp .L57
.L58:
    ; L288: consola.escribir("^\n");
    lea rax, [rel str_15]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L55
.L56:
.L55:
    jmp .L45
.L46:
.L45:
    ; L289: sistema.terminalo(1);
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
    ; L292: si tok_tipo[idx_tok] == 3:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L65
    ; L293: error_en(tok_ini[idx_tok], msg, tok_ini[idx_tok], tok_len[idx_tok]);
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
    jmp .L64
.L65:
.L64:
    ; L294: error_en(tok_ini[idx_tok], msg, 0, 0);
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
    ; L297: variable k: ent64 = idx_tok - 1;
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    ; L298: si k < 0:
    cmp r15, 0
    jge .L68
    ; L299: k = 0;
    mov rax, 0
    mov r15, rax
    jmp .L67
.L68:
.L67:
    ; L300: error_en(tok_ini[k], msg, ini, len);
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
    ; L306: variable i: ent64 = 0;
    mov r13, 0
    ; L307: mientras s[i] != '\0':
.L70:
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L71
    ; L308: i += 1;
    add r13, 1
    jmp .L70
.L71:
    ; L309: retornar i;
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
    ; L312: variable i: ent64 = 0;
    mov r14, 0
    ; L313: mientras a[i] != '\0' && b[i] != '\0':
.L73:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L75
    mov rax, r14
    mov rcx, r13
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L75:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L74
    ; L314: si a[i] != b[i]:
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
    je .L77
    ; L315: retornar falso;
    xor rax, rax
    jmp .Lret_72
.L77:
    ; L316: i += 1;
    add r14, 1
    jmp .L73
.L74:
    ; L317: retornar a[i] == b[i];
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
.Lret_72:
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
    ; L320: variable i: ent64 = 0;
    mov r15, 0
    ; L321: mientras i < len:
.L79:
    cmp r15, r13
    jge .L80
    ; L322: si b[i] == '\0' || fuente_src[ini + i] != b[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L83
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
.L83:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L82
    ; L323: retornar falso;
    xor rax, rax
    jmp .Lret_78
.L82:
    ; L324: i += 1;
    add r15, 1
    jmp .L79
.L80:
    ; L325: retornar b[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_78:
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
    ; L328: si l1 != l2:
    cmp r13, r15
    je .L86
    ; L329: retornar falso;
    xor rax, rax
    jmp .Lret_84
.L86:
    ; L330: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L331: mientras i < l1:
.L87:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L88
    ; L332: si fuente_src[i1 + i] != fuente_src[i2 + i]:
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
    je .L90
    ; L333: retornar falso;
    xor rax, rax
    jmp .Lret_84
.L90:
    ; L334: i += 1;
    add qword [rbp - 8], 1
    jmp .L87
.L88:
    ; L335: retornar verdadero;
    mov rax, 1
.Lret_84:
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
    ; L341: retornar c >= '0' && c <= '9';
    mov rax, r12
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L92
    mov rax, r12
    cmp rax, 57
    setle al
    movzx rax, al
.L92:
    test rax, rax
    setne al
    movzx rax, al
    pop r12
    ret

global hu_es_letra
hu_es_letra:
    push r12
    mov r12, rcx
    ; L344: retornar (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
    mov rax, r12
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L94
    mov rax, r12
    cmp rax, 122
    setle al
    movzx rax, al
.L94:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L95
    mov rax, r12
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L96
    mov rax, r12
    cmp rax, 90
    setle al
    movzx rax, al
.L96:
    test rax, rax
    setne al
    movzx rax, al
.L95:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L97
    mov rax, r12
    cmp rax, 95
    sete al
    movzx rax, al
.L97:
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
    ; L350: si es_letra(src[i]):
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_letra
    add rsp, 32
    test rax, rax
    jz .L100
    ; L351: retornar 1;
    mov rax, 1
    jmp .Lret_98
.L100:
    ; L352: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L353: si b0 == 195 && (i + 1) < n:
    cmp rax, 195
    sete al
    movzx rax, al
    test rax, rax
    jz .L103
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L103:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L102
    ; L354: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 8], rax
    ; L355: si b1 >= 128 && b1 <= 191 && b1 != 151 && b1 != 183:
    mov rax, [rbp - 8]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L106
    mov rax, [rbp - 8]
    cmp rax, 191
    setle al
    movzx rax, al
.L106:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L107
    mov rax, [rbp - 8]
    cmp rax, 151
    setne al
    movzx rax, al
.L107:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L108
    mov rax, [rbp - 8]
    cmp rax, 183
    setne al
    movzx rax, al
.L108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L105
    ; L356: retornar 2;
    mov rax, 2
    jmp .Lret_98
.L105:
    jmp .L101
.L102:
.L101:
    ; L357: si (b0 == 196 || b0 == 197) && (i + 1) < n:
    mov rax, r15
    cmp rax, 196
    sete al
    movzx rax, al
    test rax, rax
    jnz .L111
    mov rax, r15
    cmp rax, 197
    sete al
    movzx rax, al
.L111:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L112
    mov rax, r13
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L112:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L110
    ; L358: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 16], rax
    ; L359: si b1 >= 128 && b1 <= 191:
    mov rax, [rbp - 16]
    cmp rax, 128
    setge al
    movzx rax, al
    test rax, rax
    jz .L115
    mov rax, [rbp - 16]
    cmp rax, 191
    setle al
    movzx rax, al
.L115:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L114
    ; L360: retornar 2;
    mov rax, 2
    jmp .Lret_98
.L114:
    jmp .L109
.L110:
.L109:
    ; L361: retornar 0;
    mov rax, 0
.Lret_98:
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
    ; L364: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L365: si b0 >= 240 && (i + 3) < n:
    cmp rax, 240
    setge al
    movzx rax, al
    test rax, rax
    jz .L119
    mov rax, r13
    add rax, 3
    cmp rax, r14
    setl al
    movzx rax, al
.L119:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L118
    ; L366: retornar 4;
    mov rax, 4
    jmp .Lret_116
.L118:
    ; L367: si b0 >= 224 && (i + 2) < n:
    mov rax, r15
    cmp rax, 224
    setge al
    movzx rax, al
    test rax, rax
    jz .L122
    mov rax, r13
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
.L122:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L121
    ; L368: retornar 3;
    mov rax, 3
    jmp .Lret_116
.L121:
    ; L369: si b0 >= 192 && (i + 1) < n:
    mov rax, r15
    cmp rax, 192
    setge al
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
    jz .L124
    ; L370: retornar 2;
    mov rax, 2
    jmp .Lret_116
.L124:
    ; L371: retornar 1;
    mov rax, 1
.Lret_116:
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
    ; L374: si rango_igual_cstr(ini, len, "codice") || rango_igual_cstr(ini, len, "códice"):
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
    jnz .L129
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
.L129:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L128
    ; L375: retornar 10;
    mov rax, 10
    jmp .Lret_126
.L128:
    ; L376: si rango_igual_cstr(ini, len, "funcion") || rango_igual_cstr(ini, len, "función"):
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
    jnz .L132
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
.L132:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L131
    ; L377: retornar 11;
    mov rax, 11
    jmp .Lret_126
.L131:
    ; L378: si rango_igual_cstr(ini, len, "variable"):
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
    jz .L134
    ; L379: retornar 12;
    mov rax, 12
    jmp .Lret_126
.L134:
    ; L380: si rango_igual_cstr(ini, len, "constante"):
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
    jz .L136
    ; L381: retornar 13;
    mov rax, 13
    jmp .Lret_126
.L136:
    ; L382: si rango_igual_cstr(ini, len, "global"):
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
    jz .L138
    ; L383: retornar 14;
    mov rax, 14
    jmp .Lret_126
.L138:
    ; L384: si rango_igual_cstr(ini, len, "publico") || rango_igual_cstr(ini, len, "público"):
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
    jnz .L141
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
.L141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L140
    ; L385: retornar 15;
    mov rax, 15
    jmp .Lret_126
.L140:
    ; L386: si rango_igual_cstr(ini, len, "exportar"):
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
    jz .L143
    ; L387: retornar 16;
    mov rax, 16
    jmp .Lret_126
.L143:
    ; L388: si rango_igual_cstr(ini, len, "externa"):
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
    jz .L145
    ; L389: retornar 17;
    mov rax, 17
    jmp .Lret_126
.L145:
    ; L390: si rango_igual_cstr(ini, len, "si"):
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
    jz .L147
    ; L391: retornar 18;
    mov rax, 18
    jmp .Lret_126
.L147:
    ; L392: si rango_igual_cstr(ini, len, "sino_si"):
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
    jz .L149
    ; L393: retornar 19;
    mov rax, 19
    jmp .Lret_126
.L149:
    ; L394: si rango_igual_cstr(ini, len, "sino"):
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
    jz .L151
    ; L395: retornar 20;
    mov rax, 20
    jmp .Lret_126
.L151:
    ; L396: si rango_igual_cstr(ini, len, "mientras"):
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
    jz .L153
    ; L397: retornar 21;
    mov rax, 21
    jmp .Lret_126
.L153:
    ; L398: si rango_igual_cstr(ini, len, "romper"):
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
    jz .L155
    ; L399: retornar 22;
    mov rax, 22
    jmp .Lret_126
.L155:
    ; L400: si rango_igual_cstr(ini, len, "continuar"):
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
    jz .L157
    ; L401: retornar 23;
    mov rax, 23
    jmp .Lret_126
.L157:
    ; L402: si rango_igual_cstr(ini, len, "retornar"):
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
    jz .L159
    ; L403: retornar 24;
    mov rax, 24
    jmp .Lret_126
.L159:
    ; L404: si rango_igual_cstr(ini, len, "verdadero"):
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
    jz .L161
    ; L405: retornar 25;
    mov rax, 25
    jmp .Lret_126
.L161:
    ; L406: si rango_igual_cstr(ini, len, "falso"):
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
    jz .L163
    ; L407: retornar 26;
    mov rax, 26
    jmp .Lret_126
.L163:
    ; L408: si rango_igual_cstr(ini, len, "nulo"):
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
    jz .L165
    ; L409: retornar 27;
    mov rax, 27
    jmp .Lret_126
.L165:
    ; L410: si rango_igual_cstr(ini, len, "ent64"):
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
    jz .L167
    ; L411: retornar 28;
    mov rax, 28
    jmp .Lret_126
.L167:
    ; L412: si rango_igual_cstr(ini, len, "nat8"):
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
    jz .L169
    ; L413: retornar 29;
    mov rax, 29
    jmp .Lret_126
.L169:
    ; L414: si rango_igual_cstr(ini, len, "carac"):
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
    jz .L171
    ; L415: retornar 30;
    mov rax, 30
    jmp .Lret_126
.L171:
    ; L416: si rango_igual_cstr(ini, len, "logico") || rango_igual_cstr(ini, len, "lógico"):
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
    jnz .L174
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
.L174:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L173
    ; L417: retornar 31;
    mov rax, 31
    jmp .Lret_126
.L173:
    ; L418: si rango_igual_cstr(ini, len, "texto"):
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
    jz .L176
    ; L419: retornar 32;
    mov rax, 32
    jmp .Lret_126
.L176:
    ; L420: si rango_igual_cstr(ini, len, "puntero"):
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
    jz .L178
    ; L421: retornar 33;
    mov rax, 33
    jmp .Lret_126
.L178:
    ; L422: si rango_igual_cstr(ini, len, "dir"):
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
    jz .L180
    ; L423: retornar 36;
    mov rax, 36
    jmp .Lret_126
.L180:
    ; L424: si rango_igual_cstr(ini, len, "real64"):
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
    jz .L182
    ; L425: retornar 37;
    mov rax, 37
    jmp .Lret_126
.L182:
    ; L426: si rango_igual_cstr(ini, len, "para"):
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
    jz .L184
    ; L427: retornar 38;
    mov rax, 38
    jmp .Lret_126
.L184:
    ; L428: si rango_igual_cstr(ini, len, "ent8"):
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
    jz .L186
    ; L429: retornar 40;
    mov rax, 40
    jmp .Lret_126
.L186:
    ; L430: si rango_igual_cstr(ini, len, "ent16"):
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
    jz .L188
    ; L431: retornar 41;
    mov rax, 41
    jmp .Lret_126
.L188:
    ; L432: si rango_igual_cstr(ini, len, "ent32"):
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
    jz .L190
    ; L433: retornar 42;
    mov rax, 42
    jmp .Lret_126
.L190:
    ; L434: si rango_igual_cstr(ini, len, "nat16"):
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
    jz .L192
    ; L435: retornar 43;
    mov rax, 43
    jmp .Lret_126
.L192:
    ; L436: si rango_igual_cstr(ini, len, "nat32"):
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
    jz .L194
    ; L437: retornar 44;
    mov rax, 44
    jmp .Lret_126
.L194:
    ; L438: si rango_igual_cstr(ini, len, "nat64"):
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
    jz .L196
    ; L439: retornar 45;
    mov rax, 45
    jmp .Lret_126
.L196:
    ; L440: si rango_igual_cstr(ini, len, "real32"):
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
    jz .L198
    ; L441: retornar 46;
    mov rax, 46
    jmp .Lret_126
.L198:
    ; L442: si rango_igual_cstr(ini, len, "estructura"):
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
    jz .L200
    ; L443: retornar 47;
    mov rax, 47
    jmp .Lret_126
.L200:
    ; L444: retornar 3;
    mov rax, 3
.Lret_126:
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
    ; L447: si num_tok >= 131070:
    mov rax, [rel glob_num_tok]
    cmp rax, 131070
    jl .L203
    ; L448: error_en(ini, "el archivo tiene demasiados símbolos", 0, 0);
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
    jmp .L202
.L203:
.L202:
    ; L449: tok_tipo[num_tok] = tipo;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L450: tok_ini[num_tok] = ini;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L451: tok_len[num_tok] = len;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L452: tok_val[num_tok] = val;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L453: num_tok += 1;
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
    ; L457: variable p: ent64 = i;
    mov rax, r13
    mov r15, rax
    ; L458: si src[p] == '#':
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L206
    ; L459: si (p + 2) < n && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    add rax, 2
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L209
    mov rax, r15
    add rax, 1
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
    jz .L210
    mov rax, r15
    add rax, 2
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
    jz .L208
    ; L460: p += 3;
    add r15, 3
    ; L461: mientras (p + 2) < n:
.L211:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L212
    ; L462: si src[p] == '#' && src[p + 1] == '#' && src[p + 2] == '#':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
    test rax, rax
    jz .L215
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L215:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L216
    mov rax, r15
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 35
    sete al
    movzx rax, al
.L216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L214
    ; L463: retornar p + 3;
    mov rax, r15
    add rax, 3
    jmp .Lret_204
.L214:
    ; L464: p += 1;
    add r15, 1
    jmp .L211
.L212:
    ; L465: error_en(i, "comentario '###' sin cerrar", 0, 0);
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
    jmp .L207
.L208:
.L207:
    ; L466: mientras p < n && src[p] != '\n':
.L217:
    mov rax, r15
    cmp rax, r14
    setl al
    movzx rax, al
    test rax, rax
    jz .L219
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L218
    ; L467: p += 1;
    add r15, 1
    jmp .L217
.L218:
    ; L468: retornar p;
    mov rax, r15
    jmp .Lret_204
.L206:
    ; L469: si src[p] == '/' && (p + 1) < n && src[p + 1] == '*':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L222
    mov rax, r15
    add rax, 1
    cmp rax, r14
    setl al
    movzx rax, al
.L222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L223
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
.L223:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L221
    ; L470: p += 2;
    add r15, 2
    ; L471: mientras (p + 1) < n:
.L224:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L225
    ; L472: si src[p] == '*' && src[p + 1] == '/':
    mov rax, r15
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L228
    mov rax, r15
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
.L228:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L227
    ; L473: retornar p + 2;
    mov rax, r15
    add rax, 2
    jmp .Lret_204
.L227:
    ; L474: p += 1;
    add r15, 1
    jmp .L224
.L225:
    ; L475: error_en(i, "comentario '/*' sin cerrar", 0, 0);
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
    jmp .L220
.L221:
.L220:
    ; L476: retornar i;
    mov rax, r13
.Lret_204:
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
    ; L480: variable v: ent64 = ent64(c);
    mov rax, r12
    mov r13, rax
    ; L481: si v >= 48 && v <= 57:
    cmp rax, 48
    setge al
    movzx rax, al
    test rax, rax
    jz .L232
    mov rax, r13
    cmp rax, 57
    setle al
    movzx rax, al
.L232:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L231
    ; L482: retornar v - 48;
    mov rax, r13
    sub rax, 48
    jmp .Lret_229
.L231:
    ; L483: si v >= 65 && v <= 70:
    mov rax, r13
    cmp rax, 65
    setge al
    movzx rax, al
    test rax, rax
    jz .L235
    mov rax, r13
    cmp rax, 70
    setle al
    movzx rax, al
.L235:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L234
    ; L484: retornar v - 55;
    mov rax, r13
    sub rax, 55
    jmp .Lret_229
.L234:
    ; L485: si v >= 97 && v <= 102:
    mov rax, r13
    cmp rax, 97
    setge al
    movzx rax, al
    test rax, rax
    jz .L238
    mov rax, r13
    cmp rax, 102
    setle al
    movzx rax, al
.L238:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L237
    ; L486: retornar v - 87;
    mov rax, r13
    sub rax, 87
    jmp .Lret_229
.L237:
    ; L487: retornar -1;
    mov rax, 1
    neg rax
.Lret_229:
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
    mov r12, rcx
    mov r13, rdx
    ; L490: variable src: texto = dir(buf_fuente_total);
    lea rax, [rel glob_buf_fuente_total]
    mov r14, rax
    ; L491: variable n: ent64 = base_off + len;
    mov rax, r12
    add rax, r13
    mov r15, rax
    ; L492: variable i: ent64 = base_off;
    mov rax, r12
    mov [rbp - 8], rax
    ; L493: variable al_inicio: ent64 = 1;
    mov rax, 1
    mov [rbp - 16], rax
    ; L494: variable tope: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L495: variable agrup: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L496: pila_sangria[0] = 0;
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L499: si len >= 3 && ent64(src[i]) == 239 && ent64(src[i + 1]) == 187 && ent64(src[i + 2]) == 191:
    mov rax, r13
    cmp rax, 3
    setge al
    movzx rax, al
    test rax, rax
    jz .L242
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 239
    sete al
    movzx rax, al
.L242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L243
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 187
    sete al
    movzx rax, al
.L243:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L244
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 191
    sete al
    movzx rax, al
.L244:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L241
    ; L500: i += 3;
    add qword [rbp - 8], 3
    jmp .L240
.L241:
.L240:
    ; L502: mientras i < n:
.L245:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L246
    ; L503: si al_inicio == 1:
    mov rax, [rbp - 16]
    cmp rax, 1
    jne .L248
    ; L504: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L250
    ; L505: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L249
.L250:
    ; L507: variable esp: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L508: mientras i < n && src[i] == ' ':
.L251:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L253
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
.L253:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L252
    ; L509: esp += 1;
    add qword [rbp - 40], 1
    ; L510: i += 1;
    add qword [rbp - 8], 1
    jmp .L251
.L252:
    ; L511: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L255
    ; L512: romper;
    jmp .L246
.L255:
    ; L513: si src[i] == '\n' || src[i] == 13:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L258
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L258:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L257
    ; L514: i += 1;
    add qword [rbp - 8], 1
    ; L515: continuar;
    jmp .L245
.L257:
    ; L516: si src[i] == '\t':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L260
    ; L517: error_en(i, "tabulador prohibido en la sangría; usa espacios (ejemplo: 4 espacios)", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L259
.L260:
.L259:
    ; L518: variable tras: ent64 = saltar_comentario(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_saltar_comentario
    add rsp, 32
    mov [rbp - 48], rax
    ; L519: si tras != i:
    mov rax, [rbp - 48]
    cmp rax, [rbp - 8]
    je .L262
    ; L520: i = tras;
    mov rax, [rbp - 48]
    mov qword [rbp - 8], rax
    ; L521: continuar;
    jmp .L245
.L262:
    ; L522: al_inicio = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    ; L523: variable actual: ent64 = pila_sangria[tope];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L524: si esp > actual:
    mov rax, [rbp - 40]
    cmp rax, [rbp - 56]
    jle .L264
    ; L525: si tope >= 62:
    mov rax, [rbp - 24]
    cmp rax, 62
    jl .L266
    ; L526: error_en(i, "demasiados niveles de sangría", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L265
.L266:
.L265:
    ; L527: tope += 1;
    add qword [rbp - 24], 1
    ; L528: pila_sangria[tope] = esp;
    mov rax, [rbp - 24]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L529: agregar_tok(1, i, 0, 0);
    mov rax, 1
    push rax
    mov rax, [rbp - 8]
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
    jmp .L263
.L264:
    ; L531: mientras esp < pila_sangria[tope] && tope > 0:
.L267:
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
    jz .L269
    mov rax, [rbp - 24]
    cmp rax, 0
    setg al
    movzx rax, al
.L269:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L268
    ; L532: tope -= 1;
    sub qword [rbp - 24], 1
    ; L533: agregar_tok(2, i, 0, 0);
    mov rax, 2
    push rax
    mov rax, [rbp - 8]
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
    jmp .L267
.L268:
    ; L534: si esp != pila_sangria[tope]:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L271
    ; L535: error_en(i, "sangría inconsistente; alinea el bloque con el mismo número de espacios", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L270
.L271:
.L270:
.L263:
.L249:
    jmp .L247
.L248:
.L247:
    ; L537: si i >= n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jl .L273
    ; L538: romper;
    jmp .L246
.L273:
    ; L540: variable c: carac = src[i];
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 64], rax
    ; L541: si c == ' ' || c == '\t' || c == 13:
    movzx eax, byte [rbp - 64]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L276
    movzx eax, byte [rbp - 64]
    cmp rax, 9
    sete al
    movzx rax, al
.L276:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L277
    movzx eax, byte [rbp - 64]
    cmp rax, 13
    sete al
    movzx rax, al
.L277:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L275
    ; L542: i += 1;
    add qword [rbp - 8], 1
    ; L543: continuar;
    jmp .L245
.L275:
    ; L544: si c == '\n':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L279
    ; L545: i += 1;
    add qword [rbp - 8], 1
    ; L546: al_inicio = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    ; L547: continuar;
    jmp .L245
.L279:
    ; L548: variable tras_c: ent64 = saltar_comentario(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_saltar_comentario
    add rsp, 32
    mov [rbp - 72], rax
    ; L549: si tras_c != i:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 8]
    je .L281
    ; L550: i = tras_c;
    mov rax, [rbp - 72]
    mov qword [rbp - 8], rax
    ; L551: continuar;
    jmp .L245
.L281:
    ; L553: si c == '"':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L283
    ; L554: i += 1;
    add qword [rbp - 8], 1
    ; L555: variable c_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 80], rax
    ; L556: mientras i < n && src[i] != '"' && src[i] != '\n':
.L284:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L286
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L286:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L287
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L287:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L285
    ; L557: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L290
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L290:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L289
    ; L558: i += 2;
    add qword [rbp - 8], 2
    ; L559: continuar;
    jmp .L284
.L289:
    ; L560: i += 1;
    add qword [rbp - 8], 1
    jmp .L284
.L285:
    ; L561: variable c_len: ent64 = i - c_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L562: si i >= n || src[i] != '"':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L293
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 34
    setne al
    movzx rax, al
.L293:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L292
    ; L563: error_en(c_ini, "cadena de texto sin cerrar", 0, 0);
    mov rax, [rbp - 80]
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
    jmp .L291
.L292:
.L291:
    ; L564: i += 1;
    add qword [rbp - 8], 1
    ; L565: agregar_tok(5, c_ini, c_len, 0);
    mov rax, 5
    push rax
    mov rax, [rbp - 80]
    push rax
    mov rax, [rbp - 88]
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
    ; L566: continuar;
    jmp .L245
.L283:
    ; L568: si c == '\'':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L295
    ; L569: i += 1;
    add qword [rbp - 8], 1
    ; L570: variable cv: ent64 = 0;
    mov rax, 0
    mov [rbp - 96], rax
    ; L571: si i < n:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L297
    ; L572: si src[i] == '\\' && (i + 1) < n:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L300
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L300:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L299
    ; L573: i += 1;
    add qword [rbp - 8], 1
    ; L574: si src[i] == 'n':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L302
    ; L575: cv = 10;
    mov rax, 10
    mov qword [rbp - 96], rax
    jmp .L301
.L302:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L303
    ; L577: cv = 9;
    mov rax, 9
    mov qword [rbp - 96], rax
    jmp .L301
.L303:
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L304
    ; L579: cv = 0;
    mov rax, 0
    mov qword [rbp - 96], rax
    jmp .L301
.L304:
    ; L581: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L301:
    jmp .L298
.L299:
    ; L583: cv = ent64(src[i]);
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 96], rax
.L298:
    ; L584: i += 1;
    add qword [rbp - 8], 1
    jmp .L296
.L297:
.L296:
    ; L585: si i >= n || src[i] != '\'':
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L307
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 39
    setne al
    movzx rax, al
.L307:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L306
    ; L586: error_en(i - 1, "literal de carácter mal formado (ejemplo: 'a' o '\\n')", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L305
.L306:
.L305:
    ; L587: i += 1;
    add qword [rbp - 8], 1
    ; L588: agregar_tok(6, i - 1, 0, cv);
    mov rax, 6
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 96]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    ; L589: continuar;
    jmp .L245
.L295:
    ; L591: si es_digito(c):
    movzx eax, byte [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L309
    ; L592: variable val: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L593: variable base: ent64 = 10;
    mov rax, 10
    mov [rbp - 112], rax
    ; L594: si c == '0' && (i + 1) < n:
    movzx eax, byte [rbp - 64]
    cmp rax, 48
    sete al
    movzx rax, al
    test rax, rax
    jz .L312
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
.L312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L311
    ; L595: si src[i + 1] == 'x' || src[i + 1] == 'X':
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
    test rax, rax
    jnz .L315
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 88
    sete al
    movzx rax, al
.L315:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L314
    ; L596: base = 16;
    mov rax, 16
    mov qword [rbp - 112], rax
    jmp .L313
.L314:
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 98
    sete al
    movzx rax, al
    test rax, rax
    jnz .L317
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 66
    sete al
    movzx rax, al
.L317:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L316
    ; L598: base = 2;
    mov rax, 2
    mov qword [rbp - 112], rax
    jmp .L313
.L316:
.L313:
    jmp .L310
.L311:
.L310:
    ; L599: si base != 10:
    mov rax, [rbp - 112]
    cmp rax, 10
    je .L319
    ; L600: i += 2;
    add qword [rbp - 8], 2
    ; L601: variable digitos: ent64 = 0;
    mov rax, 0
    mov [rbp - 120], rax
    ; L602: variable significativos: ent64 = 0;
    mov rax, 0
    mov [rbp - 128], rax
    ; L603: mientras i < n && (src[i] == '_' || (valor_digito(src[i]) >= 0 && valor_digito(src[i]) < base)):
.L320:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L322
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
    test rax, rax
    jnz .L323
    mov rax, [rbp - 8]
    mov rcx, r14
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
    jz .L324
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    cmp rax, [rbp - 112]
    setl al
    movzx rax, al
.L324:
    test rax, rax
    setne al
    movzx rax, al
.L323:
    test rax, rax
    setne al
    movzx rax, al
.L322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L321
    ; L604: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L326
    ; L605: val = val * base + valor_digito(src[i]);
    mov rax, [rbp - 104]
    imul rax, [rbp - 112]
    push rax
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_valor_digito
    add rsp, 32
    pop rcx
    add rax, rcx
    mov qword [rbp - 104], rax
    ; L606: digitos += 1;
    add qword [rbp - 120], 1
    ; L607: si val != 0:
    mov rax, [rbp - 104]
    cmp rax, 0
    je .L328
    ; L608: significativos += 1;
    add qword [rbp - 128], 1
    jmp .L327
.L328:
.L327:
    jmp .L325
.L326:
.L325:
    ; L609: i += 1;
    add qword [rbp - 8], 1
    jmp .L320
.L321:
    ; L610: si digitos == 0 || (base == 16 && significativos > 16) || (base == 2 && significativos > 64):
    mov rax, [rbp - 120]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L331
    mov rax, [rbp - 112]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L332
    mov rax, [rbp - 128]
    cmp rax, 16
    setg al
    movzx rax, al
.L332:
    test rax, rax
    setne al
    movzx rax, al
.L331:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L333
    mov rax, [rbp - 112]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L334
    mov rax, [rbp - 128]
    cmp rax, 64
    setg al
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
    jz .L330
    ; L611: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L329
.L330:
.L329:
    ; L612: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L337
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L338
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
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
.L338:
    test rax, rax
    setne al
    movzx rax, al
.L337:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L336
    ; L613: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L335
.L336:
.L335:
    ; L614: agregar_tok(4, i - 1, 0, val);
    mov rax, 4
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 104]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    ; L615: continuar;
    jmp .L245
.L319:
    ; L616: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
.L339:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L341
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L342
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L342:
    test rax, rax
    setne al
    movzx rax, al
.L341:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L340
    ; L617: si src[i] != '_':
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L344
    ; L618: val = val * 10 + (ent64(src[i]) - 48);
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
    jmp .L343
.L344:
.L343:
    ; L619: i += 1;
    add qword [rbp - 8], 1
    jmp .L339
.L340:
    ; L620: si (i + 1) < n && src[i] == '.' && es_digito(src[i + 1]):
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L347
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
.L347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L348
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L348:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L346
    ; L622: variable r_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 136], rax
    ; L623: mientras r_ini > 0 && (es_digito(src[r_ini - 1]) || src[r_ini - 1] == '_'):
.L349:
    mov rax, [rbp - 136]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L351
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L352
    mov rax, [rbp - 136]
    sub rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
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
    ; L624: r_ini -= 1;
    sub qword [rbp - 136], 1
    jmp .L349
.L350:
    ; L625: i += 1;
    add qword [rbp - 8], 1
    ; L626: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
.L353:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L355
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L356
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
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
    ; L627: i += 1;
    add qword [rbp - 8], 1
    jmp .L353
.L354:
    ; L628: si i < n && (src[i] == 'e' || src[i] == 'E'):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L359
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
    test rax, rax
    jnz .L360
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 69
    sete al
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
    jz .L358
    ; L629: i += 1;
    add qword [rbp - 8], 1
    ; L630: si i < n && (src[i] == '+' || src[i] == '-'):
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
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jnz .L364
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 45
    sete al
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
    ; L631: i += 1;
    add qword [rbp - 8], 1
    jmp .L361
.L362:
.L361:
    ; L632: si i >= n || !es_digito(src[i]):
    mov rax, [rbp - 8]
    cmp rax, r15
    setge al
    movzx rax, al
    test rax, rax
    jnz .L367
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    sete al
    movzx rax, al
.L367:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L366
    ; L633: error_en(i - 1, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L365
.L366:
.L365:
    ; L634: mientras i < n && es_digito(src[i]):
.L368:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L370
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
.L370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L369
    ; L635: i += 1;
    add qword [rbp - 8], 1
    jmp .L368
.L369:
    jmp .L357
.L358:
.L357:
    ; L636: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L373
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jnz .L374
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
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
.L374:
    test rax, rax
    setne al
    movzx rax, al
.L373:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L372
    ; L637: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L371
.L372:
.L371:
    ; L638: agregar_tok(7, r_ini, i - r_ini, 0);
    mov rax, 7
    push rax
    mov rax, [rbp - 136]
    push rax
    mov rax, [rbp - 8]
    sub rax, [rbp - 136]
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
    ; L639: continuar;
    jmp .L245
.L346:
    ; L640: si i < n && len_letra_utf8(src, i, n) > 0:
    mov rax, [rbp - 8]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L377
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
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
.L377:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L376
    ; L641: error_en(i, "número mal formado", 0, 0);
    mov rax, [rbp - 8]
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
    jmp .L375
.L376:
.L375:
    ; L642: agregar_tok(4, i - 1, 0, val);
    mov rax, 4
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 104]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    ; L643: continuar;
    jmp .L245
.L309:
    ; L645: variable ll: ent64 = len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    mov [rbp - 144], rax
    ; L646: si ll > 0:
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L379
    ; L647: variable p_ini: ent64 = i;
    mov rax, [rbp - 8]
    mov [rbp - 152], rax
    ; L648: i += ll;
    mov rax, [rbp - 144]
    add qword [rbp - 8], rax
    ; L649: mientras i < n:
.L380:
    mov rax, [rbp - 8]
    cmp rax, r15
    jge .L381
    ; L650: si es_digito(src[i]):
    mov rax, [rbp - 8]
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L383
    ; L651: i += 1;
    add qword [rbp - 8], 1
    jmp .L382
.L383:
    ; L653: variable l2: ent64 = len_letra_utf8(src, i, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_letra_utf8
    add rsp, 32
    mov [rbp - 160], rax
    ; L654: si l2 > 0:
    mov rax, [rbp - 160]
    cmp rax, 0
    jle .L385
    ; L655: i += l2;
    mov rax, [rbp - 160]
    add qword [rbp - 8], rax
    jmp .L384
.L385:
    ; L657: romper;
    jmp .L381
.L384:
.L382:
    jmp .L380
.L381:
    ; L658: variable p_len: ent64 = i - p_ini;
    mov rax, [rbp - 8]
    sub rax, [rbp - 152]
    mov [rbp - 168], rax
    ; L659: variable kw: ent64 = buscar_kw(p_ini, p_len);
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 168]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_kw
    add rsp, 32
    mov [rbp - 176], rax
    ; L660: agregar_tok(kw, p_ini, p_len, 0);
    mov rax, [rbp - 176]
    push rax
    mov rax, [rbp - 152]
    push rax
    mov rax, [rbp - 168]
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
    ; L661: continuar;
    jmp .L245
.L379:
    ; L663: variable sig: carac = '\0';
    mov rax, 0
    mov [rbp - 184], rax
    ; L664: si (i + 1) < n:
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, r15
    jge .L387
    ; L665: sig = src[i + 1];
    mov rax, [rbp - 8]
    add rax, 1
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 184], rax
    jmp .L386
.L387:
.L386:
    ; L667: variable ter: carac = '\0';
    mov rax, 0
    mov [rbp - 192], rax
    ; L668: si (i + 2) < n:
    mov rax, [rbp - 8]
    add rax, 2
    cmp rax, r15
    jge .L389
    ; L669: ter = src[i + 2];
    mov rax, [rbp - 8]
    add rax, 2
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 192], rax
    jmp .L388
.L389:
.L388:
    ; L670: si c == '<' && sig == '<':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L392
    movzx eax, byte [rbp - 184]
    cmp rax, 60
    sete al
    movzx rax, al
.L392:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L391
    ; L671: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L394
    ; L672: agregar_tok(90, i, 3, 0);
    mov rax, 90
    push rax
    mov rax, [rbp - 8]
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
    ; L673: i += 3;
    add qword [rbp - 8], 3
    jmp .L393
.L394:
    ; L675: agregar_tok(81, i, 2, 0);
    mov rax, 81
    push rax
    mov rax, [rbp - 8]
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
    ; L676: i += 2;
    add qword [rbp - 8], 2
.L393:
    ; L677: continuar;
    jmp .L245
.L391:
    ; L678: si c == '>' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L397
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L397:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L396
    ; L679: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L399
    ; L680: agregar_tok(91, i, 3, 0);
    mov rax, 91
    push rax
    mov rax, [rbp - 8]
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
    ; L681: i += 3;
    add qword [rbp - 8], 3
    jmp .L398
.L399:
    ; L683: agregar_tok(82, i, 2, 0);
    mov rax, 82
    push rax
    mov rax, [rbp - 8]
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
    ; L684: i += 2;
    add qword [rbp - 8], 2
.L398:
    ; L685: continuar;
    jmp .L245
.L396:
    ; L686: si c == '.' && sig == '.':
    movzx eax, byte [rbp - 64]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L402
    movzx eax, byte [rbp - 184]
    cmp rax, 46
    sete al
    movzx rax, al
.L402:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L401
    ; L687: si ter == '=':
    movzx eax, byte [rbp - 192]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L404
    ; L688: agregar_tok(95, i, 3, 0);
    mov rax, 95
    push rax
    mov rax, [rbp - 8]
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
    ; L689: i += 3;
    add qword [rbp - 8], 3
    jmp .L403
.L404:
    ; L691: agregar_tok(94, i, 2, 0);
    mov rax, 94
    push rax
    mov rax, [rbp - 8]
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
    ; L692: i += 2;
    add qword [rbp - 8], 2
.L403:
    ; L693: continuar;
    jmp .L245
.L401:
    ; L694: si c == '&' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L407
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L407:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L406
    ; L695: agregar_tok(87, i, 2, 0);
    mov rax, 87
    push rax
    mov rax, [rbp - 8]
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
    ; L696: i += 2;
    add qword [rbp - 8], 2
    ; L697: continuar;
    jmp .L245
.L406:
    ; L698: si c == '|' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L410
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L410:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L409
    ; L699: agregar_tok(88, i, 2, 0);
    mov rax, 88
    push rax
    mov rax, [rbp - 8]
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
    ; L700: i += 2;
    add qword [rbp - 8], 2
    ; L701: continuar;
    jmp .L245
.L409:
    ; L702: si c == '^' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 94
    sete al
    movzx rax, al
    test rax, rax
    jz .L413
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L413:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L412
    ; L703: agregar_tok(89, i, 2, 0);
    mov rax, 89
    push rax
    mov rax, [rbp - 8]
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
    ; L704: i += 2;
    add qword [rbp - 8], 2
    ; L705: continuar;
    jmp .L245
.L412:
    ; L706: si c == '-' && sig == '>':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L416
    movzx eax, byte [rbp - 184]
    cmp rax, 62
    sete al
    movzx rax, al
.L416:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L415
    ; L707: agregar_tok(83, i, 2, 0);
    mov rax, 83
    push rax
    mov rax, [rbp - 8]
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
    ; L708: i += 2;
    add qword [rbp - 8], 2
    ; L709: continuar;
    jmp .L245
.L415:
    ; L710: si c == '<' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jz .L419
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L419:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L418
    ; L711: agregar_tok(62, i, 2, 0);
    mov rax, 62
    push rax
    mov rax, [rbp - 8]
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
    ; L712: i += 2;
    add qword [rbp - 8], 2
    ; L713: continuar;
    jmp .L245
.L418:
    ; L714: si c == '>' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jz .L422
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L422:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L421
    ; L715: agregar_tok(63, i, 2, 0);
    mov rax, 63
    push rax
    mov rax, [rbp - 8]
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
    ; L716: i += 2;
    add qword [rbp - 8], 2
    ; L717: continuar;
    jmp .L245
.L421:
    ; L718: si c == '=' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 61
    sete al
    movzx rax, al
    test rax, rax
    jz .L425
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L425:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L424
    ; L719: agregar_tok(64, i, 2, 0);
    mov rax, 64
    push rax
    mov rax, [rbp - 8]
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
    ; L720: i += 2;
    add qword [rbp - 8], 2
    ; L721: continuar;
    jmp .L245
.L424:
    ; L722: si c == '!' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 33
    sete al
    movzx rax, al
    test rax, rax
    jz .L428
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L428:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L427
    ; L723: agregar_tok(65, i, 2, 0);
    mov rax, 65
    push rax
    mov rax, [rbp - 8]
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
    ; L724: i += 2;
    add qword [rbp - 8], 2
    ; L725: continuar;
    jmp .L245
.L427:
    ; L726: si c == '+' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 43
    sete al
    movzx rax, al
    test rax, rax
    jz .L431
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L431:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L430
    ; L727: agregar_tok(67, i, 2, 0);
    mov rax, 67
    push rax
    mov rax, [rbp - 8]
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
    ; L728: i += 2;
    add qword [rbp - 8], 2
    ; L729: continuar;
    jmp .L245
.L430:
    ; L730: si c == '-' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 45
    sete al
    movzx rax, al
    test rax, rax
    jz .L434
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L434:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L433
    ; L731: agregar_tok(68, i, 2, 0);
    mov rax, 68
    push rax
    mov rax, [rbp - 8]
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
    ; L732: i += 2;
    add qword [rbp - 8], 2
    ; L733: continuar;
    jmp .L245
.L433:
    ; L734: si c == '*' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 42
    sete al
    movzx rax, al
    test rax, rax
    jz .L437
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L437:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L436
    ; L735: agregar_tok(84, i, 2, 0);
    mov rax, 84
    push rax
    mov rax, [rbp - 8]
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
    ; L736: i += 2;
    add qword [rbp - 8], 2
    ; L737: continuar;
    jmp .L245
.L436:
    ; L738: si c == '/' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jz .L440
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L440:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L439
    ; L739: agregar_tok(85, i, 2, 0);
    mov rax, 85
    push rax
    mov rax, [rbp - 8]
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
    ; L740: i += 2;
    add qword [rbp - 8], 2
    ; L741: continuar;
    jmp .L245
.L439:
    ; L742: si c == '%' && sig == '=':
    movzx eax, byte [rbp - 64]
    cmp rax, 37
    sete al
    movzx rax, al
    test rax, rax
    jz .L443
    movzx eax, byte [rbp - 184]
    cmp rax, 61
    sete al
    movzx rax, al
.L443:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L442
    ; L743: agregar_tok(86, i, 2, 0);
    mov rax, 86
    push rax
    mov rax, [rbp - 8]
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
    ; L744: i += 2;
    add qword [rbp - 8], 2
    ; L745: continuar;
    jmp .L245
.L442:
    ; L746: si c == '&' && sig == '&':
    movzx eax, byte [rbp - 64]
    cmp rax, 38
    sete al
    movzx rax, al
    test rax, rax
    jz .L446
    movzx eax, byte [rbp - 184]
    cmp rax, 38
    sete al
    movzx rax, al
.L446:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L445
    ; L747: agregar_tok(74, i, 2, 0);
    mov rax, 74
    push rax
    mov rax, [rbp - 8]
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
    ; L748: i += 2;
    add qword [rbp - 8], 2
    ; L749: continuar;
    jmp .L245
.L445:
    ; L750: si c == '|' && sig == '|':
    movzx eax, byte [rbp - 64]
    cmp rax, 124
    sete al
    movzx rax, al
    test rax, rax
    jz .L449
    movzx eax, byte [rbp - 184]
    cmp rax, 124
    sete al
    movzx rax, al
.L449:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L448
    ; L751: agregar_tok(75, i, 2, 0);
    mov rax, 75
    push rax
    mov rax, [rbp - 8]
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
    ; L752: i += 2;
    add qword [rbp - 8], 2
    ; L753: continuar;
    jmp .L245
.L448:
    ; L755: i += 1;
    add qword [rbp - 8], 1
    ; L756: si c == ':':
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L451
    ; L757: agregar_tok(50, i - 1, 1, 0);
    mov rax, 50
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L451:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 59
    pop rcx
    cmp rcx, rax
    jne .L452
    ; L759: agregar_tok(51, i - 1, 1, 0);
    mov rax, 51
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L452:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 40
    pop rcx
    cmp rcx, rax
    jne .L453
    ; L761: agrup += 1;
    add qword [rbp - 32], 1
    ; L762: agregar_tok(52, i - 1, 1, 0);
    mov rax, 52
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L453:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 41
    pop rcx
    cmp rcx, rax
    jne .L454
    ; L764: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L456
    ; L765: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L455
.L456:
.L455:
    ; L766: agregar_tok(53, i - 1, 1, 0);
    mov rax, 53
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L454:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 91
    pop rcx
    cmp rcx, rax
    jne .L457
    ; L768: agrup += 1;
    add qword [rbp - 32], 1
    ; L769: agregar_tok(54, i - 1, 1, 0);
    mov rax, 54
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L457:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 93
    pop rcx
    cmp rcx, rax
    jne .L458
    ; L771: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L460
    ; L772: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L459
.L460:
.L459:
    ; L773: agregar_tok(55, i - 1, 1, 0);
    mov rax, 55
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L458:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 123
    pop rcx
    cmp rcx, rax
    jne .L461
    ; L775: agrup += 1;
    add qword [rbp - 32], 1
    ; L776: agregar_tok(56, i - 1, 1, 0);
    mov rax, 56
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L461:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 125
    pop rcx
    cmp rcx, rax
    jne .L462
    ; L778: si agrup > 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    jle .L464
    ; L779: agrup -= 1;
    sub qword [rbp - 32], 1
    jmp .L463
.L464:
.L463:
    ; L780: agregar_tok(57, i - 1, 1, 0);
    mov rax, 57
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L462:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 44
    pop rcx
    cmp rcx, rax
    jne .L465
    ; L782: agregar_tok(58, i - 1, 1, 0);
    mov rax, 58
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L465:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 46
    pop rcx
    cmp rcx, rax
    jne .L466
    ; L784: agregar_tok(59, i - 1, 1, 0);
    mov rax, 59
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L466:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 60
    pop rcx
    cmp rcx, rax
    jne .L467
    ; L786: agregar_tok(60, i - 1, 1, 0);
    mov rax, 60
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L467:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 62
    pop rcx
    cmp rcx, rax
    jne .L468
    ; L788: agregar_tok(61, i - 1, 1, 0);
    mov rax, 61
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L468:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L469
    ; L790: agregar_tok(66, i - 1, 1, 0);
    mov rax, 66
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L469:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 43
    pop rcx
    cmp rcx, rax
    jne .L470
    ; L792: agregar_tok(69, i - 1, 1, 0);
    mov rax, 69
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L470:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 45
    pop rcx
    cmp rcx, rax
    jne .L471
    ; L794: agregar_tok(70, i - 1, 1, 0);
    mov rax, 70
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L471:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 42
    pop rcx
    cmp rcx, rax
    jne .L472
    ; L796: agregar_tok(71, i - 1, 1, 0);
    mov rax, 71
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L472:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 47
    pop rcx
    cmp rcx, rax
    jne .L473
    ; L798: agregar_tok(72, i - 1, 1, 0);
    mov rax, 72
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L473:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 37
    pop rcx
    cmp rcx, rax
    jne .L474
    ; L800: agregar_tok(73, i - 1, 1, 0);
    mov rax, 73
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L474:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 33
    pop rcx
    cmp rcx, rax
    jne .L475
    ; L802: agregar_tok(76, i - 1, 1, 0);
    mov rax, 76
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L475:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 38
    pop rcx
    cmp rcx, rax
    jne .L476
    ; L804: agregar_tok(77, i - 1, 1, 0);
    mov rax, 77
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L476:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 124
    pop rcx
    cmp rcx, rax
    jne .L477
    ; L806: agregar_tok(78, i - 1, 1, 0);
    mov rax, 78
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L477:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 94
    pop rcx
    cmp rcx, rax
    jne .L478
    ; L808: agregar_tok(79, i - 1, 1, 0);
    mov rax, 79
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L478:
    movzx eax, byte [rbp - 64]
    push rax
    mov rax, 126
    pop rcx
    cmp rcx, rax
    jne .L479
    ; L810: agregar_tok(80, i - 1, 1, 0);
    mov rax, 80
    push rax
    mov rax, [rbp - 8]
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
    jmp .L450
.L479:
    ; L812: variable clen: ent64 = len_utf8_car(src, i - 1, n);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_len_utf8_car
    add rsp, 32
    mov [rbp - 200], rax
    ; L813: error_en(i - 1, "carácter no reconocido", i - 1, clen);
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    lea rax, [rel str_68]
    push rax
    mov rax, [rbp - 8]
    sub rax, 1
    push rax
    mov rax, [rbp - 200]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
.L450:
    jmp .L245
.L246:
    ; L815: mientras tope > 0:
.L480:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L481
    ; L816: tope -= 1;
    sub qword [rbp - 24], 1
    ; L817: agregar_tok(2, i, 0, 0);
    mov rax, 2
    push rax
    mov rax, [rbp - 8]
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
    jmp .L480
.L481:
    ; L818: retornar num_tok;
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
    mov r12, rcx
    ; L821: variable m: ent64 = 0;
    mov r13, 0
    ; L822: mientras m < num_umod:
.L483:
    mov rax, r13
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L484
    ; L823: si umod_ruta_len[m] == r_len:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_umod_ruta_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    jne .L486
    ; L824: variable k: ent64 = 0;
    mov r14, 0
    ; L825: variable ig: ent64 = 1;
    mov r15, 1
    ; L826: mientras k < r_len:
.L487:
    cmp r14, r12
    jge .L488
    ; L827: si umod_ruta_buf[umod_ruta_ini[m] + k] != msg_buf[k]:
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
    je .L490
    ; L828: ig = 0;
    mov rax, 0
    mov r15, rax
    ; L829: romper;
    jmp .L488
.L490:
    ; L830: k += 1;
    add r14, 1
    jmp .L487
.L488:
    ; L831: si ig == 1:
    cmp r15, 1
    jne .L492
    ; L832: retornar m;
    mov rax, r13
    jmp .Lret_482
.L492:
    jmp .L485
.L486:
.L485:
    ; L833: m += 1;
    add r13, 1
    jmp .L483
.L484:
    ; L834: retornar -1;
    mov rax, 1
    neg rax
.Lret_482:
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
    mov r12, rcx
    ; L837: variable ini: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov r13, rax
    ; L838: variable k: ent64 = 0;
    mov r14, 0
    ; L839: mientras src[k] != '\0':
.L494:
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L495
    ; L840: si pos_fuente_total >= 2097150:
    mov rax, [rel glob_pos_fuente_total]
    cmp rax, 2097150
    jl .L497
    ; L841: error_en(0, "el código fuente total supera 2 MB", 0, 0);
    mov rax, 0
    push rax
    lea rax, [rel str_69]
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
    jmp .L496
.L497:
.L496:
    ; L842: buf_fuente_total[pos_fuente_total] = src[k];
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L843: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L844: k += 1;
    add r14, 1
    jmp .L494
.L495:
    ; L845: buf_fuente_total[pos_fuente_total] = '\0';
    mov rax, [rel glob_pos_fuente_total]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_buf_fuente_total]
    add rcx, rdx
    mov [rcx], al
    ; L846: pos_fuente_total += 1;
    add qword [rel glob_pos_fuente_total], 1
    ; L847: retornar ini;
    mov rax, r13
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
    mov r12, rcx
    ; L850: variable src0: texto = archivo.leelo(ruta_in);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call rt_arch_leelo
    add rsp, 32
    mov r13, rax
    ; L851: si src0 == nulo:
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L500
    ; L852: consola.escribir("Error: no se pudo leer entrada\n");
    lea rax, [rel str_70]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L853: sistema.terminalo(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_terminalo
    add rsp, 32
    jmp .L499
.L500:
.L499:
    ; L854: fuente_src = dir(buf_fuente_total);
    lea rax, [rel glob_buf_fuente_total]
    mov qword [rel glob_fuente_src], rax
    ; L855: pos_fuente_total = 0;
    mov rax, 0
    mov qword [rel glob_pos_fuente_total], rax
    ; L856: num_tok = 0;
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    ; L857: num_umod = 0;
    mov rax, 0
    mov qword [rel glob_num_umod], rax
    ; L858: umod_ruta_pos = 0;
    mov rax, 0
    mov qword [rel glob_umod_ruta_pos], rax
    ; L860: variable len0: ent64 = longitud_texto(src0);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    mov r14, rax
    ; L861: copiar_a_fuente_total(src0);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_copiar_a_fuente_total
    add rsp, 32
    ; L862: tokenizar_desde(0, len0);
    mov rax, 0
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tokenizar_desde
    add rsp, 32
    ; L864: variable dir_len: ent64 = 0;
    mov r15, 0
    ; L865: variable ri: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L866: mientras ruta_in[ri] != '\0':
.L501:
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L502
    ; L867: si ruta_in[ri] == '/' || ruta_in[ri] == '\\':
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 47
    sete al
    movzx rax, al
    test rax, rax
    jnz .L505
    mov rax, [rbp - 8]
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L505:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L504
    ; L868: dir_len = ri + 1;
    mov rax, [rbp - 8]
    add rax, 1
    mov r15, rax
    jmp .L503
.L504:
.L503:
    ; L869: ri += 1;
    add qword [rbp - 8], 1
    jmp .L501
.L502:
    ; L871: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L872: mientras p < num_tok:
.L506:
    mov rax, [rbp - 16]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    jge .L507
    ; L873: si tok_tipo[p] == 10 && (p + 3) < num_tok && tok_tipo[p + 1] == 60 && tok_tipo[p + 2] == 3:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L510
    mov rax, [rbp - 16]
    add rax, 3
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
.L510:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L511
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 60
    sete al
    movzx rax, al
.L511:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L512
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L512:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L509
    ; L874: si !rango_igual_cstr(tok_ini[p + 2], tok_len[p + 2], "tenoch"):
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
    lea rax, [rel str_71]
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
    jz .L514
    ; L875: variable q: ent64 = p + 2;
    mov rax, [rbp - 16]
    add rax, 2
    mov [rbp - 24], rax
    ; L876: variable seg_ini: ent64 = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L877: variable seg_len: ent64 = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L878: variable rp: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L879: variable d: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L880: mientras d < dir_len && rp < 240:
.L515:
    mov rax, [rbp - 56]
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L517
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L517:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L516
    ; L881: msg_buf[rp] = ruta_in[d];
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
    ; L882: rp += 1;
    add qword [rbp - 48], 1
    ; L883: d += 1;
    add qword [rbp - 56], 1
    jmp .L515
.L516:
    ; L884: variable rel_ini: ent64 = rp;
    mov rax, [rbp - 48]
    mov [rbp - 64], rax
    ; L885: mientras q < num_tok && tok_tipo[q] == 3:
.L518:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L520
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L520:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L519
    ; L886: seg_ini = tok_ini[q];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    ; L887: seg_len = tok_len[q];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 40], rax
    ; L888: variable s: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L889: mientras s < seg_len && rp < 240:
.L521:
    mov rax, [rbp - 72]
    cmp rax, [rbp - 40]
    setl al
    movzx rax, al
    test rax, rax
    jz .L523
    mov rax, [rbp - 48]
    cmp rax, 240
    setl al
    movzx rax, al
.L523:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L522
    ; L890: msg_buf[rp] = buf_fuente_total[seg_ini + s];
    mov rax, [rbp - 48]
    push rax
    mov rax, [rbp - 32]
    add rax, [rbp - 72]
    lea rcx, [rel glob_buf_fuente_total]
    add rcx, rax
    movzx eax, byte [rcx]
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L891: rp += 1;
    add qword [rbp - 48], 1
    ; L892: s += 1;
    add qword [rbp - 72], 1
    jmp .L521
.L522:
    ; L893: q += 1;
    add qword [rbp - 24], 1
    ; L894: si q < num_tok && tok_tipo[q] == 59:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_tok]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L526
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L526:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L525
    ; L895: msg_buf[rp] = '/';
    mov rax, [rbp - 48]
    push rax
    mov rax, 47
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L896: rp += 1;
    add qword [rbp - 48], 1
    ; L897: q += 1;
    add qword [rbp - 24], 1
    jmp .L524
.L525:
    ; L899: romper;
    jmp .L519
.L524:
    jmp .L518
.L519:
    ; L900: msg_buf[rp] = '.';
    mov rax, [rbp - 48]
    push rax
    mov rax, 46
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L901: msg_buf[rp + 1] = 'h';
    mov rax, [rbp - 48]
    add rax, 1
    push rax
    mov rax, 104
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L902: msg_buf[rp + 2] = 'u';
    mov rax, [rbp - 48]
    add rax, 2
    push rax
    mov rax, 117
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L903: msg_buf[rp + 3] = '\0';
    mov rax, [rbp - 48]
    add rax, 3
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L904: rp += 3;
    add qword [rbp - 48], 3
    ; L905: si buscar_umod_ruta(rp) == -1:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_buscar_umod_ruta
    add rsp, 32
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L528
    ; L906: variable m_src: texto = archivo.leelo(dir(msg_buf));
    lea rax, [rel glob_msg_buf]
    mov rcx, rax
    sub rsp, 32
    call rt_arch_leelo
    add rsp, 32
    mov [rbp - 80], rax
    ; L907: si m_src == nulo && dir_len > 0:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L531
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
.L531:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L530
    ; L908: variable alt: carac[256];
    ; L909: variable ak: ent64 = 0;
    mov rax, 0
    mov [rbp - 344], rax
    ; L910: mientras (rel_ini + ak) <= rp && ak < 255:
.L532:
    mov rax, [rbp - 64]
    add rax, [rbp - 344]
    cmp rax, [rbp - 48]
    setle al
    movzx rax, al
    test rax, rax
    jz .L534
    mov rax, [rbp - 344]
    cmp rax, 255
    setl al
    movzx rax, al
.L534:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L533
    ; L911: alt[ak] = msg_buf[rel_ini + ak];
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
    ; L912: ak += 1;
    add qword [rbp - 344], 1
    jmp .L532
.L533:
    ; L913: m_src = archivo.leelo(dir(alt));
    lea rax, [rbp - 336]
    mov rcx, rax
    sub rsp, 32
    call rt_arch_leelo
    add rsp, 32
    mov qword [rbp - 80], rax
    jmp .L529
.L530:
.L529:
    ; L914: si m_src == nulo:
    mov rax, [rbp - 80]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L536
    ; L915: error_en(tok_ini[p + 2], "no se pudo abrir el módulo", seg_ini, seg_len);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_72]
    push rax
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_en
    add rsp, 32
    jmp .L535
.L536:
.L535:
    ; L916: si num_umod >= 63:
    mov rax, [rel glob_num_umod]
    cmp rax, 63
    jl .L538
    ; L917: error_en(tok_ini[p + 2], "demasiados módulos importados", 0, 0);
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_73]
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
    jmp .L537
.L538:
.L537:
    ; L918: variable m_id: ent64 = num_umod + 1;
    mov rax, [rel glob_num_umod]
    add rax, 1
    mov [rbp - 352], rax
    ; L919: variable m_base: ent64 = pos_fuente_total;
    mov rax, [rel glob_pos_fuente_total]
    mov [rbp - 360], rax
    ; L920: variable m_len: ent64 = longitud_texto(m_src);
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    mov [rbp - 368], rax
    ; L921: copiar_a_fuente_total(m_src);
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_copiar_a_fuente_total
    add rsp, 32
    ; L922: umod_ini[num_umod] = seg_ini;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_umod_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L923: umod_len[num_umod] = seg_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_umod_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L924: umod_src_ini[num_umod] = m_base;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    pop rdx
    lea rcx, [rel glob_umod_src_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L925: umod_src_fin[num_umod] = m_base + m_len;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 360]
    add rax, [rbp - 368]
    pop rdx
    lea rcx, [rel glob_umod_src_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L926: umod_ruta_ini[num_umod] = umod_ruta_pos;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rel glob_umod_ruta_pos]
    pop rdx
    lea rcx, [rel glob_umod_ruta_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L927: umod_ruta_len[num_umod] = rp;
    mov rax, [rel glob_num_umod]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_umod_ruta_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L928: variable rc: ent64 = 0;
    mov rax, 0
    mov [rbp - 376], rax
    ; L929: mientras rc < rp && umod_ruta_pos < 16380:
.L539:
    mov rax, [rbp - 376]
    cmp rax, [rbp - 48]
    setl al
    movzx rax, al
    test rax, rax
    jz .L541
    mov rax, [rel glob_umod_ruta_pos]
    cmp rax, 16380
    setl al
    movzx rax, al
.L541:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L540
    ; L930: umod_ruta_buf[umod_ruta_pos] = msg_buf[rc];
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
    ; L931: umod_ruta_pos += 1;
    add qword [rel glob_umod_ruta_pos], 1
    ; L932: rc += 1;
    add qword [rbp - 376], 1
    jmp .L539
.L540:
    ; L933: num_umod += 1;
    add qword [rel glob_num_umod], 1
    ; L934: agregar_tok(48, 0, 0, m_id);
    mov rax, 48
    push rax
    mov rax, 0
    push rax
    mov rax, 0
    push rax
    mov rax, [rbp - 352]
    push rax
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_agregar_tok
    add rsp, 32
    ; L935: tokenizar_desde(m_base, m_len);
    mov rax, [rbp - 360]
    push rax
    mov rax, [rbp - 368]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_tokenizar_desde
    add rsp, 32
    ; L936: agregar_tok(49, 0, 0, 0);
    mov rax, 49
    push rax
    mov rax, 0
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
    jmp .L527
.L528:
.L527:
    ; L937: p = q;
    mov rax, [rbp - 24]
    mov qword [rbp - 16], rax
    jmp .L513
.L514:
.L513:
    jmp .L508
.L509:
.L508:
    ; L938: p += 1;
    add qword [rbp - 16], 1
    jmp .L506
.L507:
    ; L939: agregar_tok(0, pos_fuente_total, 0, 0);
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_fuente_total]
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
    ; L945: variable r: ent64 = cont_etq;
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    ; L946: cont_etq += 1;
    add qword [rel glob_cont_etq], 1
    ; L947: retornar r;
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
    ; L950: variable i: ent64 = 0;
    mov r14, 0
    ; L951: mientras i < num_dir:
.L544:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L545
    ; L952: si rangos_iguales(dir_ini[i], dir_len[i], ini, len):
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
    jz .L547
    ; L953: retornar verdadero;
    mov rax, 1
    jmp .Lret_543
.L547:
    ; L954: i += 1;
    add r14, 1
    jmp .L544
.L545:
    ; L955: retornar falso;
    xor rax, rax
.Lret_543:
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
    ; L958: si num_loc >= 512:
    mov rax, [rel glob_num_loc]
    cmp rax, 512
    jl .L550
    ; L959: error_tok("demasiadas variables en una funcion");
    lea rax, [rel str_74]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L549
.L550:
.L549:
    ; L960: si opt_activo == 1 && es_arr == 0 && tp_tipo < 100 && es_flotante(tp_tipo) == 0 && regs_usados < 4 &
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L553
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L553:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L554
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setl al
    movzx rax, al
.L554:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L555
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L555:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L556
    mov rax, [rel glob_regs_usados]
    cmp rax, 4
    setl al
    movzx rax, al
.L556:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L557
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
.L557:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L552
    ; L961: variable reg: ent64 = 12 + regs_usados;
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L962: regs_usados += 1;
    add qword [rel glob_regs_usados], 1
    ; L963: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L964: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L965: loc_off[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L966: loc_reg[num_loc] = reg;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L967: loc_es_arr[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L968: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L969: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L970: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L971: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L972: retornar 0;
    mov rax, 0
    jmp .Lret_548
.L552:
    ; L974: variable alin: ent64 = ((bytes + 7) / 8) * 8;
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
    ; L975: si alin < 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L559
    ; L976: alin = 8;
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L558
.L559:
.L558:
    ; L977: tam_pila += alin;
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    ; L978: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L979: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L980: loc_off[num_loc] = tam_pila;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L981: loc_reg[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L982: loc_es_arr[num_loc] = es_arr;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L983: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L984: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L985: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L986: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L987: retornar tam_pila;
    mov rax, [rel glob_tam_pila]
.Lret_548:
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
    ; L990: variable i: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r14, rax
    ; L991: mientras i > 0:
.L561:
    cmp r14, 0
    jle .L562
    ; L992: i -= 1;
    sub r14, 1
    ; L993: si rangos_iguales(loc_ini[i], loc_len[i], ini, len):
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
    jz .L564
    ; L994: retornar i;
    mov rax, r14
    jmp .Lret_560
.L564:
    jmp .L561
.L562:
    ; L995: retornar -1;
    mov rax, 1
    neg rax
.Lret_560:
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
    ; L998: variable i: ent64 = 0;
    mov r14, 0
    ; L999: mientras i < num_glob:
.L566:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L567
    ; L1000: si glob_mod[i] == cur_mod && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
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
    jz .L570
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
.L570:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L569
    ; L1001: retornar i;
    mov rax, r14
    jmp .Lret_565
.L569:
    ; L1002: i += 1;
    add r14, 1
    jmp .L566
.L567:
    ; L1003: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L572
    ; L1004: i = 0;
    mov rax, 0
    mov r14, rax
    ; L1005: mientras i < num_glob:
.L573:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L574
    ; L1006: si glob_mod[i] == 0 && rangos_iguales(glob_ini[i], glob_len[i], ini, len):
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L577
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
.L577:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L576
    ; L1007: retornar i;
    mov rax, r14
    jmp .Lret_565
.L576:
    ; L1008: i += 1;
    add r14, 1
    jmp .L573
.L574:
    jmp .L571
.L572:
.L571:
    ; L1009: retornar -1;
    mov rax, 1
    neg rax
.Lret_565:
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
    ; L1012: variable i: ent64 = 0;
    mov r14, 0
    ; L1013: mientras i < num_cglob:
.L579:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L580
    ; L1014: si rangos_iguales(cglob_ini[i], cglob_len[i], ini, len):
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
    jz .L582
    ; L1015: retornar i;
    mov rax, r14
    jmp .Lret_578
.L582:
    ; L1016: i += 1;
    add r14, 1
    jmp .L579
.L580:
    ; L1017: retornar -1;
    mov rax, 1
    neg rax
.Lret_578:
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
    ; L1020: variable i: ent64 = 0;
    mov r14, 0
    ; L1021: mientras i < num_func:
.L584:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L585
    ; L1022: si func_rec_est[i] == -1 && func_mod[i] == cur_mod && rangos_iguales(func_ini[i], func_len[i], ini, 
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
    jz .L588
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
.L588:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L589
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
.L589:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L587
    ; L1023: retornar i;
    mov rax, r14
    jmp .Lret_583
.L587:
    ; L1024: i += 1;
    add r14, 1
    jmp .L584
.L585:
    ; L1025: si cur_mod != 0:
    mov rax, [rel glob_cur_mod]
    cmp rax, 0
    je .L591
    ; L1026: i = 0;
    mov rax, 0
    mov r14, rax
    ; L1027: mientras i < num_func:
.L592:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L593
    ; L1028: si func_rec_est[i] == -1 && func_mod[i] == 0 && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    jz .L596
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L596:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L597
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
.L597:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L595
    ; L1029: retornar i;
    mov rax, r14
    jmp .Lret_583
.L595:
    ; L1030: i += 1;
    add r14, 1
    jmp .L592
.L593:
    jmp .L590
.L591:
.L590:
    ; L1031: retornar -1;
    mov rax, 1
    neg rax
.Lret_583:
    pop r14
    pop r13
    pop r12
    ret

global hu_buscar_umod
hu_buscar_umod:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    ; L1034: variable m: ent64 = 0;
    mov r14, 0
    ; L1035: mientras m < num_umod:
.L599:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_umod]
    pop rcx
    cmp rcx, rax
    jge .L600
    ; L1036: si rangos_iguales(umod_ini[m], umod_len[m], ini, len):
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
    pop r9
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rangos_iguales
    add rsp, 32
    test rax, rax
    jz .L602
    ; L1037: retornar m + 1;
    mov rax, r14
    add rax, 1
    jmp .Lret_598
.L602:
    ; L1038: m += 1;
    add r14, 1
    jmp .L599
.L600:
    ; L1039: retornar -1;
    mov rax, 1
    neg rax
.Lret_598:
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
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    ; L1042: variable i: ent64 = 0;
    mov r15, 0
    ; L1043: mientras i < num_func:
.L604:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L605
    ; L1044: si func_rec_est[i] == -1 && func_mod[i] == m_id && rangos_iguales(func_ini[i], func_len[i], ini, len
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
    jz .L608
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
.L608:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L609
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
.L609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L607
    ; L1045: retornar i;
    mov rax, r15
    jmp .Lret_603
.L607:
    ; L1046: i += 1;
    add r15, 1
    jmp .L604
.L605:
    ; L1047: retornar -1;
    mov rax, 1
    neg rax
.Lret_603:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_em_nombre_func
hu_em_nombre_func:
    push r12
    mov r12, rcx
    ; L1050: si func_ext[fi] == 1:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L612
    ; L1051: em_rango(func_ini[fi], func_len[fi]);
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
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L611
.L612:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L613
    ; L1053: em_texto("hu_m");
    lea rax, [rel str_75]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1054: em_ent(func_mod[fi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1055: em_carac('_');
    mov rax, 95
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L1056: em_rango(func_ini[fi], func_len[fi]);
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
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L611
.L613:
    ; L1058: em_texto("hu_");
    lea rax, [rel str_76]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1059: em_rango(func_ini[fi], func_len[fi]);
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
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
.L611:
    pop r12
    ret

global hu_em_nombre_glob
hu_em_nombre_glob:
    push r12
    mov r12, rcx
    ; L1062: si glob_mod[gi] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L616
    ; L1063: em_texto("glob_m");
    lea rax, [rel str_77]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1064: em_ent(glob_mod[gi]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_glob_mod]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1065: em_carac('_');
    mov rax, 95
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L1066: em_rango(glob_ini[gi], glob_len[gi]);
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
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L615
.L616:
    ; L1068: em_texto("glob_");
    lea rax, [rel str_78]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1069: em_rango(glob_ini[gi], glob_len[gi]);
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
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
.L615:
    pop r12
    ret

global hu_buscar_estructura
hu_buscar_estructura:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    ; L1072: variable i: ent64 = 0;
    mov r14, 0
    ; L1073: mientras i < num_est:
.L618:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L619
    ; L1074: si rangos_iguales(est_ini[i], est_len[i], ini, len):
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
    jz .L621
    ; L1075: retornar i;
    mov rax, r14
    jmp .Lret_617
.L621:
    ; L1076: i += 1;
    add r14, 1
    jmp .L618
.L619:
    ; L1077: retornar -1;
    mov rax, 1
    neg rax
.Lret_617:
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
    ; L1080: variable c: ent64 = est_cam_ini[s_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1081: variable fin_c: ent64 = c + est_cam_num[s_idx];
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L1082: mientras c < fin_c:
.L623:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L624
    ; L1083: si rangos_iguales(cam_ini[c], cam_len[c], ini, len):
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
    jz .L626
    ; L1084: retornar c;
    mov rax, r15
    jmp .Lret_622
.L626:
    ; L1085: c += 1;
    add r15, 1
    jmp .L623
.L624:
    ; L1086: retornar -1;
    mov rax, 1
    neg rax
.Lret_622:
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
    ; L1089: variable i: ent64 = 0;
    mov r15, 0
    ; L1090: mientras i < num_func:
.L628:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L629
    ; L1091: si func_rec_est[i] == s_idx && rangos_iguales(func_ini[i], func_len[i], ini, len):
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, r12
    sete al
    movzx rax, al
    test rax, rax
    jz .L632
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
.L632:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L631
    ; L1092: retornar i;
    mov rax, r15
    jmp .Lret_627
.L631:
    ; L1093: i += 1;
    add r15, 1
    jmp .L628
.L629:
    ; L1094: retornar -1;
    mov rax, 1
    neg rax
.Lret_627:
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
    ; L1097: variable id: ent64 = num_cad;
    mov rax, [rel glob_num_cad]
    mov r14, rax
    ; L1098: si id >= 1024:
    cmp r14, 1024
    jl .L635
    ; L1099: error_tok("demasiadas cadenas de texto");
    lea rax, [rel str_79]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L634
.L635:
.L634:
    ; L1100: cad_ini[id] = ini;
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1101: cad_len[id] = len;
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1102: num_cad += 1;
    add qword [rel glob_num_cad], 1
    ; L1103: retornar id;
    mov rax, r14
    pop r14
    pop r13
    pop r12
    ret

global hu_tt
hu_tt:
    sub rsp, 8
    ; L1109: retornar tok_tipo[idx_tok];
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
    ; L1112: retornar tok_tipo[idx_tok + 1];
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
    ; L1115: idx_tok += 1;
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rcx
    ; L1118: si tt() == t:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, r12
    jne .L641
    ; L1119: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1120: retornar;
    jmp .Lret_639
.L641:
    ; L1121: si t == 51:
    cmp r12, 51
    jne .L643
    ; L1122: error_prev("falta ';' al final de la sentencia", 0, 0);
    lea rax, [rel str_80]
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
    jmp .L642
.L643:
.L642:
    ; L1123: si t == 50:
    cmp r12, 50
    jne .L645
    ; L1124: error_prev("falta ':' para abrir el bloque (ejemplo: si x > 0:)", 0, 0);
    lea rax, [rel str_81]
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
    jmp .L644
.L645:
.L644:
    ; L1125: si t == 53:
    cmp r12, 53
    jne .L647
    ; L1126: error_prev("falta ')' para cerrar la expresión o llamada", 0, 0);
    lea rax, [rel str_82]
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
    jmp .L646
.L647:
.L646:
    ; L1127: si t == 55:
    cmp r12, 55
    jne .L649
    ; L1128: error_prev("falta ']' para cerrar el índice o tamaño de arreglo", 0, 0);
    lea rax, [rel str_83]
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
    jmp .L648
.L649:
.L648:
    ; L1129: si t == 56:
    cmp r12, 56
    jne .L651
    ; L1130: error_prev("falta '{' para abrir el inicializador de estructura", 0, 0);
    lea rax, [rel str_84]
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
    jmp .L650
.L651:
.L650:
    ; L1131: si t == 57:
    cmp r12, 57
    jne .L653
    ; L1132: error_prev("falta '}' para cerrar el inicializador de estructura", 0, 0);
    lea rax, [rel str_85]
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
    jmp .L652
.L653:
.L652:
    ; L1133: si t == 1:
    cmp r12, 1
    jne .L655
    ; L1134: error_tok("se esperaba un bloque con sangría de espacios después de ':'");
    lea rax, [rel str_86]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L654
.L655:
.L654:
    ; L1135: error_tok("error de sintaxis");
    lea rax, [rel str_87]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_639:
    pop r12
    ret

global hu_esperar_nombre
hu_esperar_nombre:
    sub rsp, 8
    ; L1138: si tt() != 3:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    je .L658
    ; L1139: error_tok("se esperaba un nombre de identificador");
    lea rax, [rel str_88]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L657
.L658:
.L657:
    add rsp, 8
    ret

global hu_es_pendiente
hu_es_pendiente:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L1143: retornar rango_igual_cstr(ini, len, "segun") || rango_igual_cstr(ini, len, "según") || rango_igual_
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
    jnz .L660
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
.L660:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L661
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
.L661:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L662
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
.L662:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L663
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
.L663:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L664
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_94]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L664:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L665
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_95]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L665:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L666
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_96]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L666:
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
    ; L1147: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L1148: variable prof: ent64 = 0;
    mov r13, 0
    ; L1149: variable comas: ent64 = 0;
    mov r14, 0
    ; L1150: variable algo: ent64 = 0;
    mov r15, 0
    ; L1151: mientras tok_tipo[p] != 0 && tok_tipo[p] != 51:
.L668:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L670
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    setne al
    movzx rax, al
.L670:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L669
    ; L1152: variable k: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L1153: si k == 52 || k == 54:
    mov rax, [rbp - 8]
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L673
    mov rax, [rbp - 8]
    cmp rax, 54
    sete al
    movzx rax, al
.L673:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L672
    ; L1154: prof += 1;
    add r13, 1
    jmp .L671
.L672:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L674
    ; L1156: prof -= 1;
    sub r13, 1
    jmp .L671
.L674:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L675
    ; L1158: si prof == 0:
    cmp r13, 0
    jne .L677
    ; L1159: romper;
    jmp .L669
.L677:
    ; L1160: prof -= 1;
    sub r13, 1
    jmp .L671
.L675:
    mov rax, [rbp - 8]
    cmp rax, 58
    sete al
    movzx rax, al
    test rax, rax
    jz .L679
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
.L679:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L678
    ; L1162: comas += 1;
    add r14, 1
    jmp .L671
.L678:
.L671:
    ; L1163: algo = 1;
    mov rax, 1
    mov r15, rax
    ; L1164: p += 1;
    add r12, 1
    jmp .L668
.L669:
    ; L1165: si algo == 0:
    cmp r15, 0
    jne .L681
    ; L1166: retornar 0;
    mov rax, 0
    jmp .Lret_667
.L681:
    ; L1167: retornar comas + 1;
    mov rax, r14
    add rax, 1
.Lret_667:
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
    ; L1170: si rango_igual_cstr(ini, len, "consola"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_97]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L684
    ; L1171: retornar 1;
    mov rax, 1
    jmp .Lret_682
.L684:
    ; L1172: si rango_igual_cstr(ini, len, "sistema"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_98]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L686
    ; L1173: retornar 2;
    mov rax, 2
    jmp .Lret_682
.L686:
    ; L1174: si rango_igual_cstr(ini, len, "archivo"):
    mov rax, r12
    push rax
    mov rax, r13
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
    jz .L688
    ; L1175: retornar 4;
    mov rax, 4
    jmp .Lret_682
.L688:
    ; L1176: si rango_igual_cstr(ini, len, "memoria"):
    mov rax, r12
    push rax
    mov rax, r13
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
    jz .L690
    ; L1177: retornar 8;
    mov rax, 8
    jmp .Lret_682
.L690:
    ; L1178: si rango_igual_cstr(ini, len, "mate"):
    mov rax, r12
    push rax
    mov rax, r13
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
    jz .L692
    ; L1179: retornar 16;
    mov rax, 16
    jmp .Lret_682
.L692:
    ; L1180: si rango_igual_cstr(ini, len, "texto"):
    mov rax, r12
    push rax
    mov rax, r13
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
    jz .L694
    ; L1181: retornar 32;
    mov rax, 32
    jmp .Lret_682
.L694:
    ; L1182: retornar 0;
    mov rax, 0
.Lret_682:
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
    ; L1186: si mb == 1:
    cmp r12, 1
    jne .L697
    ; L1187: si rango_igual_cstr(ini, len, "escribir") || rango_igual_cstr(ini, len, "escribir_ent"):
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
    jnz .L700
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
.L700:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L699
    ; L1188: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L699:
    ; L1189: si rango_igual_cstr(ini, len, "tecla_sin_espera") || rango_igual_cstr(ini, len, "leer_ent") || rango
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
    jnz .L703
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
.L703:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L704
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
.L704:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L705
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
.L705:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L706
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
.L706:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L702
    ; L1190: retornar 0;
    mov rax, 0
    jmp .Lret_695
.L702:
    ; L1191: si rango_igual_cstr(ini, len, "escribir_real"):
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
    test rax, rax
    jz .L708
    ; L1192: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L708:
    jmp .L696
.L697:
.L696:
    ; L1193: si mb == 2:
    cmp r12, 2
    jne .L710
    ; L1194: si rango_igual_cstr(ini, len, "queargumentos"):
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
    jz .L712
    ; L1195: retornar 0;
    mov rax, 0
    jmp .Lret_695
.L712:
    ; L1196: si rango_igual_cstr(ini, len, "cualargumento") || rango_igual_cstr(ini, len, "terminalo") || rango_i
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
    test rax, rax
    jnz .L715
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
.L715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L716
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
.L716:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L717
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
.L717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L714
    ; L1197: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L714:
    jmp .L709
.L710:
.L709:
    ; L1198: si mb == 4:
    cmp r12, 4
    jne .L719
    ; L1199: si rango_igual_cstr(ini, len, "leelo"):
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
    jz .L721
    ; L1200: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L721:
    ; L1201: si rango_igual_cstr(ini, len, "escribelo"):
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
    test rax, rax
    jz .L723
    ; L1202: retornar 2;
    mov rax, 2
    jmp .Lret_695
.L723:
    ; L1203: si rango_igual_cstr(ini, len, "verificalo") || rango_igual_cstr(ini, len, "borralo"):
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
    jnz .L726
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
.L726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L725
    ; L1204: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_695
.L725:
    jmp .L718
.L719:
.L718:
    ; L1205: si mb == 8:
    cmp r12, 8
    jne .L728
    ; L1206: si rango_igual_cstr(ini, len, "creaarena") || rango_igual_cstr(ini, len, "terminaarena") || rango_ig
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
    jnz .L731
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
.L731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L732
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
.L732:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L733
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
.L733:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L730
    ; L1207: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L730:
    ; L1208: si rango_igual_cstr(ini, len, "damebytes"):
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
    test rax, rax
    jz .L735
    ; L1209: retornar 2;
    mov rax, 2
    jmp .Lret_695
.L735:
    ; L1210: si rango_igual_cstr(ini, len, "copialoya") || rango_igual_cstr(ini, len, "llenaloya"):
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
    test rax, rax
    jnz .L738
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
.L738:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L737
    ; L1211: retornar 3;
    mov rax, 3
    jmp .Lret_695
.L737:
    jmp .L727
.L728:
.L727:
    ; L1212: si mb == 16:
    cmp r12, 16
    jne .L740
    ; L1213: si rango_igual_cstr(ini, len, "raizcuadrada") || rango_igual_cstr(ini, len, "leytlatoani"):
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
    test rax, rax
    jnz .L743
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_128]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L743:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L742
    ; L1214: retornar 1;
    mov rax, 1
    jmp .Lret_695
.L742:
    ; L1215: si rango_igual_cstr(ini, len, "minimo") || rango_igual_cstr(ini, len, "maximo"):
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_129]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L746
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_130]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L746:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L745
    ; L1216: retornar 2;
    mov rax, 2
    jmp .Lret_695
.L745:
    ; L1217: si rango_igual_cstr(ini, len, "potencia"):
    mov rax, r13
    push rax
    mov rax, r14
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
    jz .L748
    ; L1218: retornar 2;
    mov rax, 2
    jmp .Lret_695
.L748:
    jmp .L739
.L740:
.L739:
    ; L1219: si mb == 32:
    cmp r12, 32
    jne .L750
    ; L1220: si rango_igual_cstr(ini, len, "cuentaletra") || rango_igual_cstr(ini, len, "comparaletra") || rango_
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_132]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jnz .L753
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_133]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L754
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_134]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L754:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L755
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_135]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L755:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L756
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    lea rax, [rel str_136]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L756:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L752
    ; L1221: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_695
.L752:
    jmp .L749
.L750:
.L749:
    ; L1222: retornar -2;
    mov rax, 2
    neg rax
.Lret_695:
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
    mov r12, rcx
    mov r13, rdx
    ; L1226: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1227: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L1228: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1229: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1230: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1231: variable todo: ent64 = (m_ini + m_len) - n_ini;
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    ; L1232: variable mb: ent64 = bit_modulo(n_ini, n_len);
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
    ; L1233: si mb == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L759
    ; L1234: variable um: ent64 = buscar_umod(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_umod
    add rsp, 32
    mov [rbp - 24], rax
    ; L1235: si um != -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L761
    ; L1236: variable fm: ent64 = buscar_func_en_mod(um, m_ini, m_len);
    mov rax, [rbp - 24]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_func_en_mod
    add rsp, 32
    mov [rbp - 32], rax
    ; L1237: si fm == -1:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L763
    ; L1238: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_137]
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
    jmp .L762
.L763:
.L762:
    ; L1239: si func_pub[fm] == 0 && func_exp[fm] == 0:
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_pub]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L766
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L766:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L765
    ; L1240: error_prev("la función es privada en el módulo; márcala con 'publico'", n_ini, todo);
    lea rax, [rel str_138]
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
    jmp .L764
.L765:
.L764:
    ; L1241: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1242: parse_llamada_func_idx(fm, m_ini, m_len);
    mov rax, [rbp - 32]
    push rax
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_func_idx
    add rsp, 32
    ; L1243: retornar;
    jmp .Lret_757
.L761:
    ; L1244: error_prev("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)", n_ini, n_l
    lea rax, [rel str_139]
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
    jmp .L758
.L759:
.L758:
    ; L1245: variable ar: ent64 = aridad_modulo(mb, m_ini, m_len);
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
    mov [rbp - 40], rax
    ; L1246: si ar == -2:
    mov rax, [rbp - 40]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L768
    ; L1247: error_prev("función desconocida en el módulo", n_ini, todo);
    lea rax, [rel str_140]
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
    jmp .L767
.L768:
.L767:
    ; L1248: si (cod_mods / mb) % 2 == 0:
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
    jne .L770
    ; L1249: error_prev("falta importar el códice arriba (ejemplo: codice<tenoch.consola>;) para usar", n_ini, t
    lea rax, [rel str_141]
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
    jmp .L769
.L770:
.L769:
    ; L1250: si ar == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L772
    ; L1251: error_prev("esta función aún no está implementada en Xochiquetzal", n_ini, todo);
    lea rax, [rel str_142]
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
    jmp .L771
.L772:
.L771:
    ; L1252: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1253: si contar_args() != ar:
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    cmp rax, [rbp - 40]
    je .L774
    ; L1254: error_prev("número de argumentos incorrecto en", n_ini, todo);
    lea rax, [rel str_143]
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
    jmp .L773
.L774:
.L773:
    ; L1255: si mb == 16:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L776
    ; L1256: llamada_mate(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_mate
    add rsp, 32
    ; L1257: retornar;
    jmp .Lret_757
.L776:
    ; L1258: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1259: si mb == 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L778
    ; L1260: llamada_memoria(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_memoria
    add rsp, 32
    jmp .L777
.L778:
    mov rax, [rbp - 40]
    cmp rax, 0
    jne .L779
    ; L1262: llamada_sin_args(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_sin_args
    add rsp, 32
    jmp .L777
.L779:
    mov rax, [rbp - 40]
    cmp rax, 2
    jne .L780
    ; L1264: llamada_escribelo();
    sub rsp, 32
    call hu_llamada_escribelo
    add rsp, 32
    jmp .L777
.L780:
    ; L1266: llamada_un_arg(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_un_arg
    add rsp, 32
.L777:
.Lret_757:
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
    mov r12, rcx
    mov r13, rdx
    ; L1269: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1270: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1271: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1272: si rango_igual_cstr(m_ini, m_len, "queargumentos"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_144]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L783
    ; L1273: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1274: em_texto("    call rt_sis_queargumentos\n");
    lea rax, [rel str_145]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L782
.L783:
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
    jz .L784
    ; L1276: usa_tecla = 1;
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    ; L1277: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1278: em_texto("    call rt_consola_tecla\n");
    lea rax, [rel str_147]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L782
.L784:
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
    jz .L785
    ; L1280: usa_lent = 1;
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    ; L1281: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1282: em_texto("    call rt_consola_leer_ent\n");
    lea rax, [rel str_149]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L782
.L785:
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
    jz .L786
    ; L1284: usa_lreal = 1;
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    ; L1285: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1286: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1287: em_texto("    call rt_consola_leer_real\n");
    lea rax, [rel str_151]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L782
.L786:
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
    jz .L787
    ; L1289: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1290: em_texto("    call rt_consola_leer_linea\n");
    lea rax, [rel str_153]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L782
.L787:
    ; L1292: usa_lcar = 1;
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    ; L1293: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1294: em_texto("    call rt_consola_leer_carac\n");
    lea rax, [rel str_154]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L782:
    ; L1295: em_shadow_post();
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
    ; L1298: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1299: exigir_puntero();
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    ; L1300: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1301: em_texto("    push rax\n");
    lea rax, [rel str_155]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1302: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1303: exigir_puntero();
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    ; L1304: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1305: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L790
    ; L1306: em_texto("    mov rdx, rax\n    pop rcx\n");
    lea rax, [rel str_156]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L789
.L790:
    ; L1308: em_texto("    mov rsi, rax\n    pop rdi\n");
    lea rax, [rel str_157]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L789:
    ; L1309: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1310: usa_arch_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    ; L1311: em_texto("    call rt_arch_escribelo\n");
    lea rax, [rel str_158]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1312: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L1313: tipo_expr = 0;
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
    ; L1316: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1317: si rango_igual_cstr(m_ini, m_len, "escribir_real"):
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
    jz .L793
    ; L1318: convertir_a(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L1319: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1320: usa_esc_real = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    ; L1321: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1322: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1323: em_texto("    call rt_consola_escribir_real\n");
    lea rax, [rel str_160]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1324: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L1325: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1326: retornar;
    jmp .Lret_791
.L793:
    ; L1327: variable es_nat: ent64 = 0;
    mov r14, 0
    ; L1328: si rango_igual_cstr(m_ini, m_len, "escribir") || rango_igual_cstr(m_ini, m_len, "leelo") || rango_ig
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
    jnz .L796
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_162]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L796:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L797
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
.L797:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L795
    ; L1329: exigir_puntero();
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    jmp .L794
.L795:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_164]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L799
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    sete al
    movzx rax, al
.L799:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L798
    ; L1331: es_nat = 1;
    mov rax, 1
    mov r14, rax
    jmp .L794
.L798:
    ; L1333: convertir_a(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L794:
    ; L1334: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1335: em_poner_arg0();
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    ; L1336: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1337: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1338: si rango_igual_cstr(m_ini, m_len, "escribir"):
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
    jz .L801
    ; L1339: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1340: em_texto("    call rt_consola_escribir\n");
    lea rax, [rel str_166]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L801:
    cmp r14, 1
    jne .L802
    ; L1342: usa_esc_nat = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    ; L1343: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1344: em_texto("    call rt_consola_escribir_nat\n");
    lea rax, [rel str_167]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L802:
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
    jz .L803
    ; L1346: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1347: em_texto("    call rt_consola_escribir_ent\n");
    lea rax, [rel str_169]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L803:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_170]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L804
    ; L1349: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1350: em_texto("    call rt_sis_cualargumento\n");
    lea rax, [rel str_171]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L804:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_172]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L805
    ; L1352: usa_arch_leelo = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    ; L1353: em_texto("    call rt_arch_leelo\n");
    lea rax, [rel str_173]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L805:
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
    jz .L806
    ; L1355: usa_dormir = 1;
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    ; L1356: em_texto("    call rt_sis_dormir_ms\n");
    lea rax, [rel str_175]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L806:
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
    jz .L807
    ; L1358: usa_term = 1;
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    ; L1359: em_texto("    call rt_sis_terminalo\n");
    lea rax, [rel str_177]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L800
.L807:
    ; L1361: usa_quees = 1;
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    ; L1362: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1363: em_texto("    call rt_sis_quees\n");
    lea rax, [rel str_178]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L800:
    ; L1364: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
.Lret_791:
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
    ; L1368: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1369: si rango_igual_cstr(m_ini, m_len, "raizcuadrada"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_179]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L810
    ; L1370: si es_flotante(tipo_expr) == 0:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L812
    ; L1371: convertir_a(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L811
.L812:
.L811:
    ; L1372: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L814
    ; L1373: em_texto("    sqrtss xmm0, xmm0\n");
    lea rax, [rel str_180]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L813
.L814:
    ; L1375: em_texto("    sqrtsd xmm0, xmm0\n");
    lea rax, [rel str_181]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1376: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L813:
    ; L1377: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1378: retornar;
    jmp .Lret_808
.L810:
    ; L1379: si rango_igual_cstr(m_ini, m_len, "leytlatoani"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_182]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L816
    ; L1380: si es_flotante(tipo_expr) == 1:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L818
    ; L1381: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L820
    ; L1382: em_texto("    movd eax, xmm0\n    btr eax, 31\n    movd xmm0, eax\n");
    lea rax, [rel str_183]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L819
.L820:
    ; L1384: em_texto("    movq rax, xmm0\n    btr rax, 63\n    movq xmm0, rax\n");
    lea rax, [rel str_184]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1385: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L819:
    jmp .L817
.L818:
    ; L1387: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L822
    ; L1388: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L821
.L822:
.L821:
    ; L1389: si tipo_expr != 9:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L824
    ; L1390: em_texto("    mov rcx, rax\n    neg rax\n    cmovs rax, rcx\n");
    lea rax, [rel str_185]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1391: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .L823
.L824:
.L823:
.L817:
    ; L1392: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1393: retornar;
    jmp .Lret_808
.L816:
    ; L1394: si rango_igual_cstr(m_ini, m_len, "potencia"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_186]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L826
    ; L1395: llamada_potencia();
    sub rsp, 32
    call hu_llamada_potencia
    add rsp, 32
    ; L1396: retornar;
    jmp .Lret_808
.L826:
    ; L1398: variable es_min: ent64 = 0;
    mov r14, 0
    ; L1399: si rango_igual_cstr(m_ini, m_len, "minimo"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_187]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L828
    ; L1400: es_min = 1;
    mov rax, 1
    mov r14, rax
    jmp .L827
.L828:
.L827:
    ; L1401: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L1402: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L1403: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1404: em_push(ta);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L1405: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1406: variable r: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L1407: si r == 2:
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L830
    ; L1408: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L829
.L830:
.L829:
    ; L1409: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L832
    ; L1410: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L831
.L832:
.L831:
    ; L1411: si es_flotante(r) == 0:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L834
    ; L1412: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L833
.L834:
.L833:
    ; L1413: convertir_a(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L1414: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1415: si es_flotante(r) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L836
    ; L1416: em_pop_flotante(ta, r);
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L1417: si es_min == 1:
    cmp r14, 1
    jne .L838
    ; L1418: em_con_sufijo("    min", r);
    lea rax, [rel str_188]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L837
.L838:
    ; L1420: em_con_sufijo("    max", r);
    lea rax, [rel str_189]
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L837:
    ; L1421: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_190]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L835
.L836:
    ; L1423: em_texto("    pop rcx\n    cmp rax, rcx\n");
    lea rax, [rel str_191]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1424: si r == 9:
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L840
    ; L1425: si es_min == 1:
    cmp r14, 1
    jne .L842
    ; L1426: em_texto("    cmova rax, rcx\n");
    lea rax, [rel str_192]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L841
.L842:
    ; L1428: em_texto("    cmovb rax, rcx\n");
    lea rax, [rel str_193]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L841:
    jmp .L839
.L840:
    ; L1430: si es_min == 1:
    cmp r14, 1
    jne .L844
    ; L1431: em_texto("    cmovg rax, rcx\n");
    lea rax, [rel str_194]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L843
.L844:
    ; L1433: em_texto("    cmovl rax, rcx\n");
    lea rax, [rel str_195]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L843:
.L839:
    ; L1434: marcar_sucio(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L835:
    ; L1435: tipo_expr = r;
    mov rax, [rbp - 16]
    mov qword [rel glob_tipo_expr], rax
.Lret_808:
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
    ; L1439: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    ; L1440: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1441: em_push(ta);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L1442: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1443: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1444: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1445: si es_flotante(ta) == 0 && es_flotante(tb) == 0:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L848
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L847
    ; L1446: si tb == 2 && lit_val < 0:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L851
    mov rax, [rel glob_lit_val]
    cmp rax, 0
    setl al
    movzx rax, al
.L851:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L850
    ; L1447: error_prev("con exponente negativo usa reales, por ejemplo potencia(2.0, -1)", 0, 0);
    lea rax, [rel str_196]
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
    jmp .L849
.L850:
.L849:
    ; L1448: usa_pot_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    ; L1449: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mate_potencia_ent\n");
    lea rax, [rel str_197]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1450: si ta == 9:
    cmp r12, 9
    jne .L853
    ; L1451: tipo_expr = 9;
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L852
.L853:
    ; L1453: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L852:
    ; L1454: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1455: retornar;
    jmp .Lret_845
.L847:
    ; L1456: usa_pot = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    ; L1457: exponente_a_xmm1(tb);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_exponente_a_xmm1
    add rsp, 32
    ; L1458: base_a_xmm0(ta);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_base_a_xmm0
    add rsp, 32
    ; L1459: em_texto("    add rsp, 8\n    call rt_mate_potencia\n");
    lea rax, [rel str_198]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1460: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1461: si es_simple32(ta) == 1 && es_simple32(tb) == 1 && (ta == 10 || tb == 10):
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L856
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_simple32
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L856:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L857
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jnz .L858
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L858:
    test rax, rax
    setne al
    movzx rax, al
.L857:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L855
    ; L1462: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rax, [rel str_199]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1463: tipo_expr = 10;
    mov rax, 10
    mov qword [rel glob_tipo_expr], rax
    jmp .L854
.L855:
.L854:
.Lret_845:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_es_simple32
hu_es_simple32:
    push r12
    mov r12, rcx
    ; L1466: si t == 2 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L862
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L862:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L863
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L863:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L861
    ; L1467: retornar 1;
    mov rax, 1
    jmp .Lret_859
.L861:
    ; L1468: retornar 0;
    mov rax, 0
.Lret_859:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rcx
    ; L1471: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L867
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L867:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L866
    ; L1472: em_texto("    movsd xmm1, xmm0\n");
    lea rax, [rel str_200]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L865
.L866:
    cmp r12, 10
    jne .L868
    ; L1474: em_texto("    cvtss2sd xmm1, xmm0\n");
    lea rax, [rel str_201]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L865
.L868:
    cmp r12, 9
    jne .L869
    ; L1476: em_nat64_a_real(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    ; L1477: em_texto("    movsd xmm1, xmm0\n");
    lea rax, [rel str_202]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L865
.L869:
    ; L1479: em_texto("    cvtsi2sd xmm1, rax\n");
    lea rax, [rel str_203]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L865:
    pop r12
    ret

global hu_base_a_xmm0
hu_base_a_xmm0:
    push r12
    mov r12, rcx
    ; L1482: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L873
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L873:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L872
    ; L1483: em_texto("    movsd xmm0, [rsp]\n");
    lea rax, [rel str_204]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L871
.L872:
    cmp r12, 10
    jne .L874
    ; L1485: em_texto("    cvtss2sd xmm0, dword [rsp]\n");
    lea rax, [rel str_205]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L871
.L874:
    cmp r12, 9
    jne .L875
    ; L1487: em_texto("    mov rax, [rsp]\n");
    lea rax, [rel str_206]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1488: em_nat64_a_real(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L871
.L875:
    ; L1490: em_texto("    cvtsi2sd xmm0, qword [rsp]\n");
    lea rax, [rel str_207]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L871:
    pop r12
    ret

global hu_llamada_memoria
hu_llamada_memoria:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    ; L1494: si rango_igual_cstr(m_ini, m_len, "creaarena"):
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
    jz .L878
    ; L1495: usa_mem = usa_mem | 1;
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    ; L1496: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1497: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1498: em_texto("    call rt_mem_creaarena\n");
    lea rax, [rel str_209]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L877
.L878:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_210]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L879
    ; L1500: usa_mem = usa_mem | 2;
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    ; L1501: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1502: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1503: em_texto("    push rax\n");
    lea rax, [rel str_211]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1504: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1505: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1506: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mem_damebytes\n");
    lea rax, [rel str_212]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L877
.L879:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_213]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L880
    ; L1508: usa_mem = usa_mem | 4;
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    ; L1509: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1510: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1511: em_texto("    call rt_mem_terminaarena\n");
    lea rax, [rel str_214]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L877
.L880:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_215]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L881
    ; L1513: usa_mem = usa_mem | 8;
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    ; L1514: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1515: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1516: em_texto("    call rt_mem_damebloque\n");
    lea rax, [rel str_216]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L877
.L881:
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_217]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L882
    ; L1518: usa_mem = usa_mem | 16;
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    ; L1519: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1520: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1521: em_texto("    call rt_mem_adiosbloque\n");
    lea rax, [rel str_218]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L877
.L882:
    ; L1523: variable es_copia: ent64 = 0;
    mov r14, 0
    ; L1524: si rango_igual_cstr(m_ini, m_len, "copialoya"):
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    lea rax, [rel str_219]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L884
    ; L1525: es_copia = 1;
    mov rax, 1
    mov r14, rax
    jmp .L883
.L884:
.L883:
    ; L1526: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1527: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1528: em_texto("    push rax\n");
    lea rax, [rel str_220]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1529: si es_copia == 1:
    cmp r14, 1
    jne .L886
    ; L1530: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    jmp .L885
.L886:
    ; L1532: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
.L885:
    ; L1533: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1534: em_texto("    push rax\n");
    lea rax, [rel str_221]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1535: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1536: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1537: em_texto("    mov rdx, rax\n    pop rcx\n    pop rax\n");
    lea rax, [rel str_222]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1538: si es_copia == 1:
    cmp r14, 1
    jne .L888
    ; L1539: usa_mem = usa_mem | 32;
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    ; L1540: em_texto("    call rt_mem_copialoya\n");
    lea rax, [rel str_223]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L887
.L888:
    ; L1542: usa_mem = usa_mem | 64;
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    ; L1543: em_texto("    call rt_mem_llenaloya\n");
    lea rax, [rel str_224]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L887:
.L877:
    ; L1544: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1545: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    ; L1548: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1549: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L1550: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    ; L1553: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1554: exigir_puntero();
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
    ; L1558: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L1559: si t == 33:
    cmp r12, 33
    jne .L893
    ; L1560: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1561: saltar_tipo_rec();
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    ; L1562: tp_apunta = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    ; L1563: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1564: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1565: retornar;
    jmp .Lret_891
.L893:
    ; L1566: variable tipo: ent64 = tipo_de_token(t);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    ; L1567: si tipo == -1 && t == 3:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L896
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
.L896:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L895
    ; L1568: variable si_est: ent64 = buscar_estructura(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1569: si si_est != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L898
    ; L1570: tipo = 100 + si_est;
    mov rax, 100
    add rax, r14
    mov r13, rax
    jmp .L897
.L898:
.L897:
    jmp .L894
.L895:
.L894:
    ; L1571: si tipo == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L900
    ; L1572: error_tok("tipo no reconocido (ejemplos: ent64, real64, texto, logico, puntero ent64)");
    lea rax, [rel str_225]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L899
.L900:
.L899:
    ; L1573: tp_tipo = tipo;
    mov rax, r13
    mov qword [rel glob_tp_tipo], rax
    ; L1574: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1575: si t == 32:
    cmp r12, 32
    jne .L902
    ; L1576: tp_apunta = 6;
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L901
.L902:
.L901:
    ; L1577: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1578: si tt() == 54:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L904
    ; L1579: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1580: si tt() == 4:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    jne .L906
    ; L1581: tp_count = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tp_count], rax
    jmp .L905
.L906:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L908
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
.L908:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L907
    ; L1583: tp_count = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L905
.L907:
    ; L1585: error_tok("el tamaño del arreglo debe ser un número entero (ejemplo: ent64[10])");
    lea rax, [rel str_226]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L905:
    ; L1586: tp_es_arr = 1;
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    ; L1587: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1588: esperar(55);
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L903
.L904:
.L903:
.Lret_891:
    pop r14
    pop r13
    pop r12
    ret

global hu_saltar_tipo
hu_saltar_tipo:
    sub rsp, 8
    ; L1591: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1592: tp_count = 1;
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    ; L1593: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1594: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1595: saltar_tipo_rec();
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    ; L1598: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L912
    ; L1599: em_texto("    sub rsp, 32\n");
    lea rax, [rel str_227]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L911
.L912:
.L911:
    add rsp, 8
    ret

global hu_em_shadow_post
hu_em_shadow_post:
    sub rsp, 8
    ; L1602: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L915
    ; L1603: em_texto("    add rsp, 32\n");
    lea rax, [rel str_228]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L914
.L915:
.L914:
    add rsp, 8
    ret

global hu_em_poner_arg0
hu_em_poner_arg0:
    sub rsp, 8
    ; L1606: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L918
    ; L1607: em_texto("    mov rcx, rax\n");
    lea rax, [rel str_229]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L917
.L918:
    ; L1609: em_texto("    mov rdi, rax\n");
    lea rax, [rel str_230]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L917:
    add rsp, 8
    ret

global hu_tipo_de_token
hu_tipo_de_token:
    push r12
    mov r12, rcx
    ; L1622: si t == 28 || t == 32:
    mov rax, r12
    cmp rax, 28
    sete al
    movzx rax, al
    test rax, rax
    jnz .L922
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L922:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L921
    ; L1623: retornar 0;
    mov rax, 0
    jmp .Lret_919
.L921:
    ; L1624: si t == 29 || t == 30 || t == 31:
    mov rax, r12
    cmp rax, 29
    sete al
    movzx rax, al
    test rax, rax
    jnz .L925
    mov rax, r12
    cmp rax, 30
    sete al
    movzx rax, al
.L925:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L926
    mov rax, r12
    cmp rax, 31
    sete al
    movzx rax, al
.L926:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L924
    ; L1625: retornar 6;
    mov rax, 6
    jmp .Lret_919
.L924:
    ; L1626: si t == 37:
    cmp r12, 37
    jne .L928
    ; L1627: retornar 1;
    mov rax, 1
    jmp .Lret_919
.L928:
    ; L1628: si t == 40:
    cmp r12, 40
    jne .L930
    ; L1629: retornar 3;
    mov rax, 3
    jmp .Lret_919
.L930:
    ; L1630: si t == 41:
    cmp r12, 41
    jne .L932
    ; L1631: retornar 4;
    mov rax, 4
    jmp .Lret_919
.L932:
    ; L1632: si t == 42:
    cmp r12, 42
    jne .L934
    ; L1633: retornar 5;
    mov rax, 5
    jmp .Lret_919
.L934:
    ; L1634: si t == 43:
    cmp r12, 43
    jne .L936
    ; L1635: retornar 7;
    mov rax, 7
    jmp .Lret_919
.L936:
    ; L1636: si t == 44:
    cmp r12, 44
    jne .L938
    ; L1637: retornar 8;
    mov rax, 8
    jmp .Lret_919
.L938:
    ; L1638: si t == 45:
    cmp r12, 45
    jne .L940
    ; L1639: retornar 9;
    mov rax, 9
    jmp .Lret_919
.L940:
    ; L1640: si t == 46:
    cmp r12, 46
    jne .L942
    ; L1641: retornar 10;
    mov rax, 10
    jmp .Lret_919
.L942:
    ; L1642: retornar -1;
    mov rax, 1
    neg rax
.Lret_919:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rcx
    ; L1645: si t == 12:
    cmp r12, 12
    jne .L945
    ; L1646: retornar "logico";
    lea rax, [rel str_231]
    jmp .Lret_943
.L945:
    ; L1647: si t == 1 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L948
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L948:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L947
    ; L1648: retornar "real64";
    lea rax, [rel str_232]
    jmp .Lret_943
.L947:
    ; L1649: si t == 3:
    cmp r12, 3
    jne .L950
    ; L1650: retornar "ent8";
    lea rax, [rel str_233]
    jmp .Lret_943
.L950:
    ; L1651: si t == 4:
    cmp r12, 4
    jne .L952
    ; L1652: retornar "ent16";
    lea rax, [rel str_234]
    jmp .Lret_943
.L952:
    ; L1653: si t == 5:
    cmp r12, 5
    jne .L954
    ; L1654: retornar "ent32";
    lea rax, [rel str_235]
    jmp .Lret_943
.L954:
    ; L1655: si t == 6:
    cmp r12, 6
    jne .L956
    ; L1656: retornar "nat8";
    lea rax, [rel str_236]
    jmp .Lret_943
.L956:
    ; L1657: si t == 7:
    cmp r12, 7
    jne .L958
    ; L1658: retornar "nat16";
    lea rax, [rel str_237]
    jmp .Lret_943
.L958:
    ; L1659: si t == 8:
    cmp r12, 8
    jne .L960
    ; L1660: retornar "nat32";
    lea rax, [rel str_238]
    jmp .Lret_943
.L960:
    ; L1661: si t == 9:
    cmp r12, 9
    jne .L962
    ; L1662: retornar "nat64";
    lea rax, [rel str_239]
    jmp .Lret_943
.L962:
    ; L1663: si t == 10:
    cmp r12, 10
    jne .L964
    ; L1664: retornar "real32";
    lea rax, [rel str_240]
    jmp .Lret_943
.L964:
    ; L1665: retornar "ent64";
    lea rax, [rel str_241]
.Lret_943:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rcx
    ; L1668: si t == 1 || t == 10 || t == 11:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L968
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L968:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L969
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
.L969:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L967
    ; L1669: retornar 1;
    mov rax, 1
    jmp .Lret_965
.L967:
    ; L1670: retornar 0;
    mov rax, 0
.Lret_965:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rcx
    ; L1673: si t >= 6 && t <= 9:
    mov rax, r12
    cmp rax, 6
    setge al
    movzx rax, al
    test rax, rax
    jz .L973
    mov rax, r12
    cmp rax, 9
    setle al
    movzx rax, al
.L973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L972
    ; L1674: retornar 1;
    mov rax, 1
    jmp .Lret_970
.L972:
    ; L1675: retornar 0;
    mov rax, 0
.Lret_970:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rcx
    ; L1678: si t >= 100:
    cmp r12, 100
    jl .L976
    ; L1679: retornar est_tam[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_974
.L976:
    ; L1680: si t == 3 || t == 6:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L979
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
.L979:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L978
    ; L1681: retornar 1;
    mov rax, 1
    jmp .Lret_974
.L978:
    ; L1682: si t == 4 || t == 7:
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L982
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
.L982:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L981
    ; L1683: retornar 2;
    mov rax, 2
    jmp .Lret_974
.L981:
    ; L1684: si t == 5 || t == 8 || t == 10:
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jnz .L985
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L985:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L986
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
.L986:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L984
    ; L1685: retornar 4;
    mov rax, 4
    jmp .Lret_974
.L984:
    ; L1686: retornar 8;
    mov rax, 8
.Lret_974:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rcx
    ; L1689: si t >= 100:
    cmp r12, 100
    jl .L989
    ; L1690: retornar est_alin[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_987
.L989:
    ; L1691: retornar tam_tipo(t);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
.Lret_987:
    pop r12
    ret

global hu_cabe_literal
hu_cabe_literal:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L1694: si t == 3 && (v < -128 || v > 127):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L993
    mov rax, r13
    push rax
    mov rax, 128
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L994
    mov rax, r13
    cmp rax, 127
    setg al
    movzx rax, al
.L994:
    test rax, rax
    setne al
    movzx rax, al
.L993:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L992
    ; L1695: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L992:
    ; L1696: si t == 4 && (v < -32768 || v > 32767):
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L997
    mov rax, r13
    push rax
    mov rax, 32768
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L998
    mov rax, r13
    cmp rax, 32767
    setg al
    movzx rax, al
.L998:
    test rax, rax
    setne al
    movzx rax, al
.L997:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L996
    ; L1697: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L996:
    ; L1698: si t == 5 && (v < -2147483648 || v > 2147483647):
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
    test rax, rax
    jz .L1001
    mov rax, r13
    push rax
    mov rax, 2147483648
    neg rax
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1002
    mov rax, r13
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1002:
    test rax, rax
    setne al
    movzx rax, al
.L1001:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1000
    ; L1699: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L1000:
    ; L1700: si t == 6 && (v < 0 || v > 255):
    mov rax, r12
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jz .L1005
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1006
    mov rax, r13
    cmp rax, 255
    setg al
    movzx rax, al
.L1006:
    test rax, rax
    setne al
    movzx rax, al
.L1005:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1004
    ; L1701: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L1004:
    ; L1702: si t == 7 && (v < 0 || v > 65535):
    mov rax, r12
    cmp rax, 7
    sete al
    movzx rax, al
    test rax, rax
    jz .L1009
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1010
    mov rax, r13
    cmp rax, 65535
    setg al
    movzx rax, al
.L1010:
    test rax, rax
    setne al
    movzx rax, al
.L1009:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1008
    ; L1703: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L1008:
    ; L1704: si t == 8 && (v < 0 || v > 4294967295):
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L1013
    mov rax, r13
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1014
    mov rax, r13
    push rax
    mov rax, 4294967295
    pop rcx
    cmp rcx, rax
    setg al
    movzx rax, al
.L1014:
    test rax, rax
    setne al
    movzx rax, al
.L1013:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1012
    ; L1705: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L1012:
    ; L1706: si t == 9 && lit_neg == 1:
    mov rax, r12
    cmp rax, 9
    sete al
    movzx rax, al
    test rax, rax
    jz .L1017
    mov rax, [rel glob_lit_neg]
    cmp rax, 1
    sete al
    movzx rax, al
.L1017:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1016
    ; L1707: retornar 0;
    mov rax, 0
    jmp .Lret_990
.L1016:
    ; L1708: retornar 1;
    mov rax, 1
.Lret_990:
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
    ; L1712: si s == d:
    cmp r12, r13
    jne .L1020
    ; L1713: retornar 1;
    mov rax, 1
    jmp .Lret_1018
.L1020:
    ; L1714: si s == 12:
    cmp r12, 12
    jne .L1022
    ; L1715: si es_flotante(d) == 1:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1024
    ; L1716: retornar 0;
    mov rax, 0
    jmp .Lret_1018
.L1024:
    ; L1717: retornar 1;
    mov rax, 1
    jmp .Lret_1018
.L1022:
    ; L1718: si s == 10 && d == 1:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1027
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L1027:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1026
    ; L1719: retornar 1;
    mov rax, 1
    jmp .Lret_1018
.L1026:
    ; L1721: si d == 12:
    cmp r13, 12
    jne .L1029
    ; L1722: retornar 0;
    mov rax, 0
    jmp .Lret_1018
.L1029:
    ; L1723: si es_flotante(s) == 1 || es_flotante(d) == 1:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1032
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1032:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1031
    ; L1724: retornar 0;
    mov rax, 0
    jmp .Lret_1018
.L1031:
    ; L1725: si sin_signo(s) == sin_signo(d):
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
    jne .L1034
    ; L1726: si tam_tipo(s) <= tam_tipo(d):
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
    jg .L1036
    ; L1727: retornar 1;
    mov rax, 1
    jmp .Lret_1018
.L1036:
    ; L1728: retornar 0;
    mov rax, 0
    jmp .Lret_1018
.L1034:
    ; L1729: si sin_signo(s) == 1 && tam_tipo(s) < tam_tipo(d):
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_sin_signo
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1039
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
.L1039:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1038
    ; L1730: retornar 1;
    mov rax, 1
    jmp .Lret_1018
.L1038:
    ; L1731: retornar 0;
    mov rax, 0
.Lret_1018:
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
    ; L1734: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1735: consola.escribir(":");
    lea rax, [rel str_242]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1736: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1737: si p > 0:
    cmp r14, 0
    jle .L1042
    ; L1738: p -= 1;
    sub r14, 1
    jmp .L1041
.L1042:
.L1041:
    ; L1739: consola.escribir_ent(linea_de(tok_ini[p]));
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
    ; L1740: consola.escribir(": error: no se convierte solo de ");
    lea rax, [rel str_243]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1741: consola.escribir(nombre_tipo(s));
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1742: consola.escribir(" a ");
    lea rax, [rel str_244]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1743: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1744: consola.escribir("; usa ");
    lea rax, [rel str_245]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1745: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1746: consola.escribir("(x)\n");
    lea rax, [rel str_246]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1747: sistema.terminalo(1);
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
    ; L1750: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1751: consola.escribir(":");
    lea rax, [rel str_247]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1752: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1753: si p > 0:
    cmp r14, 0
    jle .L1045
    ; L1754: p -= 1;
    sub r14, 1
    jmp .L1044
.L1045:
.L1044:
    ; L1755: consola.escribir_ent(linea_de(tok_ini[p]));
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
    ; L1756: consola.escribir(": error: el numero ");
    lea rax, [rel str_248]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1757: consola.escribir_ent(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    ; L1758: consola.escribir(" no cabe en ");
    lea rax, [rel str_249]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1759: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1760: consola.escribir("\n");
    lea rax, [rel str_250]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1761: sistema.terminalo(1);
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
    ; L1766: si a == 12 && b == 2:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1049
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
.L1049:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1048
    ; L1767: si vb == 0 || vb == 1:
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1052
    mov rax, r15
    cmp rax, 1
    sete al
    movzx rax, al
.L1052:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1051
    ; L1768: retornar 12;
    mov rax, 12
    jmp .Lret_1046
.L1051:
    ; L1769: retornar 0;
    mov rax, 0
    jmp .Lret_1046
.L1048:
    ; L1770: si b == 12 && a == 2:
    mov rax, r14
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1055
    mov rax, r12
    cmp rax, 2
    sete al
    movzx rax, al
.L1055:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1054
    ; L1771: si va == 0 || va == 1:
    mov rax, r13
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1058
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
.L1058:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1057
    ; L1772: retornar 12;
    mov rax, 12
    jmp .Lret_1046
.L1057:
    ; L1773: retornar 0;
    mov rax, 0
    jmp .Lret_1046
.L1054:
    ; L1774: si a == 2:
    cmp r12, 2
    jne .L1060
    ; L1775: si b == 2:
    cmp r14, 2
    jne .L1062
    ; L1776: retornar 2;
    mov rax, 2
    jmp .Lret_1046
.L1062:
    ; L1777: si es_flotante(b) == 0 && b != 9 && cabe_literal(b, va) == 0:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1065
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L1065:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1066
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
.L1066:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1064
    ; L1778: retornar 0;
    mov rax, 0
    jmp .Lret_1046
.L1064:
    ; L1779: retornar b;
    mov rax, r14
    jmp .Lret_1046
.L1060:
    ; L1780: si b == 2:
    cmp r14, 2
    jne .L1068
    ; L1781: si es_flotante(a) == 0 && a != 9 && cabe_literal(a, vb) == 0:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1071
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L1071:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1072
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
.L1072:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1070
    ; L1782: retornar 0;
    mov rax, 0
    jmp .Lret_1046
.L1070:
    ; L1783: retornar a;
    mov rax, r12
    jmp .Lret_1046
.L1068:
    ; L1784: si a == 11 && es_flotante(b) == 1:
    mov rax, r12
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L1075
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1075:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1074
    ; L1785: retornar b;
    mov rax, r14
    jmp .Lret_1046
.L1074:
    ; L1786: si b == 11 && es_flotante(a) == 1:
    mov rax, r14
    cmp rax, 11
    sete al
    movzx rax, al
    test rax, rax
    jz .L1078
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1078:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1077
    ; L1787: retornar a;
    mov rax, r12
    jmp .Lret_1046
.L1077:
    ; L1788: si amplia(a, b) == 1:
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
    jne .L1080
    ; L1789: retornar b;
    mov rax, r14
    jmp .Lret_1046
.L1080:
    ; L1790: si amplia(b, a) == 1:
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
    jne .L1082
    ; L1791: retornar a;
    mov rax, r12
    jmp .Lret_1046
.L1082:
    ; L1793: si es_flotante(a) == 0 && es_flotante(b) == 0 && a != 9 && b != 9:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1085
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1085:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1086
    mov rax, r12
    cmp rax, 9
    setne al
    movzx rax, al
.L1086:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1087
    mov rax, r14
    cmp rax, 9
    setne al
    movzx rax, al
.L1087:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1084
    ; L1794: retornar 0;
    mov rax, 0
    jmp .Lret_1046
.L1084:
    ; L1795: error_prev("tipos incompatibles; convierte uno, por ejemplo con ent64(x) o real64(x)", 0, 0);
    lea rax, [rel str_251]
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
    ; L1796: retornar 0;
    mov rax, 0
.Lret_1046:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_exigir_entero
hu_exigir_entero:
    sub rsp, 8
    ; L1799: si es_flotante(tipo_expr) == 1:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1090
    ; L1800: error_prev("se esperaba un entero; usa ent64(x) para convertir un real", 0, 0);
    lea rax, [rel str_252]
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
    jmp .L1089
.L1090:
.L1089:
    add rsp, 8
    ret

global hu_exigir_puntero
hu_exigir_puntero:
    sub rsp, 8
    ; L1803: si tipo_expr != 0 && tipo_expr != 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L1094
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    setne al
    movzx rax, al
.L1094:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1093
    ; L1804: error_prev("se esperaba un texto", 0, 0);
    lea rax, [rel str_253]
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
    jmp .L1092
.L1093:
.L1092:
    add rsp, 8
    ret

global hu_normalizar
hu_normalizar:
    push r12
    mov r12, rcx
    ; L1808: si t == 3:
    cmp r12, 3
    jne .L1097
    ; L1809: em_texto("    movsx rax, al\n");
    lea rax, [rel str_254]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1097:
    cmp r12, 4
    jne .L1098
    ; L1811: em_texto("    movsx rax, ax\n");
    lea rax, [rel str_255]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1098:
    cmp r12, 5
    jne .L1099
    ; L1813: em_texto("    movsxd rax, eax\n");
    lea rax, [rel str_256]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1099:
    cmp r12, 6
    jne .L1100
    ; L1815: em_texto("    movzx eax, al\n");
    lea rax, [rel str_257]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1100:
    cmp r12, 7
    jne .L1101
    ; L1817: em_texto("    movzx eax, ax\n");
    lea rax, [rel str_258]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1101:
    cmp r12, 8
    jne .L1102
    ; L1819: em_texto("    mov eax, eax\n");
    lea rax, [rel str_259]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1096
.L1102:
.L1096:
    pop r12
    ret

global hu_em_carga
hu_em_carga:
    push r12
    mov r12, rcx
    ; L1823: si t == 1:
    cmp r12, 1
    jne .L1105
    ; L1824: em_texto("    movsd xmm0, ");
    lea rax, [rel str_260]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1105:
    cmp r12, 10
    jne .L1106
    ; L1826: em_texto("    movss xmm0, ");
    lea rax, [rel str_261]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1106:
    cmp r12, 3
    jne .L1107
    ; L1828: em_texto("    movsx rax, byte ");
    lea rax, [rel str_262]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1107:
    cmp r12, 4
    jne .L1108
    ; L1830: em_texto("    movsx rax, word ");
    lea rax, [rel str_263]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1108:
    cmp r12, 5
    jne .L1109
    ; L1832: em_texto("    movsxd rax, dword ");
    lea rax, [rel str_264]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1109:
    cmp r12, 6
    jne .L1110
    ; L1834: em_texto("    movzx eax, byte ");
    lea rax, [rel str_265]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1110:
    cmp r12, 7
    jne .L1111
    ; L1836: em_texto("    movzx eax, word ");
    lea rax, [rel str_266]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1111:
    cmp r12, 8
    jne .L1112
    ; L1838: em_texto("    mov eax, dword ");
    lea rax, [rel str_267]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1104
.L1112:
    ; L1840: em_texto("    mov rax, ");
    lea rax, [rel str_268]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1104:
    pop r12
    ret

global hu_em_guarda_en_rcx
hu_em_guarda_en_rcx:
    push r12
    mov r12, rcx
    ; L1844: si t == 1:
    cmp r12, 1
    jne .L1115
    ; L1845: em_texto("    movsd [rcx], xmm0\n");
    lea rax, [rel str_269]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1114
.L1115:
    cmp r12, 10
    jne .L1116
    ; L1847: em_texto("    movss [rcx], xmm0\n");
    lea rax, [rel str_270]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1114
.L1116:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 1
    jne .L1117
    ; L1849: em_texto("    mov [rcx], al\n");
    lea rax, [rel str_271]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1114
.L1117:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 2
    jne .L1118
    ; L1851: em_texto("    mov [rcx], ax\n");
    lea rax, [rel str_272]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1114
.L1118:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 4
    jne .L1119
    ; L1853: em_texto("    mov [rcx], eax\n");
    lea rax, [rel str_273]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1114
.L1119:
    ; L1855: em_texto("    mov [rcx], rax\n");
    lea rax, [rel str_274]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1114:
    pop r12
    ret

global hu_em_escala
hu_em_escala:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    ; L1858: variable b: ent64 = tam_tipo(t);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    mov r14, rax
    ; L1859: si b == 1:
    cmp r14, 1
    jne .L1122
    ; L1860: retornar;
    jmp .Lret_1120
.L1122:
    ; L1861: si b == 2 || b == 4 || b == 8:
    mov rax, r14
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1125
    mov rax, r14
    cmp rax, 4
    sete al
    movzx rax, al
.L1125:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1126
    mov rax, r14
    cmp rax, 8
    sete al
    movzx rax, al
.L1126:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1124
    ; L1862: em_texto("    shl ");
    lea rax, [rel str_275]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1863: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1864: si b == 2:
    cmp r14, 2
    jne .L1128
    ; L1865: em_texto(", 1\n");
    lea rax, [rel str_276]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1127
.L1128:
    cmp r14, 4
    jne .L1129
    ; L1867: em_texto(", 2\n");
    lea rax, [rel str_277]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1127
.L1129:
    ; L1869: em_texto(", 3\n");
    lea rax, [rel str_278]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1127:
    jmp .L1123
.L1124:
    ; L1871: em_texto("    imul ");
    lea rax, [rel str_279]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1872: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1873: em_texto(", ");
    lea rax, [rel str_280]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1874: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1875: em_texto(", ");
    lea rax, [rel str_281]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1876: em_ent(b);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1877: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.L1123:
.Lret_1120:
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
    ; L1881: em_texto(mnem);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1882: si t == 10:
    cmp r13, 10
    jne .L1132
    ; L1883: em_texto("ss ");
    lea rax, [rel str_282]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1131
.L1132:
    ; L1885: em_texto("sd ");
    lea rax, [rel str_283]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1131:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_em_push
hu_em_push:
    push r12
    mov r12, rcx
    ; L1888: si es_flotante(t) == 0:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1135
    ; L1889: em_texto("    push rax\n");
    lea rax, [rel str_284]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1134
.L1135:
    cmp r12, 10
    jne .L1136
    ; L1891: em_texto("    sub rsp, 8\n    movss [rsp], xmm0\n");
    lea rax, [rel str_285]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1134
.L1136:
    ; L1893: em_texto("    sub rsp, 8\n    movsd [rsp], xmm0\n");
    lea rax, [rel str_286]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1134:
    pop r12
    ret

global hu_em_pop_flotante
hu_em_pop_flotante:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L1897: si r == 10:
    cmp r13, 10
    jne .L1139
    ; L1898: si a == 2:
    cmp r12, 2
    jne .L1141
    ; L1899: em_texto("    cvtsi2ss xmm1, qword [rsp]\n");
    lea rax, [rel str_287]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1140
.L1141:
    cmp r12, 11
    jne .L1142
    ; L1901: em_texto("    cvtsd2ss xmm1, [rsp]\n");
    lea rax, [rel str_288]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1140
.L1142:
    ; L1903: em_texto("    movss xmm1, [rsp]\n");
    lea rax, [rel str_289]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1140:
    jmp .L1138
.L1139:
    ; L1905: si a == 2:
    cmp r12, 2
    jne .L1144
    ; L1906: em_texto("    cvtsi2sd xmm1, qword [rsp]\n");
    lea rax, [rel str_290]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1143
.L1144:
    cmp r12, 10
    jne .L1145
    ; L1908: em_texto("    cvtss2sd xmm1, dword [rsp]\n");
    lea rax, [rel str_291]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1143
.L1145:
    ; L1910: em_texto("    movsd xmm1, [rsp]\n");
    lea rax, [rel str_292]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1143:
.L1138:
    ; L1911: em_texto("    add rsp, 8\n");
    lea rax, [rel str_293]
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
    ; L1915: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1916: si s == d:
    cmp r13, r12
    jne .L1148
    ; L1917: recortar_si_sucio(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
    ; L1918: retornar;
    jmp .Lret_1146
.L1148:
    ; L1919: si s == 2:
    cmp r13, 2
    jne .L1150
    ; L1920: si es_flotante(d) == 1:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1152
    ; L1921: si d == 10:
    cmp r12, 10
    jne .L1154
    ; L1922: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rax, [rel str_294]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1153
.L1154:
    ; L1924: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rax, [rel str_295]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1153:
    jmp .L1151
.L1152:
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
    jne .L1155
    ; L1926: error_no_cabe(lit_val, d);
    mov rax, [rel glob_lit_val]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L1151
.L1155:
.L1151:
    jmp .L1149
.L1150:
    cmp r13, 11
    jne .L1156
    ; L1928: si d == 10:
    cmp r12, 10
    jne .L1158
    ; L1929: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rax, [rel str_296]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1157
.L1158:
    cmp r12, 1
    je .L1159
    ; L1931: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1157
.L1159:
.L1157:
    jmp .L1149
.L1156:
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
    jne .L1160
    ; L1933: error_conversion(s, d);
    mov rax, r13
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_conversion
    add rsp, 32
    jmp .L1149
.L1160:
    cmp r13, 10
    jne .L1161
    ; L1935: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rax, [rel str_297]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1149
.L1161:
    ; L1937: recortar_si_sucio(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
.L1149:
    ; L1938: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
.Lret_1146:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_recortar_si_sucio
hu_recortar_si_sucio:
    push r12
    mov r12, rcx
    ; L1941: si sucio == 1 && es_flotante(d) == 0 && tam_tipo(d) < 8:
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1165
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1165:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1166
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1166:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1164
    ; L1942: normalizar(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L1943: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1163
.L1164:
.L1163:
    pop r12
    ret

global hu_marcar_sucio
hu_marcar_sucio:
    push r12
    mov r12, rcx
    ; L1947: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1948: si es_flotante(t) == 0 && tam_tipo(t) < 8:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1170
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    cmp rax, 8
    setl al
    movzx rax, al
.L1170:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1169
    ; L1949: sucio = 1;
    mov rax, 1
    mov qword [rel glob_sucio], rax
    jmp .L1168
.L1169:
.L1168:
    pop r12
    ret

global hu_convertir_explicito
hu_convertir_explicito:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    ; L1953: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1954: si es_flotante(d) == 1:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1173
    ; L1955: si es_flotante(s) == 0:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1175
    ; L1956: si s == 9:
    cmp r13, 9
    jne .L1177
    ; L1957: em_nat64_a_real(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L1176
.L1177:
    cmp r12, 10
    jne .L1178
    ; L1959: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rax, [rel str_298]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1176
.L1178:
    ; L1961: em_texto("    cvtsi2sd xmm0, rax\n");
    lea rax, [rel str_299]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1176:
    jmp .L1174
.L1175:
    mov rax, r12
    cmp rax, 10
    sete al
    movzx rax, al
    test rax, rax
    jz .L1180
    mov rax, r13
    cmp rax, 10
    setne al
    movzx rax, al
.L1180:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1179
    ; L1963: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rax, [rel str_300]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1174
.L1179:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1182
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1182:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1181
    ; L1965: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rax, [rel str_301]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1174
.L1181:
.L1174:
    jmp .L1172
.L1173:
    ; L1967: si s == 10:
    cmp r13, 10
    jne .L1184
    ; L1968: em_texto("    cvttss2si rax, xmm0\n");
    lea rax, [rel str_302]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1183
.L1184:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1185
    ; L1970: em_texto("    cvttsd2si rax, xmm0\n");
    lea rax, [rel str_303]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1183
.L1185:
.L1183:
    ; L1971: normalizar(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
.L1172:
    ; L1972: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    ; L1973: sucio = 0;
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
    ; L1977: variable l_grande: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    ; L1978: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    ; L1979: em_texto("    test rax, rax\n    js .L");
    lea rax, [rel str_304]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1980: em_ent(l_grande);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1981: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L1982: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_305]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1983: em_texto("xmm0, rax\n    jmp .L");
    lea rax, [rel str_306]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1984: em_ent(l_fin);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1985: em_texto("\n.L");
    lea rax, [rel str_307]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1986: em_ent(l_grande);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1987: em_texto(":\n    mov rcx, rax\n    and ecx, 1\n    shr rax, 1\n    or  rax, rcx\n");
    lea rax, [rel str_308]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1988: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_309]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1989: em_texto("xmm0, rax\n");
    lea rax, [rel str_310]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1990: em_con_sufijo("    add", d);
    lea rax, [rel str_311]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1991: em_texto("xmm0, xmm0\n.L");
    lea rax, [rel str_312]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1992: em_ent(l_fin);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1993: em_texto(":\n");
    lea rax, [rel str_313]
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
    ; L1996: si num_cte >= 512:
    mov rax, [rel glob_num_cte]
    cmp rax, 512
    jl .L1189
    ; L1997: error_tok("demasiadas constantes reales");
    lea rax, [rel str_314]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1188
.L1189:
.L1188:
    ; L1998: cte_ini[num_cte] = ini;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1999: cte_len[num_cte] = len;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2000: cte_val[num_cte] = val;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2001: cte_32[num_cte] = 0;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2002: num_cte += 1;
    add qword [rel glob_num_cte], 1
    ; L2003: retornar num_cte - 1;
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
    ; L2007: si t == 75:
    cmp r12, 75
    jne .L1192
    ; L2008: retornar 1;
    mov rax, 1
    jmp .Lret_1190
.L1192:
    ; L2009: si t == 74:
    cmp r12, 74
    jne .L1194
    ; L2010: retornar 2;
    mov rax, 2
    jmp .Lret_1190
.L1194:
    ; L2011: si t == 78:
    cmp r12, 78
    jne .L1196
    ; L2012: retornar 3;
    mov rax, 3
    jmp .Lret_1190
.L1196:
    ; L2013: si t == 79:
    cmp r12, 79
    jne .L1198
    ; L2014: retornar 4;
    mov rax, 4
    jmp .Lret_1190
.L1198:
    ; L2015: si t == 77:
    cmp r12, 77
    jne .L1200
    ; L2016: retornar 5;
    mov rax, 5
    jmp .Lret_1190
.L1200:
    ; L2017: si t == 64 || t == 65:
    mov rax, r12
    cmp rax, 64
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1203
    mov rax, r12
    cmp rax, 65
    sete al
    movzx rax, al
.L1203:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1202
    ; L2018: retornar 6;
    mov rax, 6
    jmp .Lret_1190
.L1202:
    ; L2019: si t >= 60 && t <= 63:
    mov rax, r12
    cmp rax, 60
    setge al
    movzx rax, al
    test rax, rax
    jz .L1206
    mov rax, r12
    cmp rax, 63
    setle al
    movzx rax, al
.L1206:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1205
    ; L2020: retornar 7;
    mov rax, 7
    jmp .Lret_1190
.L1205:
    ; L2021: si t == 81 || t == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1209
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1209:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1208
    ; L2022: retornar 8;
    mov rax, 8
    jmp .Lret_1190
.L1208:
    ; L2023: si t == 69 || t == 70:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1212
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1212:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1211
    ; L2024: retornar 9;
    mov rax, 9
    jmp .Lret_1190
.L1211:
    ; L2025: si t >= 71 && t <= 73:
    mov rax, r12
    cmp rax, 71
    setge al
    movzx rax, al
    test rax, rax
    jz .L1215
    mov rax, r12
    cmp rax, 73
    setle al
    movzx rax, al
.L1215:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1214
    ; L2026: retornar 10;
    mov rax, 10
    jmp .Lret_1190
.L1214:
    ; L2027: retornar 0;
    mov rax, 0
.Lret_1190:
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
    ; L2031: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1218
    ; L2032: retornar 0;
    mov rax, 0
    jmp .Lret_1216
.L1218:
    ; L2033: variable t0: ent64 = tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2034: variable t1: ent64 = tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L2035: si precedencia(t1) > nivel:
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jle .L1220
    ; L2036: retornar 0;
    mov rax, 0
    jmp .Lret_1216
.L1220:
    ; L2037: si t0 == 4 || t0 == 6 || t0 == 7:
    mov rax, r13
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1223
    mov rax, r13
    cmp rax, 6
    sete al
    movzx rax, al
.L1223:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1224
    mov rax, r13
    cmp rax, 7
    sete al
    movzx rax, al
.L1224:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1222
    ; L2038: retornar 1;
    mov rax, 1
    jmp .Lret_1216
.L1222:
    ; L2039: si t0 == 3 && t1 != 52 && t1 != 54 && t1 != 59:
    mov rax, r13
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1227
    mov rax, r14
    cmp rax, 52
    setne al
    movzx rax, al
.L1227:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1228
    mov rax, r14
    cmp rax, 54
    setne al
    movzx rax, al
.L1228:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1229
    mov rax, r14
    cmp rax, 59
    setne al
    movzx rax, al
.L1229:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1226
    ; L2040: variable li: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2041: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1231
    ; L2042: si loc_es_arr[li] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1233
    ; L2043: retornar 0;
    mov rax, 0
    jmp .Lret_1216
.L1233:
    ; L2045: si loc_reg[li] > 0 || tam_tipo(loc_tipo[li]) == 8 || es_flotante(loc_tipo[li]) == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jnz .L1236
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
.L1236:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1237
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
.L1237:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1235
    ; L2046: retornar 2;
    mov rax, 2
    jmp .Lret_1216
.L1235:
    ; L2047: retornar 0;
    mov rax, 0
    jmp .Lret_1216
.L1231:
    ; L2048: variable gi: ent64 = buscar_global(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2049: si gi != -1 && glob_es_arr[gi] == 0 && es_flotante(glob_tipo[gi]) == 1:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1240
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1240:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1241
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
.L1241:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1239
    ; L2050: retornar 3;
    mov rax, 3
    jmp .Lret_1216
.L1239:
    jmp .L1225
.L1226:
.L1225:
    ; L2051: retornar 0;
    mov rax, 0
.Lret_1216:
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
    ; L2055: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L2056: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1244
    ; L2057: em_texto("[rel ");
    lea rax, [rel str_315]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2058: em_nombre_glob(buscar_global(ini, len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2059: em_texto("]");
    lea rax, [rel str_316]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1243
.L1244:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1245
    ; L2061: em_reg(loc_reg[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1243
.L1245:
    ; L2063: em_texto("[rbp - ");
    lea rax, [rel str_317]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2064: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2065: em_texto("]");
    lea rax, [rel str_318]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1243:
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
    ; L2069: em_texto(instr);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2070: si k == 1 && es_flotante(t) == 1:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1249
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L1249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1248
    ; L2071: variable cid: ent64 = 0;
    mov r15, 0
    ; L2072: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1251
    ; L2073: cid = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    jmp .L1250
.L1251:
    ; L2075: cid = registrar_cte(0, 0, tok_val[idx_tok]);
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
.L1250:
    ; L2076: si t == 10:
    cmp r14, 10
    jne .L1253
    ; L2077: cte_32[cid] = 1;
    mov rax, r15
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L1252
.L1253:
.L1252:
    ; L2078: em_texto("[rel flt_");
    lea rax, [rel str_319]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2079: em_ent(cid);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2080: em_texto("]");
    lea rax, [rel str_320]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1247
.L1248:
    cmp r13, 1
    jne .L1254
    ; L2082: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1247
.L1254:
    ; L2084: em_destino(tok_ini[idx_tok], tok_len[idx_tok]);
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
.L1247:
    ; L2085: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2086: avanzar();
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
    ; L2090: si op == 64:
    cmp r12, 64
    jne .L1257
    ; L2091: em_texto("e");
    lea rax, [rel str_321]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1256
.L1257:
    cmp r12, 65
    jne .L1258
    ; L2093: em_texto("ne");
    lea rax, [rel str_322]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1256
.L1258:
    cmp r13, 1
    jne .L1259
    ; L2095: si op == 60:
    cmp r12, 60
    jne .L1261
    ; L2096: em_texto("b");
    lea rax, [rel str_323]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1260
.L1261:
    cmp r12, 62
    jne .L1262
    ; L2098: em_texto("be");
    lea rax, [rel str_324]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1260
.L1262:
    cmp r12, 61
    jne .L1263
    ; L2100: em_texto("a");
    lea rax, [rel str_325]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1260
.L1263:
    ; L2102: em_texto("ae");
    lea rax, [rel str_326]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1260:
    jmp .L1256
.L1259:
    ; L2104: si op == 60:
    cmp r12, 60
    jne .L1265
    ; L2105: em_texto("l");
    lea rax, [rel str_327]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1264
.L1265:
    cmp r12, 62
    jne .L1266
    ; L2107: em_texto("le");
    lea rax, [rel str_328]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1264
.L1266:
    cmp r12, 61
    jne .L1267
    ; L2109: em_texto("g");
    lea rax, [rel str_329]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1264
.L1267:
    ; L2111: em_texto("ge");
    lea rax, [rel str_330]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1264:
.L1256:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_negar_comparacion
hu_negar_comparacion:
    push r12
    mov r12, rcx
    ; L2114: si op == 60:
    cmp r12, 60
    jne .L1270
    ; L2115: retornar 63;
    mov rax, 63
    jmp .Lret_1268
.L1270:
    ; L2116: si op == 63:
    cmp r12, 63
    jne .L1272
    ; L2117: retornar 60;
    mov rax, 60
    jmp .Lret_1268
.L1272:
    ; L2118: si op == 61:
    cmp r12, 61
    jne .L1274
    ; L2119: retornar 62;
    mov rax, 62
    jmp .Lret_1268
.L1274:
    ; L2120: si op == 62:
    cmp r12, 62
    jne .L1276
    ; L2121: retornar 61;
    mov rax, 61
    jmp .Lret_1268
.L1276:
    ; L2122: si op == 64:
    cmp r12, 64
    jne .L1278
    ; L2123: retornar 65;
    mov rax, 65
    jmp .Lret_1268
.L1278:
    ; L2124: retornar 64;
    mov rax, 64
.Lret_1268:
    pop r12
    ret

global hu_em_set_entero
hu_em_set_entero:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L2127: em_texto("    set");
    lea rax, [rel str_331]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2128: si t == 9:
    cmp r13, 9
    jne .L1281
    ; L2129: em_cc(op, 1);
    mov rax, r12
    push rax
    mov rax, 1
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
    jmp .L1280
.L1281:
    ; L2131: em_cc(op, 0);
    mov rax, r12
    push rax
    mov rax, 0
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cc
    add rsp, 32
.L1280:
    ; L2132: em_texto(" al\n    movzx rax, al\n");
    lea rax, [rel str_332]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2133: tipo_expr = 12;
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
    ; L2137: si t == 10:
    cmp r13, 10
    jne .L1284
    ; L2138: em_texto("    ucomiss ");
    lea rax, [rel str_333]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1283
.L1284:
    ; L2140: em_texto("    ucomisd ");
    lea rax, [rel str_334]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1283:
    ; L2141: si op == 60 || op == 62:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1287
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
.L1287:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1286
    ; L2142: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_335]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1285
.L1286:
    ; L2144: em_texto("xmm1, xmm0\n");
    lea rax, [rel str_336]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1285:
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
    ; L2147: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    ; L2148: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1291
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1291:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1290
    ; L2149: em_texto("    seta al\n");
    lea rax, [rel str_337]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1289
.L1290:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1293
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1293:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1292
    ; L2151: em_texto("    setae al\n");
    lea rax, [rel str_338]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1289
.L1292:
    cmp r12, 64
    jne .L1294
    ; L2153: em_texto("    sete al\n    setnp cl\n    and al, cl\n");
    lea rax, [rel str_339]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1289
.L1294:
    ; L2155: em_texto("    setne al\n    setp cl\n    or  al, cl\n");
    lea rax, [rel str_340]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1289:
    ; L2156: em_texto("    movzx rax, al\n");
    lea rax, [rel str_341]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2157: tipo_expr = 12;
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
    ; L2161: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    ; L2162: si op == 60 || op == 61:
    mov rax, r12
    cmp rax, 60
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1298
    mov rax, r12
    cmp rax, 61
    sete al
    movzx rax, al
.L1298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1297
    ; L2163: em_texto("    jbe .L");
    lea rax, [rel str_342]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1296
.L1297:
    mov rax, r12
    cmp rax, 62
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1300
    mov rax, r12
    cmp rax, 63
    sete al
    movzx rax, al
.L1300:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1299
    ; L2165: em_texto("    jb .L");
    lea rax, [rel str_343]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1296
.L1299:
    cmp r12, 64
    jne .L1301
    ; L2167: em_texto("    jp .L");
    lea rax, [rel str_344]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2168: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2169: em_texto("\n    jne .L");
    lea rax, [rel str_345]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1296
.L1301:
    ; L2171: variable si_v: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r15, rax
    ; L2172: em_texto("    jp .L");
    lea rax, [rel str_346]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2173: em_ent(si_v);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2174: em_texto("\n    je .L");
    lea rax, [rel str_347]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2175: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2176: em_texto("\n.L");
    lea rax, [rel str_348]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2177: em_ent(si_v);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2178: em_texto(":\n");
    lea rax, [rel str_349]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2179: retornar;
    jmp .Lret_1295
.L1296:
    ; L2180: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2181: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1295:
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
    ; L2185: si op == 69:
    cmp r12, 69
    jne .L1304
    ; L2186: em_texto("    add rax, ");
    lea rax, [rel str_350]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1304:
    cmp r12, 70
    jne .L1305
    ; L2188: em_texto("    sub rax, ");
    lea rax, [rel str_351]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1305:
    cmp r12, 71
    jne .L1306
    ; L2190: em_texto("    imul rax, ");
    lea rax, [rel str_352]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1306:
    cmp r12, 77
    jne .L1307
    ; L2192: em_texto("    and rax, ");
    lea rax, [rel str_353]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1307:
    cmp r12, 78
    jne .L1308
    ; L2194: em_texto("    or  rax, ");
    lea rax, [rel str_354]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1308:
    cmp r12, 79
    jne .L1309
    ; L2196: em_texto("    xor rax, ");
    lea rax, [rel str_355]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1303
.L1309:
    ; L2198: em_texto("    cmp rax, ");
    lea rax, [rel str_356]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1303:
    pop r12
    ret

global hu_em_desplaza
hu_em_desplaza:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L2201: si op == 81:
    cmp r12, 81
    jne .L1312
    ; L2202: em_texto("    shl rax, ");
    lea rax, [rel str_357]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1312:
    cmp r13, 9
    jne .L1313
    ; L2204: em_texto("    shr rax, ");
    lea rax, [rel str_358]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1313:
    ; L2206: em_texto("    sar rax, ");
    lea rax, [rel str_359]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1311:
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
    ; L2209: si t == 9:
    cmp r13, 9
    jne .L1316
    ; L2210: em_texto("    xor edx, edx\n    div rcx\n");
    lea rax, [rel str_360]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1315
.L1316:
    ; L2212: em_texto("    cqo\n    idiv rcx\n");
    lea rax, [rel str_361]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1315:
    ; L2213: si op == 73:
    cmp r12, 73
    jne .L1318
    ; L2214: em_texto("    mov rax, rdx\n");
    lea rax, [rel str_362]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1317
.L1318:
.L1317:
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
    ; L2218: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1322
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1321
    ; L2219: em_set_entero(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_entero
    add rsp, 32
    ; L2220: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2221: retornar;
    jmp .Lret_1319
.L1321:
    ; L2222: marcar_sucio(r);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    ; L2223: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2225: si r == 12 && op != 77 && op != 78 && op != 79:
    mov rax, r13
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jz .L1325
    mov rax, r12
    cmp rax, 77
    setne al
    movzx rax, al
.L1325:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1326
    mov rax, r12
    cmp rax, 78
    setne al
    movzx rax, al
.L1326:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1327
    mov rax, r12
    cmp rax, 79
    setne al
    movzx rax, al
.L1327:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1324
    ; L2226: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1323
.L1324:
.L1323:
.Lret_1319:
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
    ; L2229: si op == 69:
    cmp r12, 69
    jne .L1330
    ; L2230: lit_val = va + vb;
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1330:
    cmp r12, 70
    jne .L1331
    ; L2232: lit_val = va - vb;
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1331:
    cmp r12, 71
    jne .L1332
    ; L2234: lit_val = va * vb;
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1332:
    cmp r12, 77
    jne .L1333
    ; L2236: lit_val = va & vb;
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1333:
    cmp r12, 78
    jne .L1334
    ; L2238: lit_val = va | vb;
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1334:
    cmp r12, 79
    jne .L1335
    ; L2240: lit_val = va ^ vb;
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1335:
    cmp r12, 81
    jne .L1336
    ; L2242: lit_val = va << vb;
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1336:
    cmp r12, 82
    jne .L1337
    ; L2244: lit_val = va >> vb;
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1329
.L1337:
    ; L2246: lit_val = va;
    mov rax, r13
    mov qword [rel glob_lit_val], rax
.L1329:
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
    ; L2249: variable two63: nat64 = nat64(1) << 63;
    mov rax, 1
    shl rax, 63
    mov r13, rax
    ; L2250: variable dn: nat64 = nat64(d);
    mov rax, r12
    mov r14, rax
    ; L2251: variable anc: nat64 = two63 - nat64(1) - (two63 % dn);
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
    ; L2252: variable p: ent64 = 63;
    mov rax, 63
    mov [rbp - 8], rax
    ; L2253: variable q1: nat64 = two63 / anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov [rbp - 16], rax
    ; L2254: variable r1: nat64 = two63 % anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 24], rax
    ; L2255: variable q2: nat64 = two63 / dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov [rbp - 32], rax
    ; L2256: variable r2: nat64 = two63 % dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 40], rax
    ; L2257: variable listo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L2258: mientras listo == 0:
.L1339:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L1340
    ; L2259: p += 1;
    add qword [rbp - 8], 1
    ; L2260: q1 = q1 + q1;
    mov rax, [rbp - 16]
    add rax, [rbp - 16]
    mov qword [rbp - 16], rax
    ; L2261: r1 = r1 + r1;
    mov rax, [rbp - 24]
    add rax, [rbp - 24]
    mov qword [rbp - 24], rax
    ; L2262: si r1 >= anc:
    mov rax, [rbp - 24]
    cmp rax, r15
    jb .L1342
    ; L2263: q1 += nat64(1);
    mov rax, 1
    add qword [rbp - 16], rax
    ; L2264: r1 -= anc;
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L1341
.L1342:
.L1341:
    ; L2265: q2 = q2 + q2;
    mov rax, [rbp - 32]
    add rax, [rbp - 32]
    mov qword [rbp - 32], rax
    ; L2266: r2 = r2 + r2;
    mov rax, [rbp - 40]
    add rax, [rbp - 40]
    mov qword [rbp - 40], rax
    ; L2267: si r2 >= dn:
    mov rax, [rbp - 40]
    cmp rax, r14
    jb .L1344
    ; L2268: q2 += nat64(1);
    mov rax, 1
    add qword [rbp - 32], rax
    ; L2269: r2 -= dn;
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L1343
.L1344:
.L1343:
    ; L2270: variable delta: nat64 = dn - r2;
    mov rax, r14
    sub rax, [rbp - 40]
    mov [rbp - 56], rax
    ; L2271: si !(q1 < delta || (q1 == delta && r1 == nat64(0))):
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    setb al
    movzx rax, al
    test rax, rax
    jnz .L1347
    mov rax, [rbp - 16]
    cmp rax, [rbp - 56]
    sete al
    movzx rax, al
    test rax, rax
    jz .L1348
    mov rax, [rbp - 24]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L1348:
    test rax, rax
    setne al
    movzx rax, al
.L1347:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1346
    ; L2272: listo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L1345
.L1346:
.L1345:
    jmp .L1339
.L1340:
    ; L2273: variable m_u: nat64 = q2 + nat64(1);
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rcx
    add rax, rcx
    mov [rbp - 64], rax
    ; L2274: mag_M = ent64(m_u);
    mov rax, [rbp - 64]
    mov qword [rel glob_mag_M], rax
    ; L2275: mag_s = p - 64;
    mov rax, [rbp - 8]
    sub rax, 64
    mov qword [rel glob_mag_s], rax
    ; L2276: si m_u >= two63:
    mov rax, [rbp - 64]
    cmp rax, r13
    jb .L1350
    ; L2277: mag_add = 1;
    mov rax, 1
    mov qword [rel glob_mag_add], rax
    jmp .L1349
.L1350:
    ; L2279: mag_add = 0;
    mov rax, 0
    mov qword [rel glob_mag_add], rax
.L1349:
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
    ; L2283: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1354
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1354:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1353
    ; L2284: si es_flotante(ti) == 0 && opt_activo == 0:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L1357
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L1357:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1356
    ; L2285: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1356:
    jmp .L1352
.L1353:
.L1352:
    ; L2286: variable k: ent64 = operando_simple(nivel);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    ; L2287: si k == 0 || ti == 11:
    mov rax, [rbp - 8]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1360
    mov rax, r13
    cmp rax, 11
    sete al
    movzx rax, al
.L1360:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1359
    ; L2288: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1359:
    ; L2289: si ti == 1 || ti == 10:
    mov rax, r13
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1363
    mov rax, r13
    cmp rax, 10
    sete al
    movzx rax, al
.L1363:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1362
    ; L2290: retornar rapido_flotante(op, ti, k);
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
    jmp .Lret_1351
.L1362:
    ; L2291: si ti == 2 && k != 2:
    mov rax, r13
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1366
    mov rax, [rbp - 8]
    cmp rax, 2
    setne al
    movzx rax, al
.L1366:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1365
    ; L2293: si tok_tipo[idx_tok] != 4:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1368
    ; L2294: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1368:
    jmp .L1364
.L1365:
.L1364:
    ; L2295: variable tb: ent64 = 2;
    mov rax, 2
    mov [rbp - 16], rax
    ; L2296: variable vb: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2297: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1370
    ; L2298: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1372
    ; L2299: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1372:
    ; L2300: si tok_tipo[idx_tok] == 6:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1374
    ; L2301: tb = 6;
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1373
.L1374:
.L1373:
    ; L2302: vb = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    ; L2304: si vb < 0 || vb > 2147483647:
    mov rax, [rbp - 24]
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L1377
    mov rax, [rbp - 24]
    cmp rax, 2147483647
    setg al
    movzx rax, al
.L1377:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1376
    ; L2305: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1376:
    jmp .L1369
.L1370:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1378
    ; L2307: tb = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    jmp .L1369
.L1378:
    ; L2309: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1369:
    ; L2310: si es_flotante(tb) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1380
    ; L2311: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1380:
    ; L2312: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2313: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1383
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1383:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1382
    ; L2314: r = ti;
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1381
.L1382:
    ; L2316: r = unir(ti, vi, tb, vb);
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
.L1381:
    ; L2317: si op == 72 || op == 73:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1386
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1386:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1385
    ; L2318: si opt_activo == 1 && k == 1 && vb >= 1 && r != 9:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1389
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1389:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1390
    mov rax, [rbp - 24]
    cmp rax, 1
    setge al
    movzx rax, al
.L1390:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1391
    mov rax, [rbp - 32]
    cmp rax, 9
    setne al
    movzx rax, al
.L1391:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1388
    ; L2319: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2320: si vb == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1393
    ; L2321: si op == 73:
    cmp r12, 73
    jne .L1395
    ; L2322: em_texto("    xor eax, eax\n");
    lea rax, [rel str_363]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1394
.L1395:
.L1394:
    jmp .L1392
.L1393:
    ; L2324: calc_magico_sig(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_calc_magico_sig
    add rsp, 32
    ; L2325: em_texto("    mov r8, rax\n    mov rcx, ");
    lea rax, [rel str_364]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2326: em_ent(mag_M);
    mov rax, [rel glob_mag_M]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2327: em_texto("\n    imul rcx\n");
    lea rax, [rel str_365]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2328: si mag_add == 1:
    mov rax, [rel glob_mag_add]
    cmp rax, 1
    jne .L1397
    ; L2329: em_texto("    add rdx, r8\n");
    lea rax, [rel str_366]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1396
.L1397:
.L1396:
    ; L2330: si mag_s > 0:
    mov rax, [rel glob_mag_s]
    cmp rax, 0
    jle .L1399
    ; L2331: em_texto("    sar rdx, ");
    lea rax, [rel str_367]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2332: em_ent(mag_s);
    mov rax, [rel glob_mag_s]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2333: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1398
.L1399:
.L1398:
    ; L2334: em_texto("    mov rcx, r8\n    sar rcx, 63\n    sub rdx, rcx\n");
    lea rax, [rel str_368]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2335: si op == 72:
    cmp r12, 72
    jne .L1401
    ; L2336: em_texto("    mov rax, rdx\n");
    lea rax, [rel str_369]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1400
.L1401:
    ; L2338: em_texto("    imul rdx, rdx, ");
    lea rax, [rel str_370]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2339: em_ent(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2340: em_texto("\n    sub r8, rdx\n    mov rax, r8\n");
    lea rax, [rel str_371]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1400:
.L1392:
    jmp .L1387
.L1388:
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1403
    mov rax, [rbp - 24]
    cmp rax, 0
    setne al
    movzx rax, al
.L1403:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1402
    ; L2342: em_texto("    mov rcx, ");
    lea rax, [rel str_372]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2343: em_ent(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2344: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2345: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2346: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1387
.L1402:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1404
    ; L2348: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_373]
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
    ; L2349: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1387
.L1404:
    ; L2351: retornar 0;
    mov rax, 0
    jmp .Lret_1351
.L1387:
    jmp .L1384
.L1385:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1406
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1406:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1405
    ; L2353: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1408
    ; L2354: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2355: em_ent(vb % 64);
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
    ; L2356: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2357: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1407
.L1408:
    ; L2359: em_con_operando("    mov rcx, ", k, 0);
    lea rax, [rel str_374]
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
    ; L2360: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2361: em_texto("cl\n");
    lea rax, [rel str_375]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1407:
    jmp .L1384
.L1405:
    mov rax, r12
    cmp rax, 71
    sete al
    movzx rax, al
    test rax, rax
    jz .L1410
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1410:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1411
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1412
    mov rax, [rbp - 24]
    cmp rax, 1
    sete al
    movzx rax, al
.L1412:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1413
    mov rax, [rbp - 24]
    cmp rax, 2
    sete al
    movzx rax, al
.L1413:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1414
    mov rax, [rbp - 24]
    cmp rax, 3
    sete al
    movzx rax, al
.L1414:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1415
    mov rax, [rbp - 24]
    cmp rax, 4
    sete al
    movzx rax, al
.L1415:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1416
    mov rax, [rbp - 24]
    cmp rax, 5
    sete al
    movzx rax, al
.L1416:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1417
    mov rax, [rbp - 24]
    cmp rax, 8
    sete al
    movzx rax, al
.L1417:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1418
    mov rax, [rbp - 24]
    cmp rax, 9
    sete al
    movzx rax, al
.L1418:
    test rax, rax
    setne al
    movzx rax, al
.L1411:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1409
    ; L2363: si vb == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1420
    ; L2364: em_texto("    xor eax, eax\n");
    lea rax, [rel str_376]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1420:
    mov rax, [rbp - 24]
    cmp rax, 2
    jne .L1421
    ; L2366: em_texto("    shl rax, 1\n");
    lea rax, [rel str_377]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1421:
    mov rax, [rbp - 24]
    cmp rax, 3
    jne .L1422
    ; L2368: em_texto("    lea rax, [rax + rax*2]\n");
    lea rax, [rel str_378]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1422:
    mov rax, [rbp - 24]
    cmp rax, 4
    jne .L1423
    ; L2370: em_texto("    shl rax, 2\n");
    lea rax, [rel str_379]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1423:
    mov rax, [rbp - 24]
    cmp rax, 5
    jne .L1424
    ; L2372: em_texto("    lea rax, [rax + rax*4]\n");
    lea rax, [rel str_380]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1424:
    mov rax, [rbp - 24]
    cmp rax, 8
    jne .L1425
    ; L2374: em_texto("    shl rax, 3\n");
    lea rax, [rel str_381]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1425:
    mov rax, [rbp - 24]
    cmp rax, 9
    jne .L1426
    ; L2376: em_texto("    lea rax, [rax + rax*8]\n");
    lea rax, [rel str_382]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1419
.L1426:
.L1419:
    ; L2377: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1384
.L1409:
    mov rax, r12
    cmp rax, 69
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1428
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
.L1428:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1429
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1430
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
.L1430:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1427
    ; L2379: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1384
.L1427:
    ; L2381: em_mnemonico(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L2382: em_con_operando("", k, 0);
    lea rax, [rel str_383]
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
.L1384:
    ; L2383: plegar_literal(op, vi, vb);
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
    ; L2384: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    ; L2385: retornar 1;
    mov rax, 1
.Lret_1351:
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
    ; L2388: si k == 1:
    cmp r14, 1
    jne .L1433
    ; L2389: si tok_tipo[idx_tok] != 7 && (tok_tipo[idx_tok] != 4 || tok_val[idx_tok] < 0):
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    setne al
    movzx rax, al
    test rax, rax
    jz .L1436
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1437
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setl al
    movzx rax, al
.L1437:
    test rax, rax
    setne al
    movzx rax, al
.L1436:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1435
    ; L2390: retornar 0;
    mov rax, 0
    jmp .Lret_1431
.L1435:
    jmp .L1432
.L1433:
    cmp r14, 2
    jne .L1438
    ; L2392: si loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])] != t:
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
    je .L1440
    ; L2393: retornar 0;
    mov rax, 0
    jmp .Lret_1431
.L1440:
    jmp .L1432
.L1438:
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
    je .L1441
    ; L2395: retornar 0;
    mov rax, 0
    jmp .Lret_1431
.L1441:
.L1432:
    ; L2396: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1444
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1444:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1443
    ; L2397: si t == 10:
    cmp r13, 10
    jne .L1446
    ; L2398: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_384]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2399: em_con_operando("    movss xmm0, ", k, t);
    lea rax, [rel str_385]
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
    jmp .L1445
.L1446:
    ; L2401: em_texto("    movapd xmm1, xmm0\n");
    lea rax, [rel str_386]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2402: em_con_operando("    movsd xmm0, ", k, t);
    lea rax, [rel str_387]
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
.L1445:
    ; L2403: em_set_flotante(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    ; L2404: retornar 1;
    mov rax, 1
    jmp .Lret_1431
.L1443:
    ; L2405: si op == 69:
    cmp r12, 69
    jne .L1448
    ; L2406: em_con_sufijo("    add", t);
    lea rax, [rel str_388]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1447
.L1448:
    cmp r12, 70
    jne .L1449
    ; L2408: em_con_sufijo("    sub", t);
    lea rax, [rel str_389]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1447
.L1449:
    cmp r12, 71
    jne .L1450
    ; L2410: em_con_sufijo("    mul", t);
    lea rax, [rel str_390]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1447
.L1450:
    cmp r12, 72
    jne .L1451
    ; L2412: em_con_sufijo("    div", t);
    lea rax, [rel str_391]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1447
.L1451:
    ; L2414: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_392]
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
.L1447:
    ; L2415: em_con_operando("xmm0, ", k, t);
    lea rax, [rel str_393]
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
    ; L2416: tipo_expr = t;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2417: retornar 1;
    mov rax, 1
.Lret_1431:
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
    ; L2421: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L2422: variable vb: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L2423: si op == 81 || op == 82:
    mov rax, r12
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1455
    mov rax, r12
    cmp rax, 82
    sete al
    movzx rax, al
.L1455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1454
    ; L2424: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2425: em_texto("    mov rcx, rax\n    pop rax\n");
    lea rax, [rel str_394]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2426: em_desplaza(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2427: em_texto("cl\n");
    lea rax, [rel str_395]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2428: cerrar_entero(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    ; L2429: retornar;
    jmp .Lret_1452
.L1454:
    ; L2430: variable r: ent64 = unir(ti, vi, tb, vb);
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
    ; L2431: si es_flotante(r) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1457
    ; L2432: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1459
    ; L2433: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1458
.L1459:
.L1458:
    ; L2434: convertir_a(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2435: em_pop_flotante(ti, r);
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L2436: combinar_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_combinar_flotante
    add rsp, 32
    ; L2437: retornar;
    jmp .Lret_1452
.L1457:
    ; L2438: em_texto("    pop rcx\n");
    lea rax, [rel str_396]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2439: si op == 70:
    cmp r12, 70
    jne .L1461
    ; L2440: em_texto("    xchg rax, rcx\n    sub rax, rcx\n");
    lea rax, [rel str_397]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1460
.L1461:
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1463
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1463:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1462
    ; L2442: em_texto("    xchg rax, rcx\n");
    lea rax, [rel str_398]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2443: em_division(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L1460
.L1462:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1465
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1465:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1464
    ; L2445: em_texto("    cmp rcx, rax\n");
    lea rax, [rel str_399]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1460
.L1464:
    ; L2447: em_mnemonico(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L2448: em_texto("rcx\n");
    lea rax, [rel str_400]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1460:
    ; L2449: plegar_literal(op, vi, vb);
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
    ; L2451: si r == 2 && (op == 72 || op == 73):
    mov rax, [rbp - 16]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1468
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1469
    mov rax, r12
    cmp rax, 73
    sete al
    movzx rax, al
.L1469:
    test rax, rax
    setne al
    movzx rax, al
.L1468:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1467
    ; L2452: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1466
.L1467:
.L1466:
    ; L2453: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
.Lret_1452:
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
    ; L2457: si precedencia(op) == 6 || precedencia(op) == 7:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1473
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, 7
    sete al
    movzx rax, al
.L1473:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1472
    ; L2458: em_set_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    ; L2459: retornar;
    jmp .Lret_1470
.L1472:
    ; L2460: si op == 69:
    cmp r12, 69
    jne .L1475
    ; L2461: em_con_sufijo("    add", r);
    lea rax, [rel str_401]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L2462: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_402]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1474
.L1475:
    cmp r12, 71
    jne .L1476
    ; L2464: em_con_sufijo("    mul", r);
    lea rax, [rel str_403]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L2465: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_404]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1474
.L1476:
    mov rax, r12
    cmp rax, 70
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1478
    mov rax, r12
    cmp rax, 72
    sete al
    movzx rax, al
.L1478:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1477
    ; L2467: si op == 70:
    cmp r12, 70
    jne .L1480
    ; L2468: em_con_sufijo("    sub", r);
    lea rax, [rel str_405]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L1479
.L1480:
    ; L2470: em_con_sufijo("    div", r);
    lea rax, [rel str_406]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L1479:
    ; L2471: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rax, [rel str_407]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1474
.L1477:
    ; L2473: error_prev("este operador solo acepta enteros", 0, 0);
    lea rax, [rel str_408]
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
.L1474:
    ; L2474: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
.Lret_1470:
    add rsp, 8
    pop r13
    pop r12
    ret

global hu_parse_expr
hu_parse_expr:
    sub rsp, 8
    ; L2477: parse_or();
    sub rsp, 32
    call hu_parse_or
    add rsp, 32
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    ; L2480: parse_and();
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
    ; L2481: mientras tt() == 75:
.L1483:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 75
    jne .L1484
    ; L2482: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2483: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2484: variable etq: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2485: em_texto("    test rax, rax\n    jnz .L");
    lea rax, [rel str_409]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2486: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2487: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2488: parse_and();
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
    ; L2489: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2490: em_texto(".L");
    lea rax, [rel str_410]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2491: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2492: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_411]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2493: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2494: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1483
.L1484:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    ; L2497: parse_binario(3);
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2498: mientras tt() == 74:
.L1486:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 74
    jne .L1487
    ; L2499: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2500: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2501: variable etq: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2502: em_texto("    test rax, rax\n    jz .L");
    lea rax, [rel str_412]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2503: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2504: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2505: parse_binario(3);
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2506: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2507: em_texto(".L");
    lea rax, [rel str_413]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2508: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2509: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_414]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2510: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2511: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1486
.L1487:
    pop r12
    ret

global hu_parse_operando
hu_parse_operando:
    push r12
    mov r12, rcx
    ; L2514: si nivel >= 10:
    cmp r12, 10
    jl .L1490
    ; L2515: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    jmp .L1489
.L1490:
    ; L2517: parse_binario(nivel + 1);
    mov rax, r12
    add rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
.L1489:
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
    ; L2521: parse_operando(nivel);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    ; L2522: mientras precedencia(tt()) == nivel:
.L1492:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jne .L1493
    ; L2523: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r13, rax
    ; L2524: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L2525: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L2527: si nivel == 3 || nivel == 4 || nivel == 5 || nivel == 8:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1496
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1496:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1497
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1497:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1498
    mov rax, r12
    cmp rax, 8
    sete al
    movzx rax, al
.L1498:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1495
    ; L2528: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1494
.L1495:
.L1494:
    ; L2529: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2530: si binario_rapido(op, ti, vi, nivel) == 0:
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
    jne .L1500
    ; L2531: em_push(ti);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L2532: parse_operando(nivel);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    ; L2533: si nivel == 3 || nivel == 4 || nivel == 5:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1503
    mov rax, r12
    cmp rax, 4
    sete al
    movzx rax, al
.L1503:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1504
    mov rax, r12
    cmp rax, 5
    sete al
    movzx rax, al
.L1504:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1502
    ; L2534: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1501
.L1502:
.L1501:
    ; L2535: combinar(op, ti, vi);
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
    jmp .L1499
.L1500:
.L1499:
    jmp .L1492
.L1493:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_unario
hu_parse_unario:
    sub rsp, 8
    ; L2538: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L1507
    ; L2539: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2540: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2541: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1509
    ; L2542: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
    lea rax, [rel str_415]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1508
.L1509:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1510
    ; L2544: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rax, [rel str_416]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1508
.L1510:
    ; L2546: em_texto("    neg rax\n");
    lea rax, [rel str_417]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2547: si tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1512
    ; L2548: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1511
.L1512:
.L1511:
    ; L2549: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1514
    ; L2550: lit_val = 0 - lit_val;
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    ; L2551: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1513
.L1514:
    ; L2553: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L1513:
.L1508:
    ; L2554: retornar;
    jmp .Lret_1505
.L1507:
    ; L2555: si tt() == 80:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 80
    jne .L1516
    ; L2556: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2557: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2558: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2559: em_texto("    not rax\n");
    lea rax, [rel str_418]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2560: si tipo_expr == 2 || tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1519
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    sete al
    movzx rax, al
.L1519:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1518
    ; L2561: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1517
.L1518:
.L1517:
    ; L2562: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    ; L2563: retornar;
    jmp .Lret_1505
.L1516:
    ; L2564: si tt() == 76:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 76
    jne .L1521
    ; L2565: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2566: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2567: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2568: em_texto("    test rax, rax\n    sete al\n    movzx rax, al\n");
    lea rax, [rel str_419]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2569: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2570: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2571: retornar;
    jmp .Lret_1505
.L1521:
    ; L2572: parse_primario();
    sub rsp, 32
    call hu_parse_primario
    add rsp, 32
.Lret_1505:
    add rsp, 8
    ret

global hu_parse_primario
hu_parse_primario:
    push r12
    push r13
    push r14
    ; L2575: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L2576: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2577: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L2578: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2579: si t == 4:
    cmp r12, 4
    jne .L1524
    ; L2580: lit_val = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    ; L2581: em_texto("    mov rax, ");
    lea rax, [rel str_420]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2582: em_ent(lit_val);
    mov rax, [rel glob_lit_val]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2583: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2584: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    ; L2585: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2586: retornar;
    jmp .Lret_1522
.L1524:
    ; L2587: si t == 6:
    cmp r12, 6
    jne .L1526
    ; L2588: em_texto("    mov rax, ");
    lea rax, [rel str_421]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2589: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2590: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2591: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L2592: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2593: retornar;
    jmp .Lret_1522
.L1526:
    ; L2594: si t == 7:
    cmp r12, 7
    jne .L1528
    ; L2595: variable cid: ent64 = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    ; L2596: em_texto("    movsd xmm0, [rel flt_");
    lea rax, [rel str_422]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2597: em_ent(cid);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2598: em_texto("]\n");
    lea rax, [rel str_423]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2599: tipo_expr = 11;
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    ; L2600: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2601: retornar;
    jmp .Lret_1522
.L1528:
    ; L2602: si t == 25:
    cmp r12, 25
    jne .L1530
    ; L2603: em_texto("    mov rax, 1\n");
    lea rax, [rel str_424]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2604: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2605: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2606: retornar;
    jmp .Lret_1522
.L1530:
    ; L2607: si t == 26:
    cmp r12, 26
    jne .L1532
    ; L2608: em_texto("    xor rax, rax\n");
    lea rax, [rel str_425]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2609: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2610: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2611: retornar;
    jmp .Lret_1522
.L1532:
    ; L2612: si t == 27:
    cmp r12, 27
    jne .L1534
    ; L2613: em_texto("    xor rax, rax\n");
    lea rax, [rel str_426]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2614: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2615: retornar;
    jmp .Lret_1522
.L1534:
    ; L2616: si tipo_de_token(t) != -1 && t != 32:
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
    jz .L1537
    mov rax, r12
    cmp rax, 32
    setne al
    movzx rax, al
.L1537:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1536
    ; L2617: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2618: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2619: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2620: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2621: si t == 31:
    cmp r12, 31
    jne .L1539
    ; L2622: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2623: em_texto("    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_427]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2624: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2625: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1538
.L1539:
    ; L2627: convertir_explicito(tipo_de_token(t));
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_explicito
    add rsp, 32
.L1538:
    ; L2628: retornar;
    jmp .Lret_1522
.L1536:
    ; L2629: si t == 36:
    cmp r12, 36
    jne .L1541
    ; L2630: parse_dir();
    sub rsp, 32
    call hu_parse_dir
    add rsp, 32
    ; L2631: retornar;
    jmp .Lret_1522
.L1541:
    ; L2632: si t == 5:
    cmp r12, 5
    jne .L1543
    ; L2633: variable sid: ent64 = registrar_cad(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2634: em_texto("    lea rax, [rel str_");
    lea rax, [rel str_428]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2635: em_ent(sid);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2636: em_texto("]\n");
    lea rax, [rel str_429]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2637: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2638: retornar;
    jmp .Lret_1522
.L1543:
    ; L2639: si t == 52:
    cmp r12, 52
    jne .L1545
    ; L2640: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2641: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2642: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2643: retornar;
    jmp .Lret_1522
.L1545:
    ; L2644: si t == 3:
    cmp r12, 3
    jne .L1547
    ; L2645: parse_nombre();
    sub rsp, 32
    call hu_parse_nombre
    add rsp, 32
    ; L2646: retornar;
    jmp .Lret_1522
.L1547:
    ; L2647: error_tok("error de sintaxis");
    lea rax, [rel str_430]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.Lret_1522:
    pop r14
    pop r13
    pop r12
    ret

global hu_parse_dir
hu_parse_dir:
    push r12
    push r13
    push r14
    ; L2650: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2651: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2652: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L2653: variable d_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2654: variable d_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2655: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2656: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2657: variable li: ent64 = buscar_local_idx(d_ini, d_len);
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
    ; L2658: si li == -1 && buscar_global(d_ini, d_len) == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L1551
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
.L1551:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1550
    ; L2659: error_prev("identificador no declarado", d_ini, d_len);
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
    jmp .L1549
.L1550:
.L1549:
    ; L2660: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1553
    ; L2661: em_texto("    lea rax, [rbp - ");
    lea rax, [rel str_432]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2662: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2663: em_texto("]\n");
    lea rax, [rel str_433]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1552
.L1553:
    ; L2665: em_texto("    lea rax, [rel ");
    lea rax, [rel str_434]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2666: em_nombre_glob(buscar_global(d_ini, d_len));
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_global
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2667: em_texto("]\n");
    lea rax, [rel str_435]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1552:
    ; L2668: tipo_expr = 0;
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
    ; L2671: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2672: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2673: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2674: si tt() == 59:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L1556
    ; L2675: variable li_e: ent64 = buscar_local_idx(n_ini, n_len);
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
    je .L1558
    ; L2679: si loc_es_arr[li_e] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1560
    ; L2680: te_e = loc_tipo[li_e];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1559
.L1560:
.L1559:
    jmp .L1557
.L1558:
    ; L2682: gi_e = buscar_global(n_ini, n_len);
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
    ; L2683: si gi_e != -1 && glob_es_arr[gi_e] == 0:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1563
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1563:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1562
    ; L2684: te_e = glob_tipo[gi_e];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1561
.L1562:
.L1561:
.L1557:
    ; L2685: si te_e >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1565
    ; L2686: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2687: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L2688: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L2689: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L2690: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2691: variable s_idx: ent64 = te_e - 100;
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    ; L2692: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1567
    ; L2693: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1569
    ; L2694: em_texto("    lea rax, [rbp - ");
    lea rax, [rel str_436]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2695: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2696: em_texto("]\n");
    lea rax, [rel str_437]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1568
.L1569:
    ; L2698: em_texto("    lea rax, [rel ");
    lea rax, [rel str_438]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2699: em_nombre_glob(gi_e);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2700: em_texto("]\n");
    lea rax, [rel str_439]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1568:
    ; L2701: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L2702: retornar;
    jmp .Lret_1554
.L1567:
    ; L2703: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L2704: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1571
    ; L2705: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_440]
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
    jmp .L1570
.L1571:
.L1570:
    ; L2706: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1573
    ; L2707: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_441]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2708: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2709: em_texto("]\n");
    lea rax, [rel str_442]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1572
.L1573:
    ; L2711: em_texto("    lea rcx, [rel ");
    lea rax, [rel str_443]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2712: em_nombre_glob(gi_e);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2713: em_texto("]\n");
    lea rax, [rel str_444]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1572:
    ; L2714: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1575
    ; L2715: em_texto("    add rcx, ");
    lea rax, [rel str_445]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2716: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2717: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1574
.L1575:
.L1574:
    ; L2718: em_carga(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2719: em_texto("[rcx]\n");
    lea rax, [rel str_446]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2720: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2721: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2722: retornar;
    jmp .Lret_1554
.L1565:
    ; L2723: parse_llamada_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_modulo
    add rsp, 32
    ; L2724: retornar;
    jmp .Lret_1554
.L1556:
    ; L2725: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1577
    ; L2726: parse_llamada_funcion(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_funcion
    add rsp, 32
    ; L2727: retornar;
    jmp .Lret_1554
.L1577:
    ; L2728: si tt() == 54:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L1579
    ; L2729: parse_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_elemento
    add rsp, 32
    ; L2730: retornar;
    jmp .Lret_1554
.L1579:
    ; L2731: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2732: si li != -1:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1581
    ; L2733: si loc_es_arr[li] == 1:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1583
    ; L2734: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_447]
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
    ; L2735: si loc_reg[li] > 0:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1585
    ; L2736: em_texto("    mov rax, ");
    lea rax, [rel str_448]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2737: em_reg(loc_reg[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2738: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2739: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1584
.L1585:
    ; L2741: em_carga(loc_tipo[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2742: em_texto("[rbp - ");
    lea rax, [rel str_449]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2743: em_ent(loc_off[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2744: em_texto("]\n");
    lea rax, [rel str_450]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2745: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1584:
    ; L2746: retornar;
    jmp .Lret_1554
.L1581:
    ; L2747: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2748: si gi != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1587
    ; L2749: variable tg: ent64 = glob_tipo[gi];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L2750: si glob_es_arr[gi] == 1:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1589
    ; L2751: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
    lea rax, [rel str_451]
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
    jmp .L1588
.L1589:
.L1588:
    ; L2752: em_carga(tg);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2753: em_texto("[rel ");
    lea rax, [rel str_452]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2754: em_nombre_glob(gi);
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2755: em_texto("]\n");
    lea rax, [rel str_453]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2756: tipo_expr = tg;
    mov rax, [rbp - 64]
    mov qword [rel glob_tipo_expr], rax
    ; L2757: retornar;
    jmp .Lret_1554
.L1587:
    ; L2758: variable ci: ent64 = buscar_cglob(n_ini, n_len);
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
    ; L2759: si ci != -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1591
    ; L2760: variable cv: ent64 = cglob_val[ci];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L2761: si cv == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1593
    ; L2762: em_texto("    xor eax, eax\n");
    lea rax, [rel str_454]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1592
.L1593:
    ; L2764: em_texto("    mov rax, ");
    lea rax, [rel str_455]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2765: em_ent(cv);
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2766: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.L1592:
    ; L2767: si cglob_tipo[ci] == 0:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1595
    ; L2768: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1594
.L1595:
    ; L2770: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1594:
    ; L2771: lit_val = cv;
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    ; L2772: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2773: retornar;
    jmp .Lret_1554
.L1591:
    ; L2774: si es_pendiente(n_ini, n_len):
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
    jz .L1597
    ; L2775: error_prev("aún no está implementado en Xochiquetzal:", n_ini, n_len);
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
    jmp .L1596
.L1597:
.L1596:
    ; L2776: error_prev("identificador no declarado (decláralo con 'variable' o 'global')", n_ini, n_len);
    lea rax, [rel str_457]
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
.Lret_1554:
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
    ; L2779: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1600
    ; L2780: si k == 0:
    cmp r12, 0
    jne .L1602
    ; L2781: em_texto("    pop rcx\n");
    lea rax, [rel str_458]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1601
.L1602:
    cmp r12, 1
    jne .L1603
    ; L2783: em_texto("    pop rdx\n");
    lea rax, [rel str_459]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1601
.L1603:
    cmp r12, 2
    jne .L1604
    ; L2785: em_texto("    pop r8\n");
    lea rax, [rel str_460]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1601
.L1604:
    ; L2787: em_texto("    pop r9\n");
    lea rax, [rel str_461]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1601:
    jmp .L1599
.L1600:
    ; L2789: si k == 0:
    cmp r12, 0
    jne .L1606
    ; L2790: em_texto("    pop rdi\n");
    lea rax, [rel str_462]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1606:
    cmp r12, 1
    jne .L1607
    ; L2792: em_texto("    pop rsi\n");
    lea rax, [rel str_463]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1607:
    cmp r12, 2
    jne .L1608
    ; L2794: em_texto("    pop rdx\n");
    lea rax, [rel str_464]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1608:
    cmp r12, 3
    jne .L1609
    ; L2796: em_texto("    pop rcx\n");
    lea rax, [rel str_465]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1609:
    cmp r12, 4
    jne .L1610
    ; L2798: em_texto("    pop r8\n");
    lea rax, [rel str_466]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1605
.L1610:
    ; L2800: em_texto("    pop r9\n");
    lea rax, [rel str_467]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1605:
.L1599:
    pop r12
    ret

global hu_em_cargar_arg_reg_desde_pila
hu_em_cargar_arg_reg_desde_pila:
    push r12
    push r13
    sub rsp, 8
    mov r12, rcx
    mov r13, rdx
    ; L2803: em_texto("    mov ");
    lea rax, [rel str_468]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2804: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1613
    ; L2805: si k == 0:
    cmp r12, 0
    jne .L1615
    ; L2806: em_texto("rcx");
    lea rax, [rel str_469]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1614
.L1615:
    cmp r12, 1
    jne .L1616
    ; L2808: em_texto("rdx");
    lea rax, [rel str_470]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1614
.L1616:
    cmp r12, 2
    jne .L1617
    ; L2810: em_texto("r8");
    lea rax, [rel str_471]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1614
.L1617:
    ; L2812: em_texto("r9");
    lea rax, [rel str_472]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1614:
    jmp .L1612
.L1613:
    ; L2814: si k == 0:
    cmp r12, 0
    jne .L1619
    ; L2815: em_texto("rdi");
    lea rax, [rel str_473]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1618
.L1619:
    cmp r12, 1
    jne .L1620
    ; L2817: em_texto("rsi");
    lea rax, [rel str_474]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1618
.L1620:
    cmp r12, 2
    jne .L1621
    ; L2819: em_texto("rdx");
    lea rax, [rel str_475]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1618
.L1621:
    cmp r12, 3
    jne .L1622
    ; L2821: em_texto("rcx");
    lea rax, [rel str_476]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1618
.L1622:
    cmp r12, 4
    jne .L1623
    ; L2823: em_texto("r8");
    lea rax, [rel str_477]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1618
.L1623:
    ; L2825: em_texto("r9");
    lea rax, [rel str_478]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1618:
.L1612:
    ; L2826: em_texto(", [rsp + ");
    lea rax, [rel str_479]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2827: em_ent(off);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2828: em_texto("]\n");
    lea rax, [rel str_480]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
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
    mov r12, rcx
    ; L2831: variable reg_max: ent64 = 6;
    mov r13, 6
    ; L2832: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1626
    ; L2833: reg_max = 4;
    mov rax, 4
    mov r13, rax
    jmp .L1625
.L1626:
.L1625:
    ; L2834: si nargs <= reg_max:
    cmp r12, r13
    jg .L1628
    ; L2835: variable k: ent64 = nargs;
    mov rax, r12
    mov r14, rax
    ; L2836: mientras k > 0:
.L1629:
    cmp r14, 0
    jle .L1630
    ; L2837: k -= 1;
    sub r14, 1
    ; L2838: em_pop_arg(k);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1629
.L1630:
    ; L2839: retornar 0;
    mov rax, 0
    jmp .Lret_1624
.L1628:
    ; L2840: variable n_stk: ent64 = nargs - reg_max;
    mov rax, r12
    sub rax, r13
    mov r15, rax
    ; L2841: variable extra_pad: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L2842: si ((nargs + n_stk) % 2) == 1:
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
    jne .L1632
    ; L2843: extra_pad = 8;
    mov rax, 8
    mov qword [rbp - 8], rax
    ; L2844: em_texto("    sub rsp, 8\n");
    lea rax, [rel str_481]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1631
.L1632:
.L1631:
    ; L2845: variable j: ent64 = nargs - 1;
    mov rax, r12
    sub rax, 1
    mov [rbp - 16], rax
    ; L2846: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2847: mientras j >= reg_max:
.L1633:
    mov rax, [rbp - 16]
    cmp rax, r13
    jl .L1634
    ; L2848: em_texto("    mov rax, [rsp + ");
    lea rax, [rel str_482]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2849: em_ent(extra_pad + 2 * p * 8);
    mov rax, [rbp - 8]
    push rax
    mov rax, 2
    imul rax, [rbp - 24]
    shl rax, 3
    pop rcx
    add rax, rcx
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2850: em_texto("]\n    push rax\n");
    lea rax, [rel str_483]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2851: p += 1;
    add qword [rbp - 24], 1
    ; L2852: j -= 1;
    sub qword [rbp - 16], 1
    jmp .L1633
.L1634:
    ; L2853: variable k: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2854: mientras k < reg_max:
.L1635:
    mov rax, [rbp - 32]
    cmp rax, r13
    jge .L1636
    ; L2855: variable off_reg: ent64 = extra_pad + (n_stk + (nargs - 1 - k)) * 8;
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
    ; L2856: em_cargar_arg_reg_desde_pila(k, off_reg);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_cargar_arg_reg_desde_pila
    add rsp, 32
    ; L2857: k += 1;
    add qword [rbp - 32], 1
    jmp .L1635
.L1636:
    ; L2858: retornar (nargs + n_stk) * 8 + extra_pad;
    mov rax, r12
    add rax, r15
    shl rax, 3
    add rax, [rbp - 8]
.Lret_1624:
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
    mov r12, rcx
    mov r13, rdx
    mov r14, r8
    ; L2861: si contar_args() != func_npar[fj]:
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    je .L1639
    ; L2862: error_prev("número de argumentos incorrecto en", n_ini, n_len);
    lea rax, [rel str_484]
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
    jmp .L1638
.L1639:
.L1638:
    ; L2863: si opt_activo == 1 && func_npar[fj] == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1642
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L1642:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1641
    ; L2864: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2865: convertir_a(func_ptipo[fj * 12]);
    mov rax, r12
    imul rax, 12
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2866: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1644
    ; L2867: em_texto("    movd eax, xmm0\n");
    lea rax, [rel str_485]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1643
.L1644:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1645
    ; L2869: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_486]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1643
.L1645:
.L1643:
    ; L2870: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2871: em_poner_arg0();
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    ; L2872: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2873: em_texto("    call ");
    lea rax, [rel str_487]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2874: em_nombre_func(fj);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_func
    add rsp, 32
    ; L2875: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2876: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2877: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2878: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2879: retornar;
    jmp .Lret_1637
.L1641:
    ; L2880: variable nargs: ent64 = 0;
    mov r15, 0
    ; L2881: mientras tt() != 53 && tt() != 0:
.L1646:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1648
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1648:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1647
    ; L2882: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2883: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r12
    imul rax, 12
    add rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2885: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1650
    ; L2886: em_texto("    movd eax, xmm0\n");
    lea rax, [rel str_488]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1649
.L1650:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1651
    ; L2888: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_489]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1649
.L1651:
.L1649:
    ; L2889: em_texto("    push rax\n");
    lea rax, [rel str_490]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2890: nargs += 1;
    add r15, 1
    ; L2891: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1653
    ; L2892: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1652
.L1653:
.L1652:
    jmp .L1646
.L1647:
    ; L2893: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2894: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_preparar_args_pila
    add rsp, 32
    mov [rbp - 8], rax
    ; L2895: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2896: em_texto("    call ");
    lea rax, [rel str_491]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2897: em_nombre_func(fj);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_func
    add rsp, 32
    ; L2898: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2899: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2900: si limpiar_rsp > 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1655
    ; L2901: em_texto("    add rsp, ");
    lea rax, [rel str_492]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2902: em_ent(limpiar_rsp);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2903: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1654
.L1655:
.L1654:
    ; L2904: tipo_expr = func_rtipo[fj];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2905: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1637:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    ret

global hu_parse_llamada_funcion
hu_parse_llamada_funcion:
    push r12
    push r13
    push r14
    mov r12, rcx
    mov r13, rdx
    ; L2908: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2909: variable fj: ent64 = buscar_func(n_ini, n_len);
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
    ; L2910: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1658
    ; L2911: error_prev("función no declarada", n_ini, n_len);
    lea rax, [rel str_493]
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
    jmp .L1657
.L1658:
.L1657:
    ; L2912: parse_llamada_func_idx(fj, n_ini, n_len);
    mov rax, r14
    push rax
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_func_idx
    add rsp, 32
    pop r14
    pop r13
    pop r12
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
    ; L2915: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2916: variable fj: ent64 = buscar_metodo(s_idx, m_ini, m_len);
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
    ; L2917: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1661
    ; L2918: error_prev("método no declarado en la estructura", m_ini, m_len);
    lea rax, [rel str_494]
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
    jmp .L1660
.L1661:
.L1660:
    ; L2919: si (1 + contar_args()) != func_npar[fj]:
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
    je .L1663
    ; L2920: error_prev("número de argumentos incorrecto en", m_ini, m_len);
    lea rax, [rel str_495]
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
    jmp .L1662
.L1663:
.L1662:
    ; L2921: em_texto("    push rax\n");
    lea rax, [rel str_496]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2922: variable nargs: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L2923: mientras tt() != 53 && tt() != 0:
.L1664:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L1666
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1666:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1665
    ; L2924: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2925: convertir_a(func_ptipo[fj * 12 + nargs]);
    mov rax, r15
    imul rax, 12
    add rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_func_ptipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2926: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1668
    ; L2927: em_texto("    movd eax, xmm0\n");
    lea rax, [rel str_497]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1667
.L1668:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 1
    jne .L1669
    ; L2929: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_498]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1667
.L1669:
.L1667:
    ; L2930: em_texto("    push rax\n");
    lea rax, [rel str_499]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2931: nargs += 1;
    add qword [rbp - 8], 1
    ; L2932: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1671
    ; L2933: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1670
.L1671:
.L1670:
    jmp .L1664
.L1665:
    ; L2934: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2935: variable limpiar_rsp: ent64 = em_preparar_args_pila(nargs);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_preparar_args_pila
    add rsp, 32
    mov [rbp - 16], rax
    ; L2936: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2937: em_texto("    call hu_");
    lea rax, [rel str_500]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2938: em_rango(est_ini[s_idx], est_len[s_idx]);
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
    ; L2939: em_texto("__");
    lea rax, [rel str_501]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2940: em_rango(m_ini, m_len);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2941: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2942: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2943: si limpiar_rsp > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1673
    ; L2944: em_texto("    add rsp, ");
    lea rax, [rel str_502]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2945: em_ent(limpiar_rsp);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2946: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1672
.L1673:
.L1672:
    ; L2947: tipo_expr = func_rtipo[fj];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2948: sucio = 0;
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
    ; L2952: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2953: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1676
    ; L2954: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1678
    ; L2955: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_503]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2956: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2957: em_texto("]\n");
    lea rax, [rel str_504]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2958: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1674
.L1678:
    ; L2959: em_texto("    mov rcx, ");
    lea rax, [rel str_505]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2960: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L2961: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2962: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1674
.L1676:
    ; L2963: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2964: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1680
    ; L2965: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_506]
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
    jmp .L1679
.L1680:
.L1679:
    ; L2966: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1682
    ; L2967: em_texto("    lea rcx, [rel ");
    lea rax, [rel str_507]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1681
.L1682:
    ; L2969: em_texto("    mov rcx, [rel ");
    lea rax, [rel str_508]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1681:
    ; L2970: em_nombre_glob(gi);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L2971: em_texto("]\n");
    lea rax, [rel str_509]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2972: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1684
    ; L2973: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1674
.L1684:
    ; L2974: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1674:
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
    ; L2977: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2978: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1687
    ; L2979: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1689
    ; L2980: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1685
.L1689:
    ; L2981: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1685
.L1687:
    ; L2982: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2983: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1691
    ; L2984: error_prev("identificador no declarado", n_ini, n_len);
    lea rax, [rel str_510]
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
    jmp .L1690
.L1691:
.L1690:
    ; L2985: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1693
    ; L2986: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1685
.L1693:
    ; L2987: retornar glob_apunta[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_apunta]
    add rcx, rax
    mov rax, [rcx]
.Lret_1685:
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
    ; L2990: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2991: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2992: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2993: esperar(55);
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2994: variable te: ent64 = tipo_elemento(n_ini, n_len);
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
    ; L2995: em_escala("rax", te);
    lea rax, [rel str_511]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L2996: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L2997: em_texto("    add rcx, rax\n");
    lea rax, [rel str_512]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2998: si te >= 100:
    cmp r14, 100
    jl .L1696
    ; L2999: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1698
    ; L3000: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3001: em_escala("rax", te);
    lea rax, [rel str_513]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3002: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3003: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rax, [rel str_514]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3004: parse_init_estructura(te - 100, -2, -1);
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
    ; L3005: em_texto("    add rsp, 16\n");
    lea rax, [rel str_515]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3006: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3007: retornar;
    jmp .Lret_1694
.L1698:
    ; L3008: esperar(59);
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3009: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3010: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3011: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3012: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3013: variable s_idx: ent64 = te - 100;
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    ; L3014: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1700
    ; L3015: em_texto("    mov rax, rcx\n");
    lea rax, [rel str_516]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3016: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L3017: retornar;
    jmp .Lret_1694
.L1700:
    ; L3018: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L3019: si c_idx == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1702
    ; L3020: error_prev("campo desconocido en estructura", m_ini, m_len);
    lea rax, [rel str_517]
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
    jmp .L1701
.L1702:
.L1701:
    ; L3021: si cam_off[c_idx] > 0:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1704
    ; L3022: em_texto("    add rcx, ");
    lea rax, [rel str_518]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3023: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3024: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1703
.L1704:
.L1703:
    ; L3025: em_carga(cam_tipo[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L3026: em_texto("[rcx]\n");
    lea rax, [rel str_519]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3027: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L3028: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3029: retornar;
    jmp .Lret_1694
.L1696:
    ; L3030: em_carga(te);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L3031: em_texto("[rcx]\n");
    lea rax, [rel str_520]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3032: tipo_expr = te;
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    ; L3033: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
.Lret_1694:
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
    ; L3037: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1707
    ; L3038: variable op_tok: ent64 = comparacion_unica();
    sub rsp, 32
    call hu_comparacion_unica
    add rsp, 32
    mov r13, rax
    ; L3039: si op_tok != 0:
    cmp r13, 0
    je .L1709
    ; L3040: si tt() == 3 && tt_sig() == op_tok:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1712
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, r13
    sete al
    movzx rax, al
.L1712:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1711
    ; L3041: variable li_c: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3042: si li_c != -1 && loc_reg[li_c] > 0 && loc_es_arr[li_c] == 0 && loc_tipo[li_c] < 100 && es_flotante(l
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1715
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1716
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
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
    cmp rax, 100
    setl al
    movzx rax, al
.L1717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1718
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
.L1718:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1714
    ; L3043: variable t2: ent64 = tok_tipo[idx_tok + 2];
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3044: variable t3: ent64 = tok_tipo[idx_tok + 3];
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3045: si t2 == 4 && t3 == 50 && tok_val[idx_tok + 2] >= 0 && tok_val[idx_tok + 2] <= 2147483647:
    mov rax, r15
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jz .L1721
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1721:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1722
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1722:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1723
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1723:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1720
    ; L3046: em_texto("    cmp ");
    lea rax, [rel str_521]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3047: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3048: em_texto(", ");
    lea rax, [rel str_522]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3049: em_ent(tok_val[idx_tok + 2]);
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
    ; L3050: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3051: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3052: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3053: retornar;
    jmp .Lret_1705
.L1720:
    ; L3054: si t2 == 3 && t3 == 50:
    mov rax, r15
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1726
    mov rax, [rbp - 8]
    cmp rax, 50
    sete al
    movzx rax, al
.L1726:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1725
    ; L3055: variable cg_c: ent64 = buscar_cglob(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3056: si cg_c != -1 && cglob_val[cg_c] >= 0 && cglob_val[cg_c] <= 2147483647:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1729
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1729:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1730
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1730:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1728
    ; L3057: em_texto("    cmp ");
    lea rax, [rel str_523]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3058: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3059: em_texto(", ");
    lea rax, [rel str_524]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3060: em_ent(cglob_val[cg_c]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3061: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3062: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3063: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3064: retornar;
    jmp .Lret_1705
.L1728:
    ; L3065: variable li_d: ent64 = buscar_local_idx(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L3066: si li_d != -1 && loc_reg[li_d] > 0 && loc_es_arr[li_d] == 0 && loc_tipo[li_d] < 100 && es_flotante(l
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1733
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1733:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1734
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1734:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1735
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L1735:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1736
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
.L1736:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1737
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
.L1737:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1732
    ; L3067: em_texto("    cmp ");
    lea rax, [rel str_525]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3068: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3069: em_texto(", ");
    lea rax, [rel str_526]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3070: em_reg(loc_reg[li_d]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3071: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3072: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L3073: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L3074: retornar;
    jmp .Lret_1705
.L1732:
    jmp .L1724
.L1725:
.L1724:
    jmp .L1713
.L1714:
.L1713:
    jmp .L1710
.L1711:
.L1710:
    ; L3075: parse_binario(8);
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L3076: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    ; L3077: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    ; L3078: esperar(op_tok);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3079: salto_comparando(op_tok, ti, vi, etq_falso);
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
    ; L3080: retornar;
    jmp .Lret_1705
.L1709:
    jmp .L1706
.L1707:
.L1706:
    ; L3081: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3082: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3083: em_texto("    test rax, rax\n    jz .L");
    lea rax, [rel str_527]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3084: em_ent(etq_falso);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3085: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_1705:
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
    ; L3089: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L3090: variable par: ent64 = 0;
    mov r13, 0
    ; L3091: variable op_tok: ent64 = 0;
    mov r14, 0
    ; L3092: mientras tok_tipo[p] != 50 && tok_tipo[p] != 0:
.L1739:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    setne al
    movzx rax, al
    test rax, rax
    jz .L1741
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
.L1741:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1740
    ; L3093: variable pt: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3094: si pt == 52 || pt == 54:
    cmp rax, 52
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1744
    mov rax, r15
    cmp rax, 54
    sete al
    movzx rax, al
.L1744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1743
    ; L3095: par += 1;
    add r13, 1
    jmp .L1742
.L1743:
    mov rax, r15
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1746
    mov rax, r15
    cmp rax, 55
    sete al
    movzx rax, al
.L1746:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1745
    ; L3097: par -= 1;
    sub r13, 1
    jmp .L1742
.L1745:
    cmp r13, 0
    jne .L1747
    ; L3099: variable pr: ent64 = precedencia(pt);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    mov [rbp - 8], rax
    ; L3100: si pr >= 1 && pr <= 5:
    mov rax, [rbp - 8]
    cmp rax, 1
    setge al
    movzx rax, al
    test rax, rax
    jz .L1750
    mov rax, [rbp - 8]
    cmp rax, 5
    setle al
    movzx rax, al
.L1750:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1749
    ; L3101: retornar 0;
    mov rax, 0
    jmp .Lret_1738
.L1749:
    ; L3102: si pr == 6 || pr == 7:
    mov rax, [rbp - 8]
    cmp rax, 6
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1753
    mov rax, [rbp - 8]
    cmp rax, 7
    sete al
    movzx rax, al
.L1753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1752
    ; L3103: si op_tok != 0:
    cmp r14, 0
    je .L1755
    ; L3104: retornar 0;
    mov rax, 0
    jmp .Lret_1738
.L1755:
    ; L3105: op_tok = pt;
    mov rax, r15
    mov r14, rax
    jmp .L1751
.L1752:
.L1751:
    jmp .L1742
.L1747:
.L1742:
    ; L3106: p += 1;
    add r12, 1
    jmp .L1739
.L1740:
    ; L3107: retornar op_tok;
    mov rax, r14
.Lret_1738:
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
    ; L3110: em_texto("    j");
    lea rax, [rel str_528]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3111: si t == 9:
    cmp r13, 9
    jne .L1758
    ; L3112: em_cc(negar_comparacion(op), 1);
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
    jmp .L1757
.L1758:
    ; L3114: em_cc(negar_comparacion(op), 0);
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
.L1757:
    ; L3115: em_texto(" .L");
    lea rax, [rel str_529]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3116: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3117: em_nl();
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
    ; L3120: variable k: ent64 = operando_simple(7);
    mov rax, 7
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    ; L3121: si k == 1 && es_flotante(ti) == 0 && tok_tipo[idx_tok] == 4 && tok_val[idx_tok] >= 0 && tok_val[idx_
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1762
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1762:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1763
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L1763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1764
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1764:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1765
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1765:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1761
    ; L3122: variable r: ent64 = unir(ti, vi, 2, tok_val[idx_tok]);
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
    ; L3123: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_530]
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
    ; L3124: em_salto_si_falso(op, r, etq);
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
    ; L3125: retornar;
    jmp .Lret_1759
.L1761:
    ; L3126: si k == 2 && es_flotante(ti) == 0:
    mov rax, [rbp - 8]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jz .L1768
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1768:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1767
    ; L3127: variable tb: ent64 = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L3128: si es_flotante(tb) == 0:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1770
    ; L3129: variable r2: ent64 = unir(ti, vi, tb, 0);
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
    ; L3130: em_con_operando("    cmp rax, ", k, 0);
    lea rax, [rel str_531]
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
    ; L3131: em_salto_si_falso(op, r2, etq);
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
    ; L3132: retornar;
    jmp .Lret_1759
.L1770:
    jmp .L1766
.L1767:
.L1766:
    ; L3133: em_push(ti);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L3134: parse_binario(8);
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L3135: variable rg: ent64 = unir(ti, vi, tipo_expr, lit_val);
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
    ; L3136: si es_flotante(rg) == 1:
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1772
    ; L3137: si rg == 11:
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1774
    ; L3138: rg = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1773
.L1774:
.L1773:
    ; L3139: convertir_a(rg);
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3140: em_pop_flotante(ti, rg);
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L3141: em_salto_flotante(op, rg, etq);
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
    ; L3142: retornar;
    jmp .Lret_1759
.L1772:
    ; L3143: em_texto("    pop rcx\n    cmp rcx, rax\n");
    lea rax, [rel str_532]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3144: em_salto_si_falso(op, rg, etq);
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
.Lret_1759:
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
    ; L3147: esperar(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3148: variable base: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r12, rax
    ; L3149: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3150: mientras tt() != 2 && tt() != 0:
.L1776:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L1778
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1778:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1777
    ; L3151: parse_sentencia();
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
    jmp .L1776
.L1777:
    ; L3152: esperar(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3154: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1780
    ; L3155: emitir_diferidos(base);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    jmp .L1779
.L1780:
.L1779:
    ; L3156: num_dif = base;
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    ; L3157: ult_salta = 0;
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
    ; L3161: variable k: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r13, rax
    ; L3162: mientras k > hasta:
.L1782:
    cmp r13, r12
    jle .L1783
    ; L3163: k -= 1;
    sub r13, 1
    ; L3164: variable vuelve: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L3165: variable nl: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r15, rax
    ; L3166: idx_tok = dif_tok[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L3167: num_loc = dif_nloc[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    ; L3168: en_diferido = 1;
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    ; L3169: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1785
    ; L3170: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1784
.L1785:
    ; L3172: parse_sentencia();
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
.L1784:
    ; L3173: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L3174: idx_tok = vuelve;
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    ; L3175: num_loc = nl;
    mov rax, r15
    mov qword [rel glob_num_loc], rax
    jmp .L1782
.L1783:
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
    ; L3178: si num_dif >= 64:
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1788
    ; L3179: error_tok("demasiados al_salir");
    lea rax, [rel str_533]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1787
.L1788:
.L1787:
    ; L3180: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3181: variable es_bloque: ent64 = 0;
    mov r12, 0
    ; L3182: si tt() == 50:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L1790
    ; L3183: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3184: es_bloque = 1;
    mov rax, 1
    mov r12, rax
    ; L3185: si tt() != 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    je .L1792
    ; L3186: error_tok("se esperaba un bloque con sangría de espacios después de 'al_salir:'");
    lea rax, [rel str_534]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1791
.L1792:
.L1791:
    jmp .L1789
.L1790:
.L1789:
    ; L3187: dif_tok[num_dif] = idx_tok;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3188: dif_nloc[num_dif] = num_loc;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3189: num_dif += 1;
    add qword [rel glob_num_dif], 1
    ; L3191: variable prof: ent64 = 0;
    mov r13, 0
    ; L3192: variable sigue: ent64 = 1;
    mov r14, 1
    ; L3193: mientras sigue == 1:
.L1793:
    cmp r14, 1
    jne .L1794
    ; L3194: si tt() == 0:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    jne .L1796
    ; L3195: error_tok("'al_salir' sin terminar");
    lea rax, [rel str_535]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1795
.L1796:
.L1795:
    ; L3196: validar_diferido();
    sub rsp, 32
    call hu_validar_diferido
    add rsp, 32
    ; L3197: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1798
    ; L3198: prof += 1;
    add r13, 1
    jmp .L1797
.L1798:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L1799
    ; L3200: prof -= 1;
    sub r13, 1
    ; L3201: si prof == 0:
    cmp r13, 0
    jne .L1801
    ; L3202: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1800
.L1801:
.L1800:
    jmp .L1797
.L1799:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
    test rax, rax
    jz .L1803
    mov rax, r12
    cmp rax, 0
    sete al
    movzx rax, al
.L1803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1802
    ; L3204: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1797
.L1802:
.L1797:
    ; L3205: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1793
.L1794:
    pop r14
    pop r13
    pop r12
    ret

global hu_validar_diferido
hu_validar_diferido:
    push r12
    ; L3208: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L3209: si t == 12 || t == 13 || t == 38:
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1807
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L1807:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1808
    mov rax, r12
    cmp rax, 38
    sete al
    movzx rax, al
.L1808:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1806
    ; L3210: error_tok("dentro de al_salir no se declaran variables ni ciclos 'para'");
    lea rax, [rel str_536]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1805
.L1806:
.L1805:
    ; L3211: si t == 22 || t == 23 || t == 24:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1811
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L1811:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1812
    mov rax, r12
    cmp rax, 24
    sete al
    movzx rax, al
.L1812:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1810
    ; L3212: error_tok("dentro de al_salir no se puede salir del bloque");
    lea rax, [rel str_537]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1809
.L1810:
.L1809:
    ; L3213: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1815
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
    lea rax, [rel str_538]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L1815:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1814
    ; L3214: error_tok("un al_salir no puede ir dentro de otro");
    lea rax, [rel str_539]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1813
.L1814:
.L1813:
    pop r12
    ret

global hu_parse_si
hu_parse_si:
    push r12
    push r13
    push r14
    ; L3217: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L3218: variable seguir: ent64 = 1;
    mov r13, 1
    ; L3219: mientras seguir == 1:
.L1817:
    cmp r13, 1
    jne .L1818
    ; L3220: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3221: variable l_sig: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    ; L3222: parse_cond_y_salto(l_sig);
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    ; L3223: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3224: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L3225: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1820
    ; L3226: em_texto("    jmp .L");
    lea rax, [rel str_540]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3227: em_ent(l_fin);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3228: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1819
.L1820:
.L1819:
    ; L3229: em_texto(".L");
    lea rax, [rel str_541]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3230: em_ent(l_sig);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3231: em_texto(":\n");
    lea rax, [rel str_542]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3232: si tt() == 19:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 19
    jne .L1822
    ; L3233: seguir = 1;
    mov rax, 1
    mov r13, rax
    jmp .L1821
.L1822:
    ; L3235: seguir = 0;
    mov rax, 0
    mov r13, rax
.L1821:
    jmp .L1817
.L1818:
    ; L3236: si tt() == 20:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 20
    jne .L1824
    ; L3237: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3238: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3239: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1823
.L1824:
.L1823:
    ; L3240: em_texto(".L");
    lea rax, [rel str_543]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3241: em_ent(l_fin);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3242: em_texto(":\n");
    lea rax, [rel str_544]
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
    ; L3245: em_texto(".L");
    lea rax, [rel str_545]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3246: em_ent(e);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3247: em_texto(":\n");
    lea rax, [rel str_546]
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
    ; L3250: em_texto(instr);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3251: em_texto(" .L");
    lea rax, [rel str_547]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3252: em_ent(e);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3253: em_nl();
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
    ; L3256: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3257: variable l_ini: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L3258: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    ; L3259: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1829
    ; L3260: error_tok("demasiados ciclos anidados");
    lea rax, [rel str_548]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1828
.L1829:
.L1828:
    ; L3261: bucle_ini[prof_bucle] = l_ini;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3262: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3263: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3264: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3265: em_etiqueta(l_ini);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3266: parse_cond_y_salto(l_fin);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    ; L3267: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3268: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L3269: em_salto("    jmp", l_ini);
    lea rax, [rel str_549]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    ; L3270: em_etiqueta(l_fin);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3271: prof_bucle -= 1;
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
    ; L3275: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1832
    ; L3276: em_texto("    cmp ");
    lea rax, [rel str_550]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3277: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3278: em_texto(", ");
    lea rax, [rel str_551]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1831
.L1832:
    ; L3280: em_texto("    mov rax, [rbp - ");
    lea rax, [rel str_552]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3281: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3282: em_texto("]\n    cmp rax, ");
    lea rax, [rel str_553]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1831:
    ; L3283: si lim == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1834
    ; L3284: em_ent(valor);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1833
.L1834:
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1835
    ; L3286: em_reg(loc_reg[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    jmp .L1833
.L1835:
    ; L3288: em_texto("[rbp - ");
    lea rax, [rel str_554]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3289: em_ent(loc_off[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3290: em_texto("]");
    lea rax, [rel str_555]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1833:
    ; L3291: em_nl();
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
    ; L3294: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1838
    ; L3295: em_texto("    mov ");
    lea rax, [rel str_556]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3296: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3297: em_texto(", rax\n");
    lea rax, [rel str_557]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1837
.L1838:
    ; L3299: em_texto("    mov [rbp - ");
    lea rax, [rel str_558]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3300: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3301: em_texto("], rax\n");
    lea rax, [rel str_559]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1837:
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
    ; L3305: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3306: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3307: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3308: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3309: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3310: si tt() != 3 || !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "en"):
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1842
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
    lea rax, [rel str_560]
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
.L1842:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1841
    ; L3311: error_tok("se esperaba 'en'");
    lea rax, [rel str_561]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1840
.L1841:
.L1840:
    ; L3312: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3313: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3314: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3315: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L3316: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L3317: variable sa: ent64 = sucio;
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    ; L3318: variable incl: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L3319: si tt() == 95:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 95
    jne .L1844
    ; L3320: incl = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1843
.L1844:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 94
    je .L1845
    ; L3322: error_tok("se esperaba '..' o '..='");
    lea rax, [rel str_562]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1843
.L1845:
.L1843:
    ; L3323: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3324: em_texto("    push rax\n");
    lea rax, [rel str_563]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3325: variable es_cte: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3326: variable valor: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3327: si opt_activo == 1 && tt() == 4 && tt_sig() == 50 && tok_val[idx_tok] >= 0 && tok_val[idx_tok] <= 21
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1848
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1848:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1849
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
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
    cmp rax, 0
    setge al
    movzx rax, al
.L1850:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1851
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1851:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1847
    ; L3328: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3329: valor = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1846
.L1847:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1853
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
.L1853:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1854
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1854:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1852
    ; L3331: variable cg_lim: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3332: si cg_lim != -1 && cglob_val[cg_lim] >= 0 && cglob_val[cg_lim] <= 2147483647:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1857
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1857:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1858
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1858:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1856
    ; L3333: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3334: valor = cglob_val[cg_lim];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1855
.L1856:
.L1855:
    jmp .L1846
.L1852:
.L1846:
    ; L3335: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3336: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3337: variable tipo: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L3338: si tipo == 2 || sa == 1 || sucio == 1:
    mov rax, [rbp - 48]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1861
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L1861:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L1862
    mov rax, [rel glob_sucio]
    cmp rax, 1
    sete al
    movzx rax, al
.L1862:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1860
    ; L3339: tipo = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1859
.L1860:
.L1859:
    ; L3340: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3341: tp_tipo = tipo;
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    ; L3342: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3343: agregar_local_tam(v_ini, v_len, 8, 0);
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
    ; L3344: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    ; L3345: variable lim: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    ; L3346: si es_cte == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1864
    ; L3347: agregar_local_tam(0, 0, 8, 0);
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
    ; L3348: lim = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    ; L3349: em_guarda_local(lim);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    jmp .L1863
.L1864:
.L1863:
    ; L3350: em_texto("    pop rax\n");
    lea rax, [rel str_564]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3351: em_guarda_local(v);
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    ; L3352: cuerpo_para(v, lim, valor, incl);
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
    ; L3353: loc_len[v] = 0;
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
    ; L3356: variable l_cuerpo: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 8], rax
    ; L3357: variable l_sigue: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 16], rax
    ; L3358: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 24], rax
    ; L3359: variable unsig: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3360: si loc_tipo[v] == 9:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1867
    ; L3361: unsig = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1866
.L1867:
.L1866:
    ; L3362: em_cmp_limite(v, lim, valor);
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
    ; L3363: si incl == 1:
    cmp r15, 1
    jne .L1869
    ; L3364: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1871
    ; L3365: em_salto("    ja", l_fin);
    lea rax, [rel str_565]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1870
.L1871:
    ; L3367: em_salto("    jg", l_fin);
    lea rax, [rel str_566]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1870:
    jmp .L1868
.L1869:
    ; L3369: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1873
    ; L3370: em_salto("    jae", l_fin);
    lea rax, [rel str_567]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1872
.L1873:
    ; L3372: em_salto("    jge", l_fin);
    lea rax, [rel str_568]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1872:
.L1868:
    ; L3373: em_etiqueta(l_cuerpo);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3374: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1875
    ; L3375: error_tok("demasiados ciclos anidados");
    lea rax, [rel str_569]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1874
.L1875:
.L1874:
    ; L3376: bucle_ini[prof_bucle] = l_sigue;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3377: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3378: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3379: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3380: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L3381: prof_bucle -= 1;
    sub qword [rel glob_prof_bucle], 1
    ; L3382: em_etiqueta(l_sigue);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3383: si incl == 1:
    cmp r15, 1
    jne .L1877
    ; L3385: em_cmp_limite(v, lim, valor);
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
    ; L3386: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1879
    ; L3387: em_salto("    jae", l_fin);
    lea rax, [rel str_570]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1878
.L1879:
    ; L3389: em_salto("    jge", l_fin);
    lea rax, [rel str_571]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1878:
    ; L3390: em_inc_local(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    ; L3391: em_salto("    jmp", l_cuerpo);
    lea rax, [rel str_572]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1876
.L1877:
    ; L3393: em_inc_local(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    ; L3394: em_cmp_limite(v, lim, valor);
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
    ; L3395: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1881
    ; L3396: em_salto("    jb", l_cuerpo);
    lea rax, [rel str_573]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    jmp .L1880
.L1881:
    ; L3398: em_salto("    jl", l_cuerpo);
    lea rax, [rel str_574]
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
.L1880:
.L1876:
    ; L3399: em_etiqueta(l_fin);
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
    ; L3402: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1884
    ; L3403: em_texto("    inc ");
    lea rax, [rel str_575]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3404: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3405: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1883
.L1884:
    ; L3407: em_texto("    inc qword [rbp - ");
    lea rax, [rel str_576]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3408: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3409: em_texto("]\n");
    lea rax, [rel str_577]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1883:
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
    ; L3412: variable es_fija: ent64 = 0;
    mov r12, 0
    ; L3413: si tt() == 13:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L1887
    ; L3414: es_fija = 1;
    mov rax, 1
    mov r12, rax
    jmp .L1886
.L1887:
.L1886:
    ; L3415: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3416: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3417: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3418: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3419: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3420: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3421: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L3422: variable es_arr: ent64 = tp_es_arr;
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    ; L3423: variable tipo: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    ; L3424: agregar_local_tam(v_ini, v_len, tp_count * tam_tipo(tipo), es_arr);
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
    ; L3425: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    ; L3426: loc_fija[v] = es_fija;
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3427: si es_fija == 1 && es_arr == 0 && tt() != 66:
    mov rax, r12
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1890
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1890:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1891
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    setne al
    movzx rax, al
.L1891:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1889
    ; L3428: error_tok("una constante necesita su valor");
    lea rax, [rel str_578]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1888
.L1889:
.L1888:
    ; L3429: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1893
    ; L3430: si es_arr == 1:
    cmp r15, 1
    jne .L1895
    ; L3431: error_tok("los arreglos aun no aceptan valor inicial");
    lea rax, [rel str_579]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1894
.L1895:
.L1894:
    ; L3432: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3433: si tipo >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1897
    ; L3434: parse_init_estructura(tipo - 100, v, -1);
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
    ; L3435: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3436: retornar;
    jmp .Lret_1885
.L1897:
    ; L3437: si opt_activo == 1 && es_arr == 0 && es_flotante(tipo) == 0 && loc_reg[v] > 0 && tt() == 4 && tt_sig
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1900
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
.L1900:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1901
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    sete al
    movzx rax, al
.L1901:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1902
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setg al
    movzx rax, al
.L1902:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1903
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
.L1903:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1904
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 51
    sete al
    movzx rax, al
.L1904:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1905
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L1905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1906
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L1906:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1907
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
.L1907:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1899
    ; L3438: em_texto("    mov ");
    lea rax, [rel str_580]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3439: em_reg(loc_reg[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3440: em_texto(", ");
    lea rax, [rel str_581]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3441: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3442: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3443: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3444: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3445: retornar;
    jmp .Lret_1885
.L1899:
    ; L3446: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3447: convertir_a(tipo);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3448: si es_flotante(tipo) == 1:
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1909
    ; L3449: si tipo == 10:
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1911
    ; L3450: em_texto("    movss ");
    lea rax, [rel str_582]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1910
.L1911:
    ; L3452: em_texto("    movsd ");
    lea rax, [rel str_583]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1910:
    ; L3453: em_texto("[rbp - ");
    lea rax, [rel str_584]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3454: em_ent(loc_off[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3455: em_texto("], xmm0\n");
    lea rax, [rel str_585]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1908
.L1909:
    ; L3457: em_guarda_local(v);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
.L1908:
    jmp .L1892
.L1893:
.L1892:
    ; L3458: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_1885:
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
    ; L3461: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3462: variable t_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3463: variable t_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3464: si buscar_estructura(t_ini, t_len) != s_idx:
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
    je .L1914
    ; L3465: error_tok("el tipo del inicializador no coincide con la estructura");
    lea rax, [rel str_586]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1913
.L1914:
.L1913:
    ; L3466: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3467: esperar(56);
    mov rax, 56
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3468: variable tam_z: ent64 = redondear8(est_tam[s_idx]);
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
    ; L3469: variable z_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3470: mientras z_off < tam_z:
.L1915:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1916
    ; L3471: si li >= 0:
    cmp r13, 0
    jl .L1918
    ; L3472: em_texto("    mov qword [rbp - ");
    lea rax, [rel str_587]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3473: em_ent(loc_off[li] - z_off);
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
    ; L3474: em_texto("], 0\n");
    lea rax, [rel str_588]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1917
.L1918:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1919
    ; L3476: em_texto("    mov rcx, [rsp]\n    mov qword [rcx + ");
    lea rax, [rel str_589]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3477: em_ent(z_off);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3478: em_texto("], 0\n");
    lea rax, [rel str_590]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1917
.L1919:
    ; L3480: em_texto("    mov qword [rel ");
    lea rax, [rel str_591]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3481: em_nombre_glob(gi);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L3482: si z_off > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1921
    ; L3483: em_texto(" + ");
    lea rax, [rel str_592]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3484: em_ent(z_off);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1920
.L1921:
.L1920:
    ; L3485: em_texto("], 0\n");
    lea rax, [rel str_593]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1917:
    ; L3486: z_off += 8;
    add qword [rbp - 24], 8
    jmp .L1915
.L1916:
    ; L3487: variable pos_c: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3488: mientras tt() != 57 && tt() != 0:
.L1922:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    setne al
    movzx rax, al
    test rax, rax
    jz .L1924
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L1924:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1923
    ; L3489: variable c_idx: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    ; L3490: si tt() == 3 && tt_sig() == 50:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L1927
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 50
    sete al
    movzx rax, al
.L1927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1926
    ; L3491: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3492: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L3493: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3494: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3495: c_idx = buscar_campo(s_idx, f_ini, f_len);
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
    ; L3496: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1929
    ; L3497: error_prev("campo desconocido en estructura", f_ini, f_len);
    lea rax, [rel str_594]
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
    jmp .L1928
.L1929:
.L1928:
    jmp .L1925
.L1926:
    ; L3499: si pos_c >= est_cam_num[s_idx]:
    mov rax, [rbp - 32]
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jl .L1931
    ; L3500: error_tok("demasiados valores en inicializador de estructura");
    lea rax, [rel str_595]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1930
.L1931:
.L1930:
    ; L3501: c_idx = est_cam_ini[s_idx] + pos_c;
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1925:
    ; L3502: pos_c += 1;
    add qword [rbp - 32], 1
    ; L3503: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3504: convertir_a(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3505: si li >= 0:
    cmp r13, 0
    jl .L1933
    ; L3506: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_596]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3507: em_ent(loc_off[li]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3508: em_texto("]\n");
    lea rax, [rel str_597]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1932
.L1933:
    mov rax, r13
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1934
    ; L3510: em_texto("    mov rcx, [rsp]\n");
    lea rax, [rel str_598]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1932
.L1934:
    ; L3512: em_texto("    lea rcx, [rel ");
    lea rax, [rel str_599]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3513: em_nombre_glob(gi);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L3514: em_texto("]\n");
    lea rax, [rel str_600]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1932:
    ; L3515: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1936
    ; L3516: em_texto("    add rcx, ");
    lea rax, [rel str_601]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3517: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3518: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1935
.L1936:
.L1935:
    ; L3519: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    ; L3520: si tt() != 57:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    je .L1938
    ; L3521: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1937
.L1938:
.L1937:
    jmp .L1922
.L1923:
    ; L3522: esperar(57);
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
    ; L3525: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3526: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3527: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3528: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3529: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3530: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3531: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3532: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3533: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 8], rax
    ; L3534: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3535: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L3536: variable gi: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    ; L3537: variable te: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 32], rax
    ; L3538: si li != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1941
    ; L3539: si loc_es_arr[li] == 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1943
    ; L3540: te = loc_tipo[li];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1942
.L1943:
.L1942:
    jmp .L1940
.L1941:
    ; L3542: gi = buscar_global(n_ini, n_len);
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
    ; L3543: si gi != -1 && glob_es_arr[gi] == 0:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1946
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L1946:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1945
    ; L3544: te = glob_tipo[gi];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 32], rax
    jmp .L1944
.L1945:
.L1944:
.L1940:
    ; L3545: si te < 100:
    mov rax, [rbp - 32]
    cmp rax, 100
    jge .L1948
    ; L3546: error_prev("no es una estructura", n_ini, n_len);
    lea rax, [rel str_602]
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
    jmp .L1947
.L1948:
.L1947:
    ; L3547: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3548: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1950
    ; L3549: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_603]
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
    jmp .L1949
.L1950:
.L1949:
    ; L3550: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3551: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1953
    mov rax, [rbp - 8]
    cmp rax, 66
    setne al
    movzx rax, al
.L1953:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1954
    mov rax, [rbp - 8]
    cmp rax, 67
    setne al
    movzx rax, al
.L1954:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1955
    mov rax, [rbp - 8]
    cmp rax, 68
    setne al
    movzx rax, al
.L1955:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1956
    mov rax, [rbp - 8]
    cmp rax, 84
    setne al
    movzx rax, al
.L1956:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1957
    mov rax, [rbp - 8]
    cmp rax, 85
    setne al
    movzx rax, al
.L1957:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1952
    ; L3552: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_604]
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
    jmp .L1951
.L1952:
.L1951:
    ; L3553: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3554: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3555: si op == 90 || op == 91:
    mov rax, [rbp - 8]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1960
    mov rax, [rbp - 8]
    cmp rax, 91
    sete al
    movzx rax, al
.L1960:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1959
    ; L3556: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1958
.L1959:
    ; L3558: convertir_a(tc);
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1958:
    ; L3559: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3560: si op != 66:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1962
    ; L3561: si es_flotante(tc) == 1:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1964
    ; L3562: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_605]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1963
.L1964:
    ; L3564: em_texto("    mov r8, rax\n");
    lea rax, [rel str_606]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1963:
    jmp .L1961
.L1962:
.L1961:
    ; L3565: si li != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1966
    ; L3566: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_607]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3567: em_ent(loc_off[li]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3568: em_texto("]\n");
    lea rax, [rel str_608]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1965
.L1966:
    ; L3570: em_texto("    lea rcx, [rel ");
    lea rax, [rel str_609]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3571: em_nombre_glob(gi);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L3572: em_texto("]\n");
    lea rax, [rel str_610]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1965:
    ; L3573: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1968
    ; L3574: em_texto("    add rcx, ");
    lea rax, [rel str_611]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3575: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3576: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1967
.L1968:
.L1967:
    ; L3577: si op != 66:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1970
    ; L3578: operar_elemento(op, tc);
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 48]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1969
.L1970:
.L1969:
    ; L3579: em_guarda_en_rcx(tc);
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
    ; L3582: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3583: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3584: variable te: ent64 = tipo_elemento(n_ini, n_len);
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
    ; L3585: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3586: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3587: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3588: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3589: esperar(55);
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3590: si te >= 100:
    cmp r14, 100
    jl .L1973
    ; L3591: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1975
    ; L3592: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3593: em_escala("rax", te);
    lea rax, [rel str_612]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3594: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3595: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rax, [rel str_613]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3596: parse_init_estructura(te - 100, -2, -1);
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
    ; L3597: em_texto("    add rsp, 16\n");
    lea rax, [rel str_614]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3598: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3599: retornar;
    jmp .Lret_1971
.L1975:
    ; L3600: esperar(59);
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3601: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3602: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3603: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3604: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3605: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1977
    ; L3606: em_escala("rax", te);
    lea rax, [rel str_615]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3607: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3608: em_texto("    add rcx, rax\n    mov rax, rcx\n");
    lea rax, [rel str_616]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3609: parse_llamada_metodo(te - 100, c_ini, c_len);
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
    ; L3610: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3611: retornar;
    jmp .Lret_1971
.L1977:
    ; L3612: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3613: si c_idx == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1979
    ; L3614: error_prev("campo desconocido en estructura", c_ini, c_len);
    lea rax, [rel str_617]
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
    jmp .L1978
.L1979:
.L1978:
    ; L3615: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3616: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 32], rax
    ; L3617: si es_asignacion(op) == 0:
    mov rax, [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1981
    ; L3618: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1980
.L1981:
.L1980:
    ; L3619: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3620: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L1984
    mov rax, [rbp - 32]
    cmp rax, 66
    setne al
    movzx rax, al
.L1984:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1985
    mov rax, [rbp - 32]
    cmp rax, 67
    setne al
    movzx rax, al
.L1985:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1986
    mov rax, [rbp - 32]
    cmp rax, 68
    setne al
    movzx rax, al
.L1986:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1987
    mov rax, [rbp - 32]
    cmp rax, 84
    setne al
    movzx rax, al
.L1987:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1988
    mov rax, [rbp - 32]
    cmp rax, 85
    setne al
    movzx rax, al
.L1988:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1983
    ; L3621: error_prev("operador de asignación no válido para un real", c_ini, c_len);
    lea rax, [rel str_618]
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
    jmp .L1982
.L1983:
.L1982:
    ; L3622: em_texto("    push rax\n");
    lea rax, [rel str_619]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3623: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3624: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3625: si op == 90 || op == 91:
    mov rax, [rbp - 32]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L1991
    mov rax, [rbp - 32]
    cmp rax, 91
    sete al
    movzx rax, al
.L1991:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L1990
    ; L3626: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1989
.L1990:
    ; L3628: convertir_a(tc);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1989:
    ; L3629: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3630: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1993
    ; L3631: si es_flotante(tc) == 1:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1995
    ; L3632: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_620]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1994
.L1995:
    ; L3634: em_texto("    mov r8, rax\n");
    lea rax, [rel str_621]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1994:
    jmp .L1992
.L1993:
.L1992:
    ; L3635: em_texto("    pop rdx\n");
    lea rax, [rel str_622]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3636: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3637: em_escala("rdx", te);
    lea rax, [rel str_623]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3638: em_texto("    add rcx, rdx\n");
    lea rax, [rel str_624]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3639: si cam_off[c_idx] > 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1997
    ; L3640: em_texto("    add rcx, ");
    lea rax, [rel str_625]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3641: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3642: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1996
.L1997:
.L1996:
    ; L3643: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1999
    ; L3644: operar_elemento(op, tc);
    mov rax, [rbp - 32]
    push rax
    mov rax, [rbp - 24]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L1998
.L1999:
.L1998:
    ; L3645: em_guarda_en_rcx(tc);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    ; L3646: retornar;
    jmp .Lret_1971
.L1973:
    ; L3647: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 40], rax
    ; L3648: si es_asignacion(op) == 0:
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L2001
    ; L3649: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2000
.L2001:
.L2000:
    ; L3650: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3651: si es_flotante(te) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2004
    mov rax, [rbp - 40]
    cmp rax, 66
    setne al
    movzx rax, al
.L2004:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2005
    mov rax, [rbp - 40]
    cmp rax, 67
    setne al
    movzx rax, al
.L2005:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2006
    mov rax, [rbp - 40]
    cmp rax, 68
    setne al
    movzx rax, al
.L2006:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2007
    mov rax, [rbp - 40]
    cmp rax, 84
    setne al
    movzx rax, al
.L2007:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2008
    mov rax, [rbp - 40]
    cmp rax, 85
    setne al
    movzx rax, al
.L2008:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2003
    ; L3652: error_prev("operador de asignación no válido para un real", n_ini, n_len);
    lea rax, [rel str_626]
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
    jmp .L2002
.L2003:
.L2002:
    ; L3653: em_texto("    push rax\n");
    lea rax, [rel str_627]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3654: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3656: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3657: si op == 90 || op == 91:
    mov rax, [rbp - 40]
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2011
    mov rax, [rbp - 40]
    cmp rax, 91
    sete al
    movzx rax, al
.L2011:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2010
    ; L3658: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L2009
.L2010:
    ; L3660: convertir_a(te);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L2009:
    ; L3661: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3662: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2013
    ; L3663: si es_flotante(te) == 1:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2015
    ; L3664: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_628]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2014
.L2015:
    ; L3666: em_texto("    mov r8, rax\n");
    lea rax, [rel str_629]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2014:
    jmp .L2012
.L2013:
.L2012:
    ; L3667: em_texto("    pop rdx\n");
    lea rax, [rel str_630]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3668: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3669: em_escala("rdx", te);
    lea rax, [rel str_631]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3670: em_texto("    add rcx, rdx\n");
    lea rax, [rel str_632]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3671: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L2017
    ; L3672: operar_elemento(op, te);
    mov rax, [rbp - 40]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_operar_elemento
    add rsp, 32
    jmp .L2016
.L2017:
.L2016:
    ; L3673: em_guarda_en_rcx(te);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
.Lret_1971:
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
    ; L3677: variable bop: ent64 = operador_de(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov r14, rax
    ; L3678: em_carga(te);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L3679: em_texto("[rcx]\n");
    lea rax, [rel str_633]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3680: si es_flotante(te) == 1:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2020
    ; L3681: si bop == 69:
    cmp r14, 69
    jne .L2022
    ; L3682: em_con_sufijo("    add", te);
    lea rax, [rel str_634]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L2021
.L2022:
    cmp r14, 70
    jne .L2023
    ; L3684: em_con_sufijo("    sub", te);
    lea rax, [rel str_635]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L2021
.L2023:
    cmp r14, 71
    jne .L2024
    ; L3686: em_con_sufijo("    mul", te);
    lea rax, [rel str_636]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L2021
.L2024:
    ; L3688: em_con_sufijo("    div", te);
    lea rax, [rel str_637]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L2021:
    ; L3689: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_638]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3690: retornar;
    jmp .Lret_2018
.L2020:
    ; L3691: em_texto("    push rcx\n    mov rcx, r8\n");
    lea rax, [rel str_639]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3692: si bop == 72 || bop == 73:
    mov rax, r14
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2027
    mov rax, r14
    cmp rax, 73
    sete al
    movzx rax, al
.L2027:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2026
    ; L3693: em_division(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L2025
.L2026:
    mov rax, r14
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2029
    mov rax, r14
    cmp rax, 82
    sete al
    movzx rax, al
.L2029:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2028
    ; L3695: em_desplaza(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L3696: em_texto("cl\n");
    lea rax, [rel str_640]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2025
.L2028:
    ; L3698: em_mnemonico(bop);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L3699: em_texto("rcx\n");
    lea rax, [rel str_641]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2025:
    ; L3700: normalizar(te);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L3701: em_texto("    pop rcx\n");
    lea rax, [rel str_642]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_2018:
    pop r14
    pop r13
    pop r12
    ret

global hu_es_asignacion
hu_es_asignacion:
    push r12
    mov r12, rcx
    ; L3704: si t == 66 || t == 67 || t == 68:
    mov rax, r12
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2033
    mov rax, r12
    cmp rax, 67
    sete al
    movzx rax, al
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2034
    mov rax, r12
    cmp rax, 68
    sete al
    movzx rax, al
.L2034:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    ; L3705: retornar 1;
    mov rax, 1
    jmp .Lret_2030
.L2032:
    ; L3706: si t >= 84 && t <= 91:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2037
    mov rax, r12
    cmp rax, 91
    setle al
    movzx rax, al
.L2037:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2036
    ; L3707: retornar 1;
    mov rax, 1
    jmp .Lret_2030
.L2036:
    ; L3708: retornar 0;
    mov rax, 0
.Lret_2030:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rcx
    ; L3712: si op == 67:
    cmp r12, 67
    jne .L2040
    ; L3713: retornar 69;
    mov rax, 69
    jmp .Lret_2038
.L2040:
    ; L3714: si op == 68:
    cmp r12, 68
    jne .L2042
    ; L3715: retornar 70;
    mov rax, 70
    jmp .Lret_2038
.L2042:
    ; L3716: si op >= 84 && op <= 86:
    mov rax, r12
    cmp rax, 84
    setge al
    movzx rax, al
    test rax, rax
    jz .L2045
    mov rax, r12
    cmp rax, 86
    setle al
    movzx rax, al
.L2045:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2044
    ; L3717: retornar 71 + (op - 84);
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_2038
.L2044:
    ; L3718: si op >= 87 && op <= 89:
    mov rax, r12
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2048
    mov rax, r12
    cmp rax, 89
    setle al
    movzx rax, al
.L2048:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2047
    ; L3719: retornar 77 + (op - 87);
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_2038
.L2047:
    ; L3720: retornar 81 + (op - 90);
    mov rax, 81
    push rax
    mov rax, r12
    sub rax, 90
    pop rcx
    add rax, rcx
.Lret_2038:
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
    ; L3723: variable ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3724: variable len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3725: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3726: variable tipo: ent64 = 0;
    mov r15, 0
    ; L3727: variable es_arr: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3728: variable gi_a: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3729: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2051
    ; L3730: si loc_fija[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2053
    ; L3731: error_tok("es una constante y no se puede cambiar:");
    lea rax, [rel str_643]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2052
.L2053:
.L2052:
    ; L3732: tipo = loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3733: es_arr = loc_es_arr[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L2050
.L2051:
    ; L3735: gi_a = buscar_global(ini, len);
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
    ; L3736: si gi_a == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2055
    ; L3737: si buscar_cglob(ini, len) != -1:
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
    je .L2057
    ; L3738: error_tok("es una constante y no se puede cambiar:");
    lea rax, [rel str_644]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2056
.L2057:
.L2056:
    ; L3739: error_tok("identificador no declarado");
    lea rax, [rel str_645]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2054
.L2055:
.L2054:
    ; L3740: tipo = glob_tipo[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3741: es_arr = glob_es_arr[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L2050:
    ; L3742: si es_arr == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2059
    ; L3743: error_tok("no se puede asignar a un arreglo completo:");
    lea rax, [rel str_646]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2058
.L2059:
.L2058:
    ; L3744: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3745: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 24], rax
    ; L3746: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3747: si tipo >= 100:
    cmp r15, 100
    jl .L2061
    ; L3748: si op != 66:
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L2063
    ; L3749: error_prev("las estructuras solo aceptan '='", ini, len);
    lea rax, [rel str_647]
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
    jmp .L2062
.L2063:
.L2062:
    ; L3750: parse_init_estructura(tipo - 100, li, gi_a);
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
    ; L3751: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3752: retornar;
    jmp .Lret_2049
.L2061:
    ; L3753: si es_flotante(tipo) == 1:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2065
    ; L3754: asignar_flotante(ini, len, op, tipo);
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
    jmp .L2064
.L2065:
    ; L3756: asignar_entero(ini, len, op, tipo);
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
.L2064:
.Lret_2049:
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
    ; L3760: si op == 66:
    cmp r14, 66
    jne .L2068
    ; L3761: em_texto("    mov ");
    lea rax, [rel str_648]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2067
.L2068:
    cmp r14, 67
    jne .L2069
    ; L3763: em_texto("    add ");
    lea rax, [rel str_649]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2067
.L2069:
    cmp r14, 68
    jne .L2070
    ; L3765: em_texto("    sub ");
    lea rax, [rel str_650]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2067
.L2070:
    cmp r14, 87
    jne .L2071
    ; L3767: em_texto("    and ");
    lea rax, [rel str_651]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2067
.L2071:
    cmp r14, 88
    jne .L2072
    ; L3769: em_texto("    or  ");
    lea rax, [rel str_652]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2067
.L2072:
    ; L3771: em_texto("    xor ");
    lea rax, [rel str_653]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2067:
    ; L3772: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3773: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2074
    ; L3774: em_texto("qword ");
    lea rax, [rel str_654]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2073
.L2074:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2075
    ; L3776: em_texto("qword ");
    lea rax, [rel str_655]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2073
.L2075:
.L2073:
    ; L3777: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3778: em_texto(", ");
    lea rax, [rel str_656]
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
    ; L3781: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3782: variable en_reg: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3783: si li != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2078
    ; L3784: si loc_reg[li] > 0:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2080
    ; L3785: en_reg = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2079
.L2080:
.L2079:
    jmp .L2077
.L2078:
.L2077:
    ; L3786: si en_reg == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L2082
    ; L3787: em_texto("    mov rax, ");
    lea rax, [rel str_657]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2081
.L2082:
    ; L3789: em_carga(tipo);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
.L2081:
    ; L3790: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3791: em_nl();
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
    ; L3795: variable directo: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3796: si (tipo == 0 || tipo == 9) && (op == 67 || op == 68 || (op >= 87 && op <= 89)):
    mov rax, r15
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2086
    mov rax, r15
    cmp rax, 9
    sete al
    movzx rax, al
.L2086:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2087
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2088
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
.L2088:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2089
    mov rax, r14
    cmp rax, 87
    setge al
    movzx rax, al
    test rax, rax
    jz .L2090
    mov rax, r14
    cmp rax, 89
    setle al
    movzx rax, al
.L2090:
    test rax, rax
    setne al
    movzx rax, al
.L2089:
    test rax, rax
    setne al
    movzx rax, al
.L2087:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2085
    ; L3797: directo = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L2084
.L2085:
.L2084:
    ; L3798: si opt_activo == 1 && directo == 1 && tok_tipo[idx_tok] == 4 && tok_tipo[idx_tok + 1] == 51 && tok_v
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2093
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2093:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2094
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2094:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2095
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 51
    sete al
    movzx rax, al
.L2095:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2096
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2096:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2097
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2097:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2092
    ; L3799: em_sobre_destino(ini, len, op);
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
    ; L3800: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3801: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3802: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3803: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3804: retornar;
    jmp .Lret_2083
.L2092:
    ; L3805: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3806: si op != 66:
    cmp r14, 66
    je .L2099
    ; L3807: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L2098
.L2099:
.L2098:
    ; L3808: si op == 90 || op == 91:
    mov rax, r14
    cmp rax, 90
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2102
    mov rax, r14
    cmp rax, 91
    sete al
    movzx rax, al
.L2102:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2101
    ; L3809: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L2100
.L2101:
    ; L3811: convertir_a(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L2100:
    ; L3812: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3813: si op == 66 || directo == 1:
    mov rax, r14
    cmp rax, 66
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2105
    mov rax, [rbp - 8]
    cmp rax, 1
    sete al
    movzx rax, al
.L2105:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2104
    ; L3814: em_sobre_destino(ini, len, op);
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
    ; L3815: em_texto("rax\n");
    lea rax, [rel str_658]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3816: retornar;
    jmp .Lret_2083
.L2104:
    ; L3817: variable bop: ent64 = operador_de(op);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov [rbp - 16], rax
    ; L3818: em_texto("    mov rcx, rax\n");
    lea rax, [rel str_659]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3819: em_lee_destino(ini, len, tipo);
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
    ; L3820: si bop == 72 || bop == 73:
    mov rax, [rbp - 16]
    cmp rax, 72
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2108
    mov rax, [rbp - 16]
    cmp rax, 73
    sete al
    movzx rax, al
.L2108:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2107
    ; L3821: em_division(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_division
    add rsp, 32
    jmp .L2106
.L2107:
    mov rax, [rbp - 16]
    cmp rax, 81
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2110
    mov rax, [rbp - 16]
    cmp rax, 82
    sete al
    movzx rax, al
.L2110:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2109
    ; L3823: em_desplaza(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L3824: em_texto("cl\n");
    lea rax, [rel str_660]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2106
.L2109:
    ; L3826: em_mnemonico(bop);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L3827: em_texto("rcx\n");
    lea rax, [rel str_661]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2106:
    ; L3828: normalizar(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L3829: em_sobre_destino(ini, len, 66);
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
    ; L3830: em_texto("rax\n");
    lea rax, [rel str_662]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.Lret_2083:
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
    ; L3833: si op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
    mov rax, r14
    cmp rax, 66
    setne al
    movzx rax, al
    test rax, rax
    jz .L2114
    mov rax, r14
    cmp rax, 67
    setne al
    movzx rax, al
.L2114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2115
    mov rax, r14
    cmp rax, 68
    setne al
    movzx rax, al
.L2115:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2116
    mov rax, r14
    cmp rax, 84
    setne al
    movzx rax, al
.L2116:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2117
    mov rax, r14
    cmp rax, 85
    setne al
    movzx rax, al
.L2117:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2113
    ; L3834: error_prev("operador de asignación no válido para un real", ini, len);
    lea rax, [rel str_663]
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
    jmp .L2112
.L2113:
.L2112:
    ; L3835: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3836: convertir_a(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3837: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3838: si op == 67 || op == 84:
    mov rax, r14
    cmp rax, 67
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2120
    mov rax, r14
    cmp rax, 84
    sete al
    movzx rax, al
.L2120:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2119
    ; L3839: si op == 67:
    cmp r14, 67
    jne .L2122
    ; L3840: em_con_sufijo("    add", tipo);
    lea rax, [rel str_664]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L2121
.L2122:
    ; L3842: em_con_sufijo("    mul", tipo);
    lea rax, [rel str_665]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L2121:
    ; L3843: em_texto("xmm0, ");
    lea rax, [rel str_666]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3844: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3845: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2118
.L2119:
    mov rax, r14
    cmp rax, 68
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2124
    mov rax, r14
    cmp rax, 85
    sete al
    movzx rax, al
.L2124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2123
    ; L3847: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_667]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L3848: em_texto("xmm1, ");
    lea rax, [rel str_668]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3849: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3850: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3851: si op == 68:
    cmp r14, 68
    jne .L2126
    ; L3852: em_con_sufijo("    sub", tipo);
    lea rax, [rel str_669]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    jmp .L2125
.L2126:
    ; L3854: em_con_sufijo("    div", tipo);
    lea rax, [rel str_670]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
.L2125:
    ; L3855: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rax, [rel str_671]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2118
.L2123:
.L2118:
    ; L3856: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_672]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L3857: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3858: em_texto(", xmm0\n");
    lea rax, [rel str_673]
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
    ; L3861: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3862: si tt() != 51:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    je .L2129
    ; L3863: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3864: convertir_a(fun_tipo);
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L2128
.L2129:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2130
    ; L3866: error_tok("esta función debe retornar un valor real");
    lea rax, [rel str_674]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2128
.L2130:
.L2128:
    ; L3867: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3868: si num_dif > 0:
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L2132
    ; L3869: diferidos_al_retornar();
    sub rsp, 32
    call hu_diferidos_al_retornar
    add rsp, 32
    jmp .L2131
.L2132:
.L2131:
    ; L3870: em_texto("    jmp .Lret_");
    lea rax, [rel str_675]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3871: em_ent(func_etq);
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3872: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    ; L3876: si es_flotante(fun_tipo) == 1:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2135
    ; L3877: em_texto("    sub rsp, 16\n    movsd [rsp], xmm0\n");
    lea rax, [rel str_676]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2134
.L2135:
    ; L3879: em_texto("    sub rsp, 16\n    mov [rsp], rax\n");
    lea rax, [rel str_677]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2134:
    ; L3880: emitir_diferidos(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    ; L3881: si es_flotante(fun_tipo) == 1:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2137
    ; L3882: em_texto("    movsd xmm0, [rsp]\n    add rsp, 16\n");
    lea rax, [rel str_678]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2136
.L2137:
    ; L3884: em_texto("    mov rax, [rsp]\n    add rsp, 16\n");
    lea rax, [rel str_679]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2136:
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
    mov r12, rcx
    ; L3887: si pos < 0 || fuente_src[0] == '\0':
    mov rax, r12
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L2141
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2141:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2140
    ; L3888: retornar;
    jmp .Lret_2138
.L2140:
    ; L3889: variable ln: ent64 = linea_de(pos);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov r13, rax
    ; L3890: si ln == ult_linea_asm:
    push rax
    mov rax, [rel glob_ult_linea_asm]
    pop rcx
    cmp rcx, rax
    jne .L2143
    ; L3891: retornar;
    jmp .Lret_2138
.L2143:
    ; L3892: ult_linea_asm = ln;
    mov rax, r13
    mov qword [rel glob_ult_linea_asm], rax
    ; L3893: variable l_ini: ent64 = pos;
    mov rax, r12
    mov r14, rax
    ; L3894: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L2144:
    mov rax, r14
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2146
    mov rax, r14
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2146:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2145
    ; L3895: l_ini -= 1;
    sub r14, 1
    jmp .L2144
.L2145:
    ; L3896: variable l_fin: ent64 = pos;
    mov rax, r12
    mov r15, rax
    ; L3897: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L2147:
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L2149
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2149:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2150
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L2150:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2148
    ; L3898: l_fin += 1;
    add r15, 1
    jmp .L2147
.L2148:
    ; L3899: mientras l_ini < l_fin && (fuente_src[l_ini] == ' ' || fuente_src[l_ini] == '\t'):
.L2151:
    mov rax, r14
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L2153
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2154
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
.L2154:
    test rax, rax
    setne al
    movzx rax, al
.L2153:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2152
    ; L3900: l_ini += 1;
    add r14, 1
    jmp .L2151
.L2152:
    ; L3901: si l_fin <= l_ini:
    cmp r15, r14
    jg .L2156
    ; L3902: retornar;
    jmp .Lret_2138
.L2156:
    ; L3903: variable l_len: ent64 = l_fin - l_ini;
    mov rax, r15
    sub rax, r14
    mov [rbp - 8], rax
    ; L3904: si l_len > 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jle .L2158
    ; L3905: l_len = 100;
    mov rax, 100
    mov qword [rbp - 8], rax
    jmp .L2157
.L2158:
.L2157:
    ; L3906: mientras l_len > 0 && fuente_src[l_ini + l_len - 1] == '\\':
.L2159:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2161
    mov rax, r14
    add rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L2161:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2160
    ; L3907: l_len -= 1;
    sub qword [rbp - 8], 1
    jmp .L2159
.L2160:
    ; L3908: si l_len <= 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jg .L2163
    ; L3909: retornar;
    jmp .Lret_2138
.L2163:
    ; L3910: em_texto("    ; L");
    lea rax, [rel str_680]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3911: em_ent(ln);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3912: em_texto(": ");
    lea rax, [rel str_681]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3913: em_rango(l_ini, l_len);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L3914: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_2138:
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
    ; L3917: em_comentario_linea(tok_ini[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_comentario_linea
    add rsp, 32
    ; L3918: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L3919: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3920: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2167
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
    lea rax, [rel str_682]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2167:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2166
    ; L3921: parse_al_salir();
    sub rsp, 32
    call hu_parse_al_salir
    add rsp, 32
    ; L3922: retornar;
    jmp .Lret_2164
.L2166:
    ; L3923: si t == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2170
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
.L2170:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2169
    ; L3924: si buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]) == -1 && buscar_global(tok_ini[idx_tok], tok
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
    jz .L2173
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
.L2173:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2172
    ; L3925: error_tok("aún no está implementado en Xochiquetzal:");
    lea rax, [rel str_683]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2171
.L2172:
.L2171:
    jmp .L2168
.L2169:
.L2168:
    ; L3926: si t == 12 || t == 13:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2176
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2176:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2175
    ; L3927: parse_declaracion();
    sub rsp, 32
    call hu_parse_declaracion
    add rsp, 32
    ; L3928: retornar;
    jmp .Lret_2164
.L2175:
    ; L3929: si t == 18:
    cmp r12, 18
    jne .L2178
    ; L3930: parse_si();
    sub rsp, 32
    call hu_parse_si
    add rsp, 32
    ; L3931: retornar;
    jmp .Lret_2164
.L2178:
    ; L3932: si t == 21:
    cmp r12, 21
    jne .L2180
    ; L3933: parse_mientras();
    sub rsp, 32
    call hu_parse_mientras
    add rsp, 32
    ; L3934: retornar;
    jmp .Lret_2164
.L2180:
    ; L3935: si t == 38:
    cmp r12, 38
    jne .L2182
    ; L3936: parse_para();
    sub rsp, 32
    call hu_parse_para
    add rsp, 32
    ; L3937: retornar;
    jmp .Lret_2164
.L2182:
    ; L3938: si t == 22 || t == 23:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2185
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2185:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2184
    ; L3939: si prof_bucle == 0:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2187
    ; L3940: si t == 22:
    cmp r12, 22
    jne .L2189
    ; L3941: error_tok("'romper' fuera de un ciclo");
    lea rax, [rel str_684]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2188
.L2189:
.L2188:
    ; L3942: error_tok("'continuar' fuera de un ciclo");
    lea rax, [rel str_685]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2186
.L2187:
.L2186:
    ; L3943: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3944: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3945: emitir_diferidos(bucle_dif[prof_bucle - 1]);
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
    ; L3946: si t == 22:
    cmp r12, 22
    jne .L2191
    ; L3947: em_salto("    jmp", bucle_fin[prof_bucle - 1]);
    lea rax, [rel str_686]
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
    jmp .L2190
.L2191:
    ; L3949: em_salto("    jmp", bucle_ini[prof_bucle - 1]);
    lea rax, [rel str_687]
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
.L2190:
    ; L3950: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L3951: retornar;
    jmp .Lret_2164
.L2184:
    ; L3952: si t == 24:
    cmp r12, 24
    jne .L2193
    ; L3953: parse_retorno();
    sub rsp, 32
    call hu_parse_retorno
    add rsp, 32
    ; L3954: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L3955: retornar;
    jmp .Lret_2164
.L2193:
    ; L3956: si t == 3 && tt_sig() == 54:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2196
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 54
    sete al
    movzx rax, al
.L2196:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2195
    ; L3957: parse_asigna_elemento();
    sub rsp, 32
    call hu_parse_asigna_elemento
    add rsp, 32
    ; L3958: retornar;
    jmp .Lret_2164
.L2195:
    ; L3959: si t == 3 && tt_sig() == 59 && tok_tipo[idx_tok + 2] == 3 && es_asignacion(tok_tipo[idx_tok + 3]) ==
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2199
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 59
    sete al
    movzx rax, al
.L2199:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2200
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2200:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2201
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
.L2201:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2198
    ; L3960: parse_asigna_campo();
    sub rsp, 32
    call hu_parse_asigna_campo
    add rsp, 32
    ; L3961: retornar;
    jmp .Lret_2164
.L2198:
    ; L3962: si t == 3 && es_asignacion(tt_sig()) == 1:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2204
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
.L2204:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2203
    ; L3963: parse_asignacion();
    sub rsp, 32
    call hu_parse_asignacion
    add rsp, 32
    ; L3964: retornar;
    jmp .Lret_2164
.L2203:
    ; L3965: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3966: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_2164:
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
    ; L3970: num_dir = 0;
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    ; L3971: func_hace_call = 0;
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    ; L3972: variable bytes_pila: ent64 = 0;
    mov r14, 0
    ; L3973: variable n_regs_cand: ent64 = 0;
    mov r15, 0
    ; L3974: variable i: ent64 = pos_ini;
    mov rax, r12
    mov [rbp - 8], rax
    ; L3977: mientras i < pos_fin:
.L2206:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2207
    ; L3978: si tok_tipo[i] == 36 && tok_tipo[i + 1] == 52 && tok_tipo[i + 2] == 3:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2210
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2210:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2211
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2211:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2209
    ; L3979: si num_dir < 128:
    mov rax, [rel glob_num_dir]
    cmp rax, 128
    jge .L2213
    ; L3980: dir_ini[num_dir] = tok_ini[i + 2];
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
    ; L3981: dir_len[num_dir] = tok_len[i + 2];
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
    ; L3982: num_dir += 1;
    add qword [rel glob_num_dir], 1
    jmp .L2212
.L2213:
.L2212:
    jmp .L2208
.L2209:
.L2208:
    ; L3983: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2216
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2216:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2215
    ; L3984: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2214
.L2215:
.L2214:
    ; L3985: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 59:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2219
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2219:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2218
    ; L3986: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2217
.L2218:
.L2217:
    ; L3987: i += 1;
    add qword [rbp - 8], 1
    jmp .L2206
.L2207:
    ; L3991: i = pos_ini;
    mov rax, r12
    mov qword [rbp - 8], rax
    ; L3992: mientras i < pos_fin && tok_tipo[i] != 52:
.L2220:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2222
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2222:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2221
    ; L3993: i += 1;
    add qword [rbp - 8], 1
    jmp .L2220
.L2221:
    ; L3994: mientras i < pos_fin && tok_tipo[i] != 53:
.L2223:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2225
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2225:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2224
    ; L3995: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 50:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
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
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2228:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2227
    ; L3996: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2230
    ; L3997: n_regs_cand += 1;
    add r15, 1
    jmp .L2229
.L2230:
    ; L3999: bytes_pila += 8;
    add r14, 8
.L2229:
    jmp .L2226
.L2227:
.L2226:
    ; L4000: i += 1;
    add qword [rbp - 8], 1
    jmp .L2223
.L2224:
    ; L4001: si tok_tipo[pos_ini + 1] == 52:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2232
    ; L4002: mientras i < pos_fin && tok_tipo[i] != 52:
.L2233:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2235
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2235:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2234
    ; L4003: i += 1;
    add qword [rbp - 8], 1
    jmp .L2233
.L2234:
    ; L4004: mientras i < pos_fin && tok_tipo[i] != 53:
.L2236:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2238
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2238:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2237
    ; L4005: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 50:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2241
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2241:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2240
    ; L4006: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2243
    ; L4007: n_regs_cand += 1;
    add r15, 1
    jmp .L2242
.L2243:
    ; L4009: bytes_pila += 8;
    add r14, 8
.L2242:
    jmp .L2239
.L2240:
.L2239:
    ; L4010: i += 1;
    add qword [rbp - 8], 1
    jmp .L2236
.L2237:
    jmp .L2231
.L2232:
.L2231:
    ; L4013: mientras i < pos_fin:
.L2244:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2245
    ; L4014: si tok_tipo[i] == 12 || tok_tipo[i] == 13:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2248
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2248:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2247
    ; L4015: variable j: ent64 = i + 3;
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 16], rax
    ; L4016: variable es_ptr: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4017: mientras j < pos_fin && tok_tipo[j] == 33:
.L2249:
    mov rax, [rbp - 16]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2251
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2251:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2250
    ; L4018: es_ptr = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L4019: j += 1;
    add qword [rbp - 16], 1
    jmp .L2249
.L2250:
    ; L4020: variable el: ent64 = tipo_de_token(tok_tipo[j]);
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
    ; L4021: si el == -1 && tok_tipo[j] == 3:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2254
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2254:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2253
    ; L4022: variable se_idx: ent64 = buscar_estructura(tok_ini[j], tok_len[j]);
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
    ; L4023: si se_idx != -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2256
    ; L4024: el = 100 + se_idx;
    mov rax, 100
    add rax, [rbp - 40]
    mov qword [rbp - 32], rax
    jmp .L2255
.L2256:
.L2255:
    jmp .L2252
.L2253:
.L2252:
    ; L4025: si es_ptr == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L2258
    ; L4026: el = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2257
.L2258:
.L2257:
    ; L4027: si es_ptr == 0 && tok_tipo[j + 1] == 54:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2261
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2261:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2260
    ; L4028: variable cnt_arr: ent64 = tok_val[j + 2];
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L4029: si tok_tipo[j + 2] == 3:
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2263
    ; L4030: variable cg_a: ent64 = buscar_cglob(tok_ini[j + 2], tok_len[j + 2]);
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
    ; L4031: si cg_a != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2265
    ; L4032: cnt_arr = cglob_val[cg_a];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2264
.L2265:
.L2264:
    jmp .L2262
.L2263:
.L2262:
    ; L4033: bytes_pila += redondear8(cnt_arr * tam_tipo(el));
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
    jmp .L2259
.L2260:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2267
    mov rax, [rbp - 32]
    cmp rax, 100
    setge al
    movzx rax, al
.L2267:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2266
    ; L4035: bytes_pila += redondear8(tam_tipo(el));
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
    jmp .L2259
.L2266:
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
    jne .L2268
    ; L4037: n_regs_cand += 1;
    add r15, 1
    jmp .L2259
.L2268:
    ; L4039: bytes_pila += 8;
    add r14, 8
.L2259:
    jmp .L2246
.L2247:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2269
    ; L4041: si cabe_en_registro(i + 1, 0, n_regs_cand) == 1:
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
    jne .L2271
    ; L4042: n_regs_cand += 1;
    add r15, 1
    jmp .L2270
.L2271:
    ; L4044: bytes_pila += 8;
    add r14, 8
.L2270:
    ; L4045: si limite_es_constante(i, pos_fin) == 0:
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
    jne .L2273
    ; L4046: si opt_activo == 1 && n_regs_cand < 4:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2276
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2276:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2275
    ; L4047: n_regs_cand += 1;
    add r15, 1
    jmp .L2274
.L2275:
    ; L4049: bytes_pila += 8;
    add r14, 8
.L2274:
    jmp .L2272
.L2273:
.L2272:
    jmp .L2246
.L2269:
.L2246:
    ; L4050: i += 1;
    add qword [rbp - 8], 1
    jmp .L2244
.L2245:
    ; L4052: est_regs_usados = n_regs_cand;
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    ; L4053: retornar bytes_pila;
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
    ; L4056: si b < 8:
    cmp r12, 8
    jge .L2279
    ; L4057: retornar 8;
    mov rax, 8
    jmp .Lret_2277
.L2279:
    ; L4058: retornar ((b + 7) / 8) * 8;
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
.Lret_2277:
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
    ; L4062: si opt_activo == 0 || usados >= 4 || es_flotante(tipo) == 1 || tipo >= 100:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2283
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2283:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2284
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2284:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2285
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2282
    ; L4063: retornar 0;
    mov rax, 0
    jmp .Lret_2280
.L2282:
    ; L4064: si tiene_dir_tomado(tok_ini[p], tok_len[p]):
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
    jz .L2287
    ; L4065: retornar 0;
    mov rax, 0
    jmp .Lret_2280
.L2287:
    ; L4066: retornar 1;
    mov rax, 1
.Lret_2280:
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
    ; L4070: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2290
    ; L4071: retornar 0;
    mov rax, 0
    jmp .Lret_2288
.L2290:
    ; L4072: mientras p < pos_fin && tok_tipo[p] != 94 && tok_tipo[p] != 95:
.L2291:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2293
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2293:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2294
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2294:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2292
    ; L4073: p += 1;
    add r12, 1
    jmp .L2291
.L2292:
    ; L4074: si tok_tipo[p + 1] == 4 && tok_tipo[p + 2] == 50 && tok_val[p + 1] >= 0 && tok_val[p + 1] <= 2147483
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
    jz .L2297
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2297:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2298
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2299
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2299:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2296
    ; L4075: retornar 1;
    mov rax, 1
    jmp .Lret_2288
.L2296:
    ; L4076: si tok_tipo[p + 1] == 3 && tok_tipo[p + 2] == 50:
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
    jz .L2302
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2302:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2301
    ; L4077: variable cg_l: ent64 = buscar_cglob(tok_ini[p + 1], tok_len[p + 1]);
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
    ; L4078: si cg_l != -1 && cglob_val[cg_l] >= 0 && cglob_val[cg_l] <= 2147483647:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2305
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2305:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2306
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2306:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2304
    ; L4079: retornar 1;
    mov rax, 1
    jmp .Lret_2288
.L2304:
    jmp .L2300
.L2301:
.L2300:
    ; L4080: retornar 0;
    mov rax, 0
.Lret_2288:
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
    ; L4083: variable i: ent64 = 0;
    mov r15, 0
    ; L4084: mientras pref[i] != '\0':
.L2308:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2309
    ; L4085: si i >= len || buf_ir[ini + i] != pref[i]:
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2312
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
.L2312:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2311
    ; L4086: retornar falso;
    xor rax, rax
    jmp .Lret_2307
.L2311:
    ; L4087: i += 1;
    add r15, 1
    jmp .L2308
.L2309:
    ; L4088: retornar verdadero;
    mov rax, 1
.Lret_2307:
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
    ; L4091: variable i: ent64 = 0;
    mov r15, 0
    ; L4092: mientras i < len:
.L2314:
    cmp r15, r13
    jge .L2315
    ; L4093: si s[i] == '\0' || buf_ir[ini + i] != s[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2318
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
.L2318:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2317
    ; L4094: retornar falso;
    xor rax, rax
    jmp .Lret_2313
.L2317:
    ; L4095: i += 1;
    add r15, 1
    jmp .L2314
.L2315:
    ; L4096: retornar s[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2313:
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
    ; L4099: variable v: ent64 = 0;
    mov r15, 0
    ; L4100: variable i: ent64 = off;
    mov rax, r14
    mov [rbp - 8], rax
    ; L4101: mientras i < len && buf_ir[ini + i] >= '0' && buf_ir[ini + i] <= '9':
.L2320:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2322
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2322:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2323
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2321
    ; L4102: v = v * 10 + (ent64(buf_ir[ini + i]) - 48);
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
    ; L4103: i += 1;
    add qword [rbp - 8], 1
    jmp .L2320
.L2321:
    ; L4104: retornar v;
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
    ; L4107: variable i: ent64 = 0;
    mov r14, 0
    ; L4108: mientras (i + 1) < len:
.L2325:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2326
    ; L4109: si buf_ir[ini + i] == '.' && buf_ir[ini + i + 1] == 'L':
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2329
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2329:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2328
    ; L4110: si (i + 6) < len && buf_ir[ini + i + 2] == 'r' && buf_ir[ini + i + 3] == 'e' && buf_ir[ini + i + 4] 
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2332
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2332:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2333
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2333:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2334
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2334:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2335
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2335:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2331
    ; L4111: retornar -ir_parse_num(ini, len, i + 6);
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
    jmp .Lret_2324
.L2331:
    ; L4112: si buf_ir[ini + i + 2] >= '0' && buf_ir[ini + i + 2] <= '9':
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
    jz .L2338
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2338:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2337
    ; L4113: retornar ir_parse_num(ini, len, i + 2);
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
    jmp .Lret_2324
.L2337:
    jmp .L2327
.L2328:
.L2327:
    ; L4114: i += 1;
    add r14, 1
    jmp .L2325
.L2326:
    ; L4115: retornar 0;
    mov rax, 0
.Lret_2324:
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
    ; L4118: variable fn_len: ent64 = pos_asm - fn_ini;
    mov rax, [rel glob_pos_asm]
    sub rax, r12
    mov r13, rax
    ; L4119: si fn_len <= 0 || fn_len >= 524280 || (opt_activo == 0 && ver_ir == 0):
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2342
    mov rax, r13
    cmp rax, 524280
    setge al
    movzx rax, al
.L2342:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2343
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2344
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2344:
    test rax, rax
    setne al
    movzx rax, al
.L2343:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2341
    ; L4120: retornar;
    jmp .Lret_2339
.L2341:
    ; L4121: variable k: ent64 = 0;
    mov r14, 0
    ; L4122: mientras k < fn_len:
.L2345:
    cmp r14, r13
    jge .L2346
    ; L4123: buf_ir[k] = buf_asm[fn_ini + k];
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
    ; L4124: k += 1;
    add r14, 1
    jmp .L2345
.L2346:
    ; L4125: num_ir = 0;
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    ; L4126: variable pos: ent64 = 0;
    mov r15, 0
    ; L4127: mientras pos < fn_len:
.L2347:
    cmp r15, r13
    jge .L2348
    ; L4128: variable l_ini: ent64 = pos;
    mov rax, r15
    mov [rbp - 8], rax
    ; L4129: mientras pos < fn_len && buf_ir[pos] != '\n':
.L2349:
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2351
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2351:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2350
    ; L4130: pos += 1;
    add r15, 1
    jmp .L2349
.L2350:
    ; L4131: variable l_len: ent64 = pos - l_ini;
    mov rax, r15
    sub rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L4132: si pos < fn_len && buf_ir[pos] == '\n':
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2354
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2354:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2353
    ; L4133: pos += 1;
    add r15, 1
    jmp .L2352
.L2353:
.L2352:
    ; L4134: si l_len > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2356
    ; L4135: si num_ir >= 8190:
    mov rax, [rel glob_num_ir]
    cmp rax, 8190
    jl .L2358
    ; L4136: retornar;
    jmp .Lret_2339
.L2358:
    ; L4137: variable op: ent64 = 5;
    mov rax, 5
    mov [rbp - 24], rax
    ; L4138: variable etq: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L4139: si ir_es_prefijo(l_ini, l_len, ";") || ir_es_prefijo(l_ini, l_len, "    ;"):
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_688]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2361
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_689]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2361:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2360
    ; L4140: op = 7;
    mov rax, 7
    mov qword [rbp - 24], rax
    jmp .L2359
.L2360:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_690]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2363
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2363:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2362
    ; L4142: op = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L4143: etq = ir_etq_de_linea(l_ini, l_len);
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
    jmp .L2359
.L2362:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_691]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2364
    ; L4145: op = 2;
    mov rax, 2
    mov qword [rbp - 24], rax
    ; L4146: etq = ir_etq_de_linea(l_ini, l_len);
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
    jmp .L2359
.L2364:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_692]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2365
    ; L4148: etq = ir_etq_de_linea(l_ini, l_len);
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
    ; L4149: si etq != 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    je .L2367
    ; L4150: op = 3;
    mov rax, 3
    mov qword [rbp - 24], rax
    jmp .L2366
.L2367:
.L2366:
    jmp .L2359
.L2365:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_693]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jz .L2368
    ; L4152: op = 4;
    mov rax, 4
    mov qword [rbp - 24], rax
    jmp .L2359
.L2368:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_694]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2370
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2370:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2369
    ; L4154: op = 6;
    mov rax, 6
    mov qword [rbp - 24], rax
    jmp .L2359
.L2369:
.L2359:
    ; L4155: ir_op[num_ir] = op;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4156: ir_ini[num_ir] = l_ini;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4157: ir_len[num_ir] = l_len;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4158: ir_etq[num_ir] = etq;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4159: ir_vivo[num_ir] = 1;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4160: num_ir += 1;
    add qword [rel glob_num_ir], 1
    jmp .L2355
.L2356:
.L2355:
    jmp .L2347
.L2348:
    ; L4162: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2372
    ; L4163: variable cambio: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L4164: mientras cambio == 1:
.L2373:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2374
    ; L4165: cambio = 0;
    mov rax, 0
    mov qword [rbp - 40], rax
    ; L4167: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4168: mientras i < num_ir:
.L2375:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2376
    ; L4169: si ir_vivo[i] == 1 && ir_op[i] == 2:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2379
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2379:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2378
    ; L4170: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 56], rax
    ; L4171: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2380:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2382
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2383
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2383:
    test rax, rax
    setne al
    movzx rax, al
.L2382:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2381
    ; L4172: j += 1;
    add qword [rbp - 56], 1
    jmp .L2380
.L2381:
    ; L4173: si j < num_ir && ir_op[j] == 1 && ir_etq[j] == ir_etq[i]:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2386
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2386:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2387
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
.L2387:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2385
    ; L4174: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4175: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2384
.L2385:
.L2384:
    jmp .L2377
.L2378:
.L2377:
    ; L4176: i += 1;
    add qword [rbp - 48], 1
    jmp .L2375
.L2376:
    ; L4178: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4179: mientras i < num_ir:
.L2388:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2389
    ; L4180: si ir_vivo[i] == 1 && (ir_op[i] == 2 || ir_op[i] == 4):
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2392
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2393
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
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
    ; L4181: variable d: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 64], rax
    ; L4182: mientras d < num_ir:
.L2394:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2395
    ; L4183: si ir_vivo[d] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2397
    ; L4184: si ir_op[d] == 1 || ir_op[d] == 6:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2400
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2400:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2399
    ; L4185: romper;
    jmp .L2395
.L2399:
    ; L4186: ir_vivo[d] = 0;
    mov rax, [rbp - 64]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4187: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2396
.L2397:
.L2396:
    ; L4188: d += 1;
    add qword [rbp - 64], 1
    jmp .L2394
.L2395:
    jmp .L2390
.L2391:
.L2390:
    ; L4189: i += 1;
    add qword [rbp - 48], 1
    jmp .L2388
.L2389:
    ; L4191: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4192: mientras i < num_ir:
.L2401:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2402
    ; L4193: si ir_vivo[i] == 1 && ir_op[i] == 1:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2405
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2405:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2404
    ; L4194: variable usada: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L4195: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4196: mientras r < num_ir:
.L2406:
    mov rax, [rbp - 80]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2407
    ; L4197: si ir_vivo[r] == 1 && (ir_op[r] == 2 || ir_op[r] == 3) && ir_etq[r] == ir_etq[i]:
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2410
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2411
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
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
    jz .L2412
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
.L2412:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2409
    ; L4198: usada = 1;
    mov rax, 1
    mov qword [rbp - 72], rax
    ; L4199: romper;
    jmp .L2407
.L2409:
    ; L4200: r += 1;
    add qword [rbp - 80], 1
    jmp .L2406
.L2407:
    ; L4201: si usada == 0:
    mov rax, [rbp - 72]
    cmp rax, 0
    jne .L2414
    ; L4202: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4203: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2413
.L2414:
.L2413:
    jmp .L2403
.L2404:
.L2403:
    ; L4204: i += 1;
    add qword [rbp - 48], 1
    jmp .L2401
.L2402:
    ; L4206: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L4207: mientras i < num_ir:
.L2415:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2416
    ; L4208: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2419
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2419:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2418
    ; L4209: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 88], rax
    ; L4210: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2420:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2422
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2423
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2423:
    test rax, rax
    setne al
    movzx rax, al
.L2422:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2421
    ; L4211: j += 1;
    add qword [rbp - 88], 1
    jmp .L2420
.L2421:
    ; L4212: si j < num_ir && ir_op[j] == 5:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2426
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2426:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2425
    ; L4213: variable li: ent64 = ir_ini[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L4214: variable ll: ent64 = ir_len[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4215: variable ji: ent64 = ir_ini[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4216: variable jl: ent64 = ir_len[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L4218: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov rax, r1") && ir_es_prefijo(ji, jl, "    mo
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2429
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2429:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2430
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_695]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2430:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2431
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_696]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2431:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2428
    ; L4219: si buf_ir[li + 15] == buf_ir[ji + 10] && buf_ir[ji + 11] == ',' && buf_ir[ji + 13] == 'r' && buf_ir[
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
    jz .L2434
    mov rax, [rbp - 112]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2434:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2435
    mov rax, [rbp - 112]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2435:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2436
    mov rax, [rbp - 112]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2436:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2437
    mov rax, [rbp - 112]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2437:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2433
    ; L4220: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4221: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4222: i += 1;
    add qword [rbp - 48], 1
    ; L4223: continuar;
    jmp .L2415
.L2433:
    jmp .L2427
.L2428:
.L2427:
    ; L4225: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov r1") && ir_es_prefijo(ji, jl, "    mov rax
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2440
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2440:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2441
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_697]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2441:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2442
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_698]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2442:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2439
    ; L4226: si buf_ir[li + 10] == buf_ir[ji + 15] && buf_ir[li + 11] == ',' && buf_ir[li + 13] == 'r' && buf_ir[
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
    jz .L2445
    mov rax, [rbp - 96]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2445:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2446
    mov rax, [rbp - 96]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2446:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2447
    mov rax, [rbp - 96]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2447:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2448
    mov rax, [rbp - 96]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2448:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2444
    ; L4227: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4228: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L4229: i += 1;
    add qword [rbp - 48], 1
    ; L4230: continuar;
    jmp .L2415
.L2444:
    jmp .L2438
.L2439:
.L2438:
    ; L4232: si (ir_igual(ji, jl, "    mov rdi, rax") || ir_igual(ji, jl, "    mov rcx, rax")) && (ir_es_prefijo(
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_699]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jnz .L2451
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_700]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
.L2451:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2452
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_701]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2453
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_702]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2453:
    test rax, rax
    setne al
    movzx rax, al
.L2452:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2450
    ; L4233: variable c: ent64 = j + 1;
    mov rax, [rbp - 88]
    add rax, 1
    mov [rbp - 128], rax
    ; L4234: mientras c < num_ir && (ir_vivo[c] == 0 || ir_op[c] == 7):
.L2454:
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2456
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2457
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2457:
    test rax, rax
    setne al
    movzx rax, al
.L2456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2455
    ; L4235: c += 1;
    add qword [rbp - 128], 1
    jmp .L2454
.L2455:
    ; L4236: si c < num_ir && ir_op[c] == 5 && ir_es_prefijo(ir_ini[c], ir_len[c], "    call "):
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2460
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2460:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2461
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
    lea rax, [rel str_703]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2461:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2459
    ; L4237: buf_ir[li + 8] = buf_ir[ji + 8];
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
    ; L4238: buf_ir[li + 9] = buf_ir[ji + 9];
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
    ; L4239: buf_ir[li + 10] = buf_ir[ji + 10];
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
    ; L4240: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4241: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2458
.L2459:
.L2458:
    jmp .L2449
.L2450:
.L2449:
    jmp .L2424
.L2425:
.L2424:
    jmp .L2417
.L2418:
.L2417:
    ; L4242: i += 1;
    add qword [rbp - 48], 1
    jmp .L2415
.L2416:
    jmp .L2373
.L2374:
    jmp .L2371
.L2372:
.L2371:
    ; L4244: si ver_ir == 1:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2463
    ; L4245: consola.escribir("; === IR ===\n");
    lea rax, [rel str_704]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4246: variable vi: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4247: mientras vi < num_ir:
.L2464:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2465
    ; L4248: si ir_vivo[vi] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2467
    ; L4249: variable vo: ent64 = ir_op[vi];
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L4250: si vo == 6:
    mov rax, [rbp - 144]
    cmp rax, 6
    jne .L2469
    ; L4251: consola.escribir("[HDR] ");
    lea rax, [rel str_705]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2469:
    mov rax, [rbp - 144]
    cmp rax, 1
    jne .L2470
    ; L4253: consola.escribir("[LAB] ");
    lea rax, [rel str_706]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2470:
    mov rax, [rbp - 144]
    cmp rax, 2
    jne .L2471
    ; L4255: consola.escribir("[JMP] ");
    lea rax, [rel str_707]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2471:
    mov rax, [rbp - 144]
    cmp rax, 3
    jne .L2472
    ; L4257: consola.escribir("[JCC] ");
    lea rax, [rel str_708]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2472:
    mov rax, [rbp - 144]
    cmp rax, 4
    jne .L2473
    ; L4259: consola.escribir("[RET] ");
    lea rax, [rel str_709]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2473:
    mov rax, [rbp - 144]
    cmp rax, 7
    jne .L2474
    ; L4261: consola.escribir("[COM] ");
    lea rax, [rel str_710]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2468
.L2474:
    ; L4263: consola.escribir("[INS] ");
    lea rax, [rel str_711]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
.L2468:
    ; L4264: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 152], rax
    ; L4265: mientras p < ir_len[vi] && p < 254:
.L2475:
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
    jz .L2477
    mov rax, [rbp - 152]
    cmp rax, 254
    setl al
    movzx rax, al
.L2477:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2476
    ; L4266: msg_buf[p] = buf_ir[ir_ini[vi] + p];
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
    ; L4267: p += 1;
    add qword [rbp - 152], 1
    jmp .L2475
.L2476:
    ; L4268: msg_buf[p] = '\0';
    mov rax, [rbp - 152]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L4269: consola.escribir(dir(msg_buf));
    lea rax, [rel glob_msg_buf]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4270: consola.escribir("\n");
    lea rax, [rel str_712]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2466
.L2467:
.L2466:
    ; L4271: vi += 1;
    add qword [rbp - 136], 1
    jmp .L2464
.L2465:
    jmp .L2462
.L2463:
.L2462:
    ; L4273: pos_asm = fn_ini;
    mov rax, r12
    mov qword [rel glob_pos_asm], rax
    ; L4274: variable oi: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L4275: mientras oi < num_ir:
.L2478:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2479
    ; L4276: si ir_vivo[oi] == 1:
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2481
    ; L4277: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L4278: mientras p < ir_len[oi]:
.L2482:
    mov rax, [rbp - 168]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2483
    ; L4279: em_carac(buf_ir[ir_ini[oi] + p]);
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
    ; L4280: p += 1;
    add qword [rbp - 168], 1
    jmp .L2482
.L2483:
    ; L4281: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2480
.L2481:
.L2480:
    ; L4282: oi += 1;
    add qword [rbp - 160], 1
    jmp .L2478
.L2479:
    ; L4283: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_2339:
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
    mov r12, rcx
    ; L4286: variable fn_ini_asm: ent64 = pos_asm;
    mov rax, [rel glob_pos_asm]
    mov r13, rax
    ; L4287: cur_mod = func_mod[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4288: idx_tok = func_tok_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L4289: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4290: variable rec_s: ent64 = func_rec_est[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L4291: variable f_ini: ent64 = func_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4292: variable f_len: ent64 = func_len[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4293: si rec_s == -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2486
    ; L4294: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2485
.L2486:
.L2485:
    ; L4296: fun_tipo = func_rtipo[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    ; L4297: num_loc = 0;
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    ; L4298: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4299: tam_pila = 0;
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    ; L4300: regs_usados = 0;
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    ; L4301: ult_linea_asm = 0;
    mov rax, 0
    mov qword [rel glob_ult_linea_asm], rax
    ; L4302: func_etq = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov qword [rel glob_func_etq], rax
    ; L4305: variable est_pila: ent64 = preescanear_funcion(func_tok_ini[f_idx], func_tok_fin[f_idx]);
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
    ; L4306: variable n_regs_pres: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4307: variable usa_rbp: ent64 = 1;
    mov rax, 1
    mov [rbp - 32], rax
    ; L4308: variable reg_max_f: ent64 = 6;
    mov rax, 6
    mov [rbp - 40], rax
    ; L4309: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2488
    ; L4310: reg_max_f = 4;
    mov rax, 4
    mov qword [rbp - 40], rax
    jmp .L2487
.L2488:
.L2487:
    ; L4311: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2490
    ; L4312: n_regs_pres = est_regs_usados;
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    ; L4313: si est_pila == 0 && func_npar[f_idx] <= reg_max_f:
    mov rax, [rbp - 16]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2493
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_npar]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, [rbp - 40]
    setle al
    movzx rax, al
.L2493:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2492
    ; L4314: usa_rbp = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2491
.L2492:
.L2491:
    jmp .L2489
.L2490:
.L2489:
    ; L4317: variable total_pushes: ent64 = usa_rbp + n_regs_pres;
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 48], rax
    ; L4318: variable pila_sub: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4319: si est_pila > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2495
    ; L4320: pila_sub = ((est_pila + 15) / 16) * 16;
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
    ; L4321: si (total_pushes % 2) == 0:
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
    jne .L2497
    ; L4322: pila_sub += 8;
    add qword [rbp - 56], 8
    jmp .L2496
.L2497:
.L2496:
    jmp .L2494
.L2495:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2499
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
.L2499:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2498
    ; L4324: pila_sub = 8;
    mov rax, 8
    mov qword [rbp - 56], rax
    jmp .L2494
.L2498:
.L2494:
    ; L4326: em_texto("global ");
    lea rax, [rel str_713]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4327: si rec_s >= 0:
    cmp r14, 0
    jl .L2501
    ; L4328: em_texto("hu_");
    lea rax, [rel str_714]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4329: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4330: em_texto("__");
    lea rax, [rel str_715]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4331: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L2500
.L2501:
    ; L4333: em_nombre_func(f_idx);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_func
    add rsp, 32
.L2500:
    ; L4334: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L4335: si rec_s >= 0:
    cmp r14, 0
    jl .L2503
    ; L4336: em_texto("hu_");
    lea rax, [rel str_716]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4337: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4338: em_texto("__");
    lea rax, [rel str_717]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4339: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    jmp .L2502
.L2503:
    ; L4341: em_nombre_func(f_idx);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_func
    add rsp, 32
.L2502:
    ; L4342: em_texto(":\n");
    lea rax, [rel str_718]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4343: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2505
    ; L4344: em_texto("    push rbp\n");
    lea rax, [rel str_719]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2504
.L2505:
.L2504:
    ; L4345: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2507
    ; L4346: em_texto("    push r12\n");
    lea rax, [rel str_720]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2506
.L2507:
.L2506:
    ; L4347: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2509
    ; L4348: em_texto("    push r13\n");
    lea rax, [rel str_721]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2508
.L2509:
.L2508:
    ; L4349: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2511
    ; L4350: em_texto("    push r14\n");
    lea rax, [rel str_722]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2510
.L2511:
.L2510:
    ; L4351: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2513
    ; L4352: em_texto("    push r15\n");
    lea rax, [rel str_723]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2512
.L2513:
.L2512:
    ; L4353: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2515
    ; L4354: em_texto("    mov rbp, rsp\n");
    lea rax, [rel str_724]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2514
.L2515:
.L2514:
    ; L4355: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2517
    ; L4356: em_texto("    sub rsp, ");
    lea rax, [rel str_725]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4357: em_ent(pila_sub);
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4358: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2516
.L2517:
.L2516:
    ; L4360: variable p_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4361: si rec_s >= 0:
    cmp r14, 0
    jl .L2519
    ; L4362: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4363: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4364: variable r_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4365: variable r_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L4366: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4367: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4368: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4369: variable r_off: ent64 = agregar_local_tam(r_ini, r_len, 8, 0);
    mov rax, [rbp - 72]
    push rax
    mov rax, [rbp - 80]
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
    mov [rbp - 88], rax
    ; L4370: variable r_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 96], rax
    ; L4371: si loc_reg[r_loc_i] > 0:
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2521
    ; L4372: em_texto("    mov ");
    lea rax, [rel str_726]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4373: em_reg(loc_reg[r_loc_i]);
    mov rax, [rbp - 96]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L4374: em_texto(", ");
    lea rax, [rel str_727]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2520
.L2521:
    ; L4376: em_texto("    mov [rbp - ");
    lea rax, [rel str_728]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4377: em_ent(r_off);
    mov rax, [rbp - 88]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4378: em_texto("], ");
    lea rax, [rel str_729]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2520:
    ; L4379: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2523
    ; L4380: em_texto("rcx\n");
    lea rax, [rel str_730]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2522
.L2523:
    ; L4382: em_texto("rdi\n");
    lea rax, [rel str_731]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2522:
    ; L4383: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4384: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4385: p_idx = 1;
    mov rax, 1
    mov qword [rbp - 64], rax
    jmp .L2518
.L2519:
.L2518:
    ; L4387: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4388: mientras tt() != 53 && tt() != 0:
.L2524:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2526
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2526:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2525
    ; L4389: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4390: variable p_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4391: variable p_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L4392: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4393: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4394: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4395: variable p_off: ent64 = agregar_local_tam(p_ini, p_len, 8, 0);
    mov rax, [rbp - 104]
    push rax
    mov rax, [rbp - 112]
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
    mov [rbp - 120], rax
    ; L4396: variable p_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 128], rax
    ; L4397: si p_idx >= reg_max_f:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 40]
    jl .L2528
    ; L4398: variable off_arg: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L4399: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2530
    ; L4400: off_arg = (6 + n_regs_pres + (p_idx - 4)) * 8;
    mov rax, 6
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 4
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
    jmp .L2529
.L2530:
    ; L4402: off_arg = (2 + n_regs_pres + (p_idx - 6)) * 8;
    mov rax, 2
    add rax, [rbp - 24]
    push rax
    mov rax, [rbp - 64]
    sub rax, 6
    pop rcx
    add rax, rcx
    shl rax, 3
    mov qword [rbp - 136], rax
.L2529:
    ; L4403: em_texto("    mov rax, [rbp + ");
    lea rax, [rel str_732]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4404: em_ent(off_arg);
    mov rax, [rbp - 136]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4405: em_texto("]\n");
    lea rax, [rel str_733]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4406: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2532
    ; L4407: em_texto("    mov ");
    lea rax, [rel str_734]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4408: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L4409: em_texto(", rax\n");
    lea rax, [rel str_735]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2531
.L2532:
    ; L4411: em_texto("    mov [rbp - ");
    lea rax, [rel str_736]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4412: em_ent(p_off);
    mov rax, [rbp - 120]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4413: em_texto("], rax\n");
    lea rax, [rel str_737]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2531:
    jmp .L2527
.L2528:
    ; L4415: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2534
    ; L4416: em_texto("    mov ");
    lea rax, [rel str_738]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4417: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L4418: em_texto(", ");
    lea rax, [rel str_739]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2533
.L2534:
    ; L4420: em_texto("    mov [rbp - ");
    lea rax, [rel str_740]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4421: em_ent(p_off);
    mov rax, [rbp - 120]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4422: em_texto("], ");
    lea rax, [rel str_741]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2533:
    ; L4423: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2536
    ; L4424: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2538
    ; L4425: em_texto("rcx\n");
    lea rax, [rel str_742]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2537
.L2538:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2539
    ; L4427: em_texto("rdx\n");
    lea rax, [rel str_743]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2537
.L2539:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2540
    ; L4429: em_texto("r8\n");
    lea rax, [rel str_744]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2537
.L2540:
    ; L4431: em_texto("r9\n");
    lea rax, [rel str_745]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2537:
    jmp .L2535
.L2536:
    ; L4433: si p_idx == 0:
    mov rax, [rbp - 64]
    cmp rax, 0
    jne .L2542
    ; L4434: em_texto("rdi\n");
    lea rax, [rel str_746]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2542:
    mov rax, [rbp - 64]
    cmp rax, 1
    jne .L2543
    ; L4436: em_texto("rsi\n");
    lea rax, [rel str_747]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2543:
    mov rax, [rbp - 64]
    cmp rax, 2
    jne .L2544
    ; L4438: em_texto("rdx\n");
    lea rax, [rel str_748]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2544:
    mov rax, [rbp - 64]
    cmp rax, 3
    jne .L2545
    ; L4440: em_texto("rcx\n");
    lea rax, [rel str_749]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2545:
    mov rax, [rbp - 64]
    cmp rax, 4
    jne .L2546
    ; L4442: em_texto("r8\n");
    lea rax, [rel str_750]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2546:
    ; L4444: em_texto("r9\n");
    lea rax, [rel str_751]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2541:
.L2535:
.L2527:
    ; L4445: p_idx += 1;
    add qword [rbp - 64], 1
    ; L4446: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L2548
    ; L4447: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2547
.L2548:
.L2547:
    jmp .L2524
.L2525:
    ; L4448: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4450: si tt() == 83:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 83
    jne .L2550
    ; L4451: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4452: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    jmp .L2549
.L2550:
.L2549:
    ; L4453: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4454: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L4456: em_texto(".Lret_");
    lea rax, [rel str_752]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4457: em_ent(func_etq);
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4458: em_texto(":\n");
    lea rax, [rel str_753]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4459: si pila_sub > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2552
    ; L4460: em_texto("    add rsp, ");
    lea rax, [rel str_754]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4461: em_ent(pila_sub);
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4462: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2551
.L2552:
.L2551:
    ; L4463: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2554
    ; L4464: em_texto("    pop r15\n");
    lea rax, [rel str_755]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2553
.L2554:
.L2553:
    ; L4465: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2556
    ; L4466: em_texto("    pop r14\n");
    lea rax, [rel str_756]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2555
.L2556:
.L2555:
    ; L4467: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2558
    ; L4468: em_texto("    pop r13\n");
    lea rax, [rel str_757]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2557
.L2558:
.L2557:
    ; L4469: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2560
    ; L4470: em_texto("    pop r12\n");
    lea rax, [rel str_758]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2559
.L2560:
.L2559:
    ; L4471: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2562
    ; L4472: em_texto("    pop rbp\n");
    lea rax, [rel str_759]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2561
.L2562:
.L2561:
    ; L4473: em_texto("    ret\n\n");
    lea rax, [rel str_760]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4474: optimizar_funcion_ir(fn_ini_asm);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_optimizar_funcion_ir
    add rsp, 32
    ; L4475: cur_mod = 0;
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
    ; L4479: si usa_pot_ent == 1:
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2565
    ; L4480: em_texto("rt_mate_potencia_ent:\n    mov rdx, rax\n    mov rax, 1\n    test rcx, rcx\n    js .neg_pe
    lea rax, [rel str_761]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2564
.L2565:
.L2564:
    ; L4481: si usa_pot == 1:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2567
    ; L4482: em_texto("rt_mate_potencia:\n    sub rsp, 40\n    xor ecx, ecx\n    xorpd xmm2, xmm2\n    ucomisd xm
    lea rax, [rel str_762]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2566
.L2567:
.L2566:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    ; L4485: si (usa_mem & 9) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2570
    ; L4486: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2572
    ; L4487: em_texto("extern VirtualAlloc\nrt_mem_pide:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    s
    lea rax, [rel str_763]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2571
.L2572:
    ; L4489: em_texto("rt_mem_pide:\n    push rdi\n    push rsi\n    mov rsi, rax\n    xor edi, edi\n    mov edx,
    lea rax, [rel str_764]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2571:
    jmp .L2569
.L2570:
.L2569:
    ; L4490: si (usa_mem & 20) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2574
    ; L4491: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2576
    ; L4492: em_texto("extern VirtualFree\nrt_mem_suelta:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    
    lea rax, [rel str_765]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2575
.L2576:
    ; L4494: em_texto("rt_mem_suelta:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov ea
    lea rax, [rel str_766]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2575:
    jmp .L2573
.L2574:
.L2573:
    ; L4495: si (usa_mem & 1) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2578
    ; L4496: em_texto("rt_mem_creaarena:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_ca\n    add r
    lea rax, [rel str_767]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2577
.L2578:
.L2577:
    ; L4497: si (usa_mem & 2) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2580
    ; L4498: em_texto("rt_mem_damebytes:\n    test rax, rax\n    jz .fin_db\n    mov rdx, [rax]\n    mov r8, [rax
    lea rax, [rel str_768]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2579
.L2580:
.L2579:
    ; L4499: si (usa_mem & 4) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2582
    ; L4500: em_texto("rt_mem_terminaarena:\n    test rax, rax\n    jz .fin_ta\n    mov rcx, [rax + 8]\n    jmp r
    lea rax, [rel str_769]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2581
.L2582:
.L2581:
    ; L4501: si (usa_mem & 8) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2584
    ; L4502: em_texto("rt_mem_damebloque:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_dq\n    add 
    lea rax, [rel str_770]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2583
.L2584:
.L2583:
    ; L4503: si (usa_mem & 16) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2586
    ; L4504: em_texto("rt_mem_adiosbloque:\n    test rax, rax\n    jz .fin_ab\n    sub rax, 16\n    mov rcx, [rax
    lea rax, [rel str_771]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2585
.L2586:
.L2585:
    ; L4505: si (usa_mem & 24) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2588
    ; L4506: em_texto("section .bss\n    alignb 8\n    rt_libres: resq 8\n    rt_trozo_pos: resq 1\n    rt_trozo_
    lea rax, [rel str_772]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2587
.L2588:
.L2587:
    ; L4507: si (usa_mem & 32) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2590
    ; L4508: em_texto("rt_mem_copialoya:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov
    lea rax, [rel str_773]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2589
.L2590:
.L2589:
    ; L4509: si (usa_mem & 64) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2592
    ; L4510: em_texto("rt_mem_llenaloya:\n    push rdi\n    mov rdi, rax\n    mov rax, rcx\n    mov rcx, rdx\n   
    lea rax, [rel str_774]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2591
.L2592:
.L2591:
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
    ; L4513: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2595
    ; L4514: variable usa_win_out: ent64 = 0;
    mov r12, 0
    ; L4515: variable usa_win_in: ent64 = 0;
    mov r13, 0
    ; L4516: si usa_esc == 1 || usa_esc_ent == 1 || usa_esc_nat == 1 || usa_esc_real == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2598
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2598:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2599
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2599:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2600
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2600:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2597
    ; L4517: usa_win_out = 1;
    mov rax, 1
    mov r12, rax
    ; L4518: em_texto("extern SetConsoleOutputCP\n");
    lea rax, [rel str_775]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2596
.L2597:
.L2596:
    ; L4519: si usa_llin == 1 || usa_lcar == 1 || usa_lent == 1 || usa_lreal == 1 || usa_tecla == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2603
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2603:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2604
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2604:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2605
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2605:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2606
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2606:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2602
    ; L4520: usa_win_in = 1;
    mov rax, 1
    mov r13, rax
    ; L4521: em_texto("extern SetConsoleCP\n");
    lea rax, [rel str_776]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2601
.L2602:
.L2601:
    ; L4522: em_texto("global mainCRTStartup\nmainCRTStartup:\n    sub rsp, 40\n");
    lea rax, [rel str_777]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4523: si usa_win_out == 1:
    cmp r12, 1
    jne .L2608
    ; L4524: em_texto("    mov ecx, 65001\n    call SetConsoleOutputCP\n");
    lea rax, [rel str_778]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2607
.L2608:
.L2607:
    ; L4525: si usa_win_in == 1:
    cmp r13, 1
    jne .L2610
    ; L4526: em_texto("    mov ecx, 65001\n    call SetConsoleCP\n");
    lea rax, [rel str_779]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2609
.L2610:
.L2609:
    ; L4527: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2612
    ; L4528: em_texto("    call rt_init_args_win\n");
    lea rax, [rel str_780]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2611
.L2612:
.L2611:
    ; L4529: em_texto("    call hu_principal\n    mov ecx, eax\n    call ExitProcess\n\n");
    lea rax, [rel str_781]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2594
.L2595:
    ; L4531: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2614
    ; L4532: em_texto("global _start\n_start:\n    mov rax, [rsp]\n    mov [rel rt_argc], rax\n    lea rax, [rsp 
    lea rax, [rel str_782]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4533: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2616
    ; L4534: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_783]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2615
.L2616:
.L2615:
    ; L4535: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_784]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2613
.L2614:
    ; L4537: em_texto("global _start\n_start:\n    call hu_principal\n");
    lea rax, [rel str_785]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4538: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2618
    ; L4539: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_786]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2617
.L2618:
.L2617:
    ; L4540: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_787]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2613:
.L2594:
    ; L4542: emitir_runtime_mate();
    sub rsp, 32
    call hu_emitir_runtime_mate
    add rsp, 32
    ; L4543: emitir_runtime_memoria();
    sub rsp, 32
    call hu_emitir_runtime_memoria
    add rsp, 32
    ; L4545: si usa_esc == 1 || usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2621
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2621:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2620
    ; L4546: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2623
    ; L4547: em_texto("rt_consola_escribir:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n 
    lea rax, [rel str_788]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2622
.L2623:
    ; L4549: em_texto("rt_consola_escribir:\n    xor rdx, rdx\n.ll:\n    cmp byte [rdi + rdx], 0\n    je .el\n   
    lea rax, [rel str_789]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2622:
    jmp .L2619
.L2620:
.L2619:
    ; L4551: si usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2625
    ; L4552: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2627
    ; L4553: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rax, [rel str_790]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2626
.L2627:
    ; L4555: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rax, [rel str_791]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2626:
    jmp .L2624
.L2625:
.L2624:
    ; L4557: si usa_esc_nat == 1:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2629
    ; L4558: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2631
    ; L4559: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rax, [rel str_792]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2630
.L2631:
    ; L4561: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rax, [rel str_793]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2630:
    jmp .L2628
.L2629:
.L2628:
    ; L4563: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2633
    ; L4564: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2635
    ; L4565: em_texto("rt_init_args_win:\n    push rbx\n    push r12\n    sub rsp, 40\n    call GetCommandLineA\n
    lea rax, [rel str_794]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4566: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rax, [rel str_795]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2634
.L2635:
    ; L4568: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rax, [rel str_796]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2634:
    jmp .L2632
.L2633:
.L2632:
    ; L4570: si usa_arch_leelo == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2637
    ; L4571: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2639
    ; L4572: em_texto("rt_arch_leelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n    cal
    lea rax, [rel str_797]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2638
.L2639:
    ; L4574: em_texto("rt_arch_leelo:\n    push rbx\n    mov rax, 2\n    xor rsi, rsi\n    xor rdx, rdx\n    sysc
    lea rax, [rel str_798]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2638:
    jmp .L2636
.L2637:
.L2636:
    ; L4576: si usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2641
    ; L4577: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2643
    ; L4578: em_texto("rt_arch_escribelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n   
    lea rax, [rel str_799]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2642
.L2643:
    ; L4580: em_texto("rt_arch_escribelo:\n    push rbx\n    push r12\n    mov r12, rsi\n    mov rax, 2\n    mov 
    lea rax, [rel str_800]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2642:
    jmp .L2640
.L2641:
.L2640:
    ; L4582: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2645
    ; L4583: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2647
    ; L4584: em_texto("extern GetFileType\nextern PeekNamedPipe\nextern GetNumberOfConsoleInputEvents\nextern Rea
    lea rax, [rel str_801]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2646
.L2647:
    ; L4586: em_texto("rt_consola_tecla:\n    cmp qword [rel rt_tty_estado], 0\n    jne .listo_tl\n    call rt_tt
    lea rax, [rel str_802]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2646:
    jmp .L2644
.L2645:
.L2644:
    ; L4588: si usa_dormir == 1:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2649
    ; L4589: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2651
    ; L4590: em_texto("extern Sleep\nrt_sis_dormir_ms:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub
    lea rax, [rel str_803]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2650
.L2651:
    ; L4592: em_texto("rt_sis_dormir_ms:\n    test rdi, rdi\n    jle .fin_dl\n    mov rax, rdi\n    xor rdx, rdx
    lea rax, [rel str_804]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2650:
    jmp .L2648
.L2649:
.L2648:
    ; L4594: si usa_quees == 1:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2653
    ; L4595: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2655
    ; L4596: em_texto("extern GetEnvironmentVariableA\nrt_sis_quees:\n    push rbp\n    mov rbp, rsp\n    push rb
    lea rax, [rel str_805]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2654
.L2655:
    ; L4598: em_texto("rt_sis_quees:\n    mov rax, [rel rt_argc]\n    mov rsi, [rel rt_argv]\n    lea rsi, [rsi +
    lea rax, [rel str_806]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2654:
    jmp .L2652
.L2653:
.L2652:
    ; L4600: si usa_term == 1:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2657
    ; L4601: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2659
    ; L4602: em_texto("rt_sis_terminalo:\n    and rsp, -16\n    sub rsp, 32\n    call ExitProcess\n\n");
    lea rax, [rel str_807]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2658
.L2659:
    ; L4604: em_texto("rt_sis_terminalo:\n");
    lea rax, [rel str_808]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4605: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2661
    ; L4606: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_809]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2660
.L2661:
.L2660:
    ; L4607: em_texto("    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_810]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2658:
    jmp .L2656
.L2657:
.L2656:
    ; L4609: si usa_esc_real == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2663
    ; L4610: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2665
    ; L4611: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rax, [rel str_811]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2664
.L2665:
    ; L4613: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rax, [rel str_812]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2664:
    jmp .L2662
.L2663:
.L2662:
    ; L4615: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2667
    ; L4616: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2669
    ; L4617: em_texto("rt_consola_leer_linea:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rax, [rel str_813]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2668
.L2669:
    ; L4620: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2671
    ; L4621: em_texto("rt_consola_leer_linea:\n    call rt_tty_restaurar\n    jmp rt_consola_leer_linea_i\n\nrt_c
    lea rax, [rel str_814]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2670
.L2671:
    ; L4623: em_texto("rt_consola_leer_linea:\n");
    lea rax, [rel str_815]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2670:
    ; L4624: em_texto("    push rbx\n    push r12\n    sub rsp, 16\n    mov rbx, [rel rt_pos_in]\n    cmp rbx, 76
    lea rax, [rel str_816]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2668:
    jmp .L2666
.L2667:
.L2666:
    ; L4626: si usa_lcar == 1:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2673
    ; L4627: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2675
    ; L4628: em_texto("rt_consola_leer_carac:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rax, [rel str_817]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2674
.L2675:
    ; L4630: em_texto("rt_consola_leer_carac:\n");
    lea rax, [rel str_818]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4631: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2677
    ; L4632: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_819]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2676
.L2677:
.L2676:
    ; L4633: em_texto("    sub rsp, 16\n    xor rax, rax\n    xor rdi, rdi\n    mov rsi, rsp\n    mov rdx, 1\n   
    lea rax, [rel str_820]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2674:
    jmp .L2672
.L2673:
.L2672:
    ; L4635: si usa_lent == 1:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2679
    ; L4636: em_texto("rt_consola_leer_ent:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n 
    lea rax, [rel str_821]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2678
.L2679:
.L2678:
    ; L4637: si usa_lreal == 1:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2681
    ; L4638: em_texto("rt_consola_leer_real:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n
    lea rax, [rel str_822]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2680
.L2681:
.L2680:
    ; L4640: si usa_esc_real == 1 || usa_lreal == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2684
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2684:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2683
    ; L4641: em_texto("\nsection .rodata\n    align 16\n    rt_f_neg_mask: dq 0x8000000000000000, 0\n    rt_f_1e6
    lea rax, [rel str_823]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2682
.L2683:
.L2682:
    ; L4643: si num_cte > 0:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2686
    ; L4644: em_texto("\nsection .rodata\n    align 8\n");
    lea rax, [rel str_824]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4645: variable c: ent64 = 0;
    mov r14, 0
    ; L4646: mientras c < num_cte:
.L2687:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2688
    ; L4647: em_texto("    flt_");
    lea rax, [rel str_825]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4648: em_ent(c);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4649: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2690
    ; L4650: em_texto(": dd ");
    lea rax, [rel str_826]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2689
.L2690:
    ; L4652: em_texto(": dq ");
    lea rax, [rel str_827]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2689:
    ; L4653: si cte_len[c] > 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2692
    ; L4654: em_rango(cte_ini[c], cte_len[c]);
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
    jmp .L2691
.L2692:
    ; L4656: em_ent(cte_val[c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4657: em_texto(".0");
    lea rax, [rel str_828]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2691:
    ; L4658: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2694
    ; L4659: em_texto(", 0");
    lea rax, [rel str_829]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2693
.L2694:
.L2693:
    ; L4660: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L4661: c += 1;
    add r14, 1
    jmp .L2687
.L2688:
    jmp .L2685
.L2686:
.L2685:
    ; L4663: si num_cad > 0:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2696
    ; L4664: em_texto("\nsection .rodata\n");
    lea rax, [rel str_830]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4665: variable i: ent64 = 0;
    mov r15, 0
    ; L4666: mientras i < num_cad:
.L2697:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2698
    ; L4667: em_texto("    str_");
    lea rax, [rel str_831]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4668: em_ent(i);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4669: em_texto(": db ");
    lea rax, [rel str_832]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4670: variable j: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4671: variable ini: ent64 = cad_ini[i];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L4672: variable len: ent64 = cad_len[i];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L4673: mientras j < len:
.L2699:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2700
    ; L4674: variable b: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L4675: si b == '\\' && (j + 1) < len:
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2703
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2703:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2702
    ; L4676: j += 1;
    add qword [rbp - 8], 1
    ; L4677: variable esc: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    ; L4678: si esc == 'n':
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2705
    ; L4679: em_ent(10);
    mov rax, 10
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2704
.L2705:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2706
    ; L4681: em_ent(9);
    mov rax, 9
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2704
.L2706:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2707
    ; L4683: em_ent(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2704
.L2707:
    ; L4685: em_ent(ent64(esc));
    movzx eax, byte [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2704:
    jmp .L2701
.L2702:
    ; L4687: em_ent(ent64(b));
    movzx eax, byte [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2701:
    ; L4688: em_texto(", ");
    lea rax, [rel str_833]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4689: j += 1;
    add qword [rbp - 8], 1
    jmp .L2699
.L2700:
    ; L4690: em_texto("0\n");
    lea rax, [rel str_834]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4691: i += 1;
    add r15, 1
    jmp .L2697
.L2698:
    jmp .L2695
.L2696:
.L2695:
    ; L4693: variable hay_data: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4694: variable hay_bss: ent64 = usa_sis_args + usa_arch_leelo + usa_arch_esc + usa_llin;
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
    ; L4695: variable g: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4696: mientras g < num_glob:
.L2708:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2709
    ; L4697: si glob_usada[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2711
    ; L4698: si glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2714
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2714:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2713
    ; L4699: hay_data = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2712
.L2713:
    ; L4701: hay_bss += 1;
    add qword [rbp - 56], 1
.L2712:
    jmp .L2710
.L2711:
.L2710:
    ; L4702: g += 1;
    add qword [rbp - 64], 1
    jmp .L2708
.L2709:
    ; L4704: si hay_data == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2716
    ; L4705: em_texto("\nsection .data\n");
    lea rax, [rel str_835]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4706: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4707: mientras g < num_glob:
.L2717:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2718
    ; L4708: si glob_usada[g] == 1 && glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2721
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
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
    jz .L2722
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2722:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2720
    ; L4709: em_texto("    ");
    lea rax, [rel str_836]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4710: em_nombre_glob(g);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L4711: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2724
    ; L4712: em_texto(": dd ");
    lea rax, [rel str_837]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2723
.L2724:
    ; L4714: em_texto(": dq ");
    lea rax, [rel str_838]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2723:
    ; L4715: si es_flotante(glob_tipo[g]) == 0:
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
    jne .L2726
    ; L4716: em_ent(glob_val[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2725
.L2726:
    ; L4718: si glob_fneg[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2728
    ; L4719: em_texto("-");
    lea rax, [rel str_839]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2727
.L2728:
.L2727:
    ; L4720: variable ft: ent64 = glob_ftok[g];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4721: si ft == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2730
    ; L4722: em_texto("0.0");
    lea rax, [rel str_840]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2729
.L2730:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2731
    ; L4724: em_rango(tok_ini[ft], tok_len[ft]);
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
    jmp .L2729
.L2731:
    ; L4726: em_ent(tok_val[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4727: em_texto(".0");
    lea rax, [rel str_841]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2729:
.L2725:
    ; L4728: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2733
    ; L4729: em_texto(", 0");
    lea rax, [rel str_842]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2732
.L2733:
.L2732:
    ; L4730: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2719
.L2720:
.L2719:
    ; L4731: g += 1;
    add qword [rbp - 64], 1
    jmp .L2717
.L2718:
    jmp .L2715
.L2716:
.L2715:
    ; L4733: si hay_bss > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2735
    ; L4734: em_texto("\nsection .bss\n");
    lea rax, [rel str_843]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4735: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2737
    ; L4736: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2739
    ; L4737: em_texto("    rt_argc: resq 1\n    rt_argv: resq 64\n    rt_cmd_buf: resb 4096\n    rt_arg_vacio: re
    lea rax, [rel str_844]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2738
.L2739:
    ; L4739: em_texto("    rt_argc: resq 1\n    rt_argv: resq 1\n    rt_arg_vacio: resb 1\n");
    lea rax, [rel str_845]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2738:
    jmp .L2736
.L2737:
.L2736:
    ; L4740: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2741
    ; L4741: em_texto("    rt_buf_in: resb 8192\n    rt_pos_in: resq 1\n");
    lea rax, [rel str_846]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2740
.L2741:
.L2740:
    ; L4742: si usa_arch_leelo == 1 || usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2744
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2744:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2743
    ; L4743: em_texto("    rt_buf_arch: resb 524288\n    rt_arch_io: resd 1\n");
    lea rax, [rel str_847]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2742
.L2743:
.L2742:
    ; L4744: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4745: mientras g < num_glob:
.L2745:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2746
    ; L4746: si glob_usada[g] == 1 && (glob_es_arr[g] == 1 || glob_tipo[g] >= 100):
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
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2750
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2750:
    test rax, rax
    setne al
    movzx rax, al
.L2749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2748
    ; L4747: em_texto("    alignb 8\n    ");
    lea rax, [rel str_848]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4748: em_nombre_glob(g);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_nombre_glob
    add rsp, 32
    ; L4749: em_texto(": resb ");
    lea rax, [rel str_849]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4750: em_ent(glob_bytes[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4751: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2747
.L2748:
.L2747:
    ; L4752: g += 1;
    add qword [rbp - 64], 1
    jmp .L2745
.L2746:
    jmp .L2734
.L2735:
.L2734:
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
    ; L4756: variable i: ent64 = 0;
    mov r12, 0
    ; L4757: mientras i < num_func:
.L2752:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2753
    ; L4758: si func_exp[i] == 1 || (func_mod[i] == 0 && rango_igual_cstr(func_ini[i], func_len[i], "principal"))
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2756
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2757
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
    lea rax, [rel str_850]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2757:
    test rax, rax
    setne al
    movzx rax, al
.L2756:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2758
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2758:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2755
    ; L4759: func_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2754
.L2755:
.L2754:
    ; L4760: i += 1;
    add r12, 1
    jmp .L2752
.L2753:
    ; L4762: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2760
    ; L4763: i = 0;
    mov rax, 0
    mov r12, rax
    ; L4764: mientras i < num_glob:
.L2761:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2762
    ; L4765: glob_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4766: i += 1;
    add r12, 1
    jmp .L2761
.L2762:
    ; L4767: retornar;
    jmp .Lret_2751
.L2760:
    ; L4770: variable cambio: ent64 = 1;
    mov r13, 1
    ; L4771: mientras cambio == 1:
.L2763:
    cmp r13, 1
    jne .L2764
    ; L4772: cambio = 0;
    mov rax, 0
    mov r13, rax
    ; L4773: variable fi: ent64 = 0;
    mov r14, 0
    ; L4774: mientras fi < num_func:
.L2765:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2766
    ; L4775: si func_usada[fi] == 1 && func_ext[fi] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2769
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2769:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2768
    ; L4776: cur_mod = func_mod[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_mod]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4777: variable p: ent64 = func_tok_ini[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4778: variable fin_p: ent64 = func_tok_fin[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4779: mientras p < fin_p:
.L2770:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2771
    ; L4780: si tok_tipo[p] == 3:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2773
    ; L4781: si (p + 2) < fin_p && tok_tipo[p + 1] == 59 && tok_tipo[p + 2] == 3:
    mov rax, r15
    add rax, 2
    cmp rax, [rbp - 8]
    setl al
    movzx rax, al
    test rax, rax
    jz .L2776
    mov rax, r15
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2776:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2777
    mov rax, r15
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2775
    ; L4782: variable um: ent64 = buscar_umod(tok_ini[p], tok_len[p]);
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
    call hu_buscar_umod
    add rsp, 32
    mov [rbp - 16], rax
    ; L4783: si um != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2779
    ; L4784: variable fm: ent64 = buscar_func_en_mod(um, tok_ini[p + 2], tok_len[p + 2]);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, r15
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_buscar_func_en_mod
    add rsp, 32
    mov [rbp - 24], rax
    ; L4785: si fm != -1 && func_usada[fm] == 0:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2782
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2782:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2781
    ; L4786: func_usada[fm] = 1;
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4787: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2780
.L2781:
.L2780:
    jmp .L2778
.L2779:
.L2778:
    jmp .L2774
.L2775:
.L2774:
    ; L4788: variable fj: ent64 = buscar_func(tok_ini[p], tok_len[p]);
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
    mov [rbp - 32], rax
    ; L4789: si fj != -1 && func_usada[fj] == 0:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2785
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2785:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2784
    ; L4790: func_usada[fj] = 1;
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4791: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2783
.L2784:
.L2783:
    ; L4792: si p > 0 && tok_tipo[p - 1] == 59 && tok_tipo[p + 1] == 52:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2788
    mov rax, r15
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2788:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2789
    mov rax, r15
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2789:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2787
    ; L4793: variable mk: ent64 = 0;
    mov rax, 0
    mov [rbp - 40], rax
    ; L4794: mientras mk < num_func:
.L2790:
    mov rax, [rbp - 40]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2791
    ; L4795: si func_rec_est[mk] >= 0 && func_usada[mk] == 0 && rangos_iguales(func_ini[mk], func_len[mk], tok_in
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2794
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2794:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2795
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
.L2795:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2793
    ; L4796: func_usada[mk] = 1;
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4797: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2792
.L2793:
.L2792:
    ; L4798: mk += 1;
    add qword [rbp - 40], 1
    jmp .L2790
.L2791:
    jmp .L2786
.L2787:
.L2786:
    ; L4799: variable gi: ent64 = buscar_global(tok_ini[p], tok_len[p]);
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
    mov [rbp - 48], rax
    ; L4800: si gi != -1 && glob_usada[gi] == 0:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2798
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2798:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2797
    ; L4801: glob_usada[gi] = 1;
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4802: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2796
.L2797:
.L2796:
    jmp .L2772
.L2773:
.L2772:
    ; L4803: p += 1;
    add r15, 1
    jmp .L2770
.L2771:
    jmp .L2767
.L2768:
.L2767:
    ; L4804: fi += 1;
    add r14, 1
    jmp .L2765
.L2766:
    jmp .L2763
.L2764:
    ; L4805: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
.Lret_2751:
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
    mov r12, rcx
    ; L4811: copia[0] = pos_asm;
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_asm]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4812: copia[1] = num_cad;
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4813: copia[2] = cont_etq;
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4814: copia[3] = usa_esc;
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4815: copia[4] = usa_esc_ent;
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4816: copia[5] = usa_sis_args;
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4817: copia[6] = usa_arch_leelo;
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4818: copia[7] = usa_arch_esc;
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4819: copia[8] = usa_tecla;
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4820: copia[9] = usa_dormir;
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4821: copia[10] = usa_quees;
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4822: copia[11] = usa_term;
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4823: copia[12] = usa_esc_real;
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4824: copia[13] = usa_lent;
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4825: copia[14] = usa_lreal;
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4826: copia[15] = usa_llin;
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4827: copia[16] = usa_lcar;
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4828: copia[17] = num_cte;
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4829: copia[18] = usa_esc_nat;
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4830: copia[19] = usa_pot;
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4831: copia[20] = usa_pot_ent;
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4832: copia[21] = usa_mem;
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4833: parse_funcion(f_idx);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    ; L4834: pos_asm = copia[0];
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_pos_asm], rax
    ; L4835: num_cad = copia[1];
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    ; L4836: cont_etq = copia[2];
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    ; L4837: usa_esc = copia[3];
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    ; L4838: usa_esc_ent = copia[4];
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    ; L4839: usa_sis_args = copia[5];
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    ; L4840: usa_arch_leelo = copia[6];
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4841: usa_arch_esc = copia[7];
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    ; L4842: usa_tecla = copia[8];
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    ; L4843: usa_dormir = copia[9];
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    ; L4844: usa_quees = copia[10];
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    ; L4845: usa_term = copia[11];
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    ; L4846: usa_esc_real = copia[12];
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    ; L4847: usa_lent = copia[13];
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    ; L4848: usa_lreal = copia[14];
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    ; L4849: usa_llin = copia[15];
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    ; L4850: usa_lcar = copia[16];
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    ; L4851: num_cte = copia[17];
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    ; L4852: usa_esc_nat = copia[18];
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    ; L4853: usa_pot = copia[19];
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    ; L4854: usa_pot_ent = copia[20];
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    ; L4855: usa_mem = copia[21];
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
    ; L4859: variable r: ent64 = tipo_de_token(tk);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    ; L4860: si r == -1 || tk == 32:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2803
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2803:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2802
    ; L4861: retornar 0;
    mov rax, 0
    jmp .Lret_2800
.L2802:
    ; L4862: retornar r;
    mov rax, r13
.Lret_2800:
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
    sub rsp, 320
    ; L4865: pos_asm = 0;
    mov rax, 0
    mov qword [rel glob_pos_asm], rax
    ; L4866: idx_tok = 0;
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    ; L4867: num_cad = 0;
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    ; L4868: num_glob = 0;
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    ; L4869: num_cglob = 0;
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    ; L4870: num_func = 0;
    mov rax, 0
    mov qword [rel glob_num_func], rax
    ; L4871: num_est = 0;
    mov rax, 0
    mov qword [rel glob_num_est], rax
    ; L4872: num_cam = 0;
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    ; L4873: cont_etq = 1;
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    ; L4874: usa_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    ; L4875: usa_esc_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    ; L4876: usa_sis_args = 0;
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    ; L4877: usa_arch_leelo = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4878: usa_arch_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    ; L4879: usa_tecla = 0;
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    ; L4880: usa_dormir = 0;
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    ; L4881: usa_quees = 0;
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    ; L4882: usa_term = 0;
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    ; L4883: usa_esc_real = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    ; L4884: usa_lent = 0;
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    ; L4885: usa_lreal = 0;
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    ; L4886: usa_llin = 0;
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    ; L4887: usa_lcar = 0;
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    ; L4888: num_cte = 0;
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    ; L4889: usa_esc_nat = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    ; L4890: usa_pot = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    ; L4891: usa_pot_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    ; L4892: usa_mem = 0;
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    ; L4893: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4894: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L4895: fun_tipo = 0;
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    ; L4896: cod_mods = 0;
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    ; L4897: prof_bucle = 0;
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    ; L4898: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L4899: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L4901: em_texto("; Generado por Xochiquetzal v0.6 (optimizador en .hu)\nbits 64\ndefault rel\n\n");
    lea rax, [rel str_851]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4902: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2806
    ; L4903: em_texto("extern GetStdHandle\nextern WriteFile\nextern ReadFile\nextern GetCommandLineA\nextern Cre
    lea rax, [rel str_852]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2805
.L2806:
.L2805:
    ; L4904: em_texto("section .text\n");
    lea rax, [rel str_853]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4907: variable prox_exp: ent64 = 0;
    mov r12, 0
    ; L4908: mientras tt() != 0:
.L2807:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    je .L2808
    ; L4909: si tt() == 48:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 48
    jne .L2810
    ; L4910: cur_mod = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cur_mod], rax
    ; L4911: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L4912: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L4913: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2809
.L2810:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 49
    jne .L2811
    ; L4915: cur_mod = 0;
    mov rax, 0
    mov qword [rel glob_cur_mod], rax
    ; L4916: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    ; L4917: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L4918: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2809
.L2811:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 10
    jne .L2812
    ; L4920: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4921: esperar(60);
    mov rax, 60
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4922: si rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "tenoch"):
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
    lea rax, [rel str_854]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2814
    ; L4923: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4924: si tt() == 59:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L2816
    ; L4925: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4926: variable mb: ent64 = bit_modulo(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L4927: si mb == 0:
    cmp r13, 0
    jne .L2818
    ; L4928: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rax, [rel str_855]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2817
.L2818:
.L2817:
    ; L4929: si (cod_mods / mb) % 2 == 0:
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
    jne .L2820
    ; L4930: cod_mods += mb;
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2819
.L2820:
.L2819:
    ; L4931: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2815
.L2816:
    ; L4933: cod_mods = 63;
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2815:
    jmp .L2813
.L2814:
    ; L4935: mientras tt() != 61 && tt() != 0:
.L2821:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 61
    setne al
    movzx rax, al
    test rax, rax
    jz .L2823
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2823:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2822
    ; L4936: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2821
.L2822:
.L2813:
    ; L4937: esperar(61);
    mov rax, 61
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4938: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2809
.L2812:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 15
    jne .L2824
    ; L4940: prox_pub = 1;
    mov rax, 1
    mov qword [rel glob_prox_pub], rax
    ; L4941: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2809
.L2824:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 16
    jne .L2825
    ; L4943: prox_exp = 1;
    mov rax, 1
    mov r12, rax
    ; L4944: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2809
.L2825:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 47
    jne .L2826
    ; L4946: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4947: variable e_modo: ent64 = 0;
    mov r14, 0
    ; L4948: si tt() == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "fija"):
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2829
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
    lea rax, [rel str_856]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2829:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2828
    ; L4949: e_modo = 1;
    mov rax, 1
    mov r14, rax
    ; L4950: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2827
.L2828:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2831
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
    lea rax, [rel str_857]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2831:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2830
    ; L4952: e_modo = 2;
    mov rax, 2
    mov r14, rax
    ; L4953: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2827
.L2830:
.L2827:
    ; L4954: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4955: variable e_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4956: variable e_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4957: si buscar_estructura(e_ini, e_len) != -1:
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
    je .L2833
    ; L4958: error_tok("estructura declarada dos veces");
    lea rax, [rel str_858]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2832
.L2833:
.L2832:
    ; L4959: si num_est >= 128:
    mov rax, [rel glob_num_est]
    cmp rax, 128
    jl .L2835
    ; L4960: error_tok("demasiadas estructuras");
    lea rax, [rel str_859]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2834
.L2835:
.L2834:
    ; L4961: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4962: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4963: esperar(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4964: variable c_ini: ent64 = num_cam;
    mov rax, [rel glob_num_cam]
    mov [rbp - 16], rax
    ; L4965: variable c_num: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4966: mientras tt() != 2 && tt() != 0:
.L2836:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2838
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2838:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2837
    ; L4967: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4968: variable fn_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L4969: variable fn_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L4970: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4971: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4972: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4973: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2840
    ; L4974: error_tok("arreglos dentro de estructuras aún no están soportados");
    lea rax, [rel str_860]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2839
.L2840:
.L2839:
    ; L4975: si num_cam >= 1024:
    mov rax, [rel glob_num_cam]
    cmp rax, 1024
    jl .L2842
    ; L4976: error_tok("demasiados campos de estructura");
    lea rax, [rel str_861]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2841
.L2842:
.L2841:
    ; L4977: cam_ini[num_cam] = fn_ini;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4978: cam_len[num_cam] = fn_len;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4979: cam_tipo[num_cam] = tp_tipo;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4980: cam_apunta[num_cam] = tp_apunta;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4981: cam_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4982: num_cam += 1;
    add qword [rel glob_num_cam], 1
    ; L4983: c_num += 1;
    add qword [rbp - 24], 1
    ; L4984: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2836
.L2837:
    ; L4985: esperar(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4986: variable max_al: ent64 = 1;
    mov rax, 1
    mov [rbp - 48], rax
    ; L4987: variable off_cur: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4988: si e_modo == 2:
    cmp r14, 2
    jne .L2844
    ; L4989: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4990: mientras ci < c_num:
.L2845:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 24]
    jge .L2846
    ; L4991: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 64]
    mov [rbp - 72], rax
    ; L4992: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 72]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4993: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    ; L4994: ci += 1;
    add qword [rbp - 64], 1
    jmp .L2845
.L2846:
    jmp .L2843
.L2844:
    cmp r14, 1
    jne .L2847
    ; L4996: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4997: mientras ci < c_num:
.L2848:
    mov rax, [rbp - 80]
    cmp rax, [rbp - 24]
    jge .L2849
    ; L4998: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L4999: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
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
    ; L5000: si al_c > max_al:
    mov rax, [rbp - 96]
    cmp rax, [rbp - 48]
    jle .L2851
    ; L5001: max_al = al_c;
    mov rax, [rbp - 96]
    mov qword [rbp - 48], rax
    jmp .L2850
.L2851:
.L2850:
    ; L5002: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 56]
    add rax, [rbp - 96]
    sub rax, 1
    mov rcx, [rbp - 96]
    cqo
    idiv rcx
    imul rax, [rbp - 96]
    mov qword [rbp - 56], rax
    ; L5003: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 88]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5004: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    ; L5005: ci += 1;
    add qword [rbp - 80], 1
    jmp .L2848
.L2849:
    ; L5006: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
    jmp .L2843
.L2847:
    ; L5008: variable p_al: ent64 = 8;
    mov rax, 8
    mov [rbp - 104], rax
    ; L5009: mientras p_al >= 1:
.L2852:
    mov rax, [rbp - 104]
    cmp rax, 1
    jl .L2853
    ; L5010: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 112], rax
    ; L5011: mientras ci < c_num:
.L2854:
    mov rax, [rbp - 112]
    cmp rax, [rbp - 24]
    jge .L2855
    ; L5012: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 112]
    mov [rbp - 120], rax
    ; L5013: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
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
    ; L5014: si (p_al == 8 && al_c >= 8) || al_c == p_al:
    mov rax, [rbp - 104]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2858
    mov rax, [rbp - 128]
    cmp rax, 8
    setge al
    movzx rax, al
.L2858:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2859
    mov rax, [rbp - 128]
    cmp rax, [rbp - 104]
    sete al
    movzx rax, al
.L2859:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2857
    ; L5015: si al_c > max_al:
    mov rax, [rbp - 128]
    cmp rax, [rbp - 48]
    jle .L2861
    ; L5016: max_al = al_c;
    mov rax, [rbp - 128]
    mov qword [rbp - 48], rax
    jmp .L2860
.L2861:
.L2860:
    ; L5017: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 56]
    add rax, [rbp - 128]
    sub rax, 1
    mov rcx, [rbp - 128]
    cqo
    idiv rcx
    imul rax, [rbp - 128]
    mov qword [rbp - 56], rax
    ; L5018: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5019: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    jmp .L2856
.L2857:
.L2856:
    ; L5020: ci += 1;
    add qword [rbp - 112], 1
    jmp .L2854
.L2855:
    ; L5021: p_al /= 2;
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 104]
    cqo
    idiv rcx
    mov qword [rbp - 104], rax
    jmp .L2852
.L2853:
    ; L5022: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
.L2843:
    ; L5023: si off_cur == 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2863
    ; L5024: off_cur = 1;
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2862
.L2863:
.L2862:
    ; L5025: est_ini[num_est] = e_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5026: est_len[num_est] = e_len;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5027: est_tam[num_est] = off_cur;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5028: est_alin[num_est] = max_al;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5029: est_cam_ini[num_est] = c_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5030: est_cam_num[num_est] = c_num;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5031: num_est += 1;
    add qword [rel glob_num_est], 1
    ; L5032: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2809
.L2826:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 14
    jne .L2864
    ; L5034: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5035: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5036: variable g_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 136], rax
    ; L5037: variable g_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L5038: si buscar_global(g_ini, g_len) != -1:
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
    je .L2866
    ; L5039: error_tok("global declarada dos veces");
    lea rax, [rel str_862]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2865
.L2866:
.L2865:
    ; L5040: si num_glob >= 512:
    mov rax, [rel glob_num_glob]
    cmp rax, 512
    jl .L2868
    ; L5041: error_tok("demasiadas globales");
    lea rax, [rel str_863]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2867
.L2868:
.L2867:
    ; L5042: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5043: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5044: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L5045: glob_ini[num_glob] = g_ini;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 136]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5046: glob_len[num_glob] = g_len;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 144]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5047: glob_es_arr[num_glob] = tp_es_arr;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5048: glob_bytes[num_glob] = tp_count * tam_tipo(tp_tipo);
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
    ; L5049: glob_tipo[num_glob] = tp_tipo;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5050: glob_apunta[num_glob] = tp_apunta;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5051: glob_usada[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5052: variable gv: ent64 = 0;
    mov rax, 0
    mov [rbp - 152], rax
    ; L5053: glob_ftok[num_glob] = -1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5054: glob_fneg[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5055: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L2870
    ; L5056: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2872
    ; L5057: error_tok("los arreglos aún no aceptan valor inicial");
    lea rax, [rel str_864]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2871
.L2872:
.L2871:
    ; L5058: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5059: variable sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 160], rax
    ; L5060: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L5061: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2874
    ; L5062: sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 160], rax
    ; L5063: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    ; L5064: glob_fneg[num_glob] = 1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5065: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2873
.L2874:
.L2873:
    ; L5066: si es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2876
    ; L5067: si tt() != 4 && tt() != 7:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2879
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 7
    setne al
    movzx rax, al
.L2879:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2878
    ; L5068: error_tok("el valor inicial de una global real debe ser un número");
    lea rax, [rel str_865]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2877
.L2878:
.L2877:
    ; L5069: glob_ftok[num_glob] = idx_tok;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2875
.L2876:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2881
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2881:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2880
    ; L5071: gv = tok_val[idx_tok] * sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 160]
    mov qword [rbp - 152], rax
    ; L5072: si cabe_literal(tp_tipo, gv) == 0:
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
    jne .L2883
    ; L5073: error_no_cabe(gv, tp_tipo);
    mov rax, [rbp - 152]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2882
.L2883:
.L2882:
    jmp .L2875
.L2880:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2884
    ; L5075: gv = 1;
    mov rax, 1
    mov qword [rbp - 152], rax
    jmp .L2875
.L2884:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2886
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 27
    setne al
    movzx rax, al
.L2886:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2885
    ; L5077: error_tok("el valor inicial de una global debe ser una constante entera");
    lea rax, [rel str_866]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2875
.L2885:
.L2875:
    ; L5078: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2869
.L2870:
.L2869:
    ; L5079: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5080: glob_val[num_glob] = gv;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 152]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5081: glob_mod[num_glob] = cur_mod;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_glob_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5082: num_glob += 1;
    add qword [rel glob_num_glob], 1
    ; L5083: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5084: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2809
.L2864:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    jne .L2887
    ; L5086: variable f_tok_ini: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov [rbp - 168], rax
    ; L5087: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5088: variable rec_est: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 176], rax
    ; L5089: variable np: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L5090: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L2889
    ; L5091: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5092: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5093: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5094: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5095: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L5096: si tp_tipo != 0 || tp_apunta < 100:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2892
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2892:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2891
    ; L5097: error_tok("el receptor de un método debe ser puntero a una estructura (ejemplo: puntero Vector2D)")
    lea rax, [rel str_867]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2890
.L2891:
.L2890:
    ; L5098: rec_est = tp_apunta - 100;
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 176], rax
    ; L5099: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5100: func_ptipo[num_func * 12] = 0;
    mov rax, [rel glob_num_func]
    imul rax, 12
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5101: np = 1;
    mov rax, 1
    mov qword [rbp - 184], rax
    jmp .L2888
.L2889:
.L2888:
    ; L5102: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5103: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 192], rax
    ; L5104: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 200], rax
    ; L5105: si rec_est == -1 && buscar_func(f_ini, f_len) != -1:
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2895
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
.L2895:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2894
    ; L5106: error_tok("función declarada dos veces");
    lea rax, [rel str_868]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2893
.L2894:
.L2893:
    ; L5107: si rec_est >= 0 && buscar_metodo(rec_est, f_ini, f_len) != -1:
    mov rax, [rbp - 176]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2898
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
.L2898:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2897
    ; L5108: error_tok("método declarado dos veces en la estructura");
    lea rax, [rel str_869]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2896
.L2897:
.L2896:
    ; L5109: si num_func >= 512:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2900
    ; L5110: error_tok("demasiadas funciones");
    lea rax, [rel str_870]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2899
.L2900:
.L2899:
    ; L5111: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5112: si tt() != 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    je .L2902
    ; L5113: error_tok("falta '('");
    lea rax, [rel str_871]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2901
.L2902:
.L2901:
    ; L5114: mientras tt() != 53 && tt() != 0 && tt() != 1:
.L2903:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2905
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2905:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2906
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
.L2906:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2904
    ; L5115: si tt() == 50:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L2908
    ; L5116: si np < 12:
    mov rax, [rbp - 184]
    cmp rax, 12
    jge .L2910
    ; L5117: func_ptipo[num_func * 12 + np] = tipo_de_firma(tok_tipo[idx_tok + 1]);
    mov rax, [rel glob_num_func]
    imul rax, 12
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
    jmp .L2909
.L2910:
.L2909:
    ; L5118: np += 1;
    add qword [rbp - 184], 1
    jmp .L2907
.L2908:
.L2907:
    ; L5119: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2903
.L2904:
    ; L5120: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5121: si tt() == 53 && tok_tipo[idx_tok + 1] == 83:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L2913
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2913:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2912
    ; L5122: variable rt: ent64 = tipo_de_firma(tok_tipo[idx_tok + 2]);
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
    ; L5123: si es_flotante(rt) == 1 && rec_est == -1 && rango_igual_cstr(f_ini, f_len, "principal"):
    mov rax, [rbp - 208]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2916
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2916:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2917
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    lea rax, [rel str_872]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2917:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2915
    ; L5124: error_tok("'principal' debe retornar un entero (ejemplo: funcion principal() -> ent64:)");
    lea rax, [rel str_873]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2914
.L2915:
.L2914:
    ; L5125: func_rtipo[num_func] = rt;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 208]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2911
.L2912:
.L2911:
    ; L5126: si np > 12:
    mov rax, [rbp - 184]
    cmp rax, 12
    jle .L2919
    ; L5127: error_prev("máximo 12 parámetros en", f_ini, f_len);
    lea rax, [rel str_874]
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
    jmp .L2918
.L2919:
.L2918:
    ; L5128: func_npar[num_func] = np;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 184]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5129: func_rec_est[num_func] = rec_est;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 176]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5131: mientras tt() != 1 && tt() != 0:
.L2920:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2922
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2922:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2921
    ; L5132: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2920
.L2921:
    ; L5133: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2924
    ; L5134: variable prof: ent64 = 1;
    mov rax, 1
    mov [rbp - 216], rax
    ; L5135: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5136: mientras prof > 0 && tt() != 0:
.L2925:
    mov rax, [rbp - 216]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2927
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2927:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2926
    ; L5137: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2929
    ; L5138: prof += 1;
    add qword [rbp - 216], 1
    jmp .L2928
.L2929:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L2930
    ; L5140: prof -= 1;
    sub qword [rbp - 216], 1
    jmp .L2928
.L2930:
.L2928:
    ; L5141: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2925
.L2926:
    jmp .L2923
.L2924:
.L2923:
    ; L5142: func_ini[num_func] = f_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 192]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5143: func_len[num_func] = f_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 200]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5144: func_tok_ini[num_func] = f_tok_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5145: func_tok_fin[num_func] = idx_tok;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5146: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5147: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5148: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5149: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5150: func_ext[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5151: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5152: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5153: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2809
.L2887:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 17
    jne .L2931
    ; L5155: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5156: si tt() != 11:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    je .L2933
    ; L5157: error_tok("se esperaba 'funcion' después de 'externa'");
    lea rax, [rel str_875]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2932
.L2933:
.L2932:
    ; L5158: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5159: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5160: variable ef_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 224], rax
    ; L5161: variable ef_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 232], rax
    ; L5162: si buscar_func(ef_ini, ef_len) != -1:
    mov rax, [rbp - 224]
    push rax
    mov rax, [rbp - 232]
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
    je .L2935
    ; L5163: error_tok("función declarada dos veces");
    lea rax, [rel str_876]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2934
.L2935:
.L2934:
    ; L5164: si num_func >= 512:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2937
    ; L5165: error_tok("demasiadas funciones");
    lea rax, [rel str_877]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2936
.L2937:
.L2936:
    ; L5166: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5167: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5168: variable enp: ent64 = 0;
    mov rax, 0
    mov [rbp - 240], rax
    ; L5169: mientras tt() != 53 && tt() != 0:
.L2938:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2940
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2940:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2939
    ; L5170: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5171: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5172: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5173: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L5174: si enp < 12:
    mov rax, [rbp - 240]
    cmp rax, 12
    jge .L2942
    ; L5175: variable eft: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 248], rax
    ; L5176: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2945
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2945:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2944
    ; L5177: eft = 0;
    mov rax, 0
    mov qword [rbp - 248], rax
    jmp .L2943
.L2944:
.L2943:
    ; L5178: func_ptipo[num_func * 12 + enp] = eft;
    mov rax, [rel glob_num_func]
    imul rax, 12
    add rax, [rbp - 240]
    push rax
    mov rax, [rbp - 248]
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2941
.L2942:
.L2941:
    ; L5179: enp += 1;
    add qword [rbp - 240], 1
    ; L5180: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L2947
    ; L5181: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2946
.L2947:
.L2946:
    jmp .L2938
.L2939:
    ; L5182: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5183: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5184: si tt() == 83:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 83
    jne .L2949
    ; L5185: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5186: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L5187: variable ert: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 256], rax
    ; L5188: si tp_es_arr == 1 || tp_tipo == 0:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2952
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2952:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2951
    ; L5189: ert = 0;
    mov rax, 0
    mov qword [rbp - 256], rax
    jmp .L2950
.L2951:
.L2950:
    ; L5190: func_rtipo[num_func] = ert;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 256]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2948
.L2949:
.L2948:
    ; L5191: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5192: si enp > 12:
    mov rax, [rbp - 240]
    cmp rax, 12
    jle .L2954
    ; L5193: error_prev("máximo 12 parámetros en", ef_ini, ef_len);
    lea rax, [rel str_878]
    push rax
    mov rax, [rbp - 224]
    push rax
    mov rax, [rbp - 232]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_prev
    add rsp, 32
    jmp .L2953
.L2954:
.L2953:
    ; L5194: func_ini[num_func] = ef_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 224]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5195: func_len[num_func] = ef_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 232]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5196: func_tok_ini[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5197: func_tok_fin[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5198: func_npar[num_func] = enp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 240]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5199: func_rec_est[num_func] = -1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5200: func_ext[num_func] = 1;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_ext]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5201: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5202: func_pub[num_func] = prox_pub;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_prox_pub]
    pop rdx
    lea rcx, [rel glob_func_pub]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5203: func_mod[num_func] = cur_mod;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_cur_mod]
    pop rdx
    lea rcx, [rel glob_func_mod]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5204: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5205: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L5206: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    ; L5207: prox_pub = 0;
    mov rax, 0
    mov qword [rel glob_prox_pub], rax
    jmp .L2809
.L2931:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L2955
    ; L5209: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5210: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L5211: variable cg_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 264], rax
    ; L5212: variable cg_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 272], rax
    ; L5213: si buscar_global(cg_ini, cg_len) != -1 || buscar_cglob(cg_ini, cg_len) != -1:
    mov rax, [rbp - 264]
    push rax
    mov rax, [rbp - 272]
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
    jnz .L2958
    mov rax, [rbp - 264]
    push rax
    mov rax, [rbp - 272]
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
.L2958:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2957
    ; L5214: error_tok("constante declarada dos veces");
    lea rax, [rel str_879]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2956
.L2957:
.L2956:
    ; L5215: si num_cglob >= 256:
    mov rax, [rel glob_num_cglob]
    cmp rax, 256
    jl .L2960
    ; L5216: error_tok("demasiadas constantes globales");
    lea rax, [rel str_880]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2959
.L2960:
.L2959:
    ; L5217: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5218: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5219: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L5220: si tp_es_arr == 1 || tp_tipo >= 100 || es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2963
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L2963:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2964
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2964:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2962
    ; L5221: error_tok("una constante global debe ser de tipo entero, carac o logico");
    lea rax, [rel str_881]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2961
.L2962:
.L2961:
    ; L5222: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5223: variable cg_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 280], rax
    ; L5224: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2966
    ; L5225: cg_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 280], rax
    ; L5226: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2965
.L2966:
.L2965:
    ; L5227: variable cg_val: ent64 = 0;
    mov rax, 0
    mov [rbp - 288], rax
    ; L5228: si tt() == 4 || tt() == 6:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2969
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2969:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2968
    ; L5229: cg_val = tok_val[idx_tok] * cg_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 280]
    mov qword [rbp - 288], rax
    jmp .L2967
.L2968:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2970
    ; L5231: cg_val = 1;
    mov rax, 1
    mov qword [rbp - 288], rax
    jmp .L2967
.L2970:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    jne .L2971
    ; L5233: cg_val = 0;
    mov rax, 0
    mov qword [rbp - 288], rax
    jmp .L2967
.L2971:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2973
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
.L2973:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2972
    ; L5235: cg_val = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])] * cg_sig;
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
    imul rax, [rbp - 280]
    mov qword [rbp - 288], rax
    jmp .L2967
.L2972:
    ; L5237: error_tok("el valor de una constante global debe ser una constante entera");
    lea rax, [rel str_882]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2967:
    ; L5238: si cabe_literal(tp_tipo, cg_val) == 0:
    mov rax, [rel glob_tp_tipo]
    push rax
    mov rax, [rbp - 288]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cabe_literal
    add rsp, 32
    cmp rax, 0
    jne .L2975
    ; L5239: error_no_cabe(cg_val, tp_tipo);
    mov rax, [rbp - 288]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2974
.L2975:
.L2974:
    ; L5240: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L5241: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L5242: cglob_ini[num_cglob] = cg_ini;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 264]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5243: cglob_len[num_cglob] = cg_len;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 272]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5244: cglob_val[num_cglob] = cg_val;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 288]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5245: cglob_tipo[num_cglob] = tp_tipo;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L5246: num_cglob += 1;
    add qword [rel glob_num_cglob], 1
    ; L5247: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2809
.L2955:
    ; L5249: si tt() == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2978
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
.L2978:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2977
    ; L5250: error_tok("aún no está implementado en Xochiquetzal:");
    lea rax, [rel str_883]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2976
.L2977:
.L2976:
    ; L5251: error_tok("error de sintaxis");
    lea rax, [rel str_884]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2809:
    jmp .L2807
.L2808:
    ; L5253: variable hay_principal: ent64 = 0;
    mov rax, 0
    mov [rbp - 296], rax
    ; L5254: variable h: ent64 = 0;
    mov rax, 0
    mov [rbp - 304], rax
    ; L5255: mientras h < num_func:
.L2979:
    mov rax, [rbp - 304]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2980
    ; L5256: si rango_igual_cstr(func_ini[h], func_len[h], "principal"):
    mov rax, [rbp - 304]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 304]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    lea rax, [rel str_885]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2982
    ; L5257: hay_principal = 1;
    mov rax, 1
    mov qword [rbp - 296], rax
    jmp .L2981
.L2982:
.L2981:
    ; L5258: h += 1;
    add qword [rbp - 304], 1
    jmp .L2979
.L2980:
    ; L5259: si hay_principal == 0:
    mov rax, [rbp - 296]
    cmp rax, 0
    jne .L2984
    ; L5260: error_prev("falta la función 'principal' (ejemplo: funcion principal() -> ent64:)", 0, 0);
    lea rax, [rel str_886]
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
    jmp .L2983
.L2984:
.L2983:
    ; L5263: ejecutar_purga();
    sub rsp, 32
    call hu_ejecutar_purga
    add rsp, 32
    ; L5266: variable fi: ent64 = 0;
    mov rax, 0
    mov [rbp - 312], rax
    ; L5267: mientras fi < num_func:
.L2985:
    mov rax, [rbp - 312]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2986
    ; L5268: si func_usada[fi] == 0 && func_ext[fi] == 0:
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2989
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2989:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2988
    ; L5269: revisar_funcion(fi);
    mov rax, [rbp - 312]
    mov rcx, rax
    sub rsp, 32
    call hu_revisar_funcion
    add rsp, 32
    jmp .L2987
.L2988:
.L2987:
    ; L5270: fi += 1;
    add qword [rbp - 312], 1
    jmp .L2985
.L2986:
    ; L5273: fi = 0;
    mov rax, 0
    mov qword [rbp - 312], rax
    ; L5274: mientras fi < num_func:
.L2990:
    mov rax, [rbp - 312]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2991
    ; L5275: si func_usada[fi] == 1:
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2993
    ; L5276: si func_ext[fi] == 1:
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_ext]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2995
    ; L5277: em_texto("extern ");
    lea rax, [rel str_887]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L5278: em_rango(func_ini[fi], func_len[fi]);
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    push rax
    mov rax, [rbp - 312]
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L5279: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2994
.L2995:
    ; L5281: parse_funcion(fi);
    mov rax, [rbp - 312]
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
.L2994:
    jmp .L2992
.L2993:
.L2992:
    ; L5282: fi += 1;
    add qword [rbp - 312], 1
    jmp .L2990
.L2991:
    ; L5284: emitir_runtime_y_datos();
    sub rsp, 32
    call hu_emitir_runtime_y_datos
    add rsp, 32
    ; L5285: buf_asm[pos_asm] = '\0';
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    add rsp, 320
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
    ; L5291: variable nargs: ent64 = sistema.queargumentos();
    sub rsp, 32
    call rt_sis_queargumentos
    add rsp, 32
    mov r12, rax
    ; L5292: si nargs < 3:
    cmp r12, 3
    jge .L2998
    ; L5293: consola.escribir("Xochiquetzal v0.6 (.hu)\nUso: xochiquetzal <entrada.hu> <salida.asm> [windows-x64]
    lea rax, [rel str_888]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L5294: retornar 1;
    mov rax, 1
    jmp .Lret_2996
.L2998:
    ; L5296: variable ruta_in: texto = sistema.cualargumento(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r13, rax
    ; L5297: variable ruta_out: texto = sistema.cualargumento(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r14, rax
    ; L5298: destino_win = 0;
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    ; L5299: opt_activo = 1;
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    ; L5300: ver_ir = 0;
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    ; L5302: variable ai: ent64 = 3;
    mov r15, 3
    ; L5303: mientras ai < nargs:
.L2999:
    cmp r15, r12
    jge .L3000
    ; L5304: variable arg: texto = sistema.cualargumento(ai);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov [rbp - 8], rax
    ; L5305: si texto_igual(arg, "windows-x64"):
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_889]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L3002
    ; L5306: destino_win = 1;
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L3001
.L3002:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_890]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L3003
    ; L5308: opt_activo = 0;
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L3001
.L3003:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_891]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L3004
    ; L5310: ver_ir = 1;
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L3001
.L3004:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_892]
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
    jz .L3005
    ; L5312: consola.escribir("Error: opcion no reconocida: ");
    lea rax, [rel str_893]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L5313: consola.escribir(arg);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L5314: consola.escribir("\n");
    lea rax, [rel str_894]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L5315: retornar 1;
    mov rax, 1
    jmp .Lret_2996
.L3005:
.L3001:
    ; L5316: ai += 1;
    add r15, 1
    jmp .L2999
.L3000:
    ; L5318: ruta_fuente = ruta_in;
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    ; L5319: cargar_fuente_y_modulos(ruta_in);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_cargar_fuente_y_modulos
    add rsp, 32
    ; L5320: compilar_programa();
    sub rsp, 32
    call hu_compilar_programa
    add rsp, 32
    ; L5322: si archivo.escribelo(ruta_out, dir(buf_asm)) != 0:
    mov rax, r14
    push rax
    lea rax, [rel glob_buf_asm]
    mov rdx, rax
    pop rcx
    sub rsp, 32
    call rt_arch_escribelo
    add rsp, 32
    cmp rax, 0
    je .L3007
    ; L5323: consola.escribir("Error: no se pudo escribir salida\n");
    lea rax, [rel str_895]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L5324: retornar 1;
    mov rax, 1
    jmp .Lret_2996
.L3007:
    ; L5326: retornar 0;
    mov rax, 0
.Lret_2996:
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
    str_69: db 101, 108, 32, 99, 195, 179, 100, 105, 103, 111, 32, 102, 117, 101, 110, 116, 101, 32, 116, 111, 116, 97, 108, 32, 115, 117, 112, 101, 114, 97, 32, 50, 32, 77, 66, 0
    str_70: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_71: db 116, 101, 110, 111, 99, 104, 0
    str_72: db 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 109, 195, 179, 100, 117, 108, 111, 0
    str_73: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 109, 195, 179, 100, 117, 108, 111, 115, 32, 105, 109, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_74: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 101, 110, 32, 117, 110, 97, 32, 102, 117, 110, 99, 105, 111, 110, 0
    str_75: db 104, 117, 95, 109, 0
    str_76: db 104, 117, 95, 0
    str_77: db 103, 108, 111, 98, 95, 109, 0
    str_78: db 103, 108, 111, 98, 95, 0
    str_79: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 97, 100, 101, 110, 97, 115, 32, 100, 101, 32, 116, 101, 120, 116, 111, 0
    str_80: db 102, 97, 108, 116, 97, 32, 39, 59, 39, 32, 97, 108, 32, 102, 105, 110, 97, 108, 32, 100, 101, 32, 108, 97, 32, 115, 101, 110, 116, 101, 110, 99, 105, 97, 0
    str_81: db 102, 97, 108, 116, 97, 32, 39, 58, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 98, 108, 111, 113, 117, 101, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 115, 105, 32, 120, 32, 62, 32, 48, 58, 41, 0
    str_82: db 102, 97, 108, 116, 97, 32, 39, 41, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 108, 97, 32, 101, 120, 112, 114, 101, 115, 105, 195, 179, 110, 32, 111, 32, 108, 108, 97, 109, 97, 100, 97, 0
    str_83: db 102, 97, 108, 116, 97, 32, 39, 93, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 195, 173, 110, 100, 105, 99, 101, 32, 111, 32, 116, 97, 109, 97, 195, 177, 111, 32, 100, 101, 32, 97, 114, 114, 101, 103, 108, 111, 0
    str_84: db 102, 97, 108, 116, 97, 32, 39, 123, 39, 32, 112, 97, 114, 97, 32, 97, 98, 114, 105, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_85: db 102, 97, 108, 116, 97, 32, 39, 125, 39, 32, 112, 97, 114, 97, 32, 99, 101, 114, 114, 97, 114, 32, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_86: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 58, 39, 0
    str_87: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_88: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 110, 111, 109, 98, 114, 101, 32, 100, 101, 32, 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 0
    str_89: db 115, 101, 103, 117, 110, 0
    str_90: db 115, 101, 103, 195, 186, 110, 0
    str_91: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 111, 110, 0
    str_92: db 101, 110, 117, 109, 101, 114, 97, 99, 105, 195, 179, 110, 0
    str_93: db 117, 110, 105, 111, 110, 0
    str_94: db 117, 110, 105, 195, 179, 110, 0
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
    str_436: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_437: db 93, 10, 0
    str_438: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_439: db 93, 10, 0
    str_440: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_441: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_442: db 93, 10, 0
    str_443: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_444: db 93, 10, 0
    str_445: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_446: db 91, 114, 99, 120, 93, 10, 0
    str_447: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_448: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_449: db 91, 114, 98, 112, 32, 45, 32, 0
    str_450: db 93, 10, 0
    str_451: db 101, 115, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 59, 32, 117, 115, 97, 32, 97, 91, 105, 93, 32, 111, 32, 100, 105, 114, 40, 97, 41, 32, 112, 97, 114, 97, 32, 115, 117, 32, 100, 105, 114, 101, 99, 99, 105, 111, 110, 58, 0
    str_452: db 91, 114, 101, 108, 32, 0
    str_453: db 93, 10, 0
    str_454: db 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 0
    str_455: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_456: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_457: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 40, 100, 101, 99, 108, 195, 161, 114, 97, 108, 111, 32, 99, 111, 110, 32, 39, 118, 97, 114, 105, 97, 98, 108, 101, 39, 32, 111, 32, 39, 103, 108, 111, 98, 97, 108, 39, 41, 0
    str_458: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_459: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_460: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_461: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_462: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 0
    str_463: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 0
    str_464: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_465: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_466: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 0
    str_467: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 57, 10, 0
    str_468: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_469: db 114, 99, 120, 0
    str_470: db 114, 100, 120, 0
    str_471: db 114, 56, 0
    str_472: db 114, 57, 0
    str_473: db 114, 100, 105, 0
    str_474: db 114, 115, 105, 0
    str_475: db 114, 100, 120, 0
    str_476: db 114, 99, 120, 0
    str_477: db 114, 56, 0
    str_478: db 114, 57, 0
    str_479: db 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_480: db 93, 10, 0
    str_481: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 10, 0
    str_482: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 0
    str_483: db 93, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_484: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_485: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_486: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_487: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_488: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_489: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_490: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_491: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_492: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_493: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 0
    str_494: db 109, 195, 169, 116, 111, 100, 111, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_495: db 110, 195, 186, 109, 101, 114, 111, 32, 100, 101, 32, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 32, 105, 110, 99, 111, 114, 114, 101, 99, 116, 111, 32, 101, 110, 0
    str_496: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_497: db 32, 32, 32, 32, 109, 111, 118, 100, 32, 101, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_498: db 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 0
    str_499: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_500: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 0
    str_501: db 95, 95, 0
    str_502: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_503: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_504: db 93, 10, 0
    str_505: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 0
    str_506: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_507: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_508: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_509: db 93, 10, 0
    str_510: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_511: db 114, 97, 120, 0
    str_512: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_513: db 114, 97, 120, 0
    str_514: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_515: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_516: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_517: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_518: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_519: db 91, 114, 99, 120, 93, 10, 0
    str_520: db 91, 114, 99, 120, 93, 10, 0
    str_521: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_522: db 44, 32, 0
    str_523: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_524: db 44, 32, 0
    str_525: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_526: db 44, 32, 0
    str_527: db 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 76, 0
    str_528: db 32, 32, 32, 32, 106, 0
    str_529: db 32, 46, 76, 0
    str_530: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_531: db 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_532: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_533: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_534: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 117, 110, 32, 98, 108, 111, 113, 117, 101, 32, 99, 111, 110, 32, 115, 97, 110, 103, 114, 195, 173, 97, 32, 100, 101, 32, 101, 115, 112, 97, 99, 105, 111, 115, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 97, 108, 95, 115, 97, 108, 105, 114, 58, 39, 0
    str_535: db 39, 97, 108, 95, 115, 97, 108, 105, 114, 39, 32, 115, 105, 110, 32, 116, 101, 114, 109, 105, 110, 97, 114, 0
    str_536: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 100, 101, 99, 108, 97, 114, 97, 110, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 32, 110, 105, 32, 99, 105, 99, 108, 111, 115, 32, 39, 112, 97, 114, 97, 39, 0
    str_537: db 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 115, 97, 108, 105, 114, 32, 100, 101, 108, 32, 98, 108, 111, 113, 117, 101, 0
    str_538: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_539: db 117, 110, 32, 97, 108, 95, 115, 97, 108, 105, 114, 32, 110, 111, 32, 112, 117, 101, 100, 101, 32, 105, 114, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 111, 116, 114, 111, 0
    str_540: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_541: db 46, 76, 0
    str_542: db 58, 10, 0
    str_543: db 46, 76, 0
    str_544: db 58, 10, 0
    str_545: db 46, 76, 0
    str_546: db 58, 10, 0
    str_547: db 32, 46, 76, 0
    str_548: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_549: db 32, 32, 32, 32, 106, 109, 112, 0
    str_550: db 32, 32, 32, 32, 99, 109, 112, 32, 0
    str_551: db 44, 32, 0
    str_552: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_553: db 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 0
    str_554: db 91, 114, 98, 112, 32, 45, 32, 0
    str_555: db 93, 0
    str_556: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_557: db 44, 32, 114, 97, 120, 10, 0
    str_558: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_559: db 93, 44, 32, 114, 97, 120, 10, 0
    str_560: db 101, 110, 0
    str_561: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 101, 110, 39, 0
    str_562: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 46, 46, 39, 32, 111, 32, 39, 46, 46, 61, 39, 0
    str_563: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_564: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 0
    str_565: db 32, 32, 32, 32, 106, 97, 0
    str_566: db 32, 32, 32, 32, 106, 103, 0
    str_567: db 32, 32, 32, 32, 106, 97, 101, 0
    str_568: db 32, 32, 32, 32, 106, 103, 101, 0
    str_569: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 105, 99, 108, 111, 115, 32, 97, 110, 105, 100, 97, 100, 111, 115, 0
    str_570: db 32, 32, 32, 32, 106, 97, 101, 0
    str_571: db 32, 32, 32, 32, 106, 103, 101, 0
    str_572: db 32, 32, 32, 32, 106, 109, 112, 0
    str_573: db 32, 32, 32, 32, 106, 98, 0
    str_574: db 32, 32, 32, 32, 106, 108, 0
    str_575: db 32, 32, 32, 32, 105, 110, 99, 32, 0
    str_576: db 32, 32, 32, 32, 105, 110, 99, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_577: db 93, 10, 0
    str_578: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 110, 101, 99, 101, 115, 105, 116, 97, 32, 115, 117, 32, 118, 97, 108, 111, 114, 0
    str_579: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 117, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_580: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_581: db 44, 32, 0
    str_582: db 32, 32, 32, 32, 109, 111, 118, 115, 115, 32, 0
    str_583: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 0
    str_584: db 91, 114, 98, 112, 32, 45, 32, 0
    str_585: db 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_586: db 101, 108, 32, 116, 105, 112, 111, 32, 100, 101, 108, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 110, 111, 32, 99, 111, 105, 110, 99, 105, 100, 101, 32, 99, 111, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_587: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_588: db 93, 44, 32, 48, 10, 0
    str_589: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 99, 120, 32, 43, 32, 0
    str_590: db 93, 44, 32, 48, 10, 0
    str_591: db 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 0
    str_592: db 32, 43, 32, 0
    str_593: db 93, 44, 32, 48, 10, 0
    str_594: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_595: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 118, 97, 108, 111, 114, 101, 115, 32, 101, 110, 32, 105, 110, 105, 99, 105, 97, 108, 105, 122, 97, 100, 111, 114, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_596: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_597: db 93, 10, 0
    str_598: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 93, 10, 0
    str_599: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_600: db 93, 10, 0
    str_601: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_602: db 110, 111, 32, 101, 115, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_603: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_604: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_605: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_606: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_607: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_608: db 93, 10, 0
    str_609: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 0
    str_610: db 93, 10, 0
    str_611: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_612: db 114, 97, 120, 0
    str_613: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 99, 120, 10, 0
    str_614: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_615: db 114, 97, 120, 0
    str_616: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 0
    str_617: db 99, 97, 109, 112, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 101, 110, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_618: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_619: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_620: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_621: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_622: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_623: db 114, 100, 120, 0
    str_624: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_625: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 0
    str_626: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_627: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 0
    str_628: db 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 0
    str_629: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 114, 97, 120, 10, 0
    str_630: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 0
    str_631: db 114, 100, 120, 0
    str_632: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 0
    str_633: db 91, 114, 99, 120, 93, 10, 0
    str_634: db 32, 32, 32, 32, 97, 100, 100, 0
    str_635: db 32, 32, 32, 32, 115, 117, 98, 0
    str_636: db 32, 32, 32, 32, 109, 117, 108, 0
    str_637: db 32, 32, 32, 32, 100, 105, 118, 0
    str_638: db 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_639: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 56, 10, 0
    str_640: db 99, 108, 10, 0
    str_641: db 114, 99, 120, 10, 0
    str_642: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 0
    str_643: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_644: db 101, 115, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 121, 32, 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 99, 97, 109, 98, 105, 97, 114, 58, 0
    str_645: db 105, 100, 101, 110, 116, 105, 102, 105, 99, 97, 100, 111, 114, 32, 110, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 0
    str_646: db 110, 111, 32, 115, 101, 32, 112, 117, 101, 100, 101, 32, 97, 115, 105, 103, 110, 97, 114, 32, 97, 32, 117, 110, 32, 97, 114, 114, 101, 103, 108, 111, 32, 99, 111, 109, 112, 108, 101, 116, 111, 58, 0
    str_647: db 108, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 115, 111, 108, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 39, 61, 39, 0
    str_648: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_649: db 32, 32, 32, 32, 97, 100, 100, 32, 0
    str_650: db 32, 32, 32, 32, 115, 117, 98, 32, 0
    str_651: db 32, 32, 32, 32, 97, 110, 100, 32, 0
    str_652: db 32, 32, 32, 32, 111, 114, 32, 32, 0
    str_653: db 32, 32, 32, 32, 120, 111, 114, 32, 0
    str_654: db 113, 119, 111, 114, 100, 32, 0
    str_655: db 113, 119, 111, 114, 100, 32, 0
    str_656: db 44, 32, 0
    str_657: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_658: db 114, 97, 120, 10, 0
    str_659: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 0
    str_660: db 99, 108, 10, 0
    str_661: db 114, 99, 120, 10, 0
    str_662: db 114, 97, 120, 10, 0
    str_663: db 111, 112, 101, 114, 97, 100, 111, 114, 32, 100, 101, 32, 97, 115, 105, 103, 110, 97, 99, 105, 195, 179, 110, 32, 110, 111, 32, 118, 195, 161, 108, 105, 100, 111, 32, 112, 97, 114, 97, 32, 117, 110, 32, 114, 101, 97, 108, 0
    str_664: db 32, 32, 32, 32, 97, 100, 100, 0
    str_665: db 32, 32, 32, 32, 109, 117, 108, 0
    str_666: db 120, 109, 109, 48, 44, 32, 0
    str_667: db 32, 32, 32, 32, 109, 111, 118, 0
    str_668: db 120, 109, 109, 49, 44, 32, 0
    str_669: db 32, 32, 32, 32, 115, 117, 98, 0
    str_670: db 32, 32, 32, 32, 100, 105, 118, 0
    str_671: db 120, 109, 109, 49, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 97, 112, 115, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 0
    str_672: db 32, 32, 32, 32, 109, 111, 118, 0
    str_673: db 44, 32, 120, 109, 109, 48, 10, 0
    str_674: db 101, 115, 116, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 118, 97, 108, 111, 114, 32, 114, 101, 97, 108, 0
    str_675: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 114, 101, 116, 95, 0
    str_676: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 0
    str_677: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 0
    str_678: db 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_679: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 0
    str_680: db 32, 32, 32, 32, 59, 32, 76, 0
    str_681: db 58, 32, 0
    str_682: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_683: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_684: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_685: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_686: db 32, 32, 32, 32, 106, 109, 112, 0
    str_687: db 32, 32, 32, 32, 106, 109, 112, 0
    str_688: db 59, 0
    str_689: db 32, 32, 32, 32, 59, 0
    str_690: db 46, 76, 0
    str_691: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_692: db 32, 32, 32, 32, 106, 0
    str_693: db 32, 32, 32, 32, 114, 101, 116, 0
    str_694: db 103, 108, 111, 98, 97, 108, 32, 0
    str_695: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_696: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_697: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_698: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_699: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_700: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_701: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_702: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_703: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_704: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_705: db 91, 72, 68, 82, 93, 32, 0
    str_706: db 91, 76, 65, 66, 93, 32, 0
    str_707: db 91, 74, 77, 80, 93, 32, 0
    str_708: db 91, 74, 67, 67, 93, 32, 0
    str_709: db 91, 82, 69, 84, 93, 32, 0
    str_710: db 91, 67, 79, 77, 93, 32, 0
    str_711: db 91, 73, 78, 83, 93, 32, 0
    str_712: db 10, 0
    str_713: db 103, 108, 111, 98, 97, 108, 32, 0
    str_714: db 104, 117, 95, 0
    str_715: db 95, 95, 0
    str_716: db 104, 117, 95, 0
    str_717: db 95, 95, 0
    str_718: db 58, 10, 0
    str_719: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_720: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_721: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_722: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_723: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_724: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_725: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_726: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_727: db 44, 32, 0
    str_728: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_729: db 93, 44, 32, 0
    str_730: db 114, 99, 120, 10, 0
    str_731: db 114, 100, 105, 10, 0
    str_732: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 98, 112, 32, 43, 32, 0
    str_733: db 93, 10, 0
    str_734: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_735: db 44, 32, 114, 97, 120, 10, 0
    str_736: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_737: db 93, 44, 32, 114, 97, 120, 10, 0
    str_738: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_739: db 44, 32, 0
    str_740: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_741: db 93, 44, 32, 0
    str_742: db 114, 99, 120, 10, 0
    str_743: db 114, 100, 120, 10, 0
    str_744: db 114, 56, 10, 0
    str_745: db 114, 57, 10, 0
    str_746: db 114, 100, 105, 10, 0
    str_747: db 114, 115, 105, 10, 0
    str_748: db 114, 100, 120, 10, 0
    str_749: db 114, 99, 120, 10, 0
    str_750: db 114, 56, 10, 0
    str_751: db 114, 57, 10, 0
    str_752: db 46, 76, 114, 101, 116, 95, 0
    str_753: db 58, 10, 0
    str_754: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_755: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_756: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_757: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_758: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_759: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_760: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_761: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_762: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_763: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_764: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_765: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_766: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_767: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_768: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_769: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_770: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_771: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_772: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_773: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_774: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_775: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_776: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_777: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_778: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_779: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_780: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_781: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_782: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_783: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_784: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_785: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_786: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_787: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_788: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_789: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_790: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_791: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_792: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_793: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_794: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_795: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_796: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_797: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_798: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_799: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_800: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_801: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_802: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_803: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_804: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_805: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_806: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_807: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_808: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_809: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_810: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_811: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_812: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_813: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_814: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_815: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_816: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_817: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_818: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_819: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_820: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_821: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_822: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_823: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_824: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_825: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_826: db 58, 32, 100, 100, 32, 0
    str_827: db 58, 32, 100, 113, 32, 0
    str_828: db 46, 48, 0
    str_829: db 44, 32, 48, 0
    str_830: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_831: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_832: db 58, 32, 100, 98, 32, 0
    str_833: db 44, 32, 0
    str_834: db 48, 10, 0
    str_835: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_836: db 32, 32, 32, 32, 0
    str_837: db 58, 32, 100, 100, 32, 0
    str_838: db 58, 32, 100, 113, 32, 0
    str_839: db 45, 0
    str_840: db 48, 46, 48, 0
    str_841: db 46, 48, 0
    str_842: db 44, 32, 48, 0
    str_843: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_844: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_845: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_846: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_847: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_848: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 0
    str_849: db 58, 32, 114, 101, 115, 98, 32, 0
    str_850: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_851: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_852: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_853: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_854: db 116, 101, 110, 111, 99, 104, 0
    str_855: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_856: db 102, 105, 106, 97, 0
    str_857: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_858: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_859: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_860: db 97, 114, 114, 101, 103, 108, 111, 115, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 115, 111, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_861: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_862: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_863: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_864: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_865: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_866: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_867: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_868: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_869: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_870: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_871: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_872: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_873: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_874: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_875: db 115, 101, 32, 101, 115, 112, 101, 114, 97, 98, 97, 32, 39, 102, 117, 110, 99, 105, 111, 110, 39, 32, 100, 101, 115, 112, 117, 195, 169, 115, 32, 100, 101, 32, 39, 101, 120, 116, 101, 114, 110, 97, 39, 0
    str_876: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_877: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_878: db 109, 195, 161, 120, 105, 109, 111, 32, 49, 50, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_879: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_880: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_881: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_882: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_883: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_884: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_885: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_886: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_887: db 101, 120, 116, 101, 114, 110, 32, 0
    str_888: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_889: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_890: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_891: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_892: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_893: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_894: db 10, 0
    str_895: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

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
    glob_cur_mod: dq 0
    glob_prox_pub: dq 0
    glob_pos_fuente_total: dq 0
    glob_umod_ruta_pos: dq 0
    glob_num_umod: dq 0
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
    glob_func_ext: resb 4096
    alignb 8
    glob_func_mod: resb 4096
    alignb 8
    glob_func_pub: resb 4096
    alignb 8
    glob_glob_mod: resb 4096
    alignb 8
    glob_buf_fuente_total: resb 2097152
    alignb 8
    glob_umod_ini: resb 512
    alignb 8
    glob_umod_len: resb 512
    alignb 8
    glob_umod_src_ini: resb 512
    alignb 8
    glob_umod_src_fin: resb 512
    alignb 8
    glob_umod_ruta_ini: resb 512
    alignb 8
    glob_umod_ruta_len: resb 512
    alignb 8
    glob_umod_ruta_buf: resb 16384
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
    glob_func_ptipo: resb 49152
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
