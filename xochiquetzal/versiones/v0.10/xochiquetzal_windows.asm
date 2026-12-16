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
    ; L163: si pos_asm >= 2097150:
    mov rax, [rel glob_pos_asm]
    cmp rax, 2097150
    jl .L3
    ; L164: error_en(0, "el ensamblador generado es demasiado grande", 0, 0);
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
    ; L165: buf_asm[pos_asm] = c;
    mov rax, [rel glob_pos_asm]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_buf_asm]
    add rcx, rdx
    mov [rcx], al
    ; L166: pos_asm += 1;
    add qword [rel glob_pos_asm], 1
    pop r12
    ret

global hu_em_nl
hu_em_nl:
    sub rsp, 8
    ; L169: em_carac('\n');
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
    ; L172: variable i: ent64 = 0;
    mov r13, 0
    ; L173: mientras s[i] != '\0':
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
    ; L174: em_carac(s[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L175: i += 1;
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
    ; L178: variable i: ent64 = 0;
    mov r14, 0
    ; L179: mientras i < len:
.L9:
    cmp r14, r13
    jge .L10
    ; L180: em_carac(fuente_src[ini + i]);
    mov rax, r12
    add rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L181: i += 1;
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
    ; L184: si n < 0:
    cmp r12, 0
    jge .L13
    ; L185: em_carac('-');
    mov rax, 45
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L186: n = -n;
    mov rax, r12
    neg rax
    mov r12, rax
    ; L188: si n < 0:
    cmp r12, 0
    jge .L15
    ; L189: em_texto("9223372036854775808");
    lea rax, [rel str_1]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L190: retornar;
    jmp .Lret_11
.L15:
    jmp .L12
.L13:
.L12:
    ; L191: si n == 0:
    cmp r12, 0
    jne .L17
    ; L192: em_carac('0');
    mov rax, 48
    mov rcx, rax
    sub rsp, 32
    call hu_em_carac
    add rsp, 32
    ; L193: retornar;
    jmp .Lret_11
.L17:
    ; L194: variable dig: carac[24];
    ; L195: variable k: ent64 = 0;
    mov r13, 0
    ; L196: mientras n > 0:
.L18:
    cmp r12, 0
    jle .L19
    ; L197: dig[k] = carac((n % 10) + 48);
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
    ; L198: n /= 10;
    mov rax, 10
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    ; L199: k += 1;
    add r13, 1
    jmp .L18
.L19:
    ; L200: mientras k > 0:
.L20:
    cmp r13, 0
    jle .L21
    ; L201: k -= 1;
    sub r13, 1
    ; L202: em_carac(dig[k]);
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
    ; L205: si r == 12:
    cmp r12, 12
    jne .L24
    ; L206: em_texto("r12");
    lea rax, [rel str_2]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L24:
    cmp r12, 13
    jne .L25
    ; L208: em_texto("r13");
    lea rax, [rel str_3]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L25:
    cmp r12, 14
    jne .L26
    ; L210: em_texto("r14");
    lea rax, [rel str_4]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L23
.L26:
    ; L212: em_texto("r15");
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
    ; L218: variable i: ent64 = 0;
    mov r14, 0
    ; L219: mientras i < len && i < 255:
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
    ; L220: msg_buf[i] = fuente_src[ini + i];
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
    ; L221: i += 1;
    add r14, 1
    jmp .L28
.L29:
    ; L222: msg_buf[i] = '\0';
    mov rax, r14
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L223: consola.escribir(dir(msg_buf));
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
    ; L226: variable i: ent64 = 0;
    mov r13, 0
    ; L227: variable linea: ent64 = 1;
    mov r14, 1
    ; L228: mientras i < pos && fuente_src[i] != '\0':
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
    ; L229: si fuente_src[i] == '\n':
    mov rax, r13
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L36
    ; L230: linea += 1;
    add r14, 1
    jmp .L35
.L36:
.L35:
    ; L231: i += 1;
    add r13, 1
    jmp .L32
.L33:
    ; L232: retornar linea;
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
    ; L235: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L236: consola.escribir(":");
    lea rax, [rel str_6]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L237: consola.escribir_ent(linea_de(pos));
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    ; L238: consola.escribir(": error: ");
    lea rax, [rel str_7]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L239: consola.escribir(msg);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L240: si len > 0:
    cmp r15, 0
    jle .L39
    ; L241: consola.escribir(" '");
    lea rax, [rel str_8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L242: escribir_rango(ini, len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_escribir_rango
    add rsp, 32
    ; L243: consola.escribir("'");
    lea rax, [rel str_9]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L38
.L39:
.L38:
    ; L244: consola.escribir("\n");
    lea rax, [rel str_10]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L245: si pos >= 0 && fuente_src[0] != '\0':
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
    ; L246: variable l_ini: ent64 = pos;
    mov rax, r12
    mov [rbp - 8], rax
    ; L247: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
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
    ; L248: l_ini -= 1;
    sub qword [rbp - 8], 1
    jmp .L43
.L44:
    ; L249: variable l_fin: ent64 = pos;
    mov rax, r12
    mov [rbp - 16], rax
    ; L250: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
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
    ; L251: l_fin += 1;
    add qword [rbp - 16], 1
    jmp .L46
.L47:
    ; L252: si l_fin > l_ini:
    mov rax, [rbp - 16]
    cmp rax, [rbp - 8]
    jle .L51
    ; L253: consola.escribir("  ");
    lea rax, [rel str_11]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L254: escribir_rango(l_ini, l_fin - l_ini);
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
    ; L255: consola.escribir("\n  ");
    lea rax, [rel str_12]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L256: variable k: ent64 = l_ini;
    mov rax, [rbp - 8]
    mov [rbp - 24], rax
    ; L257: mientras k < pos:
.L52:
    mov rax, [rbp - 24]
    cmp rax, r12
    jge .L53
    ; L258: variable ch: ent64 = ent64(fuente_src[k]);
    mov rax, [rbp - 24]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L259: si ch == 9:
    mov rax, [rbp - 32]
    cmp rax, 9
    jne .L55
    ; L260: consola.escribir("\t");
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
    ; L262: consola.escribir(" ");
    lea rax, [rel str_14]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L54
.L56:
.L54:
    ; L263: k += 1;
    add qword [rbp - 24], 1
    jmp .L52
.L53:
    ; L264: consola.escribir("^\n");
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
    ; L265: sistema.terminalo(1);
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
    ; L268: si tok_tipo[idx_tok] == 3:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L60
    ; L269: error_en(tok_ini[idx_tok], msg, tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L270: error_en(tok_ini[idx_tok], msg, 0, 0);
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
    ; L273: variable k: ent64 = idx_tok - 1;
    mov rax, [rel glob_idx_tok]
    sub rax, 1
    mov r15, rax
    ; L274: si k < 0:
    cmp r15, 0
    jge .L63
    ; L275: k = 0;
    mov rax, 0
    mov r15, rax
    jmp .L62
.L63:
.L62:
    ; L276: error_en(tok_ini[k], msg, ini, len);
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
    ; L282: variable i: ent64 = 0;
    mov r13, 0
    ; L283: mientras s[i] != '\0':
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
    ; L284: i += 1;
    add r13, 1
    jmp .L65
.L66:
    ; L285: retornar i;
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
    ; L288: variable i: ent64 = 0;
    mov r14, 0
    ; L289: mientras a[i] != '\0' && b[i] != '\0':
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
    ; L290: si a[i] != b[i]:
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
    ; L291: retornar falso;
    xor rax, rax
    jmp .Lret_67
.L72:
    ; L292: i += 1;
    add r14, 1
    jmp .L68
.L69:
    ; L293: retornar a[i] == b[i];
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
    ; L296: variable i: ent64 = 0;
    mov r15, 0
    ; L297: mientras i < len:
.L74:
    cmp r15, r13
    jge .L75
    ; L298: si b[i] == '\0' || fuente_src[ini + i] != b[i]:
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
    ; L299: retornar falso;
    xor rax, rax
    jmp .Lret_73
.L77:
    ; L300: i += 1;
    add r15, 1
    jmp .L74
.L75:
    ; L301: retornar b[i] == '\0';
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
    ; L304: si l1 != l2:
    cmp r13, r15
    je .L81
    ; L305: retornar falso;
    xor rax, rax
    jmp .Lret_79
.L81:
    ; L306: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L307: mientras i < l1:
.L82:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L83
    ; L308: si fuente_src[i1 + i] != fuente_src[i2 + i]:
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
    ; L309: retornar falso;
    xor rax, rax
    jmp .Lret_79
.L85:
    ; L310: i += 1;
    add qword [rbp - 8], 1
    jmp .L82
.L83:
    ; L311: retornar verdadero;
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
    ; L317: retornar c >= '0' && c <= '9';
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
    ; L320: retornar (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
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
    ; L326: si es_letra(src[i]):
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
    ; L327: retornar 1;
    mov rax, 1
    jmp .Lret_93
.L95:
    ; L328: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L329: si b0 == 195 && (i + 1) < n:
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
    ; L330: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 8], rax
    ; L331: si b1 >= 128 && b1 <= 191 && b1 != 151 && b1 != 183:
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
    ; L332: retornar 2;
    mov rax, 2
    jmp .Lret_93
.L100:
    jmp .L96
.L97:
.L96:
    ; L333: si (b0 == 196 || b0 == 197) && (i + 1) < n:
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
    ; L334: variable b1: ent64 = ent64(src[i + 1]);
    mov rax, r13
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 16], rax
    ; L335: si b1 >= 128 && b1 <= 191:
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
    ; L336: retornar 2;
    mov rax, 2
    jmp .Lret_93
.L109:
    jmp .L104
.L105:
.L104:
    ; L337: retornar 0;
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
    ; L340: variable b0: ent64 = ent64(src[i]);
    mov rax, r13
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov r15, rax
    ; L341: si b0 >= 240 && (i + 3) < n:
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
    ; L342: retornar 4;
    mov rax, 4
    jmp .Lret_111
.L113:
    ; L343: si b0 >= 224 && (i + 2) < n:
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
    ; L344: retornar 3;
    mov rax, 3
    jmp .Lret_111
.L116:
    ; L345: si b0 >= 192 && (i + 1) < n:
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
    ; L346: retornar 2;
    mov rax, 2
    jmp .Lret_111
.L119:
    ; L347: retornar 1;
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
    ; L350: si rango_igual_cstr(ini, len, "codice") || rango_igual_cstr(ini, len, "códice"):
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
    ; L351: retornar 10;
    mov rax, 10
    jmp .Lret_121
.L123:
    ; L352: si rango_igual_cstr(ini, len, "funcion") || rango_igual_cstr(ini, len, "función"):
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
    ; L353: retornar 11;
    mov rax, 11
    jmp .Lret_121
.L126:
    ; L354: si rango_igual_cstr(ini, len, "variable"):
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
    ; L355: retornar 12;
    mov rax, 12
    jmp .Lret_121
.L129:
    ; L356: si rango_igual_cstr(ini, len, "constante"):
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
    ; L357: retornar 13;
    mov rax, 13
    jmp .Lret_121
.L131:
    ; L358: si rango_igual_cstr(ini, len, "global"):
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
    ; L359: retornar 14;
    mov rax, 14
    jmp .Lret_121
.L133:
    ; L360: si rango_igual_cstr(ini, len, "publico") || rango_igual_cstr(ini, len, "público"):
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
    ; L361: retornar 15;
    mov rax, 15
    jmp .Lret_121
.L135:
    ; L362: si rango_igual_cstr(ini, len, "exportar"):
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
    ; L363: retornar 16;
    mov rax, 16
    jmp .Lret_121
.L138:
    ; L364: si rango_igual_cstr(ini, len, "externa"):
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
    ; L365: retornar 17;
    mov rax, 17
    jmp .Lret_121
.L140:
    ; L366: si rango_igual_cstr(ini, len, "si"):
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
    ; L367: retornar 18;
    mov rax, 18
    jmp .Lret_121
.L142:
    ; L368: si rango_igual_cstr(ini, len, "sino_si"):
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
    ; L369: retornar 19;
    mov rax, 19
    jmp .Lret_121
.L144:
    ; L370: si rango_igual_cstr(ini, len, "sino"):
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
    ; L371: retornar 20;
    mov rax, 20
    jmp .Lret_121
.L146:
    ; L372: si rango_igual_cstr(ini, len, "mientras"):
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
    ; L373: retornar 21;
    mov rax, 21
    jmp .Lret_121
.L148:
    ; L374: si rango_igual_cstr(ini, len, "romper"):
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
    ; L375: retornar 22;
    mov rax, 22
    jmp .Lret_121
.L150:
    ; L376: si rango_igual_cstr(ini, len, "continuar"):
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
    ; L377: retornar 23;
    mov rax, 23
    jmp .Lret_121
.L152:
    ; L378: si rango_igual_cstr(ini, len, "retornar"):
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
    ; L379: retornar 24;
    mov rax, 24
    jmp .Lret_121
.L154:
    ; L380: si rango_igual_cstr(ini, len, "verdadero"):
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
    ; L381: retornar 25;
    mov rax, 25
    jmp .Lret_121
.L156:
    ; L382: si rango_igual_cstr(ini, len, "falso"):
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
    ; L383: retornar 26;
    mov rax, 26
    jmp .Lret_121
.L158:
    ; L384: si rango_igual_cstr(ini, len, "nulo"):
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
    ; L385: retornar 27;
    mov rax, 27
    jmp .Lret_121
.L160:
    ; L386: si rango_igual_cstr(ini, len, "ent64"):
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
    ; L387: retornar 28;
    mov rax, 28
    jmp .Lret_121
.L162:
    ; L388: si rango_igual_cstr(ini, len, "nat8"):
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
    ; L389: retornar 29;
    mov rax, 29
    jmp .Lret_121
.L164:
    ; L390: si rango_igual_cstr(ini, len, "carac"):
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
    ; L391: retornar 30;
    mov rax, 30
    jmp .Lret_121
.L166:
    ; L392: si rango_igual_cstr(ini, len, "logico") || rango_igual_cstr(ini, len, "lógico"):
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
    ; L393: retornar 31;
    mov rax, 31
    jmp .Lret_121
.L168:
    ; L394: si rango_igual_cstr(ini, len, "texto"):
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
    ; L395: retornar 32;
    mov rax, 32
    jmp .Lret_121
.L171:
    ; L396: si rango_igual_cstr(ini, len, "puntero"):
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
    ; L397: retornar 33;
    mov rax, 33
    jmp .Lret_121
.L173:
    ; L398: si rango_igual_cstr(ini, len, "dir"):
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
    ; L399: retornar 36;
    mov rax, 36
    jmp .Lret_121
.L175:
    ; L400: si rango_igual_cstr(ini, len, "real64"):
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
    ; L401: retornar 37;
    mov rax, 37
    jmp .Lret_121
.L177:
    ; L402: si rango_igual_cstr(ini, len, "para"):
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
    ; L403: retornar 38;
    mov rax, 38
    jmp .Lret_121
.L179:
    ; L404: si rango_igual_cstr(ini, len, "ent8"):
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
    ; L405: retornar 40;
    mov rax, 40
    jmp .Lret_121
.L181:
    ; L406: si rango_igual_cstr(ini, len, "ent16"):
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
    ; L407: retornar 41;
    mov rax, 41
    jmp .Lret_121
.L183:
    ; L408: si rango_igual_cstr(ini, len, "ent32"):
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
    ; L409: retornar 42;
    mov rax, 42
    jmp .Lret_121
.L185:
    ; L410: si rango_igual_cstr(ini, len, "nat16"):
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
    ; L411: retornar 43;
    mov rax, 43
    jmp .Lret_121
.L187:
    ; L412: si rango_igual_cstr(ini, len, "nat32"):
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
    ; L413: retornar 44;
    mov rax, 44
    jmp .Lret_121
.L189:
    ; L414: si rango_igual_cstr(ini, len, "nat64"):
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
    ; L415: retornar 45;
    mov rax, 45
    jmp .Lret_121
.L191:
    ; L416: si rango_igual_cstr(ini, len, "real32"):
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
    ; L417: retornar 46;
    mov rax, 46
    jmp .Lret_121
.L193:
    ; L418: si rango_igual_cstr(ini, len, "estructura"):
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
    ; L419: retornar 47;
    mov rax, 47
    jmp .Lret_121
.L195:
    ; L420: retornar 3;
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
    ; L423: si num_tok >= 131070:
    mov rax, [rel glob_num_tok]
    cmp rax, 131070
    jl .L198
    ; L424: error_en(ini, "el archivo tiene demasiados símbolos", 0, 0);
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
    ; L425: tok_tipo[num_tok] = tipo;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_tok_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L426: tok_ini[num_tok] = ini;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L427: tok_len[num_tok] = len;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_tok_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L428: tok_val[num_tok] = val;
    mov rax, [rel glob_num_tok]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_tok_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L429: num_tok += 1;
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
    ; L433: variable p: ent64 = i;
    mov rax, r13
    mov r15, rax
    ; L434: si src[p] == '#':
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 35
    pop rcx
    cmp rcx, rax
    jne .L201
    ; L435: si (p + 2) < n && src[p + 1] == '#' && src[p + 2] == '#':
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
    ; L436: p += 3;
    add r15, 3
    ; L437: mientras (p + 2) < n:
.L206:
    mov rax, r15
    add rax, 2
    cmp rax, r14
    jge .L207
    ; L438: si src[p] == '#' && src[p + 1] == '#' && src[p + 2] == '#':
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
    ; L439: retornar p + 3;
    mov rax, r15
    add rax, 3
    jmp .Lret_199
.L209:
    ; L440: p += 1;
    add r15, 1
    jmp .L206
.L207:
    ; L441: error_en(i, "comentario '###' sin cerrar", 0, 0);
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
    ; L442: mientras p < n && src[p] != '\n':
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
    ; L443: p += 1;
    add r15, 1
    jmp .L212
.L213:
    ; L444: retornar p;
    mov rax, r15
    jmp .Lret_199
.L201:
    ; L445: si src[p] == '/' && (p + 1) < n && src[p + 1] == '*':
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
    ; L446: p += 2;
    add r15, 2
    ; L447: mientras (p + 1) < n:
.L219:
    mov rax, r15
    add rax, 1
    cmp rax, r14
    jge .L220
    ; L448: si src[p] == '*' && src[p + 1] == '/':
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
    ; L449: retornar p + 2;
    mov rax, r15
    add rax, 2
    jmp .Lret_199
.L222:
    ; L450: p += 1;
    add r15, 1
    jmp .L219
.L220:
    ; L451: error_en(i, "comentario '/*' sin cerrar", 0, 0);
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
    ; L452: retornar i;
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
    ; L456: variable v: ent64 = ent64(c);
    mov rax, r12
    mov r13, rax
    ; L457: si v >= 48 && v <= 57:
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
    ; L458: retornar v - 48;
    mov rax, r13
    sub rax, 48
    jmp .Lret_224
.L226:
    ; L459: si v >= 65 && v <= 70:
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
    ; L460: retornar v - 55;
    mov rax, r13
    sub rax, 55
    jmp .Lret_224
.L229:
    ; L461: si v >= 97 && v <= 102:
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
    ; L462: retornar v - 87;
    mov rax, r13
    sub rax, 87
    jmp .Lret_224
.L232:
    ; L463: retornar -1;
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
    ; L466: fuente_src = src;
    mov rax, r12
    mov qword [rel glob_fuente_src], rax
    ; L467: variable n: ent64 = longitud_texto(src);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    mov r13, rax
    ; L468: variable i: ent64 = 0;
    mov r14, 0
    ; L469: variable al_inicio: ent64 = 1;
    mov r15, 1
    ; L470: variable tope: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L471: variable agrup: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L472: pila_sangria[0] = 0;
    mov rax, 0
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L473: num_tok = 0;
    mov rax, 0
    mov qword [rel glob_num_tok], rax
    ; L476: si n >= 3 && ent64(src[0]) == 239 && ent64(src[1]) == 187 && ent64(src[2]) == 191:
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
    ; L477: i = 3;
    mov rax, 3
    mov r14, rax
    jmp .L235
.L236:
.L235:
    ; L479: mientras i < n:
.L240:
    cmp r14, r13
    jge .L241
    ; L480: si al_inicio == 1:
    cmp r15, 1
    jne .L243
    ; L481: si agrup > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L245
    ; L482: al_inicio = 0;
    mov rax, 0
    mov r15, rax
    jmp .L244
.L245:
    ; L484: variable esp: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L485: mientras i < n && src[i] == ' ':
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
    ; L486: esp += 1;
    add qword [rbp - 24], 1
    ; L487: i += 1;
    add r14, 1
    jmp .L246
.L247:
    ; L488: si i >= n:
    cmp r14, r13
    jl .L250
    ; L489: romper;
    jmp .L241
.L250:
    ; L490: si src[i] == '\n' || src[i] == 13:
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
    ; L491: i += 1;
    add r14, 1
    ; L492: continuar;
    jmp .L240
.L252:
    ; L493: si src[i] == '\t':
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 9
    pop rcx
    cmp rcx, rax
    jne .L255
    ; L494: error_en(i, "tabulador prohibido en la sangría; usa espacios (ejemplo: 4 espacios)", 0, 0);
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
    ; L495: variable tras: ent64 = saltar_comentario(src, i, n);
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
    ; L496: si tras != i:
    mov rax, [rbp - 32]
    cmp rax, r14
    je .L257
    ; L497: i = tras;
    mov rax, [rbp - 32]
    mov r14, rax
    ; L498: continuar;
    jmp .L240
.L257:
    ; L499: al_inicio = 0;
    mov rax, 0
    mov r15, rax
    ; L500: variable actual: ent64 = pila_sangria[tope];
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_pila_sangria]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L501: si esp > actual:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 40]
    jle .L259
    ; L502: si tope >= 62:
    mov rax, [rbp - 8]
    cmp rax, 62
    jl .L261
    ; L503: error_en(i, "demasiados niveles de sangría", 0, 0);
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
    ; L504: tope += 1;
    add qword [rbp - 8], 1
    ; L505: pila_sangria[tope] = esp;
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_pila_sangria]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L506: agregar_tok(1, i, 0, 0);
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
    ; L508: mientras esp < pila_sangria[tope] && tope > 0:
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
    ; L509: tope -= 1;
    sub qword [rbp - 8], 1
    ; L510: agregar_tok(2, i, 0, 0);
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
    ; L511: si esp != pila_sangria[tope]:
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
    ; L512: error_en(i, "sangría inconsistente; alinea el bloque con el mismo número de espacios", 0, 0);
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
    ; L514: si i >= n:
    cmp r14, r13
    jl .L268
    ; L515: romper;
    jmp .L241
.L268:
    ; L517: variable c: carac = src[i];
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 48], rax
    ; L518: si c == ' ' || c == '\t' || c == 13:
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
    ; L519: i += 1;
    add r14, 1
    ; L520: continuar;
    jmp .L240
.L270:
    ; L521: si c == '\n':
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 10
    pop rcx
    cmp rcx, rax
    jne .L274
    ; L522: i += 1;
    add r14, 1
    ; L523: al_inicio = 1;
    mov rax, 1
    mov r15, rax
    ; L524: continuar;
    jmp .L240
.L274:
    ; L525: variable tras_c: ent64 = saltar_comentario(src, i, n);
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
    ; L526: si tras_c != i:
    mov rax, [rbp - 56]
    cmp rax, r14
    je .L276
    ; L527: i = tras_c;
    mov rax, [rbp - 56]
    mov r14, rax
    ; L528: continuar;
    jmp .L240
.L276:
    ; L530: si c == '"':
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 34
    pop rcx
    cmp rcx, rax
    jne .L278
    ; L531: i += 1;
    add r14, 1
    ; L532: variable c_ini: ent64 = i;
    mov rax, r14
    mov [rbp - 64], rax
    ; L533: mientras i < n && src[i] != '"' && src[i] != '\n':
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
    ; L534: si src[i] == '\\' && (i + 1) < n:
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
    ; L535: i += 2;
    add r14, 2
    ; L536: continuar;
    jmp .L279
.L284:
    ; L537: i += 1;
    add r14, 1
    jmp .L279
.L280:
    ; L538: variable c_len: ent64 = i - c_ini;
    mov rax, r14
    sub rax, [rbp - 64]
    mov [rbp - 72], rax
    ; L539: si i >= n || src[i] != '"':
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
    ; L540: error_en(c_ini, "cadena de texto sin cerrar", 0, 0);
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
    ; L541: i += 1;
    add r14, 1
    ; L542: agregar_tok(5, c_ini, c_len, 0);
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
    ; L543: continuar;
    jmp .L240
.L278:
    ; L545: si c == '\'':
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 39
    pop rcx
    cmp rcx, rax
    jne .L290
    ; L546: i += 1;
    add r14, 1
    ; L547: variable cv: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L548: si i < n:
    cmp r14, r13
    jge .L292
    ; L549: si src[i] == '\\' && (i + 1) < n:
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
    ; L550: i += 1;
    add r14, 1
    ; L551: si src[i] == 'n':
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L297
    ; L552: cv = 10;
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
    ; L554: cv = 9;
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
    ; L556: cv = 0;
    mov rax, 0
    mov qword [rbp - 80], rax
    jmp .L296
.L299:
    ; L558: cv = ent64(src[i]);
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L296:
    jmp .L293
.L294:
    ; L560: cv = ent64(src[i]);
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 80], rax
.L293:
    ; L561: i += 1;
    add r14, 1
    jmp .L291
.L292:
.L291:
    ; L562: si i >= n || src[i] != '\'':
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
    ; L563: error_en(i - 1, "literal de carácter mal formado (ejemplo: 'a' o '\\n')", 0, 0);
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
    ; L564: i += 1;
    add r14, 1
    ; L565: agregar_tok(6, i - 1, 0, cv);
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
    ; L566: continuar;
    jmp .L240
.L290:
    ; L568: si es_digito(c):
    movzx eax, byte [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_digito
    add rsp, 32
    test rax, rax
    jz .L304
    ; L569: variable val: ent64 = 0;
    mov rax, 0
    mov [rbp - 88], rax
    ; L570: variable base: ent64 = 10;
    mov rax, 10
    mov [rbp - 96], rax
    ; L571: si c == '0' && (i + 1) < n:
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
    ; L572: si src[i + 1] == 'x' || src[i + 1] == 'X':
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
    ; L573: base = 16;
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
    ; L575: base = 2;
    mov rax, 2
    mov qword [rbp - 96], rax
    jmp .L308
.L311:
.L308:
    jmp .L305
.L306:
.L305:
    ; L576: si base != 10:
    mov rax, [rbp - 96]
    cmp rax, 10
    je .L314
    ; L577: i += 2;
    add r14, 2
    ; L578: variable digitos: ent64 = 0;
    mov rax, 0
    mov [rbp - 104], rax
    ; L579: variable significativos: ent64 = 0;
    mov rax, 0
    mov [rbp - 112], rax
    ; L580: mientras i < n && (src[i] == '_' || (valor_digito(src[i]) >= 0 && valor_digito(src[i]) < base)):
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
    ; L581: si src[i] != '_':
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L321
    ; L582: val = val * base + valor_digito(src[i]);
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
    ; L583: digitos += 1;
    add qword [rbp - 104], 1
    ; L584: si val != 0:
    mov rax, [rbp - 88]
    cmp rax, 0
    je .L323
    ; L585: significativos += 1;
    add qword [rbp - 112], 1
    jmp .L322
.L323:
.L322:
    jmp .L320
.L321:
.L320:
    ; L586: i += 1;
    add r14, 1
    jmp .L315
.L316:
    ; L587: si digitos == 0 || (base == 16 && significativos > 16) || (base == 2 && significativos > 64):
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
    ; L588: error_en(i - 1, "número mal formado", 0, 0);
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
    ; L589: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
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
    ; L590: error_en(i, "número mal formado", 0, 0);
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
    ; L591: agregar_tok(4, i - 1, 0, val);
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
    ; L592: continuar;
    jmp .L240
.L314:
    ; L593: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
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
    ; L594: si src[i] != '_':
    mov rax, r14
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 95
    pop rcx
    cmp rcx, rax
    je .L339
    ; L595: val = val * 10 + (ent64(src[i]) - 48);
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
    ; L596: i += 1;
    add r14, 1
    jmp .L334
.L335:
    ; L597: si (i + 1) < n && src[i] == '.' && es_digito(src[i + 1]):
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
    ; L599: variable r_ini: ent64 = i;
    mov rax, r14
    mov [rbp - 120], rax
    ; L600: mientras r_ini > 0 && (es_digito(src[r_ini - 1]) || src[r_ini - 1] == '_'):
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
    ; L601: r_ini -= 1;
    sub qword [rbp - 120], 1
    jmp .L344
.L345:
    ; L602: i += 1;
    add r14, 1
    ; L603: mientras i < n && (es_digito(src[i]) || src[i] == '_'):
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
    ; L604: i += 1;
    add r14, 1
    jmp .L348
.L349:
    ; L605: si i < n && (src[i] == 'e' || src[i] == 'E'):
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
    ; L606: i += 1;
    add r14, 1
    ; L607: si i < n && (src[i] == '+' || src[i] == '-'):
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
    ; L608: i += 1;
    add r14, 1
    jmp .L356
.L357:
.L356:
    ; L609: si i >= n || !es_digito(src[i]):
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
    ; L610: error_en(i - 1, "número mal formado", 0, 0);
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
    ; L611: mientras i < n && es_digito(src[i]):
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
    ; L612: i += 1;
    add r14, 1
    jmp .L363
.L364:
    jmp .L352
.L353:
.L352:
    ; L613: si i < n && (es_digito(src[i]) || len_letra_utf8(src, i, n) > 0):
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
    ; L614: error_en(i, "número mal formado", 0, 0);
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
    ; L615: agregar_tok(7, r_ini, i - r_ini, 0);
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
    ; L616: continuar;
    jmp .L240
.L341:
    ; L617: si i < n && len_letra_utf8(src, i, n) > 0:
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
    ; L618: error_en(i, "número mal formado", 0, 0);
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
    ; L619: agregar_tok(4, i - 1, 0, val);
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
    ; L620: continuar;
    jmp .L240
.L304:
    ; L622: variable ll: ent64 = len_letra_utf8(src, i, n);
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
    ; L623: si ll > 0:
    mov rax, [rbp - 128]
    cmp rax, 0
    jle .L374
    ; L624: variable p_ini: ent64 = i;
    mov rax, r14
    mov [rbp - 136], rax
    ; L625: i += ll;
    mov rax, [rbp - 128]
    add r14, rax
    ; L626: mientras i < n:
.L375:
    cmp r14, r13
    jge .L376
    ; L627: si es_digito(src[i]):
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
    ; L628: i += 1;
    add r14, 1
    jmp .L377
.L378:
    ; L630: variable l2: ent64 = len_letra_utf8(src, i, n);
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
    ; L631: si l2 > 0:
    mov rax, [rbp - 144]
    cmp rax, 0
    jle .L380
    ; L632: i += l2;
    mov rax, [rbp - 144]
    add r14, rax
    jmp .L379
.L380:
    ; L634: romper;
    jmp .L376
.L379:
.L377:
    jmp .L375
.L376:
    ; L635: variable p_len: ent64 = i - p_ini;
    mov rax, r14
    sub rax, [rbp - 136]
    mov [rbp - 152], rax
    ; L636: variable kw: ent64 = buscar_kw(p_ini, p_len);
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
    ; L637: agregar_tok(kw, p_ini, p_len, 0);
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
    ; L638: continuar;
    jmp .L240
.L374:
    ; L640: variable sig: carac = '\0';
    mov rax, 0
    mov [rbp - 168], rax
    ; L641: si (i + 1) < n:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L382
    ; L642: sig = src[i + 1];
    mov rax, r14
    add rax, 1
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 168], rax
    jmp .L381
.L382:
.L381:
    ; L644: variable ter: carac = '\0';
    mov rax, 0
    mov [rbp - 176], rax
    ; L645: si (i + 2) < n:
    mov rax, r14
    add rax, 2
    cmp rax, r13
    jge .L384
    ; L646: ter = src[i + 2];
    mov rax, r14
    add rax, 2
    mov rcx, r12
    add rcx, rax
    movzx eax, byte [rcx]
    mov qword [rbp - 176], rax
    jmp .L383
.L384:
.L383:
    ; L647: si c == '<' && sig == '<':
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
    ; L648: si ter == '=':
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L389
    ; L649: agregar_tok(90, i, 3, 0);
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
    ; L650: i += 3;
    add r14, 3
    jmp .L388
.L389:
    ; L652: agregar_tok(81, i, 2, 0);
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
    ; L653: i += 2;
    add r14, 2
.L388:
    ; L654: continuar;
    jmp .L240
.L386:
    ; L655: si c == '>' && sig == '>':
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
    ; L656: si ter == '=':
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L394
    ; L657: agregar_tok(91, i, 3, 0);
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
    ; L658: i += 3;
    add r14, 3
    jmp .L393
.L394:
    ; L660: agregar_tok(82, i, 2, 0);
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
    ; L661: i += 2;
    add r14, 2
.L393:
    ; L662: continuar;
    jmp .L240
.L391:
    ; L663: si c == '.' && sig == '.':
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
    ; L664: si ter == '=':
    movzx eax, byte [rbp - 176]
    push rax
    mov rax, 61
    pop rcx
    cmp rcx, rax
    jne .L399
    ; L665: agregar_tok(95, i, 3, 0);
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
    ; L666: i += 3;
    add r14, 3
    jmp .L398
.L399:
    ; L668: agregar_tok(94, i, 2, 0);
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
    ; L669: i += 2;
    add r14, 2
.L398:
    ; L670: continuar;
    jmp .L240
.L396:
    ; L671: si c == '&' && sig == '=':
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
    ; L672: agregar_tok(87, i, 2, 0);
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
    ; L673: i += 2;
    add r14, 2
    ; L674: continuar;
    jmp .L240
.L401:
    ; L675: si c == '|' && sig == '=':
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
    ; L676: agregar_tok(88, i, 2, 0);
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
    ; L677: i += 2;
    add r14, 2
    ; L678: continuar;
    jmp .L240
.L404:
    ; L679: si c == '^' && sig == '=':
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
    ; L680: agregar_tok(89, i, 2, 0);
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
    ; L681: i += 2;
    add r14, 2
    ; L682: continuar;
    jmp .L240
.L407:
    ; L683: si c == '-' && sig == '>':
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
    ; L684: agregar_tok(83, i, 2, 0);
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
    ; L685: i += 2;
    add r14, 2
    ; L686: continuar;
    jmp .L240
.L410:
    ; L687: si c == '<' && sig == '=':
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
    ; L688: agregar_tok(62, i, 2, 0);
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
    ; L689: i += 2;
    add r14, 2
    ; L690: continuar;
    jmp .L240
.L413:
    ; L691: si c == '>' && sig == '=':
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
    ; L692: agregar_tok(63, i, 2, 0);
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
    ; L693: i += 2;
    add r14, 2
    ; L694: continuar;
    jmp .L240
.L416:
    ; L695: si c == '=' && sig == '=':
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
    ; L696: agregar_tok(64, i, 2, 0);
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
    ; L697: i += 2;
    add r14, 2
    ; L698: continuar;
    jmp .L240
.L419:
    ; L699: si c == '!' && sig == '=':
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
    ; L700: agregar_tok(65, i, 2, 0);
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
    ; L701: i += 2;
    add r14, 2
    ; L702: continuar;
    jmp .L240
.L422:
    ; L703: si c == '+' && sig == '=':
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
    ; L704: agregar_tok(67, i, 2, 0);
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
    ; L705: i += 2;
    add r14, 2
    ; L706: continuar;
    jmp .L240
.L425:
    ; L707: si c == '-' && sig == '=':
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
    ; L708: agregar_tok(68, i, 2, 0);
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
    ; L709: i += 2;
    add r14, 2
    ; L710: continuar;
    jmp .L240
.L428:
    ; L711: si c == '*' && sig == '=':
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
    ; L712: agregar_tok(84, i, 2, 0);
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
    ; L713: i += 2;
    add r14, 2
    ; L714: continuar;
    jmp .L240
.L431:
    ; L715: si c == '/' && sig == '=':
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
    ; L716: agregar_tok(85, i, 2, 0);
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
    ; L717: i += 2;
    add r14, 2
    ; L718: continuar;
    jmp .L240
.L434:
    ; L719: si c == '%' && sig == '=':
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
    ; L720: agregar_tok(86, i, 2, 0);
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
    ; L721: i += 2;
    add r14, 2
    ; L722: continuar;
    jmp .L240
.L437:
    ; L723: si c == '&' && sig == '&':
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
    ; L724: agregar_tok(74, i, 2, 0);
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
    ; L725: i += 2;
    add r14, 2
    ; L726: continuar;
    jmp .L240
.L440:
    ; L727: si c == '|' && sig == '|':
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
    ; L728: agregar_tok(75, i, 2, 0);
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
    ; L729: i += 2;
    add r14, 2
    ; L730: continuar;
    jmp .L240
.L443:
    ; L732: i += 1;
    add r14, 1
    ; L733: si c == ':':
    movzx eax, byte [rbp - 48]
    push rax
    mov rax, 58
    pop rcx
    cmp rcx, rax
    jne .L446
    ; L734: agregar_tok(50, i - 1, 1, 0);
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
    ; L736: agregar_tok(51, i - 1, 1, 0);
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
    ; L738: agrup += 1;
    add qword [rbp - 16], 1
    ; L739: agregar_tok(52, i - 1, 1, 0);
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
    ; L741: si agrup > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L451
    ; L742: agrup -= 1;
    sub qword [rbp - 16], 1
    jmp .L450
.L451:
.L450:
    ; L743: agregar_tok(53, i - 1, 1, 0);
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
    ; L745: agrup += 1;
    add qword [rbp - 16], 1
    ; L746: agregar_tok(54, i - 1, 1, 0);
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
    ; L748: si agrup > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L455
    ; L749: agrup -= 1;
    sub qword [rbp - 16], 1
    jmp .L454
.L455:
.L454:
    ; L750: agregar_tok(55, i - 1, 1, 0);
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
    ; L752: agrup += 1;
    add qword [rbp - 16], 1
    ; L753: agregar_tok(56, i - 1, 1, 0);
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
    ; L755: si agrup > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L459
    ; L756: agrup -= 1;
    sub qword [rbp - 16], 1
    jmp .L458
.L459:
.L458:
    ; L757: agregar_tok(57, i - 1, 1, 0);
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
    ; L759: agregar_tok(58, i - 1, 1, 0);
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
    ; L761: agregar_tok(59, i - 1, 1, 0);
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
    ; L763: agregar_tok(60, i - 1, 1, 0);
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
    ; L765: agregar_tok(61, i - 1, 1, 0);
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
    ; L767: agregar_tok(66, i - 1, 1, 0);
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
    ; L769: agregar_tok(69, i - 1, 1, 0);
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
    ; L771: agregar_tok(70, i - 1, 1, 0);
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
    ; L773: agregar_tok(71, i - 1, 1, 0);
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
    ; L775: agregar_tok(72, i - 1, 1, 0);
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
    ; L777: agregar_tok(73, i - 1, 1, 0);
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
    ; L779: agregar_tok(76, i - 1, 1, 0);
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
    ; L781: agregar_tok(77, i - 1, 1, 0);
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
    ; L783: agregar_tok(78, i - 1, 1, 0);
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
    ; L785: agregar_tok(79, i - 1, 1, 0);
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
    ; L787: agregar_tok(80, i - 1, 1, 0);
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
    ; L789: variable clen: ent64 = len_utf8_car(src, i - 1, n);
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
    ; L790: error_en(i - 1, "carácter no reconocido", i - 1, clen);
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
    ; L792: mientras tope > 0:
.L475:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L476
    ; L793: tope -= 1;
    sub qword [rbp - 8], 1
    ; L794: agregar_tok(2, i, 0, 0);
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
    ; L795: agregar_tok(0, i, 0, 0);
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
    ; L796: retornar num_tok;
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
    ; L802: variable r: ent64 = cont_etq;
    mov rax, [rel glob_cont_etq]
    mov r12, rax
    ; L803: cont_etq += 1;
    add qword [rel glob_cont_etq], 1
    ; L804: retornar r;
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
    ; L807: variable i: ent64 = 0;
    mov r14, 0
    ; L808: mientras i < num_dir:
.L479:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_dir]
    pop rcx
    cmp rcx, rax
    jge .L480
    ; L809: si rangos_iguales(dir_ini[i], dir_len[i], ini, len):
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
    ; L810: retornar verdadero;
    mov rax, 1
    jmp .Lret_478
.L482:
    ; L811: i += 1;
    add r14, 1
    jmp .L479
.L480:
    ; L812: retornar falso;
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
    ; L815: si num_loc >= 512:
    mov rax, [rel glob_num_loc]
    cmp rax, 512
    jl .L485
    ; L816: error_tok("demasiadas variables en una funcion");
    lea rax, [rel str_69]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L484
.L485:
.L484:
    ; L817: si opt_activo == 1 && es_arr == 0 && tp_tipo < 100 && es_flotante(tp_tipo) == 0 && regs_usados < 4 &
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
    ; L818: variable reg: ent64 = 12 + regs_usados;
    mov rax, 12
    push rax
    mov rax, [rel glob_regs_usados]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L819: regs_usados += 1;
    add qword [rel glob_regs_usados], 1
    ; L820: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L821: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L822: loc_off[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L823: loc_reg[num_loc] = reg;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L824: loc_es_arr[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L825: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L826: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L827: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L828: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L829: retornar 0;
    mov rax, 0
    jmp .Lret_483
.L487:
    ; L831: variable alin: ent64 = ((bytes + 7) / 8) * 8;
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
    ; L832: si alin < 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jge .L494
    ; L833: alin = 8;
    mov rax, 8
    mov qword [rbp - 16], rax
    jmp .L493
.L494:
.L493:
    ; L834: tam_pila += alin;
    mov rax, [rbp - 16]
    add qword [rel glob_tam_pila], rax
    ; L835: loc_ini[num_loc] = ini;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L836: loc_len[num_loc] = len;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_loc_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L837: loc_off[num_loc] = tam_pila;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tam_pila]
    pop rdx
    lea rcx, [rel glob_loc_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L838: loc_reg[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_reg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L839: loc_es_arr[num_loc] = es_arr;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_loc_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L840: loc_tipo[num_loc] = tp_tipo;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_loc_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L841: loc_apunta[num_loc] = tp_apunta;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_loc_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L842: loc_fija[num_loc] = 0;
    mov rax, [rel glob_num_loc]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L843: num_loc += 1;
    add qword [rel glob_num_loc], 1
    ; L844: retornar tam_pila;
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
    ; L847: variable i: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r14, rax
    ; L848: mientras i > 0:
.L496:
    cmp r14, 0
    jle .L497
    ; L849: i -= 1;
    sub r14, 1
    ; L850: si rangos_iguales(loc_ini[i], loc_len[i], ini, len):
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
    ; L851: retornar i;
    mov rax, r14
    jmp .Lret_495
.L499:
    jmp .L496
.L497:
    ; L852: retornar -1;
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
    ; L855: variable i: ent64 = 0;
    mov r14, 0
    ; L856: mientras i < num_glob:
.L501:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L502
    ; L857: si rangos_iguales(glob_ini[i], glob_len[i], ini, len):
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
    ; L858: retornar i;
    mov rax, r14
    jmp .Lret_500
.L504:
    ; L859: i += 1;
    add r14, 1
    jmp .L501
.L502:
    ; L860: retornar -1;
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
    ; L863: variable i: ent64 = 0;
    mov r14, 0
    ; L864: mientras i < num_cglob:
.L506:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cglob]
    pop rcx
    cmp rcx, rax
    jge .L507
    ; L865: si rangos_iguales(cglob_ini[i], cglob_len[i], ini, len):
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
    ; L866: retornar i;
    mov rax, r14
    jmp .Lret_505
.L509:
    ; L867: i += 1;
    add r14, 1
    jmp .L506
.L507:
    ; L868: retornar -1;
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
    ; L871: variable i: ent64 = 0;
    mov r14, 0
    ; L872: mientras i < num_func:
.L511:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L512
    ; L873: si func_rec_est[i] == -1 && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    ; L874: retornar i;
    mov rax, r14
    jmp .Lret_510
.L514:
    ; L875: i += 1;
    add r14, 1
    jmp .L511
.L512:
    ; L876: retornar -1;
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
    ; L879: variable i: ent64 = 0;
    mov r14, 0
    ; L880: mientras i < num_est:
.L517:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_est]
    pop rcx
    cmp rcx, rax
    jge .L518
    ; L881: si rangos_iguales(est_ini[i], est_len[i], ini, len):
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
    ; L882: retornar i;
    mov rax, r14
    jmp .Lret_516
.L520:
    ; L883: i += 1;
    add r14, 1
    jmp .L517
.L518:
    ; L884: retornar -1;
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
    ; L887: variable c: ent64 = est_cam_ini[s_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L888: variable fin_c: ent64 = c + est_cam_num[s_idx];
    push rax
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_num]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    add rax, rcx
    mov [rbp - 8], rax
    ; L889: mientras c < fin_c:
.L522:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L523
    ; L890: si rangos_iguales(cam_ini[c], cam_len[c], ini, len):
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
    ; L891: retornar c;
    mov rax, r15
    jmp .Lret_521
.L525:
    ; L892: c += 1;
    add r15, 1
    jmp .L522
.L523:
    ; L893: retornar -1;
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
    ; L896: variable i: ent64 = 0;
    mov r15, 0
    ; L897: mientras i < num_func:
.L527:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L528
    ; L898: si func_rec_est[i] == s_idx && rangos_iguales(func_ini[i], func_len[i], ini, len):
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
    ; L899: retornar i;
    mov rax, r15
    jmp .Lret_526
.L530:
    ; L900: i += 1;
    add r15, 1
    jmp .L527
.L528:
    ; L901: retornar -1;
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
    ; L904: variable id: ent64 = num_cad;
    mov rax, [rel glob_num_cad]
    mov r14, rax
    ; L905: si id >= 1024:
    cmp r14, 1024
    jl .L534
    ; L906: error_tok("demasiadas cadenas de texto");
    lea rax, [rel str_70]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L533
.L534:
.L533:
    ; L907: cad_ini[id] = ini;
    mov rax, r14
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cad_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L908: cad_len[id] = len;
    mov rax, r14
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cad_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L909: num_cad += 1;
    add qword [rel glob_num_cad], 1
    ; L910: retornar id;
    mov rax, r14
    pop r14
    pop r13
    pop r12
    ret

global hu_tt
hu_tt:
    sub rsp, 8
    ; L916: retornar tok_tipo[idx_tok];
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
    ; L919: retornar tok_tipo[idx_tok + 1];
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
    ; L922: idx_tok += 1;
    add qword [rel glob_idx_tok], 1
    add rsp, 8
    ret

global hu_esperar
hu_esperar:
    push r12
    mov r12, rcx
    ; L925: si tt() == t:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, r12
    jne .L540
    ; L926: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L927: retornar;
    jmp .Lret_538
.L540:
    ; L928: si t == 51:
    cmp r12, 51
    jne .L542
    ; L929: error_prev("falta ';' al final de la sentencia", 0, 0);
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
    ; L930: si t == 50:
    cmp r12, 50
    jne .L544
    ; L931: error_prev("falta ':' para abrir el bloque (ejemplo: si x > 0:)", 0, 0);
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
    ; L932: si t == 53:
    cmp r12, 53
    jne .L546
    ; L933: error_prev("falta ')' para cerrar la expresión o llamada", 0, 0);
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
    ; L934: si t == 55:
    cmp r12, 55
    jne .L548
    ; L935: error_prev("falta ']' para cerrar el índice o tamaño de arreglo", 0, 0);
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
    ; L936: si t == 56:
    cmp r12, 56
    jne .L550
    ; L937: error_prev("falta '{' para abrir el inicializador de estructura", 0, 0);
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
    ; L938: si t == 57:
    cmp r12, 57
    jne .L552
    ; L939: error_prev("falta '}' para cerrar el inicializador de estructura", 0, 0);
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
    ; L940: si t == 1:
    cmp r12, 1
    jne .L554
    ; L941: error_tok("se esperaba un bloque con sangría de espacios después de ':'");
    lea rax, [rel str_77]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L553
.L554:
.L553:
    ; L942: error_tok("error de sintaxis");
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
    ; L945: si tt() != 3:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    je .L557
    ; L946: error_tok("se esperaba un nombre de identificador");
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
    ; L950: retornar rango_igual_cstr(ini, len, "segun") || rango_igual_cstr(ini, len, "según") || rango_igual_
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
    ; L954: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L955: variable prof: ent64 = 0;
    mov r13, 0
    ; L956: variable comas: ent64 = 0;
    mov r14, 0
    ; L957: variable algo: ent64 = 0;
    mov r15, 0
    ; L958: mientras tok_tipo[p] != 0 && tok_tipo[p] != 51:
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
    ; L959: variable k: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L960: si k == 52 || k == 54:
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
    ; L961: prof += 1;
    add r13, 1
    jmp .L570
.L571:
    mov rax, [rbp - 8]
    cmp rax, 55
    jne .L573
    ; L963: prof -= 1;
    sub r13, 1
    jmp .L570
.L573:
    mov rax, [rbp - 8]
    cmp rax, 53
    jne .L574
    ; L965: si prof == 0:
    cmp r13, 0
    jne .L576
    ; L966: romper;
    jmp .L568
.L576:
    ; L967: prof -= 1;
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
    ; L969: comas += 1;
    add r14, 1
    jmp .L570
.L577:
.L570:
    ; L970: algo = 1;
    mov rax, 1
    mov r15, rax
    ; L971: p += 1;
    add r12, 1
    jmp .L567
.L568:
    ; L972: si algo == 0:
    cmp r15, 0
    jne .L580
    ; L973: retornar 0;
    mov rax, 0
    jmp .Lret_566
.L580:
    ; L974: retornar comas + 1;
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
    ; L977: si rango_igual_cstr(ini, len, "consola"):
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
    ; L978: retornar 1;
    mov rax, 1
    jmp .Lret_581
.L583:
    ; L979: si rango_igual_cstr(ini, len, "sistema"):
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
    ; L980: retornar 2;
    mov rax, 2
    jmp .Lret_581
.L585:
    ; L981: si rango_igual_cstr(ini, len, "archivo"):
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
    ; L982: retornar 4;
    mov rax, 4
    jmp .Lret_581
.L587:
    ; L983: si rango_igual_cstr(ini, len, "memoria"):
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
    ; L984: retornar 8;
    mov rax, 8
    jmp .Lret_581
.L589:
    ; L985: si rango_igual_cstr(ini, len, "mate"):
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
    ; L986: retornar 16;
    mov rax, 16
    jmp .Lret_581
.L591:
    ; L987: si rango_igual_cstr(ini, len, "texto"):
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
    ; L988: retornar 32;
    mov rax, 32
    jmp .Lret_581
.L593:
    ; L989: retornar 0;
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
    ; L993: si mb == 1:
    cmp r12, 1
    jne .L596
    ; L994: si rango_igual_cstr(ini, len, "escribir") || rango_igual_cstr(ini, len, "escribir_ent"):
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
    ; L995: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L598:
    ; L996: si rango_igual_cstr(ini, len, "tecla_sin_espera") || rango_igual_cstr(ini, len, "leer_ent") || rango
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
    ; L997: retornar 0;
    mov rax, 0
    jmp .Lret_594
.L601:
    ; L998: si rango_igual_cstr(ini, len, "escribir_real"):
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
    ; L999: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L607:
    jmp .L595
.L596:
.L595:
    ; L1000: si mb == 2:
    cmp r12, 2
    jne .L609
    ; L1001: si rango_igual_cstr(ini, len, "queargumentos"):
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
    ; L1002: retornar 0;
    mov rax, 0
    jmp .Lret_594
.L611:
    ; L1003: si rango_igual_cstr(ini, len, "cualargumento") || rango_igual_cstr(ini, len, "terminalo") || rango_i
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
    ; L1004: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L613:
    jmp .L608
.L609:
.L608:
    ; L1005: si mb == 4:
    cmp r12, 4
    jne .L618
    ; L1006: si rango_igual_cstr(ini, len, "leelo"):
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
    ; L1007: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L620:
    ; L1008: si rango_igual_cstr(ini, len, "escribelo"):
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
    ; L1009: retornar 2;
    mov rax, 2
    jmp .Lret_594
.L622:
    ; L1010: si rango_igual_cstr(ini, len, "verificalo") || rango_igual_cstr(ini, len, "borralo"):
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
    ; L1011: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_594
.L624:
    jmp .L617
.L618:
.L617:
    ; L1012: si mb == 8:
    cmp r12, 8
    jne .L627
    ; L1013: si rango_igual_cstr(ini, len, "creaarena") || rango_igual_cstr(ini, len, "terminaarena") || rango_ig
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
    ; L1014: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L629:
    ; L1015: si rango_igual_cstr(ini, len, "damebytes"):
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
    ; L1016: retornar 2;
    mov rax, 2
    jmp .Lret_594
.L634:
    ; L1017: si rango_igual_cstr(ini, len, "copialoya") || rango_igual_cstr(ini, len, "llenaloya"):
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
    ; L1018: retornar 3;
    mov rax, 3
    jmp .Lret_594
.L636:
    jmp .L626
.L627:
.L626:
    ; L1019: si mb == 16:
    cmp r12, 16
    jne .L639
    ; L1020: si rango_igual_cstr(ini, len, "raizcuadrada") || rango_igual_cstr(ini, len, "leytlatoani"):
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
    ; L1021: retornar 1;
    mov rax, 1
    jmp .Lret_594
.L641:
    ; L1022: si rango_igual_cstr(ini, len, "minimo") || rango_igual_cstr(ini, len, "maximo"):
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
    ; L1023: retornar 2;
    mov rax, 2
    jmp .Lret_594
.L644:
    ; L1024: si rango_igual_cstr(ini, len, "potencia"):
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
    ; L1025: retornar 2;
    mov rax, 2
    jmp .Lret_594
.L647:
    jmp .L638
.L639:
.L638:
    ; L1026: si mb == 32:
    cmp r12, 32
    jne .L649
    ; L1027: si rango_igual_cstr(ini, len, "cuentaletra") || rango_igual_cstr(ini, len, "comparaletra") || rango_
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
    ; L1028: retornar -1;
    mov rax, 1
    neg rax
    jmp .Lret_594
.L651:
    jmp .L648
.L649:
.L648:
    ; L1029: retornar -2;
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
    ; L1033: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1034: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L1035: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1036: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L1037: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1038: variable todo: ent64 = (m_ini + m_len) - n_ini;
    mov rax, r14
    add rax, r15
    sub rax, r12
    mov [rbp - 8], rax
    ; L1039: variable mb: ent64 = bit_modulo(n_ini, n_len);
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
    ; L1040: si mb == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L658
    ; L1041: error_prev("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)", n_ini, n_l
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
    ; L1042: variable ar: ent64 = aridad_modulo(mb, m_ini, m_len);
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
    ; L1043: si ar == -2:
    mov rax, [rbp - 24]
    push rax
    mov rax, 2
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L660
    ; L1044: error_prev("función desconocida en el módulo", n_ini, todo);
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
    ; L1045: si (cod_mods / mb) % 2 == 0:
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
    ; L1046: error_prev("falta importar el códice arriba (ejemplo: codice<tenoch.consola>;) para usar", n_ini, t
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
    ; L1047: si ar == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L664
    ; L1048: error_prev("esta función aún no está implementada en Xochiquetzal", n_ini, todo);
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
    ; L1049: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1050: si contar_args() != ar:
    sub rsp, 32
    call hu_contar_args
    add rsp, 32
    cmp rax, [rbp - 24]
    je .L666
    ; L1051: error_prev("número de argumentos incorrecto en", n_ini, todo);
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
    ; L1052: si mb == 16:
    mov rax, [rbp - 16]
    cmp rax, 16
    jne .L668
    ; L1053: llamada_mate(m_ini, m_len);
    mov rax, r14
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_llamada_mate
    add rsp, 32
    ; L1054: retornar;
    jmp .Lret_656
.L668:
    ; L1055: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1056: si mb == 8:
    mov rax, [rbp - 16]
    cmp rax, 8
    jne .L670
    ; L1057: llamada_memoria(m_ini, m_len);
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
    ; L1059: llamada_sin_args(m_ini, m_len);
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
    ; L1061: llamada_escribelo();
    sub rsp, 32
    call hu_llamada_escribelo
    add rsp, 32
    jmp .L669
.L672:
    ; L1063: llamada_un_arg(m_ini, m_len);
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
    ; L1066: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1067: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1068: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1069: si rango_igual_cstr(m_ini, m_len, "queargumentos"):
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
    ; L1070: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1071: em_texto("    call rt_sis_queargumentos\n");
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
    ; L1073: usa_tecla = 1;
    mov rax, 1
    mov qword [rel glob_usa_tecla], rax
    ; L1074: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1075: em_texto("    call rt_consola_tecla\n");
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
    ; L1077: usa_lent = 1;
    mov rax, 1
    mov qword [rel glob_usa_lent], rax
    ; L1078: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1079: em_texto("    call rt_consola_leer_ent\n");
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
    ; L1081: usa_lreal = 1;
    mov rax, 1
    mov qword [rel glob_usa_lreal], rax
    ; L1082: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1083: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1084: em_texto("    call rt_consola_leer_real\n");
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
    ; L1086: usa_llin = 1;
    mov rax, 1
    mov qword [rel glob_usa_llin], rax
    ; L1087: em_texto("    call rt_consola_leer_linea\n");
    lea rax, [rel str_142]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L674
.L679:
    ; L1089: usa_lcar = 1;
    mov rax, 1
    mov qword [rel glob_usa_lcar], rax
    ; L1090: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L1091: em_texto("    call rt_consola_leer_carac\n");
    lea rax, [rel str_143]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L674:
    ; L1092: em_shadow_post();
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
    ; L1095: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1096: exigir_puntero();
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    ; L1097: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1098: em_texto("    push rax\n");
    lea rax, [rel str_144]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1099: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1100: exigir_puntero();
    sub rsp, 32
    call hu_exigir_puntero
    add rsp, 32
    ; L1101: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1102: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L682
    ; L1103: em_texto("    mov rdx, rax\n    pop rcx\n");
    lea rax, [rel str_145]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L681
.L682:
    ; L1105: em_texto("    mov rsi, rax\n    pop rdi\n");
    lea rax, [rel str_146]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L681:
    ; L1106: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1107: usa_arch_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_esc], rax
    ; L1108: em_texto("    call rt_arch_escribelo\n");
    lea rax, [rel str_147]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1109: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L1110: tipo_expr = 0;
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
    ; L1113: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1114: si rango_igual_cstr(m_ini, m_len, "escribir_real"):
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
    ; L1115: convertir_a(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L1116: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1117: usa_esc_real = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_real], rax
    ; L1118: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1119: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1120: em_texto("    call rt_consola_escribir_real\n");
    lea rax, [rel str_149]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1121: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L1122: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1123: retornar;
    jmp .Lret_683
.L685:
    ; L1124: variable es_nat: ent64 = 0;
    mov r14, 0
    ; L1125: si rango_igual_cstr(m_ini, m_len, "escribir") || rango_igual_cstr(m_ini, m_len, "leelo") || rango_ig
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
    ; L1126: exigir_puntero();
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
    ; L1128: es_nat = 1;
    mov rax, 1
    mov r14, rax
    jmp .L686
.L690:
    ; L1130: convertir_a(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L686:
    ; L1131: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1132: em_poner_arg0();
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    ; L1133: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L1134: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1135: si rango_igual_cstr(m_ini, m_len, "escribir"):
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
    ; L1136: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1137: em_texto("    call rt_consola_escribir\n");
    lea rax, [rel str_155]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L693:
    cmp r14, 1
    jne .L694
    ; L1139: usa_esc_nat = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_nat], rax
    ; L1140: usa_esc = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc], rax
    ; L1141: em_texto("    call rt_consola_escribir_nat\n");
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
    ; L1143: usa_esc_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_esc_ent], rax
    ; L1144: em_texto("    call rt_consola_escribir_ent\n");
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
    ; L1146: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1147: em_texto("    call rt_sis_cualargumento\n");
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
    ; L1149: usa_arch_leelo = 1;
    mov rax, 1
    mov qword [rel glob_usa_arch_leelo], rax
    ; L1150: em_texto("    call rt_arch_leelo\n");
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
    ; L1152: usa_dormir = 1;
    mov rax, 1
    mov qword [rel glob_usa_dormir], rax
    ; L1153: em_texto("    call rt_sis_dormir_ms\n");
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
    ; L1155: usa_term = 1;
    mov rax, 1
    mov qword [rel glob_usa_term], rax
    ; L1156: em_texto("    call rt_sis_terminalo\n");
    lea rax, [rel str_166]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L692
.L699:
    ; L1158: usa_quees = 1;
    mov rax, 1
    mov qword [rel glob_usa_quees], rax
    ; L1159: usa_sis_args = 1;
    mov rax, 1
    mov qword [rel glob_usa_sis_args], rax
    ; L1160: em_texto("    call rt_sis_quees\n");
    lea rax, [rel str_167]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L692:
    ; L1161: em_shadow_post();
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
    ; L1165: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1166: si rango_igual_cstr(m_ini, m_len, "raizcuadrada"):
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
    ; L1167: si es_flotante(tipo_expr) == 0:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L704
    ; L1168: convertir_a(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    jmp .L703
.L704:
.L703:
    ; L1169: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L706
    ; L1170: em_texto("    sqrtss xmm0, xmm0\n");
    lea rax, [rel str_169]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L705
.L706:
    ; L1172: em_texto("    sqrtsd xmm0, xmm0\n");
    lea rax, [rel str_170]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1173: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L705:
    ; L1174: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1175: retornar;
    jmp .Lret_700
.L702:
    ; L1176: si rango_igual_cstr(m_ini, m_len, "leytlatoani"):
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
    ; L1177: si es_flotante(tipo_expr) == 1:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L710
    ; L1178: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L712
    ; L1179: em_texto("    movd eax, xmm0\n    btr eax, 31\n    movd xmm0, eax\n");
    lea rax, [rel str_172]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L711
.L712:
    ; L1181: em_texto("    movq rax, xmm0\n    btr rax, 63\n    movq xmm0, rax\n");
    lea rax, [rel str_173]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1182: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
.L711:
    jmp .L709
.L710:
    ; L1184: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L714
    ; L1185: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L713
.L714:
.L713:
    ; L1186: si tipo_expr != 9:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 9
    je .L716
    ; L1187: em_texto("    mov rcx, rax\n    neg rax\n    cmovs rax, rcx\n");
    lea rax, [rel str_174]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1188: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    jmp .L715
.L716:
.L715:
.L709:
    ; L1189: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1190: retornar;
    jmp .Lret_700
.L708:
    ; L1191: si rango_igual_cstr(m_ini, m_len, "potencia"):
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
    ; L1192: llamada_potencia();
    sub rsp, 32
    call hu_llamada_potencia
    add rsp, 32
    ; L1193: retornar;
    jmp .Lret_700
.L718:
    ; L1195: variable es_min: ent64 = 0;
    mov r14, 0
    ; L1196: si rango_igual_cstr(m_ini, m_len, "minimo"):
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
    ; L1197: es_min = 1;
    mov rax, 1
    mov r14, rax
    jmp .L719
.L720:
.L719:
    ; L1198: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L1199: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L1200: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1201: em_push(ta);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L1202: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1203: variable r: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L1204: si r == 2:
    mov rax, [rbp - 16]
    cmp rax, 2
    jne .L722
    ; L1205: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L721
.L722:
.L721:
    ; L1206: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L724
    ; L1207: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L723
.L724:
.L723:
    ; L1208: si es_flotante(r) == 0:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L726
    ; L1209: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L725
.L726:
.L725:
    ; L1210: convertir_a(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L1211: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1212: si es_flotante(r) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L728
    ; L1213: em_pop_flotante(ta, r);
    mov rax, r15
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L1214: si es_min == 1:
    cmp r14, 1
    jne .L730
    ; L1215: em_con_sufijo("    min", r);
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
    ; L1217: em_con_sufijo("    max", r);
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
    ; L1218: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_179]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L727
.L728:
    ; L1220: em_texto("    pop rcx\n    cmp rax, rcx\n");
    lea rax, [rel str_180]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1221: si r == 9:
    mov rax, [rbp - 16]
    cmp rax, 9
    jne .L732
    ; L1222: si es_min == 1:
    cmp r14, 1
    jne .L734
    ; L1223: em_texto("    cmova rax, rcx\n");
    lea rax, [rel str_181]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L733
.L734:
    ; L1225: em_texto("    cmovb rax, rcx\n");
    lea rax, [rel str_182]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L733:
    jmp .L731
.L732:
    ; L1227: si es_min == 1:
    cmp r14, 1
    jne .L736
    ; L1228: em_texto("    cmovg rax, rcx\n");
    lea rax, [rel str_183]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L735
.L736:
    ; L1230: em_texto("    cmovl rax, rcx\n");
    lea rax, [rel str_184]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L735:
.L731:
    ; L1231: marcar_sucio(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L727:
    ; L1232: tipo_expr = r;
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
    ; L1236: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r12, rax
    ; L1237: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1238: em_push(ta);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L1239: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1240: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1241: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1242: si es_flotante(ta) == 0 && es_flotante(tb) == 0:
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
    ; L1243: si tb == 2 && lit_val < 0:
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
    ; L1244: error_prev("con exponente negativo usa reales, por ejemplo potencia(2.0, -1)", 0, 0);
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
    ; L1245: usa_pot_ent = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot_ent], rax
    ; L1246: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mate_potencia_ent\n");
    lea rax, [rel str_186]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1247: si ta == 9:
    cmp r12, 9
    jne .L745
    ; L1248: tipo_expr = 9;
    mov rax, 9
    mov qword [rel glob_tipo_expr], rax
    jmp .L744
.L745:
    ; L1250: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
.L744:
    ; L1251: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1252: retornar;
    jmp .Lret_737
.L739:
    ; L1253: usa_pot = 1;
    mov rax, 1
    mov qword [rel glob_usa_pot], rax
    ; L1254: exponente_a_xmm1(tb);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_exponente_a_xmm1
    add rsp, 32
    ; L1255: base_a_xmm0(ta);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_base_a_xmm0
    add rsp, 32
    ; L1256: em_texto("    add rsp, 8\n    call rt_mate_potencia\n");
    lea rax, [rel str_187]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1257: tipo_expr = 1;
    mov rax, 1
    mov qword [rel glob_tipo_expr], rax
    ; L1258: si es_simple32(ta) == 1 && es_simple32(tb) == 1 && (ta == 10 || tb == 10):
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
    ; L1259: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rax, [rel str_188]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1260: tipo_expr = 10;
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
    ; L1263: si t == 2 || t == 10 || t == 11:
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
    ; L1264: retornar 1;
    mov rax, 1
    jmp .Lret_751
.L753:
    ; L1265: retornar 0;
    mov rax, 0
.Lret_751:
    pop r12
    ret

global hu_exponente_a_xmm1
hu_exponente_a_xmm1:
    push r12
    mov r12, rcx
    ; L1268: si t == 1 || t == 11:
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
    ; L1269: em_texto("    movsd xmm1, xmm0\n");
    lea rax, [rel str_189]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L758:
    cmp r12, 10
    jne .L760
    ; L1271: em_texto("    cvtss2sd xmm1, xmm0\n");
    lea rax, [rel str_190]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L760:
    cmp r12, 9
    jne .L761
    ; L1273: em_nat64_a_real(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    ; L1274: em_texto("    movsd xmm1, xmm0\n");
    lea rax, [rel str_191]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L757
.L761:
    ; L1276: em_texto("    cvtsi2sd xmm1, rax\n");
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
    ; L1279: si t == 1 || t == 11:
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
    ; L1280: em_texto("    movsd xmm0, [rsp]\n");
    lea rax, [rel str_193]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L763
.L764:
    cmp r12, 10
    jne .L766
    ; L1282: em_texto("    cvtss2sd xmm0, dword [rsp]\n");
    lea rax, [rel str_194]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L763
.L766:
    cmp r12, 9
    jne .L767
    ; L1284: em_texto("    mov rax, [rsp]\n");
    lea rax, [rel str_195]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1285: em_nat64_a_real(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L763
.L767:
    ; L1287: em_texto("    cvtsi2sd xmm0, qword [rsp]\n");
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
    ; L1291: si rango_igual_cstr(m_ini, m_len, "creaarena"):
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
    ; L1292: usa_mem = usa_mem | 1;
    mov rax, [rel glob_usa_mem]
    or  rax, 1
    mov qword [rel glob_usa_mem], rax
    ; L1293: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1294: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1295: em_texto("    call rt_mem_creaarena\n");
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
    ; L1297: usa_mem = usa_mem | 2;
    mov rax, [rel glob_usa_mem]
    or  rax, 2
    mov qword [rel glob_usa_mem], rax
    ; L1298: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1299: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1300: em_texto("    push rax\n");
    lea rax, [rel str_200]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1301: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1302: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1303: em_texto("    mov rcx, rax\n    pop rax\n    call rt_mem_damebytes\n");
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
    ; L1305: usa_mem = usa_mem | 4;
    mov rax, [rel glob_usa_mem]
    or  rax, 4
    mov qword [rel glob_usa_mem], rax
    ; L1306: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1307: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1308: em_texto("    call rt_mem_terminaarena\n");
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
    ; L1310: usa_mem = usa_mem | 8;
    mov rax, [rel glob_usa_mem]
    or  rax, 8
    mov qword [rel glob_usa_mem], rax
    ; L1311: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1312: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1313: em_texto("    call rt_mem_damebloque\n");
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
    ; L1315: usa_mem = usa_mem | 16;
    mov rax, [rel glob_usa_mem]
    or  rax, 16
    mov qword [rel glob_usa_mem], rax
    ; L1316: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1317: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1318: em_texto("    call rt_mem_adiosbloque\n");
    lea rax, [rel str_207]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L769
.L774:
    ; L1320: variable es_copia: ent64 = 0;
    mov r14, 0
    ; L1321: si rango_igual_cstr(m_ini, m_len, "copialoya"):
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
    ; L1322: es_copia = 1;
    mov rax, 1
    mov r14, rax
    jmp .L775
.L776:
.L775:
    ; L1323: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    ; L1324: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1325: em_texto("    push rax\n");
    lea rax, [rel str_209]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1326: si es_copia == 1:
    cmp r14, 1
    jne .L778
    ; L1327: arg_puntero();
    sub rsp, 32
    call hu_arg_puntero
    add rsp, 32
    jmp .L777
.L778:
    ; L1329: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
.L777:
    ; L1330: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1331: em_texto("    push rax\n");
    lea rax, [rel str_210]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1332: arg_entero();
    sub rsp, 32
    call hu_arg_entero
    add rsp, 32
    ; L1333: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L1334: em_texto("    mov rdx, rax\n    pop rcx\n    pop rax\n");
    lea rax, [rel str_211]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1335: si es_copia == 1:
    cmp r14, 1
    jne .L780
    ; L1336: usa_mem = usa_mem | 32;
    mov rax, [rel glob_usa_mem]
    or  rax, 32
    mov qword [rel glob_usa_mem], rax
    ; L1337: em_texto("    call rt_mem_copialoya\n");
    lea rax, [rel str_212]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L779
.L780:
    ; L1339: usa_mem = usa_mem | 64;
    mov rax, [rel glob_usa_mem]
    or  rax, 64
    mov qword [rel glob_usa_mem], rax
    ; L1340: em_texto("    call rt_mem_llenaloya\n");
    lea rax, [rel str_213]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L779:
.L769:
    ; L1341: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L1342: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    pop r14
    pop r13
    pop r12
    ret

global hu_arg_entero
hu_arg_entero:
    sub rsp, 8
    ; L1345: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1346: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L1347: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    add rsp, 8
    ret

global hu_arg_puntero
hu_arg_puntero:
    sub rsp, 8
    ; L1350: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L1351: exigir_puntero();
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
    ; L1355: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L1356: si t == 33:
    cmp r12, 33
    jne .L785
    ; L1357: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1358: saltar_tipo_rec();
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    ; L1359: tp_apunta = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov qword [rel glob_tp_apunta], rax
    ; L1360: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1361: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1362: retornar;
    jmp .Lret_783
.L785:
    ; L1363: variable tipo: ent64 = tipo_de_token(t);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    ; L1364: si tipo == -1 && t == 3:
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
    ; L1365: variable si_est: ent64 = buscar_estructura(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1366: si si_est != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L790
    ; L1367: tipo = 100 + si_est;
    mov rax, 100
    add rax, r14
    mov r13, rax
    jmp .L789
.L790:
.L789:
    jmp .L786
.L787:
.L786:
    ; L1368: si tipo == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L792
    ; L1369: error_tok("tipo no reconocido (ejemplos: ent64, real64, texto, logico, puntero ent64)");
    lea rax, [rel str_214]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L791
.L792:
.L791:
    ; L1370: tp_tipo = tipo;
    mov rax, r13
    mov qword [rel glob_tp_tipo], rax
    ; L1371: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1372: si t == 32:
    cmp r12, 32
    jne .L794
    ; L1373: tp_apunta = 6;
    mov rax, 6
    mov qword [rel glob_tp_apunta], rax
    jmp .L793
.L794:
.L793:
    ; L1374: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1375: si tt() == 54:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L796
    ; L1376: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1377: si tt() == 4:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    jne .L798
    ; L1378: tp_count = tok_val[idx_tok];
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
    ; L1380: tp_count = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L1382: error_tok("el tamaño del arreglo debe ser un número entero (ejemplo: ent64[10])");
    lea rax, [rel str_215]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L797:
    ; L1383: tp_es_arr = 1;
    mov rax, 1
    mov qword [rel glob_tp_es_arr], rax
    ; L1384: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L1385: esperar(55);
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
    ; L1388: tp_es_arr = 0;
    mov rax, 0
    mov qword [rel glob_tp_es_arr], rax
    ; L1389: tp_count = 1;
    mov rax, 1
    mov qword [rel glob_tp_count], rax
    ; L1390: tp_tipo = 0;
    mov rax, 0
    mov qword [rel glob_tp_tipo], rax
    ; L1391: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L1392: saltar_tipo_rec();
    sub rsp, 32
    call hu_saltar_tipo_rec
    add rsp, 32
    add rsp, 8
    ret

global hu_em_shadow_pre
hu_em_shadow_pre:
    sub rsp, 8
    ; L1395: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L804
    ; L1396: em_texto("    sub rsp, 32\n");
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
    ; L1399: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L807
    ; L1400: em_texto("    add rsp, 32\n");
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
    ; L1403: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L810
    ; L1404: em_texto("    mov rcx, rax\n");
    lea rax, [rel str_218]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L809
.L810:
    ; L1406: em_texto("    mov rdi, rax\n");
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
    ; L1419: si t == 28 || t == 32:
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
    ; L1420: retornar 0;
    mov rax, 0
    jmp .Lret_811
.L813:
    ; L1421: si t == 29 || t == 30 || t == 31:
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
    ; L1422: retornar 6;
    mov rax, 6
    jmp .Lret_811
.L816:
    ; L1423: si t == 37:
    cmp r12, 37
    jne .L820
    ; L1424: retornar 1;
    mov rax, 1
    jmp .Lret_811
.L820:
    ; L1425: si t == 40:
    cmp r12, 40
    jne .L822
    ; L1426: retornar 3;
    mov rax, 3
    jmp .Lret_811
.L822:
    ; L1427: si t == 41:
    cmp r12, 41
    jne .L824
    ; L1428: retornar 4;
    mov rax, 4
    jmp .Lret_811
.L824:
    ; L1429: si t == 42:
    cmp r12, 42
    jne .L826
    ; L1430: retornar 5;
    mov rax, 5
    jmp .Lret_811
.L826:
    ; L1431: si t == 43:
    cmp r12, 43
    jne .L828
    ; L1432: retornar 7;
    mov rax, 7
    jmp .Lret_811
.L828:
    ; L1433: si t == 44:
    cmp r12, 44
    jne .L830
    ; L1434: retornar 8;
    mov rax, 8
    jmp .Lret_811
.L830:
    ; L1435: si t == 45:
    cmp r12, 45
    jne .L832
    ; L1436: retornar 9;
    mov rax, 9
    jmp .Lret_811
.L832:
    ; L1437: si t == 46:
    cmp r12, 46
    jne .L834
    ; L1438: retornar 10;
    mov rax, 10
    jmp .Lret_811
.L834:
    ; L1439: retornar -1;
    mov rax, 1
    neg rax
.Lret_811:
    pop r12
    ret

global hu_nombre_tipo
hu_nombre_tipo:
    push r12
    mov r12, rcx
    ; L1442: si t == 12:
    cmp r12, 12
    jne .L837
    ; L1443: retornar "logico";
    lea rax, [rel str_220]
    jmp .Lret_835
.L837:
    ; L1444: si t == 1 || t == 11:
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
    ; L1445: retornar "real64";
    lea rax, [rel str_221]
    jmp .Lret_835
.L839:
    ; L1446: si t == 3:
    cmp r12, 3
    jne .L842
    ; L1447: retornar "ent8";
    lea rax, [rel str_222]
    jmp .Lret_835
.L842:
    ; L1448: si t == 4:
    cmp r12, 4
    jne .L844
    ; L1449: retornar "ent16";
    lea rax, [rel str_223]
    jmp .Lret_835
.L844:
    ; L1450: si t == 5:
    cmp r12, 5
    jne .L846
    ; L1451: retornar "ent32";
    lea rax, [rel str_224]
    jmp .Lret_835
.L846:
    ; L1452: si t == 6:
    cmp r12, 6
    jne .L848
    ; L1453: retornar "nat8";
    lea rax, [rel str_225]
    jmp .Lret_835
.L848:
    ; L1454: si t == 7:
    cmp r12, 7
    jne .L850
    ; L1455: retornar "nat16";
    lea rax, [rel str_226]
    jmp .Lret_835
.L850:
    ; L1456: si t == 8:
    cmp r12, 8
    jne .L852
    ; L1457: retornar "nat32";
    lea rax, [rel str_227]
    jmp .Lret_835
.L852:
    ; L1458: si t == 9:
    cmp r12, 9
    jne .L854
    ; L1459: retornar "nat64";
    lea rax, [rel str_228]
    jmp .Lret_835
.L854:
    ; L1460: si t == 10:
    cmp r12, 10
    jne .L856
    ; L1461: retornar "real32";
    lea rax, [rel str_229]
    jmp .Lret_835
.L856:
    ; L1462: retornar "ent64";
    lea rax, [rel str_230]
.Lret_835:
    pop r12
    ret

global hu_es_flotante
hu_es_flotante:
    push r12
    mov r12, rcx
    ; L1465: si t == 1 || t == 10 || t == 11:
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
    ; L1466: retornar 1;
    mov rax, 1
    jmp .Lret_857
.L859:
    ; L1467: retornar 0;
    mov rax, 0
.Lret_857:
    pop r12
    ret

global hu_sin_signo
hu_sin_signo:
    push r12
    mov r12, rcx
    ; L1470: si t >= 6 && t <= 9:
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
    ; L1471: retornar 1;
    mov rax, 1
    jmp .Lret_862
.L864:
    ; L1472: retornar 0;
    mov rax, 0
.Lret_862:
    pop r12
    ret

global hu_tam_tipo
hu_tam_tipo:
    push r12
    mov r12, rcx
    ; L1475: si t >= 100:
    cmp r12, 100
    jl .L868
    ; L1476: retornar est_tam[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_tam]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_866
.L868:
    ; L1477: si t == 3 || t == 6:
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
    ; L1478: retornar 1;
    mov rax, 1
    jmp .Lret_866
.L870:
    ; L1479: si t == 4 || t == 7:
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
    ; L1480: retornar 2;
    mov rax, 2
    jmp .Lret_866
.L873:
    ; L1481: si t == 5 || t == 8 || t == 10:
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
    ; L1482: retornar 4;
    mov rax, 4
    jmp .Lret_866
.L876:
    ; L1483: retornar 8;
    mov rax, 8
.Lret_866:
    pop r12
    ret

global hu_alin_tipo
hu_alin_tipo:
    push r12
    mov r12, rcx
    ; L1486: si t >= 100:
    cmp r12, 100
    jl .L881
    ; L1487: retornar est_alin[t - 100];
    mov rax, r12
    sub rax, 100
    shl rax, 3
    lea rcx, [rel glob_est_alin]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_879
.L881:
    ; L1488: retornar tam_tipo(t);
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
    ; L1491: si t == 3 && (v < -128 || v > 127):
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
    ; L1492: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L884:
    ; L1493: si t == 4 && (v < -32768 || v > 32767):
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
    ; L1494: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L888:
    ; L1495: si t == 5 && (v < -2147483648 || v > 2147483647):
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
    ; L1496: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L892:
    ; L1497: si t == 6 && (v < 0 || v > 255):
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
    ; L1498: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L896:
    ; L1499: si t == 7 && (v < 0 || v > 65535):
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
    ; L1500: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L900:
    ; L1501: si t == 8 && (v < 0 || v > 4294967295):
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
    ; L1502: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L904:
    ; L1503: si t == 9 && lit_neg == 1:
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
    ; L1504: retornar 0;
    mov rax, 0
    jmp .Lret_882
.L908:
    ; L1505: retornar 1;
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
    ; L1509: si s == d:
    cmp r12, r13
    jne .L912
    ; L1510: retornar 1;
    mov rax, 1
    jmp .Lret_910
.L912:
    ; L1511: si s == 12:
    cmp r12, 12
    jne .L914
    ; L1512: si es_flotante(d) == 1:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L916
    ; L1513: retornar 0;
    mov rax, 0
    jmp .Lret_910
.L916:
    ; L1514: retornar 1;
    mov rax, 1
    jmp .Lret_910
.L914:
    ; L1515: si s == 10 && d == 1:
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
    ; L1516: retornar 1;
    mov rax, 1
    jmp .Lret_910
.L918:
    ; L1518: si d == 12:
    cmp r13, 12
    jne .L921
    ; L1519: retornar 0;
    mov rax, 0
    jmp .Lret_910
.L921:
    ; L1520: si es_flotante(s) == 1 || es_flotante(d) == 1:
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
    ; L1521: retornar 0;
    mov rax, 0
    jmp .Lret_910
.L923:
    ; L1522: si sin_signo(s) == sin_signo(d):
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
    ; L1523: si tam_tipo(s) <= tam_tipo(d):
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
    ; L1524: retornar 1;
    mov rax, 1
    jmp .Lret_910
.L928:
    ; L1525: retornar 0;
    mov rax, 0
    jmp .Lret_910
.L926:
    ; L1526: si sin_signo(s) == 1 && tam_tipo(s) < tam_tipo(d):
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
    ; L1527: retornar 1;
    mov rax, 1
    jmp .Lret_910
.L930:
    ; L1528: retornar 0;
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
    ; L1531: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1532: consola.escribir(":");
    lea rax, [rel str_231]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1533: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1534: si p > 0:
    cmp r14, 0
    jle .L934
    ; L1535: p -= 1;
    sub r14, 1
    jmp .L933
.L934:
.L933:
    ; L1536: consola.escribir_ent(linea_de(tok_ini[p]));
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
    ; L1537: consola.escribir(": error: no se convierte solo de ");
    lea rax, [rel str_232]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1538: consola.escribir(nombre_tipo(s));
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1539: consola.escribir(" a ");
    lea rax, [rel str_233]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1540: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1541: consola.escribir("; usa ");
    lea rax, [rel str_234]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1542: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1543: consola.escribir("(x)\n");
    lea rax, [rel str_235]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1544: sistema.terminalo(1);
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
    ; L1547: consola.escribir(ruta_fuente);
    mov rax, [rel glob_ruta_fuente]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1548: consola.escribir(":");
    lea rax, [rel str_236]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1549: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L1550: si p > 0:
    cmp r14, 0
    jle .L937
    ; L1551: p -= 1;
    sub r14, 1
    jmp .L936
.L937:
.L936:
    ; L1552: consola.escribir_ent(linea_de(tok_ini[p]));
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
    ; L1553: consola.escribir(": error: el numero ");
    lea rax, [rel str_237]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1554: consola.escribir_ent(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir_ent
    add rsp, 32
    ; L1555: consola.escribir(" no cabe en ");
    lea rax, [rel str_238]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1556: consola.escribir(nombre_tipo(d));
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_nombre_tipo
    add rsp, 32
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1557: consola.escribir("\n");
    lea rax, [rel str_239]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L1558: sistema.terminalo(1);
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
    ; L1563: si a == 12 && b == 2:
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
    ; L1564: si vb == 0 || vb == 1:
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
    ; L1565: retornar 12;
    mov rax, 12
    jmp .Lret_938
.L943:
    ; L1566: retornar 0;
    mov rax, 0
    jmp .Lret_938
.L940:
    ; L1567: si b == 12 && a == 2:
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
    ; L1568: si va == 0 || va == 1:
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
    ; L1569: retornar 12;
    mov rax, 12
    jmp .Lret_938
.L949:
    ; L1570: retornar 0;
    mov rax, 0
    jmp .Lret_938
.L946:
    ; L1571: si a == 2:
    cmp r12, 2
    jne .L952
    ; L1572: si b == 2:
    cmp r14, 2
    jne .L954
    ; L1573: retornar 2;
    mov rax, 2
    jmp .Lret_938
.L954:
    ; L1574: si es_flotante(b) == 0 && b != 9 && cabe_literal(b, va) == 0:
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
    ; L1575: retornar 0;
    mov rax, 0
    jmp .Lret_938
.L956:
    ; L1576: retornar b;
    mov rax, r14
    jmp .Lret_938
.L952:
    ; L1577: si b == 2:
    cmp r14, 2
    jne .L960
    ; L1578: si es_flotante(a) == 0 && a != 9 && cabe_literal(a, vb) == 0:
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
    ; L1579: retornar 0;
    mov rax, 0
    jmp .Lret_938
.L962:
    ; L1580: retornar a;
    mov rax, r12
    jmp .Lret_938
.L960:
    ; L1581: si a == 11 && es_flotante(b) == 1:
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
    ; L1582: retornar b;
    mov rax, r14
    jmp .Lret_938
.L966:
    ; L1583: si b == 11 && es_flotante(a) == 1:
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
    ; L1584: retornar a;
    mov rax, r12
    jmp .Lret_938
.L969:
    ; L1585: si amplia(a, b) == 1:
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
    ; L1586: retornar b;
    mov rax, r14
    jmp .Lret_938
.L972:
    ; L1587: si amplia(b, a) == 1:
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
    ; L1588: retornar a;
    mov rax, r12
    jmp .Lret_938
.L974:
    ; L1590: si es_flotante(a) == 0 && es_flotante(b) == 0 && a != 9 && b != 9:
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
    ; L1591: retornar 0;
    mov rax, 0
    jmp .Lret_938
.L976:
    ; L1592: error_prev("tipos incompatibles; convierte uno, por ejemplo con ent64(x) o real64(x)", 0, 0);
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
    ; L1593: retornar 0;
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
    ; L1596: si es_flotante(tipo_expr) == 1:
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L982
    ; L1597: error_prev("se esperaba un entero; usa ent64(x) para convertir un real", 0, 0);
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
    ; L1600: si tipo_expr != 0 && tipo_expr != 2:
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
    ; L1601: error_prev("se esperaba un texto", 0, 0);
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
    ; L1605: si t == 3:
    cmp r12, 3
    jne .L989
    ; L1606: em_texto("    movsx rax, al\n");
    lea rax, [rel str_243]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L989:
    cmp r12, 4
    jne .L990
    ; L1608: em_texto("    movsx rax, ax\n");
    lea rax, [rel str_244]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L990:
    cmp r12, 5
    jne .L991
    ; L1610: em_texto("    movsxd rax, eax\n");
    lea rax, [rel str_245]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L991:
    cmp r12, 6
    jne .L992
    ; L1612: em_texto("    movzx eax, al\n");
    lea rax, [rel str_246]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L992:
    cmp r12, 7
    jne .L993
    ; L1614: em_texto("    movzx eax, ax\n");
    lea rax, [rel str_247]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L988
.L993:
    cmp r12, 8
    jne .L994
    ; L1616: em_texto("    mov eax, eax\n");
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
    ; L1620: si t == 1:
    cmp r12, 1
    jne .L997
    ; L1621: em_texto("    movsd xmm0, ");
    lea rax, [rel str_249]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L997:
    cmp r12, 10
    jne .L998
    ; L1623: em_texto("    movss xmm0, ");
    lea rax, [rel str_250]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L998:
    cmp r12, 3
    jne .L999
    ; L1625: em_texto("    movsx rax, byte ");
    lea rax, [rel str_251]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L999:
    cmp r12, 4
    jne .L1000
    ; L1627: em_texto("    movsx rax, word ");
    lea rax, [rel str_252]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1000:
    cmp r12, 5
    jne .L1001
    ; L1629: em_texto("    movsxd rax, dword ");
    lea rax, [rel str_253]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1001:
    cmp r12, 6
    jne .L1002
    ; L1631: em_texto("    movzx eax, byte ");
    lea rax, [rel str_254]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1002:
    cmp r12, 7
    jne .L1003
    ; L1633: em_texto("    movzx eax, word ");
    lea rax, [rel str_255]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1003:
    cmp r12, 8
    jne .L1004
    ; L1635: em_texto("    mov eax, dword ");
    lea rax, [rel str_256]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L996
.L1004:
    ; L1637: em_texto("    mov rax, ");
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
    ; L1641: si t == 1:
    cmp r12, 1
    jne .L1007
    ; L1642: em_texto("    movsd [rcx], xmm0\n");
    lea rax, [rel str_258]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1007:
    cmp r12, 10
    jne .L1008
    ; L1644: em_texto("    movss [rcx], xmm0\n");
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
    ; L1646: em_texto("    mov [rcx], al\n");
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
    ; L1648: em_texto("    mov [rcx], ax\n");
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
    ; L1650: em_texto("    mov [rcx], eax\n");
    lea rax, [rel str_262]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1006
.L1011:
    ; L1652: em_texto("    mov [rcx], rax\n");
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
    ; L1655: variable b: ent64 = tam_tipo(t);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_tam_tipo
    add rsp, 32
    mov r14, rax
    ; L1656: si b == 1:
    cmp r14, 1
    jne .L1014
    ; L1657: retornar;
    jmp .Lret_1012
.L1014:
    ; L1658: si b == 2 || b == 4 || b == 8:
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
    ; L1659: em_texto("    shl ");
    lea rax, [rel str_264]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1660: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1661: si b == 2:
    cmp r14, 2
    jne .L1020
    ; L1662: em_texto(", 1\n");
    lea rax, [rel str_265]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1020:
    cmp r14, 4
    jne .L1021
    ; L1664: em_texto(", 2\n");
    lea rax, [rel str_266]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1019
.L1021:
    ; L1666: em_texto(", 3\n");
    lea rax, [rel str_267]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1019:
    jmp .L1015
.L1016:
    ; L1668: em_texto("    imul ");
    lea rax, [rel str_268]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1669: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1670: em_texto(", ");
    lea rax, [rel str_269]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1671: em_texto(reg);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1672: em_texto(", ");
    lea rax, [rel str_270]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1673: em_ent(b);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1674: em_nl();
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
    ; L1678: em_texto(mnem);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1679: si t == 10:
    cmp r13, 10
    jne .L1024
    ; L1680: em_texto("ss ");
    lea rax, [rel str_271]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1023
.L1024:
    ; L1682: em_texto("sd ");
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
    ; L1685: si es_flotante(t) == 0:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1027
    ; L1686: em_texto("    push rax\n");
    lea rax, [rel str_273]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1027:
    cmp r12, 10
    jne .L1028
    ; L1688: em_texto("    sub rsp, 8\n    movss [rsp], xmm0\n");
    lea rax, [rel str_274]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1026
.L1028:
    ; L1690: em_texto("    sub rsp, 8\n    movsd [rsp], xmm0\n");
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
    ; L1694: si r == 10:
    cmp r13, 10
    jne .L1031
    ; L1695: si a == 2:
    cmp r12, 2
    jne .L1033
    ; L1696: em_texto("    cvtsi2ss xmm1, qword [rsp]\n");
    lea rax, [rel str_276]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1032
.L1033:
    cmp r12, 11
    jne .L1034
    ; L1698: em_texto("    cvtsd2ss xmm1, [rsp]\n");
    lea rax, [rel str_277]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1032
.L1034:
    ; L1700: em_texto("    movss xmm1, [rsp]\n");
    lea rax, [rel str_278]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1032:
    jmp .L1030
.L1031:
    ; L1702: si a == 2:
    cmp r12, 2
    jne .L1036
    ; L1703: em_texto("    cvtsi2sd xmm1, qword [rsp]\n");
    lea rax, [rel str_279]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1035
.L1036:
    cmp r12, 10
    jne .L1037
    ; L1705: em_texto("    cvtss2sd xmm1, dword [rsp]\n");
    lea rax, [rel str_280]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1035
.L1037:
    ; L1707: em_texto("    movsd xmm1, [rsp]\n");
    lea rax, [rel str_281]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1035:
.L1030:
    ; L1708: em_texto("    add rsp, 8\n");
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
    ; L1712: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1713: si s == d:
    cmp r13, r12
    jne .L1040
    ; L1714: recortar_si_sucio(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
    ; L1715: retornar;
    jmp .Lret_1038
.L1040:
    ; L1716: si s == 2:
    cmp r13, 2
    jne .L1042
    ; L1717: si es_flotante(d) == 1:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1044
    ; L1718: si d == 10:
    cmp r12, 10
    jne .L1046
    ; L1719: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rax, [rel str_283]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1045
.L1046:
    ; L1721: em_texto("    cvtsi2sd xmm0, rax\n");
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
    ; L1723: error_no_cabe(lit_val, d);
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
    ; L1725: si d == 10:
    cmp r12, 10
    jne .L1050
    ; L1726: em_texto("    cvtsd2ss xmm0, xmm0\n");
    lea rax, [rel str_285]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1049
.L1050:
    cmp r12, 1
    je .L1051
    ; L1728: error_conversion(s, d);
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
    ; L1730: error_conversion(s, d);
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
    ; L1732: em_texto("    cvtss2sd xmm0, xmm0\n");
    lea rax, [rel str_286]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1041
.L1053:
    ; L1734: recortar_si_sucio(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_recortar_si_sucio
    add rsp, 32
.L1041:
    ; L1735: tipo_expr = d;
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
    ; L1738: si sucio == 1 && es_flotante(d) == 0 && tam_tipo(d) < 8:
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
    ; L1739: normalizar(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L1740: sucio = 0;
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
    ; L1744: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L1745: si es_flotante(t) == 0 && tam_tipo(t) < 8:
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
    ; L1746: sucio = 1;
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
    ; L1750: variable s: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r13, rax
    ; L1751: si es_flotante(d) == 1:
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1065
    ; L1752: si es_flotante(s) == 0:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1067
    ; L1753: si s == 9:
    cmp r13, 9
    jne .L1069
    ; L1754: em_nat64_a_real(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_nat64_a_real
    add rsp, 32
    jmp .L1068
.L1069:
    cmp r12, 10
    jne .L1070
    ; L1756: em_texto("    cvtsi2ss xmm0, rax\n");
    lea rax, [rel str_287]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1068
.L1070:
    ; L1758: em_texto("    cvtsi2sd xmm0, rax\n");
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
    ; L1760: em_texto("    cvtsd2ss xmm0, xmm0\n");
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
    ; L1762: em_texto("    cvtss2sd xmm0, xmm0\n");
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
    ; L1764: si s == 10:
    cmp r13, 10
    jne .L1076
    ; L1765: em_texto("    cvttss2si rax, xmm0\n");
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
    ; L1767: em_texto("    cvttsd2si rax, xmm0\n");
    lea rax, [rel str_292]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1075
.L1077:
.L1075:
    ; L1768: normalizar(d);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
.L1064:
    ; L1769: tipo_expr = d;
    mov rax, r12
    mov qword [rel glob_tipo_expr], rax
    ; L1770: sucio = 0;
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
    ; L1774: variable l_grande: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    ; L1775: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    ; L1776: em_texto("    test rax, rax\n    js .L");
    lea rax, [rel str_293]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1777: em_ent(l_grande);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1778: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L1779: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_294]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1780: em_texto("xmm0, rax\n    jmp .L");
    lea rax, [rel str_295]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1781: em_ent(l_fin);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1782: em_texto("\n.L");
    lea rax, [rel str_296]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1783: em_ent(l_grande);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1784: em_texto(":\n    mov rcx, rax\n    and ecx, 1\n    shr rax, 1\n    or  rax, rcx\n");
    lea rax, [rel str_297]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1785: em_con_sufijo("    cvtsi2", d);
    lea rax, [rel str_298]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1786: em_texto("xmm0, rax\n");
    lea rax, [rel str_299]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1787: em_con_sufijo("    add", d);
    lea rax, [rel str_300]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L1788: em_texto("xmm0, xmm0\n.L");
    lea rax, [rel str_301]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1789: em_ent(l_fin);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1790: em_texto(":\n");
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
    ; L1793: si num_cte >= 512:
    mov rax, [rel glob_num_cte]
    cmp rax, 512
    jl .L1081
    ; L1794: error_tok("demasiadas constantes reales");
    lea rax, [rel str_303]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1080
.L1081:
.L1080:
    ; L1795: cte_ini[num_cte] = ini;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_cte_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1796: cte_len[num_cte] = len;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_cte_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1797: cte_val[num_cte] = val;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, r14
    pop rdx
    lea rcx, [rel glob_cte_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1798: cte_32[num_cte] = 0;
    mov rax, [rel glob_num_cte]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cte_32]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L1799: num_cte += 1;
    add qword [rel glob_num_cte], 1
    ; L1800: retornar num_cte - 1;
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
    ; L1804: si t == 75:
    cmp r12, 75
    jne .L1084
    ; L1805: retornar 1;
    mov rax, 1
    jmp .Lret_1082
.L1084:
    ; L1806: si t == 74:
    cmp r12, 74
    jne .L1086
    ; L1807: retornar 2;
    mov rax, 2
    jmp .Lret_1082
.L1086:
    ; L1808: si t == 78:
    cmp r12, 78
    jne .L1088
    ; L1809: retornar 3;
    mov rax, 3
    jmp .Lret_1082
.L1088:
    ; L1810: si t == 79:
    cmp r12, 79
    jne .L1090
    ; L1811: retornar 4;
    mov rax, 4
    jmp .Lret_1082
.L1090:
    ; L1812: si t == 77:
    cmp r12, 77
    jne .L1092
    ; L1813: retornar 5;
    mov rax, 5
    jmp .Lret_1082
.L1092:
    ; L1814: si t == 64 || t == 65:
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
    ; L1815: retornar 6;
    mov rax, 6
    jmp .Lret_1082
.L1094:
    ; L1816: si t >= 60 && t <= 63:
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
    ; L1817: retornar 7;
    mov rax, 7
    jmp .Lret_1082
.L1097:
    ; L1818: si t == 81 || t == 82:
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
    ; L1819: retornar 8;
    mov rax, 8
    jmp .Lret_1082
.L1100:
    ; L1820: si t == 69 || t == 70:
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
    ; L1821: retornar 9;
    mov rax, 9
    jmp .Lret_1082
.L1103:
    ; L1822: si t >= 71 && t <= 73:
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
    ; L1823: retornar 10;
    mov rax, 10
    jmp .Lret_1082
.L1106:
    ; L1824: retornar 0;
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
    ; L1828: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L1110
    ; L1829: retornar 0;
    mov rax, 0
    jmp .Lret_1108
.L1110:
    ; L1830: variable t0: ent64 = tok_tipo[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L1831: variable t1: ent64 = tok_tipo[idx_tok + 1];
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L1832: si precedencia(t1) > nivel:
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    cmp rax, r12
    jle .L1112
    ; L1833: retornar 0;
    mov rax, 0
    jmp .Lret_1108
.L1112:
    ; L1834: si t0 == 4 || t0 == 6 || t0 == 7:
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
    ; L1835: retornar 1;
    mov rax, 1
    jmp .Lret_1108
.L1114:
    ; L1836: si t0 == 3 && t1 != 52 && t1 != 54 && t1 != 59:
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
    ; L1837: variable li: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1838: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1123
    ; L1839: si loc_es_arr[li] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1125
    ; L1840: retornar 0;
    mov rax, 0
    jmp .Lret_1108
.L1125:
    ; L1842: si loc_reg[li] > 0 || tam_tipo(loc_tipo[li]) == 8 || es_flotante(loc_tipo[li]) == 1:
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
    ; L1843: retornar 2;
    mov rax, 2
    jmp .Lret_1108
.L1127:
    ; L1844: retornar 0;
    mov rax, 0
    jmp .Lret_1108
.L1123:
    ; L1845: variable gi: ent64 = buscar_global(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1846: si gi != -1 && glob_es_arr[gi] == 0 && es_flotante(glob_tipo[gi]) == 1:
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
    ; L1847: retornar 3;
    mov rax, 3
    jmp .Lret_1108
.L1131:
    jmp .L1117
.L1118:
.L1117:
    ; L1848: retornar 0;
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
    ; L1852: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L1853: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1136
    ; L1854: em_texto("[rel glob_");
    lea rax, [rel str_304]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1855: em_rango(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L1856: em_texto("]");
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
    ; L1858: em_reg(loc_reg[li]);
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
    ; L1860: em_texto("[rbp - ");
    lea rax, [rel str_306]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1861: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1862: em_texto("]");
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
    ; L1866: em_texto(instr);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1867: si k == 1 && es_flotante(t) == 1:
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
    ; L1868: variable cid: ent64 = 0;
    mov r15, 0
    ; L1869: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1143
    ; L1870: cid = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    ; L1872: cid = registrar_cte(0, 0, tok_val[idx_tok]);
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
    ; L1873: si t == 10:
    cmp r14, 10
    jne .L1145
    ; L1874: cte_32[cid] = 1;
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
    ; L1875: em_texto("[rel flt_");
    lea rax, [rel str_308]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1876: em_ent(cid);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1877: em_texto("]");
    lea rax, [rel str_309]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1139
.L1140:
    cmp r13, 1
    jne .L1146
    ; L1879: em_ent(tok_val[idx_tok]);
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
    ; L1881: em_destino(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L1882: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L1883: avanzar();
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
    ; L1887: si op == 64:
    cmp r12, 64
    jne .L1149
    ; L1888: em_texto("e");
    lea rax, [rel str_310]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1148
.L1149:
    cmp r12, 65
    jne .L1150
    ; L1890: em_texto("ne");
    lea rax, [rel str_311]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1148
.L1150:
    cmp r13, 1
    jne .L1151
    ; L1892: si op == 60:
    cmp r12, 60
    jne .L1153
    ; L1893: em_texto("b");
    lea rax, [rel str_312]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1153:
    cmp r12, 62
    jne .L1154
    ; L1895: em_texto("be");
    lea rax, [rel str_313]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1154:
    cmp r12, 61
    jne .L1155
    ; L1897: em_texto("a");
    lea rax, [rel str_314]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1152
.L1155:
    ; L1899: em_texto("ae");
    lea rax, [rel str_315]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1152:
    jmp .L1148
.L1151:
    ; L1901: si op == 60:
    cmp r12, 60
    jne .L1157
    ; L1902: em_texto("l");
    lea rax, [rel str_316]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1157:
    cmp r12, 62
    jne .L1158
    ; L1904: em_texto("le");
    lea rax, [rel str_317]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1158:
    cmp r12, 61
    jne .L1159
    ; L1906: em_texto("g");
    lea rax, [rel str_318]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1156
.L1159:
    ; L1908: em_texto("ge");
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
    ; L1911: si op == 60:
    cmp r12, 60
    jne .L1162
    ; L1912: retornar 63;
    mov rax, 63
    jmp .Lret_1160
.L1162:
    ; L1913: si op == 63:
    cmp r12, 63
    jne .L1164
    ; L1914: retornar 60;
    mov rax, 60
    jmp .Lret_1160
.L1164:
    ; L1915: si op == 61:
    cmp r12, 61
    jne .L1166
    ; L1916: retornar 62;
    mov rax, 62
    jmp .Lret_1160
.L1166:
    ; L1917: si op == 62:
    cmp r12, 62
    jne .L1168
    ; L1918: retornar 61;
    mov rax, 61
    jmp .Lret_1160
.L1168:
    ; L1919: si op == 64:
    cmp r12, 64
    jne .L1170
    ; L1920: retornar 65;
    mov rax, 65
    jmp .Lret_1160
.L1170:
    ; L1921: retornar 64;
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
    ; L1924: em_texto("    set");
    lea rax, [rel str_320]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1925: si t == 9:
    cmp r13, 9
    jne .L1173
    ; L1926: em_cc(op, 1);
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
    ; L1928: em_cc(op, 0);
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
    ; L1929: em_texto(" al\n    movzx rax, al\n");
    lea rax, [rel str_321]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1930: tipo_expr = 12;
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
    ; L1934: si t == 10:
    cmp r13, 10
    jne .L1176
    ; L1935: em_texto("    ucomiss ");
    lea rax, [rel str_322]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1175
.L1176:
    ; L1937: em_texto("    ucomisd ");
    lea rax, [rel str_323]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1175:
    ; L1938: si op == 60 || op == 62:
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
    ; L1939: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_324]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1177
.L1178:
    ; L1941: em_texto("xmm1, xmm0\n");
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
    ; L1944: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    ; L1945: si op == 60 || op == 61:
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
    ; L1946: em_texto("    seta al\n");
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
    ; L1948: em_texto("    setae al\n");
    lea rax, [rel str_327]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1184:
    cmp r12, 64
    jne .L1186
    ; L1950: em_texto("    sete al\n    setnp cl\n    and al, cl\n");
    lea rax, [rel str_328]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1181
.L1186:
    ; L1952: em_texto("    setne al\n    setp cl\n    or  al, cl\n");
    lea rax, [rel str_329]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1181:
    ; L1953: em_texto("    movzx rax, al\n");
    lea rax, [rel str_330]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1954: tipo_expr = 12;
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
    ; L1958: em_ucomi(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_ucomi
    add rsp, 32
    ; L1959: si op == 60 || op == 61:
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
    ; L1960: em_texto("    jbe .L");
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
    ; L1962: em_texto("    jb .L");
    lea rax, [rel str_332]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1191:
    cmp r12, 64
    jne .L1193
    ; L1964: em_texto("    jp .L");
    lea rax, [rel str_333]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1965: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1966: em_texto("\n    jne .L");
    lea rax, [rel str_334]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1188
.L1193:
    ; L1968: variable si_v: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r15, rax
    ; L1969: em_texto("    jp .L");
    lea rax, [rel str_335]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1970: em_ent(si_v);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1971: em_texto("\n    je .L");
    lea rax, [rel str_336]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1972: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1973: em_texto("\n.L");
    lea rax, [rel str_337]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1974: em_ent(si_v);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1975: em_texto(":\n");
    lea rax, [rel str_338]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L1976: retornar;
    jmp .Lret_1187
.L1188:
    ; L1977: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L1978: em_nl();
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
    ; L1982: si op == 69:
    cmp r12, 69
    jne .L1196
    ; L1983: em_texto("    add rax, ");
    lea rax, [rel str_339]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1196:
    cmp r12, 70
    jne .L1197
    ; L1985: em_texto("    sub rax, ");
    lea rax, [rel str_340]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1197:
    cmp r12, 71
    jne .L1198
    ; L1987: em_texto("    imul rax, ");
    lea rax, [rel str_341]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1198:
    cmp r12, 77
    jne .L1199
    ; L1989: em_texto("    and rax, ");
    lea rax, [rel str_342]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1199:
    cmp r12, 78
    jne .L1200
    ; L1991: em_texto("    or  rax, ");
    lea rax, [rel str_343]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1200:
    cmp r12, 79
    jne .L1201
    ; L1993: em_texto("    xor rax, ");
    lea rax, [rel str_344]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1195
.L1201:
    ; L1995: em_texto("    cmp rax, ");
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
    ; L1998: si op == 81:
    cmp r12, 81
    jne .L1204
    ; L1999: em_texto("    shl rax, ");
    lea rax, [rel str_346]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1203
.L1204:
    cmp r13, 9
    jne .L1205
    ; L2001: em_texto("    shr rax, ");
    lea rax, [rel str_347]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1203
.L1205:
    ; L2003: em_texto("    sar rax, ");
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
    ; L2006: si t == 9:
    cmp r13, 9
    jne .L1208
    ; L2007: em_texto("    xor edx, edx\n    div rcx\n");
    lea rax, [rel str_349]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1207
.L1208:
    ; L2009: em_texto("    cqo\n    idiv rcx\n");
    lea rax, [rel str_350]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1207:
    ; L2010: si op == 73:
    cmp r12, 73
    jne .L1210
    ; L2011: em_texto("    mov rax, rdx\n");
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
    ; L2015: si precedencia(op) == 6 || precedencia(op) == 7:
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
    ; L2016: em_set_entero(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_entero
    add rsp, 32
    ; L2017: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2018: retornar;
    jmp .Lret_1211
.L1213:
    ; L2019: marcar_sucio(r);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    ; L2020: tipo_expr = r;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2022: si r == 12 && op != 77 && op != 78 && op != 79:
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
    ; L2023: tipo_expr = 0;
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
    ; L2026: si op == 69:
    cmp r12, 69
    jne .L1222
    ; L2027: lit_val = va + vb;
    mov rax, r13
    add rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1222:
    cmp r12, 70
    jne .L1223
    ; L2029: lit_val = va - vb;
    mov rax, r13
    sub rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1223:
    cmp r12, 71
    jne .L1224
    ; L2031: lit_val = va * vb;
    mov rax, r13
    imul rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1224:
    cmp r12, 77
    jne .L1225
    ; L2033: lit_val = va & vb;
    mov rax, r13
    and rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1225:
    cmp r12, 78
    jne .L1226
    ; L2035: lit_val = va | vb;
    mov rax, r13
    or  rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1226:
    cmp r12, 79
    jne .L1227
    ; L2037: lit_val = va ^ vb;
    mov rax, r13
    xor rax, r14
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1227:
    cmp r12, 81
    jne .L1228
    ; L2039: lit_val = va << vb;
    mov rax, r13
    mov rcx, r14
    shl rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1228:
    cmp r12, 82
    jne .L1229
    ; L2041: lit_val = va >> vb;
    mov rax, r13
    mov rcx, r14
    sar rax, cl
    mov qword [rel glob_lit_val], rax
    jmp .L1221
.L1229:
    ; L2043: lit_val = va;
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
    ; L2046: variable two63: nat64 = nat64(1) << 63;
    mov rax, 1
    shl rax, 63
    mov r13, rax
    ; L2047: variable dn: nat64 = nat64(d);
    mov rax, r12
    mov r14, rax
    ; L2048: variable anc: nat64 = two63 - nat64(1) - (two63 % dn);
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
    ; L2049: variable p: ent64 = 63;
    mov rax, 63
    mov [rbp - 8], rax
    ; L2050: variable q1: nat64 = two63 / anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov [rbp - 16], rax
    ; L2051: variable r1: nat64 = two63 % anc;
    mov rax, r13
    mov rcx, r15
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 24], rax
    ; L2052: variable q2: nat64 = two63 / dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov [rbp - 32], rax
    ; L2053: variable r2: nat64 = two63 % dn;
    mov rax, r13
    mov rcx, r14
    xor edx, edx
    div rcx
    mov rax, rdx
    mov [rbp - 40], rax
    ; L2054: variable listo: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L2055: mientras listo == 0:
.L1231:
    mov rax, [rbp - 48]
    cmp rax, 0
    jne .L1232
    ; L2056: p += 1;
    add qword [rbp - 8], 1
    ; L2057: q1 = q1 + q1;
    mov rax, [rbp - 16]
    add rax, [rbp - 16]
    mov qword [rbp - 16], rax
    ; L2058: r1 = r1 + r1;
    mov rax, [rbp - 24]
    add rax, [rbp - 24]
    mov qword [rbp - 24], rax
    ; L2059: si r1 >= anc:
    mov rax, [rbp - 24]
    cmp rax, r15
    jb .L1234
    ; L2060: q1 += nat64(1);
    mov rax, 1
    add qword [rbp - 16], rax
    ; L2061: r1 -= anc;
    mov rax, r15
    sub qword [rbp - 24], rax
    jmp .L1233
.L1234:
.L1233:
    ; L2062: q2 = q2 + q2;
    mov rax, [rbp - 32]
    add rax, [rbp - 32]
    mov qword [rbp - 32], rax
    ; L2063: r2 = r2 + r2;
    mov rax, [rbp - 40]
    add rax, [rbp - 40]
    mov qword [rbp - 40], rax
    ; L2064: si r2 >= dn:
    mov rax, [rbp - 40]
    cmp rax, r14
    jb .L1236
    ; L2065: q2 += nat64(1);
    mov rax, 1
    add qword [rbp - 32], rax
    ; L2066: r2 -= dn;
    mov rax, r14
    sub qword [rbp - 40], rax
    jmp .L1235
.L1236:
.L1235:
    ; L2067: variable delta: nat64 = dn - r2;
    mov rax, r14
    sub rax, [rbp - 40]
    mov [rbp - 56], rax
    ; L2068: si !(q1 < delta || (q1 == delta && r1 == nat64(0))):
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
    ; L2069: listo = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L1237
.L1238:
.L1237:
    jmp .L1231
.L1232:
    ; L2070: variable m_u: nat64 = q2 + nat64(1);
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rcx
    add rax, rcx
    mov [rbp - 64], rax
    ; L2071: mag_M = ent64(m_u);
    mov rax, [rbp - 64]
    mov qword [rel glob_mag_M], rax
    ; L2072: mag_s = p - 64;
    mov rax, [rbp - 8]
    sub rax, 64
    mov qword [rel glob_mag_s], rax
    ; L2073: si m_u >= two63:
    mov rax, [rbp - 64]
    cmp rax, r13
    jb .L1242
    ; L2074: mag_add = 1;
    mov rax, 1
    mov qword [rel glob_mag_add], rax
    jmp .L1241
.L1242:
    ; L2076: mag_add = 0;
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
    ; L2080: si op == 72 || op == 73:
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
    ; L2081: si es_flotante(ti) == 0 && opt_activo == 0:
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
    ; L2082: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1248:
    jmp .L1244
.L1245:
.L1244:
    ; L2083: variable k: ent64 = operando_simple(nivel);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    ; L2084: si k == 0 || ti == 11:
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
    ; L2085: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1251:
    ; L2086: si ti == 1 || ti == 10:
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
    ; L2087: retornar rapido_flotante(op, ti, k);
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
    ; L2088: si ti == 2 && k != 2:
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
    ; L2090: si tok_tipo[idx_tok] != 4:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    je .L1260
    ; L2091: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1260:
    jmp .L1256
.L1257:
.L1256:
    ; L2092: variable tb: ent64 = 2;
    mov rax, 2
    mov [rbp - 16], rax
    ; L2093: variable vb: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L2094: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1262
    ; L2095: si tok_tipo[idx_tok] == 7:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L1264
    ; L2096: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1264:
    ; L2097: si tok_tipo[idx_tok] == 6:
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    jne .L1266
    ; L2098: tb = 6;
    mov rax, 6
    mov qword [rbp - 16], rax
    jmp .L1265
.L1266:
.L1265:
    ; L2099: vb = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 24], rax
    ; L2101: si vb < 0 || vb > 2147483647:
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
    ; L2102: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1268:
    jmp .L1261
.L1262:
    mov rax, [rbp - 8]
    cmp rax, 2
    jne .L1270
    ; L2104: tb = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L2106: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1261:
    ; L2107: si es_flotante(tb) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1272
    ; L2108: retornar 0;
    mov rax, 0
    jmp .Lret_1243
.L1272:
    ; L2109: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L2110: si op == 81 || op == 82:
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
    ; L2111: r = ti;
    mov rax, r13
    mov qword [rbp - 32], rax
    jmp .L1273
.L1274:
    ; L2113: r = unir(ti, vi, tb, vb);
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
    ; L2114: si op == 72 || op == 73:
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
    ; L2115: si opt_activo == 1 && k == 1 && vb >= 1 && r != 9:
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
    ; L2116: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2117: si vb == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L1285
    ; L2118: si op == 73:
    cmp r12, 73
    jne .L1287
    ; L2119: em_texto("    xor eax, eax\n");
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
    ; L2121: calc_magico_sig(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_calc_magico_sig
    add rsp, 32
    ; L2122: em_texto("    mov r8, rax\n    mov rcx, ");
    lea rax, [rel str_353]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2123: em_ent(mag_M);
    mov rax, [rel glob_mag_M]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2124: em_texto("\n    imul rcx\n");
    lea rax, [rel str_354]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2125: si mag_add == 1:
    mov rax, [rel glob_mag_add]
    cmp rax, 1
    jne .L1289
    ; L2126: em_texto("    add rdx, r8\n");
    lea rax, [rel str_355]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1288
.L1289:
.L1288:
    ; L2127: si mag_s > 0:
    mov rax, [rel glob_mag_s]
    cmp rax, 0
    jle .L1291
    ; L2128: em_texto("    sar rdx, ");
    lea rax, [rel str_356]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2129: em_ent(mag_s);
    mov rax, [rel glob_mag_s]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2130: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1290
.L1291:
.L1290:
    ; L2131: em_texto("    mov rcx, r8\n    sar rcx, 63\n    sub rdx, rcx\n");
    lea rax, [rel str_357]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2132: si op == 72:
    cmp r12, 72
    jne .L1293
    ; L2133: em_texto("    mov rax, rdx\n");
    lea rax, [rel str_358]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1292
.L1293:
    ; L2135: em_texto("    imul rdx, rdx, ");
    lea rax, [rel str_359]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2136: em_ent(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2137: em_texto("\n    sub r8, rdx\n    mov rax, r8\n");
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
    ; L2139: em_texto("    mov rcx, ");
    lea rax, [rel str_361]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2140: em_ent(vb);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2141: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2142: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2143: em_division(op, r);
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
    ; L2145: em_con_operando("    mov rcx, ", k, 0);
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
    ; L2146: em_division(op, r);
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
    ; L2148: retornar 0;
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
    ; L2150: si k == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1300
    ; L2151: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2152: em_ent(vb % 64);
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
    ; L2153: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2154: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1299
.L1300:
    ; L2156: em_con_operando("    mov rcx, ", k, 0);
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
    ; L2157: em_desplaza(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2158: em_texto("cl\n");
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
    ; L2160: si vb == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1312
    ; L2161: em_texto("    xor eax, eax\n");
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
    ; L2163: em_texto("    shl rax, 1\n");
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
    ; L2165: em_texto("    lea rax, [rax + rax*2]\n");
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
    ; L2167: em_texto("    shl rax, 2\n");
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
    ; L2169: em_texto("    lea rax, [rax + rax*4]\n");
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
    ; L2171: em_texto("    shl rax, 3\n");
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
    ; L2173: em_texto("    lea rax, [rax + rax*8]\n");
    lea rax, [rel str_371]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1311
.L1318:
.L1311:
    ; L2174: avanzar();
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
    ; L2176: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L1276
.L1319:
    ; L2178: em_mnemonico(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L2179: em_con_operando("", k, 0);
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
    ; L2180: plegar_literal(op, vi, vb);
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
    ; L2181: cerrar_entero(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 32]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    ; L2182: retornar 1;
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
    ; L2185: si k == 1:
    cmp r14, 1
    jne .L1325
    ; L2186: si tok_tipo[idx_tok] != 7 && (tok_tipo[idx_tok] != 4 || tok_val[idx_tok] < 0):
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
    ; L2187: retornar 0;
    mov rax, 0
    jmp .Lret_1323
.L1327:
    jmp .L1324
.L1325:
    cmp r14, 2
    jne .L1330
    ; L2189: si loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])] != t:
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
    ; L2190: retornar 0;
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
    ; L2192: retornar 0;
    mov rax, 0
    jmp .Lret_1323
.L1333:
.L1324:
    ; L2193: si precedencia(op) == 6 || precedencia(op) == 7:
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
    ; L2194: si t == 10:
    cmp r13, 10
    jne .L1338
    ; L2195: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_373]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2196: em_con_operando("    movss xmm0, ", k, t);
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
    ; L2198: em_texto("    movapd xmm1, xmm0\n");
    lea rax, [rel str_375]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2199: em_con_operando("    movsd xmm0, ", k, t);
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
    ; L2200: em_set_flotante(op, t);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    ; L2201: retornar 1;
    mov rax, 1
    jmp .Lret_1323
.L1335:
    ; L2202: si op == 69:
    cmp r12, 69
    jne .L1340
    ; L2203: em_con_sufijo("    add", t);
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
    ; L2205: em_con_sufijo("    sub", t);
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
    ; L2207: em_con_sufijo("    mul", t);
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
    ; L2209: em_con_sufijo("    div", t);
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
    ; L2211: error_prev("este operador solo acepta enteros", 0, 0);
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
    ; L2212: em_con_operando("xmm0, ", k, t);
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
    ; L2213: tipo_expr = t;
    mov rax, r13
    mov qword [rel glob_tipo_expr], rax
    ; L2214: retornar 1;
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
    ; L2218: variable tb: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r15, rax
    ; L2219: variable vb: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 8], rax
    ; L2220: si op == 81 || op == 82:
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
    ; L2221: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2222: em_texto("    mov rcx, rax\n    pop rax\n");
    lea rax, [rel str_383]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2223: em_desplaza(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L2224: em_texto("cl\n");
    lea rax, [rel str_384]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2225: cerrar_entero(op, ti);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_cerrar_entero
    add rsp, 32
    ; L2226: retornar;
    jmp .Lret_1344
.L1346:
    ; L2227: variable r: ent64 = unir(ti, vi, tb, vb);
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
    ; L2228: si es_flotante(r) == 1:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1349
    ; L2229: si r == 11:
    mov rax, [rbp - 16]
    cmp rax, 11
    jne .L1351
    ; L2230: r = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1350
.L1351:
.L1350:
    ; L2231: convertir_a(r);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2232: em_pop_flotante(ti, r);
    mov rax, r13
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L2233: combinar_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, [rbp - 16]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_combinar_flotante
    add rsp, 32
    ; L2234: retornar;
    jmp .Lret_1344
.L1349:
    ; L2235: em_texto("    pop rcx\n");
    lea rax, [rel str_385]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2236: si op == 70:
    cmp r12, 70
    jne .L1353
    ; L2237: em_texto("    xchg rax, rcx\n    sub rax, rcx\n");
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
    ; L2239: em_texto("    xchg rax, rcx\n");
    lea rax, [rel str_387]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2240: em_division(op, r);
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
    ; L2242: em_texto("    cmp rcx, rax\n");
    lea rax, [rel str_388]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1352
.L1356:
    ; L2244: em_mnemonico(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L2245: em_texto("rcx\n");
    lea rax, [rel str_389]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1352:
    ; L2246: plegar_literal(op, vi, vb);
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
    ; L2248: si r == 2 && (op == 72 || op == 73):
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
    ; L2249: r = 0;
    mov rax, 0
    mov qword [rbp - 16], rax
    jmp .L1358
.L1359:
.L1358:
    ; L2250: cerrar_entero(op, r);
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
    ; L2254: si precedencia(op) == 6 || precedencia(op) == 7:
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
    ; L2255: em_set_flotante(op, r);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_set_flotante
    add rsp, 32
    ; L2256: retornar;
    jmp .Lret_1362
.L1364:
    ; L2257: si op == 69:
    cmp r12, 69
    jne .L1367
    ; L2258: em_con_sufijo("    add", r);
    lea rax, [rel str_390]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L2259: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_391]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1366
.L1367:
    cmp r12, 71
    jne .L1368
    ; L2261: em_con_sufijo("    mul", r);
    lea rax, [rel str_392]
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L2262: em_texto("xmm0, xmm1\n");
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
    ; L2264: si op == 70:
    cmp r12, 70
    jne .L1372
    ; L2265: em_con_sufijo("    sub", r);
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
    ; L2267: em_con_sufijo("    div", r);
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
    ; L2268: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rax, [rel str_396]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1366
.L1369:
    ; L2270: error_prev("este operador solo acepta enteros", 0, 0);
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
    ; L2271: tipo_expr = r;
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
    ; L2274: parse_or();
    sub rsp, 32
    call hu_parse_or
    add rsp, 32
    add rsp, 8
    ret

global hu_parse_or
hu_parse_or:
    push r12
    ; L2277: parse_and();
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
    ; L2278: mientras tt() == 75:
.L1375:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 75
    jne .L1376
    ; L2279: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2280: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2281: variable etq: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2282: em_texto("    test rax, rax\n    jnz .L");
    lea rax, [rel str_398]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2283: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2284: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2285: parse_and();
    sub rsp, 32
    call hu_parse_and
    add rsp, 32
    ; L2286: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2287: em_texto(".L");
    lea rax, [rel str_399]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2288: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2289: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_400]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2290: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2291: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1375
.L1376:
    pop r12
    ret

global hu_parse_and
hu_parse_and:
    push r12
    ; L2294: parse_binario(3);
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2295: mientras tt() == 74:
.L1378:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 74
    jne .L1379
    ; L2296: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2297: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2298: variable etq: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2299: em_texto("    test rax, rax\n    jz .L");
    lea rax, [rel str_401]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2300: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2301: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2302: parse_binario(3);
    mov rax, 3
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2303: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2304: em_texto(".L");
    lea rax, [rel str_402]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2305: em_ent(etq);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2306: em_texto(":\n    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_403]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2307: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2308: sucio = 0;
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
    ; L2311: si nivel >= 10:
    cmp r12, 10
    jl .L1382
    ; L2312: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    jmp .L1381
.L1382:
    ; L2314: parse_binario(nivel + 1);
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
    ; L2318: parse_operando(nivel);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    ; L2319: mientras precedencia(tt()) == nivel:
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
    ; L2320: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r13, rax
    ; L2321: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L2322: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L2324: si nivel == 3 || nivel == 4 || nivel == 5 || nivel == 8:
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
    ; L2325: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1386
.L1387:
.L1386:
    ; L2326: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2327: si binario_rapido(op, ti, vi, nivel) == 0:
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
    ; L2328: em_push(ti);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L2329: parse_operando(nivel);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_operando
    add rsp, 32
    ; L2330: si nivel == 3 || nivel == 4 || nivel == 5:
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
    ; L2331: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1393
.L1394:
.L1393:
    ; L2332: combinar(op, ti, vi);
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
    ; L2335: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L1399
    ; L2336: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2337: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2338: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1401
    ; L2339: em_texto("    movd eax, xmm0\n    btc eax, 31\n    movd xmm0, eax\n");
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
    ; L2341: em_texto("    movq rax, xmm0\n    btc rax, 63\n    movq xmm0, rax\n");
    lea rax, [rel str_405]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1400
.L1402:
    ; L2343: em_texto("    neg rax\n");
    lea rax, [rel str_406]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2344: si tipo_expr == 12:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 12
    jne .L1404
    ; L2345: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1403
.L1404:
.L1403:
    ; L2346: si tipo_expr == 2:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 2
    jne .L1406
    ; L2347: lit_val = 0 - lit_val;
    mov rax, 0
    push rax
    mov rax, [rel glob_lit_val]
    pop rcx
    xchg rax, rcx
    sub rax, rcx
    mov qword [rel glob_lit_val], rax
    ; L2348: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    jmp .L1405
.L1406:
    ; L2350: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
.L1405:
.L1400:
    ; L2351: retornar;
    jmp .Lret_1397
.L1399:
    ; L2352: si tt() == 80:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 80
    jne .L1408
    ; L2353: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2354: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2355: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2356: em_texto("    not rax\n");
    lea rax, [rel str_407]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2357: si tipo_expr == 2 || tipo_expr == 12:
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
    ; L2358: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    jmp .L1409
.L1410:
.L1409:
    ; L2359: marcar_sucio(tipo_expr);
    mov rax, [rel glob_tipo_expr]
    mov rcx, rax
    sub rsp, 32
    call hu_marcar_sucio
    add rsp, 32
    ; L2360: retornar;
    jmp .Lret_1397
.L1408:
    ; L2361: si tt() == 76:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 76
    jne .L1413
    ; L2362: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2363: parse_unario();
    sub rsp, 32
    call hu_parse_unario
    add rsp, 32
    ; L2364: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2365: em_texto("    test rax, rax\n    sete al\n    movzx rax, al\n");
    lea rax, [rel str_408]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2366: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2367: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2368: retornar;
    jmp .Lret_1397
.L1413:
    ; L2369: parse_primario();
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
    ; L2372: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L2373: tipo_expr = 0;
    mov rax, 0
    mov qword [rel glob_tipo_expr], rax
    ; L2374: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L2375: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2376: si t == 4:
    cmp r12, 4
    jne .L1416
    ; L2377: lit_val = tok_val[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_lit_val], rax
    ; L2378: em_texto("    mov rax, ");
    lea rax, [rel str_409]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2379: em_ent(lit_val);
    mov rax, [rel glob_lit_val]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2380: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2381: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    ; L2382: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2383: retornar;
    jmp .Lret_1414
.L1416:
    ; L2384: si t == 6:
    cmp r12, 6
    jne .L1418
    ; L2385: em_texto("    mov rax, ");
    lea rax, [rel str_410]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2386: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2387: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2388: tipo_expr = 6;
    mov rax, 6
    mov qword [rel glob_tipo_expr], rax
    ; L2389: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2390: retornar;
    jmp .Lret_1414
.L1418:
    ; L2391: si t == 7:
    cmp r12, 7
    jne .L1420
    ; L2392: variable cid: ent64 = registrar_cte(tok_ini[idx_tok], tok_len[idx_tok], 0);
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
    ; L2393: em_texto("    movsd xmm0, [rel flt_");
    lea rax, [rel str_411]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2394: em_ent(cid);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2395: em_texto("]\n");
    lea rax, [rel str_412]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2396: tipo_expr = 11;
    mov rax, 11
    mov qword [rel glob_tipo_expr], rax
    ; L2397: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2398: retornar;
    jmp .Lret_1414
.L1420:
    ; L2399: si t == 25:
    cmp r12, 25
    jne .L1422
    ; L2400: em_texto("    mov rax, 1\n");
    lea rax, [rel str_413]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2401: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2402: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2403: retornar;
    jmp .Lret_1414
.L1422:
    ; L2404: si t == 26:
    cmp r12, 26
    jne .L1424
    ; L2405: em_texto("    xor rax, rax\n");
    lea rax, [rel str_414]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2406: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2407: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2408: retornar;
    jmp .Lret_1414
.L1424:
    ; L2409: si t == 27:
    cmp r12, 27
    jne .L1426
    ; L2410: em_texto("    xor rax, rax\n");
    lea rax, [rel str_415]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2411: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2412: retornar;
    jmp .Lret_1414
.L1426:
    ; L2413: si tipo_de_token(t) != -1 && t != 32:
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
    ; L2414: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2415: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2416: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2417: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2418: si t == 31:
    cmp r12, 31
    jne .L1431
    ; L2419: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2420: em_texto("    test rax, rax\n    setne al\n    movzx rax, al\n");
    lea rax, [rel str_416]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2421: tipo_expr = 12;
    mov rax, 12
    mov qword [rel glob_tipo_expr], rax
    ; L2422: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1430
.L1431:
    ; L2424: convertir_explicito(tipo_de_token(t));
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
    ; L2425: retornar;
    jmp .Lret_1414
.L1428:
    ; L2426: si t == 36:
    cmp r12, 36
    jne .L1433
    ; L2427: parse_dir();
    sub rsp, 32
    call hu_parse_dir
    add rsp, 32
    ; L2428: retornar;
    jmp .Lret_1414
.L1433:
    ; L2429: si t == 5:
    cmp r12, 5
    jne .L1435
    ; L2430: variable sid: ent64 = registrar_cad(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2431: em_texto("    lea rax, [rel str_");
    lea rax, [rel str_417]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2432: em_ent(sid);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2433: em_texto("]\n");
    lea rax, [rel str_418]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2434: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2435: retornar;
    jmp .Lret_1414
.L1435:
    ; L2436: si t == 52:
    cmp r12, 52
    jne .L1437
    ; L2437: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2438: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2439: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2440: retornar;
    jmp .Lret_1414
.L1437:
    ; L2441: si t == 3:
    cmp r12, 3
    jne .L1439
    ; L2442: parse_nombre();
    sub rsp, 32
    call hu_parse_nombre
    add rsp, 32
    ; L2443: retornar;
    jmp .Lret_1414
.L1439:
    ; L2444: error_tok("error de sintaxis");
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
    ; L2447: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2448: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2449: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L2450: variable d_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2451: variable d_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2452: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2453: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2454: variable li: ent64 = buscar_local_idx(d_ini, d_len);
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
    ; L2455: si li == -1 && buscar_global(d_ini, d_len) == -1:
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
    ; L2456: error_prev("identificador no declarado", d_ini, d_len);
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
    ; L2457: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1445
    ; L2458: em_texto("    lea rax, [rbp - ");
    lea rax, [rel str_421]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2459: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2460: em_texto("]\n");
    lea rax, [rel str_422]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1444
.L1445:
    ; L2462: em_texto("    lea rax, [rel glob_");
    lea rax, [rel str_423]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2463: em_rango(d_ini, d_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2464: em_texto("]\n");
    lea rax, [rel str_424]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1444:
    ; L2465: tipo_expr = 0;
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
    ; L2468: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L2469: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L2470: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2471: si tt() == 59:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L1448
    ; L2472: variable li_e: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2473: variable gi_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov r15, rax
    ; L2474: variable te_e: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 8], rax
    ; L2475: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1450
    ; L2476: si loc_es_arr[li_e] == 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1452
    ; L2477: te_e = loc_tipo[li_e];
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
    ; L2479: gi_e = buscar_global(n_ini, n_len);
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
    ; L2480: si gi_e != -1 && glob_es_arr[gi_e] == 0:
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
    ; L2481: te_e = glob_tipo[gi_e];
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
    ; L2482: si te_e >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1457
    ; L2483: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2484: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L2485: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L2486: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L2487: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2488: variable s_idx: ent64 = te_e - 100;
    mov rax, [rbp - 8]
    sub rax, 100
    mov [rbp - 32], rax
    ; L2489: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1459
    ; L2490: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1461
    ; L2491: em_texto("    lea rax, [rbp - ");
    lea rax, [rel str_425]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2492: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2493: em_texto("]\n");
    lea rax, [rel str_426]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1460
.L1461:
    ; L2495: em_texto("    lea rax, [rel glob_");
    lea rax, [rel str_427]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2496: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2497: em_texto("]\n");
    lea rax, [rel str_428]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1460:
    ; L2498: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L2499: retornar;
    jmp .Lret_1446
.L1459:
    ; L2500: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L2501: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1463
    ; L2502: error_prev("campo desconocido en estructura", m_ini, m_len);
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
    ; L2503: si li_e != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1465
    ; L2504: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_430]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2505: em_ent(loc_off[li_e]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2506: em_texto("]\n");
    lea rax, [rel str_431]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1464
.L1465:
    ; L2508: em_texto("    lea rcx, [rel glob_");
    lea rax, [rel str_432]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2509: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2510: em_texto("]\n");
    lea rax, [rel str_433]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1464:
    ; L2511: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1467
    ; L2512: em_texto("    add rcx, ");
    lea rax, [rel str_434]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2513: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2514: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1466
.L1467:
.L1466:
    ; L2515: em_carga(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2516: em_texto("[rcx]\n");
    lea rax, [rel str_435]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2517: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2518: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2519: retornar;
    jmp .Lret_1446
.L1457:
    ; L2520: parse_llamada_modulo(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_modulo
    add rsp, 32
    ; L2521: retornar;
    jmp .Lret_1446
.L1448:
    ; L2522: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1469
    ; L2523: parse_llamada_funcion(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_llamada_funcion
    add rsp, 32
    ; L2524: retornar;
    jmp .Lret_1446
.L1469:
    ; L2525: si tt() == 54:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 54
    jne .L1471
    ; L2526: parse_elemento(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_parse_elemento
    add rsp, 32
    ; L2527: retornar;
    jmp .Lret_1446
.L1471:
    ; L2528: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2529: si li != -1:
    mov rax, [rbp - 48]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1473
    ; L2530: si loc_es_arr[li] == 1:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1475
    ; L2531: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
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
    ; L2532: si loc_reg[li] > 0:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1477
    ; L2533: em_texto("    mov rax, ");
    lea rax, [rel str_437]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2534: em_reg(loc_reg[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2535: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2536: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    jmp .L1476
.L1477:
    ; L2538: em_carga(loc_tipo[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2539: em_texto("[rbp - ");
    lea rax, [rel str_438]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2540: em_ent(loc_off[li]);
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2541: em_texto("]\n");
    lea rax, [rel str_439]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2542: tipo_expr = loc_tipo[li];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1476:
    ; L2543: retornar;
    jmp .Lret_1446
.L1473:
    ; L2544: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2545: si gi != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1479
    ; L2546: variable tg: ent64 = glob_tipo[gi];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L2547: si glob_es_arr[gi] == 1:
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1481
    ; L2548: error_prev("es un arreglo; usa a[i] o dir(a) para su direccion:", n_ini, n_len);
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
    ; L2549: em_carga(tg);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2550: em_texto("[rel glob_");
    lea rax, [rel str_441]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2551: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2552: em_texto("]\n");
    lea rax, [rel str_442]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2553: tipo_expr = tg;
    mov rax, [rbp - 64]
    mov qword [rel glob_tipo_expr], rax
    ; L2554: retornar;
    jmp .Lret_1446
.L1479:
    ; L2555: variable ci: ent64 = buscar_cglob(n_ini, n_len);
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
    ; L2556: si ci != -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1483
    ; L2557: variable cv: ent64 = cglob_val[ci];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 80], rax
    ; L2558: si cv == 0:
    mov rax, [rbp - 80]
    cmp rax, 0
    jne .L1485
    ; L2559: em_texto("    xor eax, eax\n");
    lea rax, [rel str_443]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1484
.L1485:
    ; L2561: em_texto("    mov rax, ");
    lea rax, [rel str_444]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2562: em_ent(cv);
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2563: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.L1484:
    ; L2564: si cglob_tipo[ci] == 0:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1487
    ; L2565: tipo_expr = 2;
    mov rax, 2
    mov qword [rel glob_tipo_expr], rax
    jmp .L1486
.L1487:
    ; L2567: tipo_expr = cglob_tipo[ci];
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_cglob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
.L1486:
    ; L2568: lit_val = cv;
    mov rax, [rbp - 80]
    mov qword [rel glob_lit_val], rax
    ; L2569: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2570: retornar;
    jmp .Lret_1446
.L1483:
    ; L2571: si es_pendiente(n_ini, n_len):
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
    ; L2572: error_prev("aún no está implementado en Xochiquetzal:", n_ini, n_len);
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
    ; L2573: error_prev("identificador no declarado (decláralo con 'variable' o 'global')", n_ini, n_len);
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
    ; L2576: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L1492
    ; L2577: si k == 0:
    cmp r12, 0
    jne .L1494
    ; L2578: em_texto("    pop rcx\n");
    lea rax, [rel str_447]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1494:
    cmp r12, 1
    jne .L1495
    ; L2580: em_texto("    pop rdx\n");
    lea rax, [rel str_448]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1495:
    cmp r12, 2
    jne .L1496
    ; L2582: em_texto("    pop r8\n");
    lea rax, [rel str_449]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1493
.L1496:
    ; L2584: em_texto("    pop r9\n");
    lea rax, [rel str_450]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1493:
    jmp .L1491
.L1492:
    ; L2586: si k == 0:
    cmp r12, 0
    jne .L1498
    ; L2587: em_texto("    pop rdi\n");
    lea rax, [rel str_451]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1498:
    cmp r12, 1
    jne .L1499
    ; L2589: em_texto("    pop rsi\n");
    lea rax, [rel str_452]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1499:
    cmp r12, 2
    jne .L1500
    ; L2591: em_texto("    pop rdx\n");
    lea rax, [rel str_453]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1497
.L1500:
    ; L2593: em_texto("    pop rcx\n");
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
    ; L2596: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2597: variable fj: ent64 = buscar_func(n_ini, n_len);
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
    ; L2598: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1503
    ; L2599: error_prev("función no declarada", n_ini, n_len);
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
    ; L2600: si contar_args() != func_npar[fj]:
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
    ; L2601: error_prev("número de argumentos incorrecto en", n_ini, n_len);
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
    ; L2602: si opt_activo == 1 && func_npar[fj] == 1:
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
    ; L2603: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2604: convertir_a(func_ptipo[fj * 4]);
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
    ; L2605: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1510
    ; L2606: em_texto("    movd eax, xmm0\n");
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
    ; L2608: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_458]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1509
.L1511:
.L1509:
    ; L2609: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2610: em_poner_arg0();
    sub rsp, 32
    call hu_em_poner_arg0
    add rsp, 32
    ; L2611: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2612: em_texto("    call hu_");
    lea rax, [rel str_459]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2613: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2614: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2615: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2616: tipo_expr = func_rtipo[fj];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2617: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2618: retornar;
    jmp .Lret_1501
.L1507:
    ; L2619: variable nargs: ent64 = 0;
    mov r15, 0
    ; L2620: mientras tt() != 53 && tt() != 0:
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
    ; L2621: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2622: convertir_a(func_ptipo[fj * 4 + nargs]);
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
    ; L2624: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1516
    ; L2625: em_texto("    movd eax, xmm0\n");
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
    ; L2627: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_461]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1515
.L1517:
.L1515:
    ; L2628: em_texto("    push rax\n");
    lea rax, [rel str_462]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2629: nargs += 1;
    add r15, 1
    ; L2630: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1519
    ; L2631: esperar(58);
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
    ; L2632: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2633: variable k: ent64 = nargs;
    mov rax, r15
    mov [rbp - 8], rax
    ; L2634: mientras k > 0:
.L1520:
    mov rax, [rbp - 8]
    cmp rax, 0
    jle .L1521
    ; L2635: k -= 1;
    sub qword [rbp - 8], 1
    ; L2636: em_pop_arg(k);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1520
.L1521:
    ; L2637: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2638: em_texto("    call hu_");
    lea rax, [rel str_463]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2639: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2640: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2641: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2642: tipo_expr = func_rtipo[fj];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2643: sucio = 0;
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
    ; L2646: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2647: variable fj: ent64 = buscar_metodo(s_idx, m_ini, m_len);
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
    ; L2648: si fj == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1524
    ; L2649: error_prev("método no declarado en la estructura", m_ini, m_len);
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
    ; L2650: si (1 + contar_args()) != func_npar[fj]:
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
    ; L2651: error_prev("número de argumentos incorrecto en", m_ini, m_len);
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
    ; L2652: em_texto("    push rax\n");
    lea rax, [rel str_466]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2653: variable nargs: ent64 = 1;
    mov rax, 1
    mov [rbp - 8], rax
    ; L2654: mientras tt() != 53 && tt() != 0:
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
    ; L2655: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2656: convertir_a(func_ptipo[fj * 4 + nargs]);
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
    ; L2657: si tipo_expr == 10:
    mov rax, [rel glob_tipo_expr]
    cmp rax, 10
    jne .L1531
    ; L2658: em_texto("    movd eax, xmm0\n");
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
    ; L2660: em_texto("    movq rax, xmm0\n");
    lea rax, [rel str_468]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1530
.L1532:
.L1530:
    ; L2661: em_texto("    push rax\n");
    lea rax, [rel str_469]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2662: nargs += 1;
    add qword [rbp - 8], 1
    ; L2663: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L1534
    ; L2664: esperar(58);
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
    ; L2665: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2666: variable k: ent64 = nargs;
    mov rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L2667: mientras k > 0:
.L1535:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L1536
    ; L2668: k -= 1;
    sub qword [rbp - 16], 1
    ; L2669: em_pop_arg(k);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_pop_arg
    add rsp, 32
    jmp .L1535
.L1536:
    ; L2670: em_shadow_pre();
    sub rsp, 32
    call hu_em_shadow_pre
    add rsp, 32
    ; L2671: em_texto("    call hu_");
    lea rax, [rel str_470]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2672: em_rango(est_ini[s_idx], est_len[s_idx]);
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
    ; L2673: em_texto("__");
    lea rax, [rel str_471]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2674: em_rango(m_ini, m_len);
    mov rax, r13
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2675: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2676: em_shadow_post();
    sub rsp, 32
    call hu_em_shadow_post
    add rsp, 32
    ; L2677: tipo_expr = func_rtipo[fj];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2678: sucio = 0;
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
    ; L2682: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2683: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1539
    ; L2684: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1541
    ; L2685: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_472]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2686: em_ent(loc_off[li]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2687: em_texto("]\n");
    lea rax, [rel str_473]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2688: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1541:
    ; L2689: em_texto("    mov rcx, ");
    lea rax, [rel str_474]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2690: em_destino(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L2691: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2692: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1539:
    ; L2693: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2694: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1543
    ; L2695: error_prev("identificador no declarado", n_ini, n_len);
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
    ; L2696: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1545
    ; L2697: em_texto("    lea rcx, [rel glob_");
    lea rax, [rel str_476]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1544
.L1545:
    ; L2699: em_texto("    mov rcx, [rel glob_");
    lea rax, [rel str_477]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1544:
    ; L2700: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L2701: em_texto("]\n");
    lea rax, [rel str_478]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2702: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1547
    ; L2703: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1537
.L1547:
    ; L2704: retornar glob_apunta[gi];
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
    ; L2707: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L2708: si li != -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1550
    ; L2709: si loc_es_arr[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1552
    ; L2710: retornar loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1552:
    ; L2711: retornar loc_apunta[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_apunta]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1550:
    ; L2712: variable gi: ent64 = buscar_global(n_ini, n_len);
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
    ; L2713: si gi == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1554
    ; L2714: error_prev("identificador no declarado", n_ini, n_len);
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
    ; L2715: si glob_es_arr[gi] == 1:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1556
    ; L2716: retornar glob_tipo[gi];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    jmp .Lret_1548
.L1556:
    ; L2717: retornar glob_apunta[gi];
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
    ; L2720: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2721: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2722: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2723: esperar(55);
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2724: variable te: ent64 = tipo_elemento(n_ini, n_len);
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
    ; L2725: em_escala("rax", te);
    lea rax, [rel str_480]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L2726: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L2727: em_texto("    add rcx, rax\n");
    lea rax, [rel str_481]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2728: si te >= 100:
    cmp r14, 100
    jl .L1559
    ; L2729: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1561
    ; L2730: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2731: em_escala("rax", te);
    lea rax, [rel str_482]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L2732: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L2733: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rax, [rel str_483]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2734: parse_init_estructura(te - 100, -2, -1);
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
    ; L2735: em_texto("    add rsp, 16\n");
    lea rax, [rel str_484]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2736: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2737: retornar;
    jmp .Lret_1557
.L1561:
    ; L2738: esperar(59);
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2739: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L2740: variable m_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L2741: variable m_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L2742: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2743: variable s_idx: ent64 = te - 100;
    mov rax, r14
    sub rax, 100
    mov [rbp - 16], rax
    ; L2744: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1563
    ; L2745: em_texto("    mov rax, rcx\n");
    lea rax, [rel str_485]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2746: parse_llamada_metodo(s_idx, m_ini, m_len);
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
    ; L2747: retornar;
    jmp .Lret_1557
.L1563:
    ; L2748: variable c_idx: ent64 = buscar_campo(s_idx, m_ini, m_len);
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
    ; L2749: si c_idx == -1:
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1565
    ; L2750: error_prev("campo desconocido en estructura", m_ini, m_len);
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
    ; L2751: si cam_off[c_idx] > 0:
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1567
    ; L2752: em_texto("    add rcx, ");
    lea rax, [rel str_487]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2753: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2754: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1566
.L1567:
.L1566:
    ; L2755: em_carga(cam_tipo[c_idx]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2756: em_texto("[rcx]\n");
    lea rax, [rel str_488]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2757: tipo_expr = cam_tipo[c_idx];
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_tipo_expr], rax
    ; L2758: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L2759: retornar;
    jmp .Lret_1557
.L1559:
    ; L2760: em_carga(te);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L2761: em_texto("[rcx]\n");
    lea rax, [rel str_489]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2762: tipo_expr = te;
    mov rax, r14
    mov qword [rel glob_tipo_expr], rax
    ; L2763: sucio = 0;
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
    ; L2767: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L1570
    ; L2768: variable op_tok: ent64 = comparacion_unica();
    sub rsp, 32
    call hu_comparacion_unica
    add rsp, 32
    mov r13, rax
    ; L2769: si op_tok != 0:
    cmp r13, 0
    je .L1572
    ; L2770: si tt() == 3 && tt_sig() == op_tok:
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
    ; L2771: variable li_c: ent64 = buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L2772: si li_c != -1 && loc_reg[li_c] > 0 && loc_es_arr[li_c] == 0 && loc_tipo[li_c] < 100 && es_flotante(l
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
    ; L2773: variable t2: ent64 = tok_tipo[idx_tok + 2];
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L2774: variable t3: ent64 = tok_tipo[idx_tok + 3];
    mov rax, [rel glob_idx_tok]
    add rax, 3
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L2775: si t2 == 4 && t3 == 50 && tok_val[idx_tok + 2] >= 0 && tok_val[idx_tok + 2] <= 2147483647:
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
    ; L2776: em_texto("    cmp ");
    lea rax, [rel str_490]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2777: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2778: em_texto(", ");
    lea rax, [rel str_491]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2779: em_ent(tok_val[idx_tok + 2]);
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
    ; L2780: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2781: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L2782: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L2783: retornar;
    jmp .Lret_1568
.L1583:
    ; L2784: si t2 == 3 && t3 == 50:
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
    ; L2785: variable cg_c: ent64 = buscar_cglob(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L2786: si cg_c != -1 && cglob_val[cg_c] >= 0 && cglob_val[cg_c] <= 2147483647:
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
    ; L2787: em_texto("    cmp ");
    lea rax, [rel str_492]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2788: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2789: em_texto(", ");
    lea rax, [rel str_493]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2790: em_ent(cglob_val[cg_c]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2791: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2792: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L2793: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L2794: retornar;
    jmp .Lret_1568
.L1591:
    ; L2795: variable li_d: ent64 = buscar_local_idx(tok_ini[idx_tok + 2], tok_len[idx_tok + 2]);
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
    ; L2796: si li_d != -1 && loc_reg[li_d] > 0 && loc_es_arr[li_d] == 0 && loc_tipo[li_d] < 100 && es_flotante(l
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
    ; L2797: em_texto("    cmp ");
    lea rax, [rel str_494]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2798: em_reg(loc_reg[li_c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2799: em_texto(", ");
    lea rax, [rel str_495]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2800: em_reg(loc_reg[li_d]);
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L2801: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L2802: idx_tok += 3;
    add qword [rel glob_idx_tok], 3
    ; L2803: em_salto_si_falso(op_tok, loc_tipo[li_c], etq_falso);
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
    ; L2804: retornar;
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
    ; L2805: parse_binario(8);
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2806: variable ti: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov [rbp - 32], rax
    ; L2807: variable vi: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov [rbp - 40], rax
    ; L2808: esperar(op_tok);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2809: salto_comparando(op_tok, ti, vi, etq_falso);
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
    ; L2810: retornar;
    jmp .Lret_1568
.L1572:
    jmp .L1569
.L1570:
.L1569:
    ; L2811: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L2812: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L2813: em_texto("    test rax, rax\n    jz .L");
    lea rax, [rel str_496]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2814: em_ent(etq_falso);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2815: em_nl();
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
    ; L2819: variable p: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r12, rax
    ; L2820: variable par: ent64 = 0;
    mov r13, 0
    ; L2821: variable op_tok: ent64 = 0;
    mov r14, 0
    ; L2822: mientras tok_tipo[p] != 50 && tok_tipo[p] != 0:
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
    ; L2823: variable pt: ent64 = tok_tipo[p];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L2824: si pt == 52 || pt == 54:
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
    ; L2825: par += 1;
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
    ; L2827: par -= 1;
    sub r13, 1
    jmp .L1605
.L1608:
    cmp r13, 0
    jne .L1610
    ; L2829: variable pr: ent64 = precedencia(pt);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_precedencia
    add rsp, 32
    mov [rbp - 8], rax
    ; L2830: si pr >= 1 && pr <= 5:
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
    ; L2831: retornar 0;
    mov rax, 0
    jmp .Lret_1601
.L1612:
    ; L2832: si pr == 6 || pr == 7:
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
    ; L2833: si op_tok != 0:
    cmp r14, 0
    je .L1618
    ; L2834: retornar 0;
    mov rax, 0
    jmp .Lret_1601
.L1618:
    ; L2835: op_tok = pt;
    mov rax, r15
    mov r14, rax
    jmp .L1614
.L1615:
.L1614:
    jmp .L1605
.L1610:
.L1605:
    ; L2836: p += 1;
    add r12, 1
    jmp .L1602
.L1603:
    ; L2837: retornar op_tok;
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
    ; L2840: em_texto("    j");
    lea rax, [rel str_497]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2841: si t == 9:
    cmp r13, 9
    jne .L1621
    ; L2842: em_cc(negar_comparacion(op), 1);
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
    ; L2844: em_cc(negar_comparacion(op), 0);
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
    ; L2845: em_texto(" .L");
    lea rax, [rel str_498]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2846: em_ent(etq);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2847: em_nl();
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
    ; L2850: variable k: ent64 = operando_simple(7);
    mov rax, 7
    mov rcx, rax
    sub rsp, 32
    call hu_operando_simple
    add rsp, 32
    mov [rbp - 8], rax
    ; L2851: si k == 1 && es_flotante(ti) == 0 && tok_tipo[idx_tok] == 4 && tok_val[idx_tok] >= 0 && tok_val[idx_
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
    ; L2852: variable r: ent64 = unir(ti, vi, 2, tok_val[idx_tok]);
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
    ; L2853: em_con_operando("    cmp rax, ", k, 0);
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
    ; L2854: em_salto_si_falso(op, r, etq);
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
    ; L2855: retornar;
    jmp .Lret_1622
.L1624:
    ; L2856: si k == 2 && es_flotante(ti) == 0:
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
    ; L2857: variable tb: ent64 = loc_tipo[buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok])];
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
    ; L2858: si es_flotante(tb) == 0:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 0
    jne .L1633
    ; L2859: variable r2: ent64 = unir(ti, vi, tb, 0);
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
    ; L2860: em_con_operando("    cmp rax, ", k, 0);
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
    ; L2861: em_salto_si_falso(op, r2, etq);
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
    ; L2862: retornar;
    jmp .Lret_1622
.L1633:
    jmp .L1629
.L1630:
.L1629:
    ; L2863: em_push(ti);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_push
    add rsp, 32
    ; L2864: parse_binario(8);
    mov rax, 8
    mov rcx, rax
    sub rsp, 32
    call hu_parse_binario
    add rsp, 32
    ; L2865: variable rg: ent64 = unir(ti, vi, tipo_expr, lit_val);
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
    ; L2866: si es_flotante(rg) == 1:
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1635
    ; L2867: si rg == 11:
    mov rax, [rbp - 40]
    cmp rax, 11
    jne .L1637
    ; L2868: rg = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L1636
.L1637:
.L1636:
    ; L2869: convertir_a(rg);
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L2870: em_pop_flotante(ti, rg);
    mov rax, r13
    push rax
    mov rax, [rbp - 40]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_pop_flotante
    add rsp, 32
    ; L2871: em_salto_flotante(op, rg, etq);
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
    ; L2872: retornar;
    jmp .Lret_1622
.L1635:
    ; L2873: em_texto("    pop rcx\n    cmp rcx, rax\n");
    lea rax, [rel str_501]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2874: em_salto_si_falso(op, rg, etq);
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
    ; L2877: esperar(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2878: variable base: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r12, rax
    ; L2879: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L2880: mientras tt() != 2 && tt() != 0:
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
    ; L2881: parse_sentencia();
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
    jmp .L1639
.L1640:
    ; L2882: esperar(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2884: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1643
    ; L2885: emitir_diferidos(base);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    jmp .L1642
.L1643:
.L1642:
    ; L2886: num_dif = base;
    mov rax, r12
    mov qword [rel glob_num_dif], rax
    ; L2887: ult_salta = 0;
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
    ; L2891: variable k: ent64 = num_dif;
    mov rax, [rel glob_num_dif]
    mov r13, rax
    ; L2892: mientras k > hasta:
.L1645:
    cmp r13, r12
    jle .L1646
    ; L2893: k -= 1;
    sub r13, 1
    ; L2894: variable vuelve: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov r14, rax
    ; L2895: variable nl: ent64 = num_loc;
    mov rax, [rel glob_num_loc]
    mov r15, rax
    ; L2896: idx_tok = dif_tok[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_tok]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L2897: num_loc = dif_nloc[k];
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_dif_nloc]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_loc], rax
    ; L2898: en_diferido = 1;
    mov rax, 1
    mov qword [rel glob_en_diferido], rax
    ; L2899: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1648
    ; L2900: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1647
.L1648:
    ; L2902: parse_sentencia();
    sub rsp, 32
    call hu_parse_sentencia
    add rsp, 32
.L1647:
    ; L2903: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L2904: idx_tok = vuelve;
    mov rax, r14
    mov qword [rel glob_idx_tok], rax
    ; L2905: num_loc = nl;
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
    ; L2908: si num_dif >= 64:
    mov rax, [rel glob_num_dif]
    cmp rax, 64
    jl .L1651
    ; L2909: error_tok("demasiados al_salir");
    lea rax, [rel str_502]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1650
.L1651:
.L1650:
    ; L2910: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2911: variable es_bloque: ent64 = 0;
    mov r12, 0
    ; L2912: si tt() == 50:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L1653
    ; L2913: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2914: es_bloque = 1;
    mov rax, 1
    mov r12, rax
    ; L2915: si tt() != 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    je .L1655
    ; L2916: error_tok("se esperaba un bloque con sangría de espacios después de 'al_salir:'");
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
    ; L2917: dif_tok[num_dif] = idx_tok;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_dif_tok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2918: dif_nloc[num_dif] = num_loc;
    mov rax, [rel glob_num_dif]
    push rax
    mov rax, [rel glob_num_loc]
    pop rdx
    lea rcx, [rel glob_dif_nloc]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2919: num_dif += 1;
    add qword [rel glob_num_dif], 1
    ; L2921: variable prof: ent64 = 0;
    mov r13, 0
    ; L2922: variable sigue: ent64 = 1;
    mov r14, 1
    ; L2923: mientras sigue == 1:
.L1656:
    cmp r14, 1
    jne .L1657
    ; L2924: si tt() == 0:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    jne .L1659
    ; L2925: error_tok("'al_salir' sin terminar");
    lea rax, [rel str_504]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1658
.L1659:
.L1658:
    ; L2926: validar_diferido();
    sub rsp, 32
    call hu_validar_diferido
    add rsp, 32
    ; L2927: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L1661
    ; L2928: prof += 1;
    add r13, 1
    jmp .L1660
.L1661:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L1662
    ; L2930: prof -= 1;
    sub r13, 1
    ; L2931: si prof == 0:
    cmp r13, 0
    jne .L1664
    ; L2932: sigue = 0;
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
    ; L2934: sigue = 0;
    mov rax, 0
    mov r14, rax
    jmp .L1660
.L1665:
.L1660:
    ; L2935: avanzar();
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
    ; L2938: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L2939: si t == 12 || t == 13 || t == 38:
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
    ; L2940: error_tok("dentro de al_salir no se declaran variables ni ciclos 'para'");
    lea rax, [rel str_505]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1668
.L1669:
.L1668:
    ; L2941: si t == 22 || t == 23 || t == 24:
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
    ; L2942: error_tok("dentro de al_salir no se puede salir del bloque");
    lea rax, [rel str_506]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1672
.L1673:
.L1672:
    ; L2943: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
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
    ; L2944: error_tok("un al_salir no puede ir dentro de otro");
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
    ; L2947: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2948: variable seguir: ent64 = 1;
    mov r13, 1
    ; L2949: mientras seguir == 1:
.L1680:
    cmp r13, 1
    jne .L1681
    ; L2950: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2951: variable l_sig: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r14, rax
    ; L2952: parse_cond_y_salto(l_sig);
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    ; L2953: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2954: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L2955: si ult_salta == 0:
    mov rax, [rel glob_ult_salta]
    cmp rax, 0
    jne .L1683
    ; L2956: em_texto("    jmp .L");
    lea rax, [rel str_509]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2957: em_ent(l_fin);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2958: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1682
.L1683:
.L1682:
    ; L2959: em_texto(".L");
    lea rax, [rel str_510]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2960: em_ent(l_sig);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2961: em_texto(":\n");
    lea rax, [rel str_511]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2962: si tt() == 19:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 19
    jne .L1685
    ; L2963: seguir = 1;
    mov rax, 1
    mov r13, rax
    jmp .L1684
.L1685:
    ; L2965: seguir = 0;
    mov rax, 0
    mov r13, rax
.L1684:
    jmp .L1680
.L1681:
    ; L2966: si tt() == 20:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 20
    jne .L1687
    ; L2967: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2968: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2969: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    jmp .L1686
.L1687:
.L1686:
    ; L2970: em_texto(".L");
    lea rax, [rel str_512]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2971: em_ent(l_fin);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2972: em_texto(":\n");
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
    ; L2975: em_texto(".L");
    lea rax, [rel str_514]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2976: em_ent(e);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2977: em_texto(":\n");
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
    ; L2980: em_texto(instr);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2981: em_texto(" .L");
    lea rax, [rel str_516]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L2982: em_ent(e);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L2983: em_nl();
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
    ; L2986: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L2987: variable l_ini: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r12, rax
    ; L2988: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov r13, rax
    ; L2989: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1692
    ; L2990: error_tok("demasiados ciclos anidados");
    lea rax, [rel str_517]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1691
.L1692:
.L1691:
    ; L2991: bucle_ini[prof_bucle] = l_ini;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2992: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, r13
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2993: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L2994: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L2995: em_etiqueta(l_ini);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L2996: parse_cond_y_salto(l_fin);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_parse_cond_y_salto
    add rsp, 32
    ; L2997: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L2998: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L2999: em_salto("    jmp", l_ini);
    lea rax, [rel str_518]
    push rax
    mov rax, r12
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_salto
    add rsp, 32
    ; L3000: em_etiqueta(l_fin);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3001: prof_bucle -= 1;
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
    ; L3005: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1695
    ; L3006: em_texto("    cmp ");
    lea rax, [rel str_519]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3007: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3008: em_texto(", ");
    lea rax, [rel str_520]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1694
.L1695:
    ; L3010: em_texto("    mov rax, [rbp - ");
    lea rax, [rel str_521]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3011: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3012: em_texto("]\n    cmp rax, ");
    lea rax, [rel str_522]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1694:
    ; L3013: si lim == -1:
    mov rax, r13
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1697
    ; L3014: em_ent(valor);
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
    ; L3016: em_reg(loc_reg[lim]);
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
    ; L3018: em_texto("[rbp - ");
    lea rax, [rel str_523]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3019: em_ent(loc_off[lim]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3020: em_texto("]");
    lea rax, [rel str_524]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1696:
    ; L3021: em_nl();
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
    ; L3024: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1701
    ; L3025: em_texto("    mov ");
    lea rax, [rel str_525]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3026: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3027: em_texto(", rax\n");
    lea rax, [rel str_526]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1700
.L1701:
    ; L3029: em_texto("    mov [rbp - ");
    lea rax, [rel str_527]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3030: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3031: em_texto("], rax\n");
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
    ; L3035: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3036: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3037: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3038: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3039: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3040: si tt() != 3 || !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "en"):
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
    ; L3041: error_tok("se esperaba 'en'");
    lea rax, [rel str_530]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1703
.L1704:
.L1703:
    ; L3042: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3043: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3044: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3045: variable ta: ent64 = tipo_expr;
    mov rax, [rel glob_tipo_expr]
    mov r14, rax
    ; L3046: variable va: ent64 = lit_val;
    mov rax, [rel glob_lit_val]
    mov r15, rax
    ; L3047: variable sa: ent64 = sucio;
    mov rax, [rel glob_sucio]
    mov [rbp - 8], rax
    ; L3048: variable incl: ent64 = 0;
    mov rax, 0
    mov [rbp - 16], rax
    ; L3049: si tt() == 95:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 95
    jne .L1707
    ; L3050: incl = 1;
    mov rax, 1
    mov qword [rbp - 16], rax
    jmp .L1706
.L1707:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 94
    je .L1708
    ; L3052: error_tok("se esperaba '..' o '..='");
    lea rax, [rel str_531]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1706
.L1708:
.L1706:
    ; L3053: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3054: em_texto("    push rax\n");
    lea rax, [rel str_532]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3055: variable es_cte: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3056: variable valor: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3057: si opt_activo == 1 && tt() == 4 && tt_sig() == 50 && tok_val[idx_tok] >= 0 && tok_val[idx_tok] <= 21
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
    ; L3058: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3059: valor = tok_val[idx_tok];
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
    ; L3061: variable cg_lim: ent64 = buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L3062: si cg_lim != -1 && cglob_val[cg_lim] >= 0 && cglob_val[cg_lim] <= 2147483647:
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
    ; L3063: es_cte = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3064: valor = cglob_val[cg_lim];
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
    ; L3065: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3066: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3067: variable tipo: ent64 = unir(ta, va, tipo_expr, lit_val);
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
    ; L3068: si tipo == 2 || sa == 1 || sucio == 1:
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
    ; L3069: tipo = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    jmp .L1722
.L1723:
.L1722:
    ; L3070: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3071: tp_tipo = tipo;
    mov rax, [rbp - 48]
    mov qword [rel glob_tp_tipo], rax
    ; L3072: tp_apunta = 0;
    mov rax, 0
    mov qword [rel glob_tp_apunta], rax
    ; L3073: agregar_local_tam(v_ini, v_len, 8, 0);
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
    ; L3074: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 56], rax
    ; L3075: variable lim: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 64], rax
    ; L3076: si es_cte == 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jne .L1727
    ; L3077: agregar_local_tam(0, 0, 8, 0);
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
    ; L3078: lim = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov qword [rbp - 64], rax
    ; L3079: em_guarda_local(lim);
    mov rax, [rbp - 64]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    jmp .L1726
.L1727:
.L1726:
    ; L3080: em_texto("    pop rax\n");
    lea rax, [rel str_533]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3081: em_guarda_local(v);
    mov rax, [rbp - 56]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
    ; L3082: cuerpo_para(v, lim, valor, incl);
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
    ; L3083: loc_len[v] = 0;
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
    ; L3086: variable l_cuerpo: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 8], rax
    ; L3087: variable l_sigue: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 16], rax
    ; L3088: variable l_fin: ent64 = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov [rbp - 24], rax
    ; L3089: variable unsig: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3090: si loc_tipo[v] == 9:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 9
    jne .L1730
    ; L3091: unsig = 1;
    mov rax, 1
    mov qword [rbp - 32], rax
    jmp .L1729
.L1730:
.L1729:
    ; L3092: em_cmp_limite(v, lim, valor);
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
    ; L3093: si incl == 1:
    cmp r15, 1
    jne .L1732
    ; L3094: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1734
    ; L3095: em_salto("    ja", l_fin);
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
    ; L3097: em_salto("    jg", l_fin);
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
    ; L3099: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1736
    ; L3100: em_salto("    jae", l_fin);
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
    ; L3102: em_salto("    jge", l_fin);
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
    ; L3103: em_etiqueta(l_cuerpo);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3104: si prof_bucle >= 32:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 32
    jl .L1738
    ; L3105: error_tok("demasiados ciclos anidados");
    lea rax, [rel str_538]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1737
.L1738:
.L1737:
    ; L3106: bucle_ini[prof_bucle] = l_sigue;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_bucle_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3107: bucle_fin[prof_bucle] = l_fin;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_bucle_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3108: bucle_dif[prof_bucle] = num_dif;
    mov rax, [rel glob_prof_bucle]
    push rax
    mov rax, [rel glob_num_dif]
    pop rdx
    lea rcx, [rel glob_bucle_dif]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3109: prof_bucle += 1;
    add qword [rel glob_prof_bucle], 1
    ; L3110: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L3111: prof_bucle -= 1;
    sub qword [rel glob_prof_bucle], 1
    ; L3112: em_etiqueta(l_sigue);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_etiqueta
    add rsp, 32
    ; L3113: si incl == 1:
    cmp r15, 1
    jne .L1740
    ; L3115: em_cmp_limite(v, lim, valor);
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
    ; L3116: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1742
    ; L3117: em_salto("    jae", l_fin);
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
    ; L3119: em_salto("    jge", l_fin);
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
    ; L3120: em_inc_local(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    ; L3121: em_salto("    jmp", l_cuerpo);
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
    ; L3123: em_inc_local(v);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_em_inc_local
    add rsp, 32
    ; L3124: em_cmp_limite(v, lim, valor);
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
    ; L3125: si unsig == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L1744
    ; L3126: em_salto("    jb", l_cuerpo);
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
    ; L3128: em_salto("    jl", l_cuerpo);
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
    ; L3129: em_etiqueta(l_fin);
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
    ; L3132: si loc_reg[v] > 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1747
    ; L3133: em_texto("    inc ");
    lea rax, [rel str_544]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3134: em_reg(loc_reg[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3135: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1746
.L1747:
    ; L3137: em_texto("    inc qword [rbp - ");
    lea rax, [rel str_545]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3138: em_ent(loc_off[v]);
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3139: em_texto("]\n");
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
    ; L3142: variable es_fija: ent64 = 0;
    mov r12, 0
    ; L3143: si tt() == 13:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L1750
    ; L3144: es_fija = 1;
    mov rax, 1
    mov r12, rax
    jmp .L1749
.L1750:
.L1749:
    ; L3145: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3146: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3147: variable v_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3148: variable v_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3149: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3150: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3151: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L3152: variable es_arr: ent64 = tp_es_arr;
    mov rax, [rel glob_tp_es_arr]
    mov r15, rax
    ; L3153: variable tipo: ent64 = tp_tipo;
    mov rax, [rel glob_tp_tipo]
    mov [rbp - 8], rax
    ; L3154: agregar_local_tam(v_ini, v_len, tp_count * tam_tipo(tipo), es_arr);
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
    ; L3155: variable v: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 16], rax
    ; L3156: loc_fija[v] = es_fija;
    mov rax, [rbp - 16]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_loc_fija]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3157: si es_fija == 1 && es_arr == 0 && tt() != 66:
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
    ; L3158: error_tok("una constante necesita su valor");
    lea rax, [rel str_547]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1751
.L1752:
.L1751:
    ; L3159: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1756
    ; L3160: si es_arr == 1:
    cmp r15, 1
    jne .L1758
    ; L3161: error_tok("los arreglos aun no aceptan valor inicial");
    lea rax, [rel str_548]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1757
.L1758:
.L1757:
    ; L3162: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3163: si tipo >= 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jl .L1760
    ; L3164: parse_init_estructura(tipo - 100, v, -1);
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
    ; L3165: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3166: retornar;
    jmp .Lret_1748
.L1760:
    ; L3167: si opt_activo == 1 && es_arr == 0 && es_flotante(tipo) == 0 && loc_reg[v] > 0 && tt() == 4 && tt_sig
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
    ; L3168: em_texto("    mov ");
    lea rax, [rel str_549]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3169: em_reg(loc_reg[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L3170: em_texto(", ");
    lea rax, [rel str_550]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3171: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3172: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3173: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3174: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3175: retornar;
    jmp .Lret_1748
.L1762:
    ; L3176: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3177: convertir_a(tipo);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3178: si es_flotante(tipo) == 1:
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1772
    ; L3179: si tipo == 10:
    mov rax, [rbp - 8]
    cmp rax, 10
    jne .L1774
    ; L3180: em_texto("    movss ");
    lea rax, [rel str_551]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1773
.L1774:
    ; L3182: em_texto("    movsd ");
    lea rax, [rel str_552]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1773:
    ; L3183: em_texto("[rbp - ");
    lea rax, [rel str_553]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3184: em_ent(loc_off[v]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3185: em_texto("], xmm0\n");
    lea rax, [rel str_554]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1771
.L1772:
    ; L3187: em_guarda_local(v);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_local
    add rsp, 32
.L1771:
    jmp .L1755
.L1756:
.L1755:
    ; L3188: esperar(51);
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
    ; L3191: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3192: variable t_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3193: variable t_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3194: si buscar_estructura(t_ini, t_len) != s_idx:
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
    ; L3195: error_tok("el tipo del inicializador no coincide con la estructura");
    lea rax, [rel str_555]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1776
.L1777:
.L1776:
    ; L3196: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3197: esperar(56);
    mov rax, 56
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3198: variable tam_z: ent64 = redondear8(est_tam[s_idx]);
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
    ; L3199: variable z_off: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3200: mientras z_off < tam_z:
.L1778:
    mov rax, [rbp - 24]
    cmp rax, [rbp - 16]
    jge .L1779
    ; L3201: si li >= 0:
    cmp r13, 0
    jl .L1781
    ; L3202: em_texto("    mov qword [rbp - ");
    lea rax, [rel str_556]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3203: em_ent(loc_off[li] - z_off);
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
    ; L3204: em_texto("], 0\n");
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
    ; L3206: em_texto("    mov rcx, [rsp]\n    mov qword [rcx + ");
    lea rax, [rel str_558]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3207: em_ent(z_off);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3208: em_texto("], 0\n");
    lea rax, [rel str_559]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1780
.L1782:
    ; L3210: em_texto("    mov qword [rel glob_");
    lea rax, [rel str_560]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3211: em_rango(glob_ini[gi], glob_len[gi]);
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
    ; L3212: si z_off > 0:
    mov rax, [rbp - 24]
    cmp rax, 0
    jle .L1784
    ; L3213: em_texto(" + ");
    lea rax, [rel str_561]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3214: em_ent(z_off);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L1783
.L1784:
.L1783:
    ; L3215: em_texto("], 0\n");
    lea rax, [rel str_562]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1780:
    ; L3216: z_off += 8;
    add qword [rbp - 24], 8
    jmp .L1778
.L1779:
    ; L3217: variable pos_c: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3218: mientras tt() != 57 && tt() != 0:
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
    ; L3219: variable c_idx: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 40], rax
    ; L3220: si tt() == 3 && tt_sig() == 50:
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
    ; L3221: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3222: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 56], rax
    ; L3223: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3224: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3225: c_idx = buscar_campo(s_idx, f_ini, f_len);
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
    ; L3226: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1792
    ; L3227: error_prev("campo desconocido en estructura", f_ini, f_len);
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
    ; L3229: si pos_c >= est_cam_num[s_idx]:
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
    ; L3230: error_tok("demasiados valores en inicializador de estructura");
    lea rax, [rel str_564]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1793
.L1794:
.L1793:
    ; L3231: c_idx = est_cam_ini[s_idx] + pos_c;
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_est_cam_ini]
    add rcx, rax
    mov rax, [rcx]
    add rax, [rbp - 32]
    mov qword [rbp - 40], rax
.L1788:
    ; L3232: pos_c += 1;
    add qword [rbp - 32], 1
    ; L3233: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3234: convertir_a(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3235: si li >= 0:
    cmp r13, 0
    jl .L1796
    ; L3236: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_565]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3237: em_ent(loc_off[li]);
    mov rax, r13
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3238: em_texto("]\n");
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
    ; L3240: em_texto("    mov rcx, [rsp]\n");
    lea rax, [rel str_567]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1795
.L1797:
    ; L3242: em_texto("    lea rcx, [rel glob_");
    lea rax, [rel str_568]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3243: em_rango(glob_ini[gi], glob_len[gi]);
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
    ; L3244: em_texto("]\n");
    lea rax, [rel str_569]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1795:
    ; L3245: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1799
    ; L3246: em_texto("    add rcx, ");
    lea rax, [rel str_570]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3247: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3248: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1798
.L1799:
.L1798:
    ; L3249: em_guarda_en_rcx(cam_tipo[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    ; L3250: si tt() != 57:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 57
    je .L1801
    ; L3251: esperar(58);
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
    ; L3252: esperar(57);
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
    ; L3255: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3256: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3257: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3258: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3259: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3260: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L3261: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3262: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3263: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 8], rax
    ; L3264: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3265: variable li: ent64 = buscar_local_idx(n_ini, n_len);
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
    ; L3266: variable gi: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 24], rax
    ; L3267: variable te: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 32], rax
    ; L3268: si li != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1804
    ; L3269: si loc_es_arr[li] == 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L1806
    ; L3270: te = loc_tipo[li];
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
    ; L3272: gi = buscar_global(n_ini, n_len);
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
    ; L3273: si gi != -1 && glob_es_arr[gi] == 0:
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
    ; L3274: te = glob_tipo[gi];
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
    ; L3275: si te < 100:
    mov rax, [rbp - 32]
    cmp rax, 100
    jge .L1811
    ; L3276: error_prev("no es una estructura", n_ini, n_len);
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
    ; L3277: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3278: si c_idx == -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1813
    ; L3279: error_prev("campo desconocido en estructura", c_ini, c_len);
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
    ; L3280: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3281: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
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
    ; L3282: error_prev("operador de asignación no válido para un real", c_ini, c_len);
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
    ; L3283: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3284: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3285: si op == 90 || op == 91:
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
    ; L3286: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1821
.L1822:
    ; L3288: convertir_a(tc);
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1821:
    ; L3289: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3290: si op != 66:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1825
    ; L3291: si es_flotante(tc) == 1:
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1827
    ; L3292: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_574]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1826
.L1827:
    ; L3294: em_texto("    mov r8, rax\n");
    lea rax, [rel str_575]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1826:
    jmp .L1824
.L1825:
.L1824:
    ; L3295: si li != -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1829
    ; L3296: em_texto("    lea rcx, [rbp - ");
    lea rax, [rel str_576]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3297: em_ent(loc_off[li]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_loc_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3298: em_texto("]\n");
    lea rax, [rel str_577]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1828
.L1829:
    ; L3300: em_texto("    lea rcx, [rel glob_");
    lea rax, [rel str_578]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3301: em_rango(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L3302: em_texto("]\n");
    lea rax, [rel str_579]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1828:
    ; L3303: si cam_off[c_idx] > 0:
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1831
    ; L3304: em_texto("    add rcx, ");
    lea rax, [rel str_580]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3305: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 40]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3306: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1830
.L1831:
.L1830:
    ; L3307: si op != 66:
    mov rax, [rbp - 8]
    cmp rax, 66
    je .L1833
    ; L3308: operar_elemento(op, tc);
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
    ; L3309: em_guarda_en_rcx(tc);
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
    ; L3312: variable n_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3313: variable n_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3314: variable te: ent64 = tipo_elemento(n_ini, n_len);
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
    ; L3315: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3316: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3317: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3318: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    ; L3319: esperar(55);
    mov rax, 55
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3320: si te >= 100:
    cmp r14, 100
    jl .L1836
    ; L3321: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L1838
    ; L3322: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3323: em_escala("rax", te);
    lea rax, [rel str_581]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3324: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3325: em_texto("    add rcx, rax\n    sub rsp, 16\n    mov [rsp], rcx\n");
    lea rax, [rel str_582]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3326: parse_init_estructura(te - 100, -2, -1);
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
    ; L3327: em_texto("    add rsp, 16\n");
    lea rax, [rel str_583]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3328: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3329: retornar;
    jmp .Lret_1834
.L1838:
    ; L3330: esperar(59);
    mov rax, 59
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3331: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L3332: variable c_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3333: variable c_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L3334: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3335: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L1840
    ; L3336: em_escala("rax", te);
    lea rax, [rel str_584]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3337: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3338: em_texto("    add rcx, rax\n    mov rax, rcx\n");
    lea rax, [rel str_585]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3339: parse_llamada_metodo(te - 100, c_ini, c_len);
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
    ; L3340: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3341: retornar;
    jmp .Lret_1834
.L1840:
    ; L3342: variable c_idx: ent64 = buscar_campo(te - 100, c_ini, c_len);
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
    ; L3343: si c_idx == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1842
    ; L3344: error_prev("campo desconocido en estructura", c_ini, c_len);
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
    ; L3345: variable tc: ent64 = cam_tipo[c_idx];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L3346: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 32], rax
    ; L3347: si es_asignacion(op) == 0:
    mov rax, [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1844
    ; L3348: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1843
.L1844:
.L1843:
    ; L3349: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3350: si es_flotante(tc) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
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
    ; L3351: error_prev("operador de asignación no válido para un real", c_ini, c_len);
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
    ; L3352: em_texto("    push rax\n");
    lea rax, [rel str_588]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3353: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3354: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3355: si op == 90 || op == 91:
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
    ; L3356: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1852
.L1853:
    ; L3358: convertir_a(tc);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1852:
    ; L3359: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3360: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1856
    ; L3361: si es_flotante(tc) == 1:
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1858
    ; L3362: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_589]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1857
.L1858:
    ; L3364: em_texto("    mov r8, rax\n");
    lea rax, [rel str_590]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1857:
    jmp .L1855
.L1856:
.L1855:
    ; L3365: em_texto("    pop rdx\n");
    lea rax, [rel str_591]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3366: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3367: em_escala("rdx", te);
    lea rax, [rel str_592]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3368: em_texto("    add rcx, rdx\n");
    lea rax, [rel str_593]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3369: si cam_off[c_idx] > 0:
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1860
    ; L3370: em_texto("    add rcx, ");
    lea rax, [rel str_594]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3371: em_ent(cam_off[c_idx]);
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_cam_off]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3372: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L1859
.L1860:
.L1859:
    ; L3373: si op != 66:
    mov rax, [rbp - 32]
    cmp rax, 66
    je .L1862
    ; L3374: operar_elemento(op, tc);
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
    ; L3375: em_guarda_en_rcx(tc);
    mov rax, [rbp - 24]
    mov rcx, rax
    sub rsp, 32
    call hu_em_guarda_en_rcx
    add rsp, 32
    ; L3376: retornar;
    jmp .Lret_1834
.L1836:
    ; L3377: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 40], rax
    ; L3378: si es_asignacion(op) == 0:
    mov rax, [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_es_asignacion
    add rsp, 32
    cmp rax, 0
    jne .L1864
    ; L3379: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L1863
.L1864:
.L1863:
    ; L3380: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3381: si es_flotante(te) == 1 && op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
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
    ; L3382: error_prev("operador de asignación no válido para un real", n_ini, n_len);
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
    ; L3383: em_texto("    push rax\n");
    lea rax, [rel str_596]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3384: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3386: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    ; L3387: si op == 90 || op == 91:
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
    ; L3388: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1872
.L1873:
    ; L3390: convertir_a(te);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1872:
    ; L3391: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3392: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1876
    ; L3393: si es_flotante(te) == 1:
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1878
    ; L3394: em_texto("    movaps xmm1, xmm0\n");
    lea rax, [rel str_597]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1877
.L1878:
    ; L3396: em_texto("    mov r8, rax\n");
    lea rax, [rel str_598]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1877:
    jmp .L1875
.L1876:
.L1875:
    ; L3397: em_texto("    pop rdx\n");
    lea rax, [rel str_599]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3398: em_base(n_ini, n_len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_base
    add rsp, 32
    ; L3399: em_escala("rdx", te);
    lea rax, [rel str_600]
    push rax
    mov rax, r14
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_escala
    add rsp, 32
    ; L3400: em_texto("    add rcx, rdx\n");
    lea rax, [rel str_601]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3401: si op != 66:
    mov rax, [rbp - 40]
    cmp rax, 66
    je .L1880
    ; L3402: operar_elemento(op, te);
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
    ; L3403: em_guarda_en_rcx(te);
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
    ; L3407: variable bop: ent64 = operador_de(op);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov r14, rax
    ; L3408: em_carga(te);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
    ; L3409: em_texto("[rcx]\n");
    lea rax, [rel str_602]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3410: si es_flotante(te) == 1:
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1883
    ; L3411: si bop == 69:
    cmp r14, 69
    jne .L1885
    ; L3412: em_con_sufijo("    add", te);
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
    ; L3414: em_con_sufijo("    sub", te);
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
    ; L3416: em_con_sufijo("    mul", te);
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
    ; L3418: em_con_sufijo("    div", te);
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
    ; L3419: em_texto("xmm0, xmm1\n");
    lea rax, [rel str_607]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3420: retornar;
    jmp .Lret_1881
.L1883:
    ; L3421: em_texto("    push rcx\n    mov rcx, r8\n");
    lea rax, [rel str_608]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3422: si bop == 72 || bop == 73:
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
    ; L3423: em_division(bop, te);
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
    ; L3425: em_desplaza(bop, te);
    mov rax, r14
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L3426: em_texto("cl\n");
    lea rax, [rel str_609]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1888
.L1891:
    ; L3428: em_mnemonico(bop);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L3429: em_texto("rcx\n");
    lea rax, [rel str_610]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1888:
    ; L3430: normalizar(te);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L3431: em_texto("    pop rcx\n");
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
    ; L3434: si t == 66 || t == 67 || t == 68:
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
    ; L3435: retornar 1;
    mov rax, 1
    jmp .Lret_1893
.L1895:
    ; L3436: si t >= 84 && t <= 91:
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
    ; L3437: retornar 1;
    mov rax, 1
    jmp .Lret_1893
.L1899:
    ; L3438: retornar 0;
    mov rax, 0
.Lret_1893:
    pop r12
    ret

global hu_operador_de
hu_operador_de:
    push r12
    mov r12, rcx
    ; L3442: si op == 67:
    cmp r12, 67
    jne .L1903
    ; L3443: retornar 69;
    mov rax, 69
    jmp .Lret_1901
.L1903:
    ; L3444: si op == 68:
    cmp r12, 68
    jne .L1905
    ; L3445: retornar 70;
    mov rax, 70
    jmp .Lret_1901
.L1905:
    ; L3446: si op >= 84 && op <= 86:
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
    ; L3447: retornar 71 + (op - 84);
    mov rax, 71
    push rax
    mov rax, r12
    sub rax, 84
    pop rcx
    add rax, rcx
    jmp .Lret_1901
.L1907:
    ; L3448: si op >= 87 && op <= 89:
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
    ; L3449: retornar 77 + (op - 87);
    mov rax, 77
    push rax
    mov rax, r12
    sub rax, 87
    pop rcx
    add rax, rcx
    jmp .Lret_1901
.L1910:
    ; L3450: retornar 81 + (op - 90);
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
    ; L3453: variable ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r12, rax
    ; L3454: variable len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov r13, rax
    ; L3455: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3456: variable tipo: ent64 = 0;
    mov r15, 0
    ; L3457: variable es_arr: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3458: variable gi_a: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 16], rax
    ; L3459: si li != -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1914
    ; L3460: si loc_fija[li] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_fija]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L1916
    ; L3461: error_tok("es una constante y no se puede cambiar:");
    lea rax, [rel str_612]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1915
.L1916:
.L1915:
    ; L3462: tipo = loc_tipo[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3463: es_arr = loc_es_arr[li];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_loc_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
    jmp .L1913
.L1914:
    ; L3465: gi_a = buscar_global(ini, len);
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
    ; L3466: si gi_a == -1:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1918
    ; L3467: si buscar_cglob(ini, len) != -1:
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
    ; L3468: error_tok("es una constante y no se puede cambiar:");
    lea rax, [rel str_613]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1919
.L1920:
.L1919:
    ; L3469: error_tok("identificador no declarado");
    lea rax, [rel str_614]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1917
.L1918:
.L1917:
    ; L3470: tipo = glob_tipo[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L3471: es_arr = glob_es_arr[gi_a];
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 8], rax
.L1913:
    ; L3472: si es_arr == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1922
    ; L3473: error_tok("no se puede asignar a un arreglo completo:");
    lea rax, [rel str_615]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1921
.L1922:
.L1921:
    ; L3474: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3475: variable op: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov [rbp - 24], rax
    ; L3476: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3477: si tipo >= 100:
    cmp r15, 100
    jl .L1924
    ; L3478: si op != 66:
    mov rax, [rbp - 24]
    cmp rax, 66
    je .L1926
    ; L3479: error_prev("las estructuras solo aceptan '='", ini, len);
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
    ; L3480: parse_init_estructura(tipo - 100, li, gi_a);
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
    ; L3481: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3482: retornar;
    jmp .Lret_1912
.L1924:
    ; L3483: si es_flotante(tipo) == 1:
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1928
    ; L3484: asignar_flotante(ini, len, op, tipo);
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
    ; L3486: asignar_entero(ini, len, op, tipo);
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
    ; L3490: si op == 66:
    cmp r14, 66
    jne .L1931
    ; L3491: em_texto("    mov ");
    lea rax, [rel str_617]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1931:
    cmp r14, 67
    jne .L1932
    ; L3493: em_texto("    add ");
    lea rax, [rel str_618]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1932:
    cmp r14, 68
    jne .L1933
    ; L3495: em_texto("    sub ");
    lea rax, [rel str_619]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1933:
    cmp r14, 87
    jne .L1934
    ; L3497: em_texto("    and ");
    lea rax, [rel str_620]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1934:
    cmp r14, 88
    jne .L1935
    ; L3499: em_texto("    or  ");
    lea rax, [rel str_621]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1930
.L1935:
    ; L3501: em_texto("    xor ");
    lea rax, [rel str_622]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1930:
    ; L3502: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3503: si li == -1:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L1937
    ; L3504: em_texto("qword ");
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
    ; L3506: em_texto("qword ");
    lea rax, [rel str_624]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1936
.L1938:
.L1936:
    ; L3507: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3508: em_texto(", ");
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
    ; L3511: variable li: ent64 = buscar_local_idx(ini, len);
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
    ; L3512: variable en_reg: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3513: si li != -1:
    mov rax, r15
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L1941
    ; L3514: si loc_reg[li] > 0:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L1943
    ; L3515: en_reg = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1942
.L1943:
.L1942:
    jmp .L1940
.L1941:
.L1940:
    ; L3516: si en_reg == 1:
    mov rax, [rbp - 8]
    cmp rax, 1
    jne .L1945
    ; L3517: em_texto("    mov rax, ");
    lea rax, [rel str_626]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1944
.L1945:
    ; L3519: em_carga(tipo);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_carga
    add rsp, 32
.L1944:
    ; L3520: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3521: em_nl();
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
    ; L3525: variable directo: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L3526: si (tipo == 0 || tipo == 9) && (op == 67 || op == 68 || (op >= 87 && op <= 89)):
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
    ; L3527: directo = 1;
    mov rax, 1
    mov qword [rbp - 8], rax
    jmp .L1947
.L1948:
.L1947:
    ; L3528: si opt_activo == 1 && directo == 1 && tok_tipo[idx_tok] == 4 && tok_tipo[idx_tok + 1] == 51 && tok_v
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
    ; L3529: em_sobre_destino(ini, len, op);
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
    ; L3530: em_ent(tok_val[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3531: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3532: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3533: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3534: retornar;
    jmp .Lret_1946
.L1955:
    ; L3535: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3536: si op != 66:
    cmp r14, 66
    je .L1962
    ; L3537: sucio = 0;
    mov rax, 0
    mov qword [rel glob_sucio], rax
    jmp .L1961
.L1962:
.L1961:
    ; L3538: si op == 90 || op == 91:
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
    ; L3539: exigir_entero();
    sub rsp, 32
    call hu_exigir_entero
    add rsp, 32
    jmp .L1963
.L1964:
    ; L3541: convertir_a(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
.L1963:
    ; L3542: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3543: si op == 66 || directo == 1:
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
    ; L3544: em_sobre_destino(ini, len, op);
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
    ; L3545: em_texto("rax\n");
    lea rax, [rel str_627]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3546: retornar;
    jmp .Lret_1946
.L1967:
    ; L3547: variable bop: ent64 = operador_de(op);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_operador_de
    add rsp, 32
    mov [rbp - 16], rax
    ; L3548: em_texto("    mov rcx, rax\n");
    lea rax, [rel str_628]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3549: em_lee_destino(ini, len, tipo);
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
    ; L3550: si bop == 72 || bop == 73:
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
    ; L3551: em_division(bop, tipo);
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
    ; L3553: em_desplaza(bop, tipo);
    mov rax, [rbp - 16]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_desplaza
    add rsp, 32
    ; L3554: em_texto("cl\n");
    lea rax, [rel str_629]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1969
.L1972:
    ; L3556: em_mnemonico(bop);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_em_mnemonico
    add rsp, 32
    ; L3557: em_texto("rcx\n");
    lea rax, [rel str_630]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1969:
    ; L3558: normalizar(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_normalizar
    add rsp, 32
    ; L3559: em_sobre_destino(ini, len, 66);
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
    ; L3560: em_texto("rax\n");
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
    ; L3563: si op != 66 && op != 67 && op != 68 && op != 84 && op != 85:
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
    ; L3564: error_prev("operador de asignación no válido para un real", ini, len);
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
    ; L3565: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3566: convertir_a(tipo);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_convertir_a
    add rsp, 32
    ; L3567: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3568: si op == 67 || op == 84:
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
    ; L3569: si op == 67:
    cmp r14, 67
    jne .L1985
    ; L3570: em_con_sufijo("    add", tipo);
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
    ; L3572: em_con_sufijo("    mul", tipo);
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
    ; L3573: em_texto("xmm0, ");
    lea rax, [rel str_635]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3574: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3575: em_nl();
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
    ; L3577: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_636]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L3578: em_texto("xmm1, ");
    lea rax, [rel str_637]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3579: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3580: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L3581: si op == 68:
    cmp r14, 68
    jne .L1989
    ; L3582: em_con_sufijo("    sub", tipo);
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
    ; L3584: em_con_sufijo("    div", tipo);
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
    ; L3585: em_texto("xmm1, xmm0\n    movaps xmm0, xmm1\n");
    lea rax, [rel str_640]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1981
.L1986:
.L1981:
    ; L3586: em_con_sufijo("    mov", tipo);
    lea rax, [rel str_641]
    push rax
    mov rax, r15
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_con_sufijo
    add rsp, 32
    ; L3587: em_destino(ini, len);
    mov rax, r12
    push rax
    mov rax, r13
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_destino
    add rsp, 32
    ; L3588: em_texto(", xmm0\n");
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
    ; L3591: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3592: si tt() != 51:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 51
    je .L1992
    ; L3593: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3594: convertir_a(fun_tipo);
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
    ; L3596: error_tok("esta función debe retornar un valor real");
    lea rax, [rel str_643]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L1991
.L1993:
.L1991:
    ; L3597: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3598: si num_dif > 0:
    mov rax, [rel glob_num_dif]
    cmp rax, 0
    jle .L1995
    ; L3599: diferidos_al_retornar();
    sub rsp, 32
    call hu_diferidos_al_retornar
    add rsp, 32
    jmp .L1994
.L1995:
.L1994:
    ; L3600: em_texto("    jmp .Lret_");
    lea rax, [rel str_644]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3601: em_ent(func_etq);
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3602: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    add rsp, 8
    ret

global hu_diferidos_al_retornar
hu_diferidos_al_retornar:
    sub rsp, 8
    ; L3606: si es_flotante(fun_tipo) == 1:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L1998
    ; L3607: em_texto("    sub rsp, 16\n    movsd [rsp], xmm0\n");
    lea rax, [rel str_645]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1997
.L1998:
    ; L3609: em_texto("    sub rsp, 16\n    mov [rsp], rax\n");
    lea rax, [rel str_646]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1997:
    ; L3610: emitir_diferidos(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_emitir_diferidos
    add rsp, 32
    ; L3611: si es_flotante(fun_tipo) == 1:
    mov rax, [rel glob_fun_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2000
    ; L3612: em_texto("    movsd xmm0, [rsp]\n    add rsp, 16\n");
    lea rax, [rel str_647]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L1999
.L2000:
    ; L3614: em_texto("    mov rax, [rsp]\n    add rsp, 16\n");
    lea rax, [rel str_648]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L1999:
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
    ; L3617: si pos < 0 || fuente_src[0] == '\0':
    mov rax, r12
    cmp rax, 0
    setl al
    movzx rax, al
    test rax, rax
    jnz .L2004
    mov rax, 0
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2004:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2003
    ; L3618: retornar;
    jmp .Lret_2001
.L2003:
    ; L3619: variable ln: ent64 = linea_de(pos);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_linea_de
    add rsp, 32
    mov r13, rax
    ; L3620: si ln == ult_linea_asm:
    push rax
    mov rax, [rel glob_ult_linea_asm]
    pop rcx
    cmp rcx, rax
    jne .L2006
    ; L3621: retornar;
    jmp .Lret_2001
.L2006:
    ; L3622: ult_linea_asm = ln;
    mov rax, r13
    mov qword [rel glob_ult_linea_asm], rax
    ; L3623: variable l_ini: ent64 = pos;
    mov rax, r12
    mov r14, rax
    ; L3624: mientras l_ini > 0 && fuente_src[l_ini - 1] != '\n':
.L2007:
    mov rax, r14
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2009
    mov rax, r14
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2009:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2008
    ; L3625: l_ini -= 1;
    sub r14, 1
    jmp .L2007
.L2008:
    ; L3626: variable l_fin: ent64 = pos;
    mov rax, r12
    mov r15, rax
    ; L3627: mientras fuente_src[l_fin] != '\0' && fuente_src[l_fin] != '\n' && fuente_src[l_fin] != 13:
.L2010:
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jz .L2012
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2012:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2013
    mov rax, r15
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 13
    setne al
    movzx rax, al
.L2013:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2011
    ; L3628: l_fin += 1;
    add r15, 1
    jmp .L2010
.L2011:
    ; L3629: mientras l_ini < l_fin && (fuente_src[l_ini] == ' ' || fuente_src[l_ini] == '\t'):
.L2014:
    mov rax, r14
    cmp rax, r15
    setl al
    movzx rax, al
    test rax, rax
    jz .L2016
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 32
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2017
    mov rax, r14
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 9
    sete al
    movzx rax, al
.L2017:
    test rax, rax
    setne al
    movzx rax, al
.L2016:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2015
    ; L3630: l_ini += 1;
    add r14, 1
    jmp .L2014
.L2015:
    ; L3631: si l_fin <= l_ini:
    cmp r15, r14
    jg .L2019
    ; L3632: retornar;
    jmp .Lret_2001
.L2019:
    ; L3633: variable l_len: ent64 = l_fin - l_ini;
    mov rax, r15
    sub rax, r14
    mov [rbp - 8], rax
    ; L3634: si l_len > 100:
    mov rax, [rbp - 8]
    cmp rax, 100
    jle .L2021
    ; L3635: l_len = 100;
    mov rax, 100
    mov qword [rbp - 8], rax
    jmp .L2020
.L2021:
.L2020:
    ; L3636: mientras l_len > 0 && fuente_src[l_ini + l_len - 1] == '\\':
.L2022:
    mov rax, [rbp - 8]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2024
    mov rax, r14
    add rax, [rbp - 8]
    sub rax, 1
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 92
    sete al
    movzx rax, al
.L2024:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2023
    ; L3637: l_len -= 1;
    sub qword [rbp - 8], 1
    jmp .L2022
.L2023:
    ; L3638: si l_len <= 0:
    mov rax, [rbp - 8]
    cmp rax, 0
    jg .L2026
    ; L3639: retornar;
    jmp .Lret_2001
.L2026:
    ; L3640: em_texto("    ; L");
    lea rax, [rel str_649]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3641: em_ent(ln);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L3642: em_texto(": ");
    lea rax, [rel str_650]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L3643: em_rango(l_ini, l_len);
    mov rax, r14
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L3644: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_2001:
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
    ; L3647: em_comentario_linea(tok_ini[idx_tok]);
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_comentario_linea
    add rsp, 32
    ; L3648: variable t: ent64 = tt();
    sub rsp, 32
    call hu_tt
    add rsp, 32
    mov r12, rax
    ; L3649: ult_salta = 0;
    mov rax, 0
    mov qword [rel glob_ult_salta], rax
    ; L3650: si t == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "al_salir"):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2030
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
    lea rax, [rel str_651]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2030:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2029
    ; L3651: parse_al_salir();
    sub rsp, 32
    call hu_parse_al_salir
    add rsp, 32
    ; L3652: retornar;
    jmp .Lret_2027
.L2029:
    ; L3653: si t == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2033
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
.L2033:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2032
    ; L3654: si buscar_local_idx(tok_ini[idx_tok], tok_len[idx_tok]) == -1 && buscar_global(tok_ini[idx_tok], tok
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
    jz .L2036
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
.L2036:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2035
    ; L3655: error_tok("aún no está implementado en Xochiquetzal:");
    lea rax, [rel str_652]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2034
.L2035:
.L2034:
    jmp .L2031
.L2032:
.L2031:
    ; L3656: si t == 12 || t == 13:
    mov rax, r12
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2039
    mov rax, r12
    cmp rax, 13
    sete al
    movzx rax, al
.L2039:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2038
    ; L3657: parse_declaracion();
    sub rsp, 32
    call hu_parse_declaracion
    add rsp, 32
    ; L3658: retornar;
    jmp .Lret_2027
.L2038:
    ; L3659: si t == 18:
    cmp r12, 18
    jne .L2041
    ; L3660: parse_si();
    sub rsp, 32
    call hu_parse_si
    add rsp, 32
    ; L3661: retornar;
    jmp .Lret_2027
.L2041:
    ; L3662: si t == 21:
    cmp r12, 21
    jne .L2043
    ; L3663: parse_mientras();
    sub rsp, 32
    call hu_parse_mientras
    add rsp, 32
    ; L3664: retornar;
    jmp .Lret_2027
.L2043:
    ; L3665: si t == 38:
    cmp r12, 38
    jne .L2045
    ; L3666: parse_para();
    sub rsp, 32
    call hu_parse_para
    add rsp, 32
    ; L3667: retornar;
    jmp .Lret_2027
.L2045:
    ; L3668: si t == 22 || t == 23:
    mov rax, r12
    cmp rax, 22
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2048
    mov rax, r12
    cmp rax, 23
    sete al
    movzx rax, al
.L2048:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2047
    ; L3669: si prof_bucle == 0:
    mov rax, [rel glob_prof_bucle]
    cmp rax, 0
    jne .L2050
    ; L3670: si t == 22:
    cmp r12, 22
    jne .L2052
    ; L3671: error_tok("'romper' fuera de un ciclo");
    lea rax, [rel str_653]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2051
.L2052:
.L2051:
    ; L3672: error_tok("'continuar' fuera de un ciclo");
    lea rax, [rel str_654]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2049
.L2050:
.L2049:
    ; L3673: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L3674: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L3675: emitir_diferidos(bucle_dif[prof_bucle - 1]);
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
    ; L3676: si t == 22:
    cmp r12, 22
    jne .L2054
    ; L3677: em_salto("    jmp", bucle_fin[prof_bucle - 1]);
    lea rax, [rel str_655]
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
    jmp .L2053
.L2054:
    ; L3679: em_salto("    jmp", bucle_ini[prof_bucle - 1]);
    lea rax, [rel str_656]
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
.L2053:
    ; L3680: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L3681: retornar;
    jmp .Lret_2027
.L2047:
    ; L3682: si t == 24:
    cmp r12, 24
    jne .L2056
    ; L3683: parse_retorno();
    sub rsp, 32
    call hu_parse_retorno
    add rsp, 32
    ; L3684: ult_salta = 1;
    mov rax, 1
    mov qword [rel glob_ult_salta], rax
    ; L3685: retornar;
    jmp .Lret_2027
.L2056:
    ; L3686: si t == 3 && tt_sig() == 54:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2059
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 54
    sete al
    movzx rax, al
.L2059:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2058
    ; L3687: parse_asigna_elemento();
    sub rsp, 32
    call hu_parse_asigna_elemento
    add rsp, 32
    ; L3688: retornar;
    jmp .Lret_2027
.L2058:
    ; L3689: si t == 3 && tt_sig() == 59 && tok_tipo[idx_tok + 2] == 3 && es_asignacion(tok_tipo[idx_tok + 3]) ==
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2062
    sub rsp, 32
    call hu_tt_sig
    add rsp, 32
    cmp rax, 59
    sete al
    movzx rax, al
.L2062:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2063
    mov rax, [rel glob_idx_tok]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2063:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2064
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
.L2064:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2061
    ; L3690: parse_asigna_campo();
    sub rsp, 32
    call hu_parse_asigna_campo
    add rsp, 32
    ; L3691: retornar;
    jmp .Lret_2027
.L2061:
    ; L3692: si t == 3 && es_asignacion(tt_sig()) == 1:
    mov rax, r12
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2067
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
.L2067:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2066
    ; L3693: parse_asignacion();
    sub rsp, 32
    call hu_parse_asignacion
    add rsp, 32
    ; L3694: retornar;
    jmp .Lret_2027
.L2066:
    ; L3695: parse_expr();
    sub rsp, 32
    call hu_parse_expr
    add rsp, 32
    ; L3696: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
.Lret_2027:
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
    ; L3700: num_dir = 0;
    mov rax, 0
    mov qword [rel glob_num_dir], rax
    ; L3701: func_hace_call = 0;
    mov rax, 0
    mov qword [rel glob_func_hace_call], rax
    ; L3702: variable bytes_pila: ent64 = 0;
    mov r14, 0
    ; L3703: variable n_regs_cand: ent64 = 0;
    mov r15, 0
    ; L3704: variable i: ent64 = pos_ini;
    mov rax, r12
    mov [rbp - 8], rax
    ; L3707: mientras i < pos_fin:
.L2069:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2070
    ; L3708: si tok_tipo[i] == 36 && tok_tipo[i + 1] == 52 && tok_tipo[i + 2] == 3:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 36
    sete al
    movzx rax, al
    test rax, rax
    jz .L2073
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2073:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2074
    mov rax, [rbp - 8]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2074:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2072
    ; L3709: si num_dir < 128:
    mov rax, [rel glob_num_dir]
    cmp rax, 128
    jge .L2076
    ; L3710: dir_ini[num_dir] = tok_ini[i + 2];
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
    ; L3711: dir_len[num_dir] = tok_len[i + 2];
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
    ; L3712: num_dir += 1;
    add qword [rel glob_num_dir], 1
    jmp .L2075
.L2076:
.L2075:
    jmp .L2071
.L2072:
.L2071:
    ; L3713: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 52:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2079
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2079:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2078
    ; L3714: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2077
.L2078:
.L2077:
    ; L3715: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 59:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2082
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2082:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2081
    ; L3716: func_hace_call = 1;
    mov rax, 1
    mov qword [rel glob_func_hace_call], rax
    jmp .L2080
.L2081:
.L2080:
    ; L3717: i += 1;
    add qword [rbp - 8], 1
    jmp .L2069
.L2070:
    ; L3721: i = pos_ini;
    mov rax, r12
    mov qword [rbp - 8], rax
    ; L3722: mientras i < pos_fin && tok_tipo[i] != 52:
.L2083:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2085
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2085:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2084
    ; L3723: i += 1;
    add qword [rbp - 8], 1
    jmp .L2083
.L2084:
    ; L3724: mientras i < pos_fin && tok_tipo[i] != 53:
.L2086:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2088
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2088:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2087
    ; L3725: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 50:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2091
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2091:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2090
    ; L3726: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2093
    ; L3727: n_regs_cand += 1;
    add r15, 1
    jmp .L2092
.L2093:
    ; L3729: bytes_pila += 8;
    add r14, 8
.L2092:
    jmp .L2089
.L2090:
.L2089:
    ; L3730: i += 1;
    add qword [rbp - 8], 1
    jmp .L2086
.L2087:
    ; L3731: si tok_tipo[pos_ini + 1] == 52:
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    jne .L2095
    ; L3732: mientras i < pos_fin && tok_tipo[i] != 52:
.L2096:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2098
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    setne al
    movzx rax, al
.L2098:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2097
    ; L3733: i += 1;
    add qword [rbp - 8], 1
    jmp .L2096
.L2097:
    ; L3734: mientras i < pos_fin && tok_tipo[i] != 53:
.L2099:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2101
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 53
    setne al
    movzx rax, al
.L2101:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2100
    ; L3735: si tok_tipo[i] == 3 && tok_tipo[i + 1] == 50:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2104
    mov rax, [rbp - 8]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2104:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2103
    ; L3736: si cabe_en_registro(i, tipo_de_token(tok_tipo[i + 2]), n_regs_cand) == 1:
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
    jne .L2106
    ; L3737: n_regs_cand += 1;
    add r15, 1
    jmp .L2105
.L2106:
    ; L3739: bytes_pila += 8;
    add r14, 8
.L2105:
    jmp .L2102
.L2103:
.L2102:
    ; L3740: i += 1;
    add qword [rbp - 8], 1
    jmp .L2099
.L2100:
    jmp .L2094
.L2095:
.L2094:
    ; L3743: mientras i < pos_fin:
.L2107:
    mov rax, [rbp - 8]
    cmp rax, r13
    jge .L2108
    ; L3744: si tok_tipo[i] == 12 || tok_tipo[i] == 13:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 12
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2111
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 13
    sete al
    movzx rax, al
.L2111:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2110
    ; L3745: variable j: ent64 = i + 3;
    mov rax, [rbp - 8]
    add rax, 3
    mov [rbp - 16], rax
    ; L3746: variable es_ptr: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L3747: mientras j < pos_fin && tok_tipo[j] == 33:
.L2112:
    mov rax, [rbp - 16]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2114
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 33
    sete al
    movzx rax, al
.L2114:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2113
    ; L3748: es_ptr = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3749: j += 1;
    add qword [rbp - 16], 1
    jmp .L2112
.L2113:
    ; L3750: variable el: ent64 = tipo_de_token(tok_tipo[j]);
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
    ; L3751: si el == -1 && tok_tipo[j] == 3:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2117
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2117:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2116
    ; L3752: variable se_idx: ent64 = buscar_estructura(tok_ini[j], tok_len[j]);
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
    ; L3753: si se_idx != -1:
    mov rax, [rbp - 40]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2119
    ; L3754: el = 100 + se_idx;
    mov rax, 100
    add rax, [rbp - 40]
    mov qword [rbp - 32], rax
    jmp .L2118
.L2119:
.L2118:
    jmp .L2115
.L2116:
.L2115:
    ; L3755: si es_ptr == 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jne .L2121
    ; L3756: el = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2120
.L2121:
.L2120:
    ; L3757: si es_ptr == 0 && tok_tipo[j + 1] == 54:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2124
    mov rax, [rbp - 16]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 54
    sete al
    movzx rax, al
.L2124:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2123
    ; L3758: variable cnt_arr: ent64 = tok_val[j + 2];
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 48], rax
    ; L3759: si tok_tipo[j + 2] == 3:
    mov rax, [rbp - 16]
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2126
    ; L3760: variable cg_a: ent64 = buscar_cglob(tok_ini[j + 2], tok_len[j + 2]);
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
    ; L3761: si cg_a != -1:
    mov rax, [rbp - 56]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    je .L2128
    ; L3762: cnt_arr = cglob_val[cg_a];
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rbp - 48], rax
    jmp .L2127
.L2128:
.L2127:
    jmp .L2125
.L2126:
.L2125:
    ; L3763: bytes_pila += redondear8(cnt_arr * tam_tipo(el));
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
    jmp .L2122
.L2123:
    mov rax, [rbp - 24]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2130
    mov rax, [rbp - 32]
    cmp rax, 100
    setge al
    movzx rax, al
.L2130:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2129
    ; L3765: bytes_pila += redondear8(tam_tipo(el));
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
    jmp .L2122
.L2129:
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
    jne .L2131
    ; L3767: n_regs_cand += 1;
    add r15, 1
    jmp .L2122
.L2131:
    ; L3769: bytes_pila += 8;
    add r14, 8
.L2122:
    jmp .L2109
.L2110:
    mov rax, [rbp - 8]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 38
    jne .L2132
    ; L3771: si cabe_en_registro(i + 1, 0, n_regs_cand) == 1:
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
    jne .L2134
    ; L3772: n_regs_cand += 1;
    add r15, 1
    jmp .L2133
.L2134:
    ; L3774: bytes_pila += 8;
    add r14, 8
.L2133:
    ; L3775: si limite_es_constante(i, pos_fin) == 0:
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
    jne .L2136
    ; L3776: si opt_activo == 1 && n_regs_cand < 4:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2139
    mov rax, r15
    cmp rax, 4
    setl al
    movzx rax, al
.L2139:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2138
    ; L3777: n_regs_cand += 1;
    add r15, 1
    jmp .L2137
.L2138:
    ; L3779: bytes_pila += 8;
    add r14, 8
.L2137:
    jmp .L2135
.L2136:
.L2135:
    jmp .L2109
.L2132:
.L2109:
    ; L3780: i += 1;
    add qword [rbp - 8], 1
    jmp .L2107
.L2108:
    ; L3782: est_regs_usados = n_regs_cand;
    mov rax, r15
    mov qword [rel glob_est_regs_usados], rax
    ; L3783: retornar bytes_pila;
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
    ; L3786: si b < 8:
    cmp r12, 8
    jge .L2142
    ; L3787: retornar 8;
    mov rax, 8
    jmp .Lret_2140
.L2142:
    ; L3788: retornar ((b + 7) / 8) * 8;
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
.Lret_2140:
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
    ; L3792: si opt_activo == 0 || usados >= 4 || es_flotante(tipo) == 1 || tipo >= 100:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2146
    mov rax, r14
    cmp rax, 4
    setge al
    movzx rax, al
.L2146:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2147
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2147:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2148
    mov rax, r13
    cmp rax, 100
    setge al
    movzx rax, al
.L2148:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2145
    ; L3793: retornar 0;
    mov rax, 0
    jmp .Lret_2143
.L2145:
    ; L3794: si tiene_dir_tomado(tok_ini[p], tok_len[p]):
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
    jz .L2150
    ; L3795: retornar 0;
    mov rax, 0
    jmp .Lret_2143
.L2150:
    ; L3796: retornar 1;
    mov rax, 1
.Lret_2143:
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
    ; L3800: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2153
    ; L3801: retornar 0;
    mov rax, 0
    jmp .Lret_2151
.L2153:
    ; L3802: mientras p < pos_fin && tok_tipo[p] != 94 && tok_tipo[p] != 95:
.L2154:
    mov rax, r12
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2156
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 94
    setne al
    movzx rax, al
.L2156:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2157
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 95
    setne al
    movzx rax, al
.L2157:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2155
    ; L3803: p += 1;
    add r12, 1
    jmp .L2154
.L2155:
    ; L3804: si tok_tipo[p + 1] == 4 && tok_tipo[p + 2] == 50 && tok_val[p + 1] >= 0 && tok_val[p + 1] <= 2147483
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
    jz .L2160
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2160:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2161
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2161:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2162
    mov rax, r12
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2162:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2159
    ; L3805: retornar 1;
    mov rax, 1
    jmp .Lret_2151
.L2159:
    ; L3806: si tok_tipo[p + 1] == 3 && tok_tipo[p + 2] == 50:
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
    jz .L2165
    mov rax, r12
    add rax, 2
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 50
    sete al
    movzx rax, al
.L2165:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2164
    ; L3807: variable cg_l: ent64 = buscar_cglob(tok_ini[p + 1], tok_len[p + 1]);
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
    ; L3808: si cg_l != -1 && cglob_val[cg_l] >= 0 && cglob_val[cg_l] <= 2147483647:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2168
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
.L2168:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2169
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cglob_val]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2147483647
    setle al
    movzx rax, al
.L2169:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2167
    ; L3809: retornar 1;
    mov rax, 1
    jmp .Lret_2151
.L2167:
    jmp .L2163
.L2164:
.L2163:
    ; L3810: retornar 0;
    mov rax, 0
.Lret_2151:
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
    ; L3813: variable i: ent64 = 0;
    mov r15, 0
    ; L3814: mientras pref[i] != '\0':
.L2171:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    push rax
    mov rax, 0
    pop rcx
    cmp rcx, rax
    je .L2172
    ; L3815: si i >= len || buf_ir[ini + i] != pref[i]:
    mov rax, r15
    cmp rax, r13
    setge al
    movzx rax, al
    test rax, rax
    jnz .L2175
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
.L2175:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2174
    ; L3816: retornar falso;
    xor rax, rax
    jmp .Lret_2170
.L2174:
    ; L3817: i += 1;
    add r15, 1
    jmp .L2171
.L2172:
    ; L3818: retornar verdadero;
    mov rax, 1
.Lret_2170:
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
    ; L3821: variable i: ent64 = 0;
    mov r15, 0
    ; L3822: mientras i < len:
.L2177:
    cmp r15, r13
    jge .L2178
    ; L3823: si s[i] == '\0' || buf_ir[ini + i] != s[i]:
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2181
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
.L2181:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2180
    ; L3824: retornar falso;
    xor rax, rax
    jmp .Lret_2176
.L2180:
    ; L3825: i += 1;
    add r15, 1
    jmp .L2177
.L2178:
    ; L3826: retornar s[i] == '\0';
    mov rax, r15
    mov rcx, r14
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.Lret_2176:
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
    ; L3829: variable v: ent64 = 0;
    mov r15, 0
    ; L3830: variable i: ent64 = off;
    mov rax, r14
    mov [rbp - 8], rax
    ; L3831: mientras i < len && buf_ir[ini + i] >= '0' && buf_ir[ini + i] <= '9':
.L2183:
    mov rax, [rbp - 8]
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2185
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 48
    setge al
    movzx rax, al
.L2185:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2186
    mov rax, r12
    add rax, [rbp - 8]
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2186:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2184
    ; L3832: v = v * 10 + (ent64(buf_ir[ini + i]) - 48);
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
    ; L3833: i += 1;
    add qword [rbp - 8], 1
    jmp .L2183
.L2184:
    ; L3834: retornar v;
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
    ; L3837: variable i: ent64 = 0;
    mov r14, 0
    ; L3838: mientras (i + 1) < len:
.L2188:
    mov rax, r14
    add rax, 1
    cmp rax, r13
    jge .L2189
    ; L3839: si buf_ir[ini + i] == '.' && buf_ir[ini + i + 1] == 'L':
    mov rax, r12
    add rax, r14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 46
    sete al
    movzx rax, al
    test rax, rax
    jz .L2192
    mov rax, r12
    add rax, r14
    add rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 76
    sete al
    movzx rax, al
.L2192:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2191
    ; L3840: si (i + 6) < len && buf_ir[ini + i + 2] == 'r' && buf_ir[ini + i + 3] == 'e' && buf_ir[ini + i + 4] 
    mov rax, r14
    add rax, 6
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2195
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2195:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2196
    mov rax, r12
    add rax, r14
    add rax, 3
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 101
    sete al
    movzx rax, al
.L2196:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2197
    mov rax, r12
    add rax, r14
    add rax, 4
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 116
    sete al
    movzx rax, al
.L2197:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2198
    mov rax, r12
    add rax, r14
    add rax, 5
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 95
    sete al
    movzx rax, al
.L2198:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2194
    ; L3841: retornar -ir_parse_num(ini, len, i + 6);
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
    jmp .Lret_2187
.L2194:
    ; L3842: si buf_ir[ini + i + 2] >= '0' && buf_ir[ini + i + 2] <= '9':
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
    jz .L2201
    mov rax, r12
    add rax, r14
    add rax, 2
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 57
    setle al
    movzx rax, al
.L2201:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2200
    ; L3843: retornar ir_parse_num(ini, len, i + 2);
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
    jmp .Lret_2187
.L2200:
    jmp .L2190
.L2191:
.L2190:
    ; L3844: i += 1;
    add r14, 1
    jmp .L2188
.L2189:
    ; L3845: retornar 0;
    mov rax, 0
.Lret_2187:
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
    ; L3848: variable fn_len: ent64 = pos_asm - fn_ini;
    mov rax, [rel glob_pos_asm]
    sub rax, r12
    mov r13, rax
    ; L3849: si fn_len <= 0 || fn_len >= 524280 || (opt_activo == 0 && ver_ir == 0):
    cmp rax, 0
    setle al
    movzx rax, al
    test rax, rax
    jnz .L2205
    mov rax, r13
    cmp rax, 524280
    setge al
    movzx rax, al
.L2205:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2206
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2207
    mov rax, [rel glob_ver_ir]
    cmp rax, 0
    sete al
    movzx rax, al
.L2207:
    test rax, rax
    setne al
    movzx rax, al
.L2206:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2204
    ; L3850: retornar;
    jmp .Lret_2202
.L2204:
    ; L3851: variable k: ent64 = 0;
    mov r14, 0
    ; L3852: mientras k < fn_len:
.L2208:
    cmp r14, r13
    jge .L2209
    ; L3853: buf_ir[k] = buf_asm[fn_ini + k];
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
    ; L3854: k += 1;
    add r14, 1
    jmp .L2208
.L2209:
    ; L3855: num_ir = 0;
    mov rax, 0
    mov qword [rel glob_num_ir], rax
    ; L3856: variable pos: ent64 = 0;
    mov r15, 0
    ; L3857: mientras pos < fn_len:
.L2210:
    cmp r15, r13
    jge .L2211
    ; L3858: variable l_ini: ent64 = pos;
    mov rax, r15
    mov [rbp - 8], rax
    ; L3859: mientras pos < fn_len && buf_ir[pos] != '\n':
.L2212:
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2214
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    setne al
    movzx rax, al
.L2214:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2213
    ; L3860: pos += 1;
    add r15, 1
    jmp .L2212
.L2213:
    ; L3861: variable l_len: ent64 = pos - l_ini;
    mov rax, r15
    sub rax, [rbp - 8]
    mov [rbp - 16], rax
    ; L3862: si pos < fn_len && buf_ir[pos] == '\n':
    mov rax, r15
    cmp rax, r13
    setl al
    movzx rax, al
    test rax, rax
    jz .L2217
    mov rax, r15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 10
    sete al
    movzx rax, al
.L2217:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2216
    ; L3863: pos += 1;
    add r15, 1
    jmp .L2215
.L2216:
.L2215:
    ; L3864: si l_len > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2219
    ; L3865: si num_ir >= 8190:
    mov rax, [rel glob_num_ir]
    cmp rax, 8190
    jl .L2221
    ; L3866: retornar;
    jmp .Lret_2202
.L2221:
    ; L3867: variable op: ent64 = 5;
    mov rax, 5
    mov [rbp - 24], rax
    ; L3868: variable etq: ent64 = 0;
    mov rax, 0
    mov [rbp - 32], rax
    ; L3869: si ir_es_prefijo(l_ini, l_len, ";") || ir_es_prefijo(l_ini, l_len, "    ;"):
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
    jnz .L2224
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
    call hu_ir_es_prefijo
    add rsp, 32
.L2224:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2223
    ; L3870: op = 7;
    mov rax, 7
    mov qword [rbp - 24], rax
    jmp .L2222
.L2223:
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
    jz .L2226
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2226:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2225
    ; L3872: op = 1;
    mov rax, 1
    mov qword [rbp - 24], rax
    ; L3873: etq = ir_etq_de_linea(l_ini, l_len);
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
    jmp .L2222
.L2225:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_660]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2227
    ; L3875: op = 2;
    mov rax, 2
    mov qword [rbp - 24], rax
    ; L3876: etq = ir_etq_de_linea(l_ini, l_len);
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
    jmp .L2222
.L2227:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_661]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jz .L2228
    ; L3878: etq = ir_etq_de_linea(l_ini, l_len);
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
    ; L3879: si etq != 0:
    mov rax, [rbp - 32]
    cmp rax, 0
    je .L2230
    ; L3880: op = 3;
    mov rax, 3
    mov qword [rbp - 24], rax
    jmp .L2229
.L2230:
.L2229:
    jmp .L2222
.L2228:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_662]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jz .L2231
    ; L3882: op = 4;
    mov rax, 4
    mov qword [rbp - 24], rax
    jmp .L2222
.L2231:
    mov rax, [rbp - 8]
    push rax
    mov rax, [rbp - 16]
    push rax
    lea rax, [rel str_663]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2233
    mov rax, [rbp - 8]
    add rax, [rbp - 16]
    sub rax, 1
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 58
    sete al
    movzx rax, al
.L2233:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2232
    ; L3884: op = 6;
    mov rax, 6
    mov qword [rbp - 24], rax
    jmp .L2222
.L2232:
.L2222:
    ; L3885: ir_op[num_ir] = op;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_ir_op]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3886: ir_ini[num_ir] = l_ini;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_ir_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3887: ir_len[num_ir] = l_len;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_ir_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3888: ir_etq[num_ir] = etq;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_ir_etq]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3889: ir_vivo[num_ir] = 1;
    mov rax, [rel glob_num_ir]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3890: num_ir += 1;
    add qword [rel glob_num_ir], 1
    jmp .L2218
.L2219:
.L2218:
    jmp .L2210
.L2211:
    ; L3892: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2235
    ; L3893: variable cambio: ent64 = 1;
    mov rax, 1
    mov [rbp - 40], rax
    ; L3894: mientras cambio == 1:
.L2236:
    mov rax, [rbp - 40]
    cmp rax, 1
    jne .L2237
    ; L3895: cambio = 0;
    mov rax, 0
    mov qword [rbp - 40], rax
    ; L3897: variable i: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L3898: mientras i < num_ir:
.L2238:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2239
    ; L3899: si ir_vivo[i] == 1 && ir_op[i] == 2:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2242
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
.L2242:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2241
    ; L3900: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 56], rax
    ; L3901: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2243:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2245
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2246
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2246:
    test rax, rax
    setne al
    movzx rax, al
.L2245:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2244
    ; L3902: j += 1;
    add qword [rbp - 56], 1
    jmp .L2243
.L2244:
    ; L3903: si j < num_ir && ir_op[j] == 1 && ir_etq[j] == ir_etq[i]:
    mov rax, [rbp - 56]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2249
    mov rax, [rbp - 56]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2249:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2250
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
.L2250:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2248
    ; L3904: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3905: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2247
.L2248:
.L2247:
    jmp .L2240
.L2241:
.L2240:
    ; L3906: i += 1;
    add qword [rbp - 48], 1
    jmp .L2238
.L2239:
    ; L3908: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L3909: mientras i < num_ir:
.L2251:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2252
    ; L3910: si ir_vivo[i] == 1 && (ir_op[i] == 2 || ir_op[i] == 4):
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2255
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2256
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 4
    sete al
    movzx rax, al
.L2256:
    test rax, rax
    setne al
    movzx rax, al
.L2255:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2254
    ; L3911: variable d: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 64], rax
    ; L3912: mientras d < num_ir:
.L2257:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2258
    ; L3913: si ir_vivo[d] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2260
    ; L3914: si ir_op[d] == 1 || ir_op[d] == 6:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2263
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 6
    sete al
    movzx rax, al
.L2263:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2262
    ; L3915: romper;
    jmp .L2258
.L2262:
    ; L3916: ir_vivo[d] = 0;
    mov rax, [rbp - 64]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3917: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2259
.L2260:
.L2259:
    ; L3918: d += 1;
    add qword [rbp - 64], 1
    jmp .L2257
.L2258:
    jmp .L2253
.L2254:
.L2253:
    ; L3919: i += 1;
    add qword [rbp - 48], 1
    jmp .L2251
.L2252:
    ; L3921: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L3922: mientras i < num_ir:
.L2264:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2265
    ; L3923: si ir_vivo[i] == 1 && ir_op[i] == 1:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2268
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
.L2268:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2267
    ; L3924: variable usada: ent64 = 0;
    mov rax, 0
    mov [rbp - 72], rax
    ; L3925: variable r: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L3926: mientras r < num_ir:
.L2269:
    mov rax, [rbp - 80]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2270
    ; L3927: si ir_vivo[r] == 1 && (ir_op[r] == 2 || ir_op[r] == 3) && ir_etq[r] == ir_etq[i]:
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2273
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 2
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2274
    mov rax, [rbp - 80]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    sete al
    movzx rax, al
.L2274:
    test rax, rax
    setne al
    movzx rax, al
.L2273:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2275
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
.L2275:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2272
    ; L3928: usada = 1;
    mov rax, 1
    mov qword [rbp - 72], rax
    ; L3929: romper;
    jmp .L2270
.L2272:
    ; L3930: r += 1;
    add qword [rbp - 80], 1
    jmp .L2269
.L2270:
    ; L3931: si usada == 0:
    mov rax, [rbp - 72]
    cmp rax, 0
    jne .L2277
    ; L3932: ir_vivo[i] = 0;
    mov rax, [rbp - 48]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3933: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2276
.L2277:
.L2276:
    jmp .L2266
.L2267:
.L2266:
    ; L3934: i += 1;
    add qword [rbp - 48], 1
    jmp .L2264
.L2265:
    ; L3936: i = 0;
    mov rax, 0
    mov qword [rbp - 48], rax
    ; L3937: mientras i < num_ir:
.L2278:
    mov rax, [rbp - 48]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2279
    ; L3938: si ir_vivo[i] == 1 && ir_op[i] == 5:
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2282
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2282:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2281
    ; L3939: variable j: ent64 = i + 1;
    mov rax, [rbp - 48]
    add rax, 1
    mov [rbp - 88], rax
    ; L3940: mientras j < num_ir && (ir_vivo[j] == 0 || ir_op[j] == 7):
.L2283:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2285
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2286
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2286:
    test rax, rax
    setne al
    movzx rax, al
.L2285:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2284
    ; L3941: j += 1;
    add qword [rbp - 88], 1
    jmp .L2283
.L2284:
    ; L3942: si j < num_ir && ir_op[j] == 5:
    mov rax, [rbp - 88]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2289
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2289:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2288
    ; L3943: variable li: ent64 = ir_ini[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L3944: variable ll: ent64 = ir_len[i];
    mov rax, [rbp - 48]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L3945: variable ji: ent64 = ir_ini[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 112], rax
    ; L3946: variable jl: ent64 = ir_len[j];
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 120], rax
    ; L3948: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov rax, r1") && ir_es_prefijo(ji, jl, "    mo
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2292
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2292:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2293
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_664]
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
    jz .L2294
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
    call hu_ir_es_prefijo
    add rsp, 32
.L2294:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2291
    ; L3949: si buf_ir[li + 15] == buf_ir[ji + 10] && buf_ir[ji + 11] == ',' && buf_ir[ji + 13] == 'r' && buf_ir[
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
    jz .L2297
    mov rax, [rbp - 112]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2297:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2298
    mov rax, [rbp - 112]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2298:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2299
    mov rax, [rbp - 112]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2299:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2300
    mov rax, [rbp - 112]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2300:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2296
    ; L3950: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3951: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L3952: i += 1;
    add qword [rbp - 48], 1
    ; L3953: continuar;
    jmp .L2278
.L2296:
    jmp .L2290
.L2291:
.L2290:
    ; L3955: si ll == 16 && jl == 16 && ir_es_prefijo(li, ll, "    mov r1") && ir_es_prefijo(ji, jl, "    mov rax
    mov rax, [rbp - 104]
    cmp rax, 16
    sete al
    movzx rax, al
    test rax, rax
    jz .L2303
    mov rax, [rbp - 120]
    cmp rax, 16
    sete al
    movzx rax, al
.L2303:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2304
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
.L2304:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2305
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_667]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2305:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2302
    ; L3956: si buf_ir[li + 10] == buf_ir[ji + 15] && buf_ir[li + 11] == ',' && buf_ir[li + 13] == 'r' && buf_ir[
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
    jz .L2308
    mov rax, [rbp - 96]
    add rax, 11
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 44
    sete al
    movzx rax, al
.L2308:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2309
    mov rax, [rbp - 96]
    add rax, 13
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 114
    sete al
    movzx rax, al
.L2309:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2310
    mov rax, [rbp - 96]
    add rax, 14
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 97
    sete al
    movzx rax, al
.L2310:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2311
    mov rax, [rbp - 96]
    add rax, 15
    lea rcx, [rel glob_buf_ir]
    add rcx, rax
    movzx eax, byte [rcx]
    cmp rax, 120
    sete al
    movzx rax, al
.L2311:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2307
    ; L3957: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3958: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    ; L3959: i += 1;
    add qword [rbp - 48], 1
    ; L3960: continuar;
    jmp .L2278
.L2307:
    jmp .L2301
.L2302:
.L2301:
    ; L3962: si (ir_igual(ji, jl, "    mov rdi, rax") || ir_igual(ji, jl, "    mov rcx, rax")) && (ir_es_prefijo(
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_668]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
    test rax, rax
    jnz .L2314
    mov rax, [rbp - 112]
    push rax
    mov rax, [rbp - 120]
    push rax
    lea rax, [rel str_669]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_igual
    add rsp, 32
.L2314:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2315
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_670]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
    test rax, rax
    jnz .L2316
    mov rax, [rbp - 96]
    push rax
    mov rax, [rbp - 104]
    push rax
    lea rax, [rel str_671]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2316:
    test rax, rax
    setne al
    movzx rax, al
.L2315:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2313
    ; L3963: variable c: ent64 = j + 1;
    mov rax, [rbp - 88]
    add rax, 1
    mov [rbp - 128], rax
    ; L3964: mientras c < num_ir && (ir_vivo[c] == 0 || ir_op[c] == 7):
.L2317:
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2319
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2320
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    sete al
    movzx rax, al
.L2320:
    test rax, rax
    setne al
    movzx rax, al
.L2319:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2318
    ; L3965: c += 1;
    add qword [rbp - 128], 1
    jmp .L2317
.L2318:
    ; L3966: si c < num_ir && ir_op[c] == 5 && ir_es_prefijo(ir_ini[c], ir_len[c], "    call "):
    mov rax, [rbp - 128]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    setl al
    movzx rax, al
    test rax, rax
    jz .L2323
    mov rax, [rbp - 128]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 5
    sete al
    movzx rax, al
.L2323:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2324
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
    lea rax, [rel str_672]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_ir_es_prefijo
    add rsp, 32
.L2324:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2322
    ; L3967: buf_ir[li + 8] = buf_ir[ji + 8];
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
    ; L3968: buf_ir[li + 9] = buf_ir[ji + 9];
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
    ; L3969: buf_ir[li + 10] = buf_ir[ji + 10];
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
    ; L3970: ir_vivo[j] = 0;
    mov rax, [rbp - 88]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_ir_vivo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L3971: cambio = 1;
    mov rax, 1
    mov qword [rbp - 40], rax
    jmp .L2321
.L2322:
.L2321:
    jmp .L2312
.L2313:
.L2312:
    jmp .L2287
.L2288:
.L2287:
    jmp .L2280
.L2281:
.L2280:
    ; L3972: i += 1;
    add qword [rbp - 48], 1
    jmp .L2278
.L2279:
    jmp .L2236
.L2237:
    jmp .L2234
.L2235:
.L2234:
    ; L3974: si ver_ir == 1:
    mov rax, [rel glob_ver_ir]
    cmp rax, 1
    jne .L2326
    ; L3975: consola.escribir("; === IR ===\n");
    lea rax, [rel str_673]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L3976: variable vi: ent64 = 0;
    mov rax, 0
    mov [rbp - 136], rax
    ; L3977: mientras vi < num_ir:
.L2327:
    mov rax, [rbp - 136]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2328
    ; L3978: si ir_vivo[vi] == 1:
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2330
    ; L3979: variable vo: ent64 = ir_op[vi];
    mov rax, [rbp - 136]
    shl rax, 3
    lea rcx, [rel glob_ir_op]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L3980: si vo == 6:
    mov rax, [rbp - 144]
    cmp rax, 6
    jne .L2332
    ; L3981: consola.escribir("[HDR] ");
    lea rax, [rel str_674]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2332:
    mov rax, [rbp - 144]
    cmp rax, 1
    jne .L2333
    ; L3983: consola.escribir("[LAB] ");
    lea rax, [rel str_675]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2333:
    mov rax, [rbp - 144]
    cmp rax, 2
    jne .L2334
    ; L3985: consola.escribir("[JMP] ");
    lea rax, [rel str_676]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2334:
    mov rax, [rbp - 144]
    cmp rax, 3
    jne .L2335
    ; L3987: consola.escribir("[JCC] ");
    lea rax, [rel str_677]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2335:
    mov rax, [rbp - 144]
    cmp rax, 4
    jne .L2336
    ; L3989: consola.escribir("[RET] ");
    lea rax, [rel str_678]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2336:
    mov rax, [rbp - 144]
    cmp rax, 7
    jne .L2337
    ; L3991: consola.escribir("[COM] ");
    lea rax, [rel str_679]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2331
.L2337:
    ; L3993: consola.escribir("[INS] ");
    lea rax, [rel str_680]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
.L2331:
    ; L3994: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 152], rax
    ; L3995: mientras p < ir_len[vi] && p < 254:
.L2338:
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
    jz .L2340
    mov rax, [rbp - 152]
    cmp rax, 254
    setl al
    movzx rax, al
.L2340:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2339
    ; L3996: msg_buf[p] = buf_ir[ir_ini[vi] + p];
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
    ; L3997: p += 1;
    add qword [rbp - 152], 1
    jmp .L2338
.L2339:
    ; L3998: msg_buf[p] = '\0';
    mov rax, [rbp - 152]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_msg_buf]
    add rcx, rdx
    mov [rcx], al
    ; L3999: consola.escribir(dir(msg_buf));
    lea rax, [rel glob_msg_buf]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4000: consola.escribir("\n");
    lea rax, [rel str_681]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    jmp .L2329
.L2330:
.L2329:
    ; L4001: vi += 1;
    add qword [rbp - 136], 1
    jmp .L2327
.L2328:
    jmp .L2325
.L2326:
.L2325:
    ; L4003: pos_asm = fn_ini;
    mov rax, r12
    mov qword [rel glob_pos_asm], rax
    ; L4004: variable oi: ent64 = 0;
    mov rax, 0
    mov [rbp - 160], rax
    ; L4005: mientras oi < num_ir:
.L2341:
    mov rax, [rbp - 160]
    push rax
    mov rax, [rel glob_num_ir]
    pop rcx
    cmp rcx, rax
    jge .L2342
    ; L4006: si ir_vivo[oi] == 1:
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_vivo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2344
    ; L4007: variable p: ent64 = 0;
    mov rax, 0
    mov [rbp - 168], rax
    ; L4008: mientras p < ir_len[oi]:
.L2345:
    mov rax, [rbp - 168]
    push rax
    mov rax, [rbp - 160]
    shl rax, 3
    lea rcx, [rel glob_ir_len]
    add rcx, rax
    mov rax, [rcx]
    pop rcx
    cmp rcx, rax
    jge .L2346
    ; L4009: em_carac(buf_ir[ir_ini[oi] + p]);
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
    ; L4010: p += 1;
    add qword [rbp - 168], 1
    jmp .L2345
.L2346:
    ; L4011: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2343
.L2344:
.L2343:
    ; L4012: oi += 1;
    add qword [rbp - 160], 1
    jmp .L2341
.L2342:
    ; L4013: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
.Lret_2202:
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
    ; L4016: variable fn_ini_asm: ent64 = pos_asm;
    mov rax, [rel glob_pos_asm]
    mov r13, rax
    ; L4017: idx_tok = func_tok_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_idx_tok], rax
    ; L4018: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4019: variable rec_s: ent64 = func_rec_est[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    mov r14, rax
    ; L4020: variable f_ini: ent64 = func_ini[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4021: variable f_len: ent64 = func_len[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4022: si rec_s == -1:
    mov rax, r14
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2349
    ; L4023: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2348
.L2349:
.L2348:
    ; L4025: fun_tipo = func_rtipo[f_idx];
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_rtipo]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_fun_tipo], rax
    ; L4026: num_loc = 0;
    mov rax, 0
    mov qword [rel glob_num_loc], rax
    ; L4027: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4028: tam_pila = 0;
    mov rax, 0
    mov qword [rel glob_tam_pila], rax
    ; L4029: regs_usados = 0;
    mov rax, 0
    mov qword [rel glob_regs_usados], rax
    ; L4030: ult_linea_asm = 0;
    mov rax, 0
    mov qword [rel glob_ult_linea_asm], rax
    ; L4031: func_etq = nueva_etq();
    sub rsp, 32
    call hu_nueva_etq
    add rsp, 32
    mov qword [rel glob_func_etq], rax
    ; L4034: variable est_pila: ent64 = preescanear_funcion(func_tok_ini[f_idx], func_tok_fin[f_idx]);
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
    ; L4035: variable n_regs_pres: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4036: variable usa_rbp: ent64 = 1;
    mov rax, 1
    mov [rbp - 32], rax
    ; L4037: si opt_activo == 1:
    mov rax, [rel glob_opt_activo]
    cmp rax, 1
    jne .L2351
    ; L4038: n_regs_pres = est_regs_usados;
    mov rax, [rel glob_est_regs_usados]
    mov qword [rbp - 24], rax
    ; L4039: si est_pila == 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jne .L2353
    ; L4040: usa_rbp = 0;
    mov rax, 0
    mov qword [rbp - 32], rax
    jmp .L2352
.L2353:
.L2352:
    jmp .L2350
.L2351:
.L2350:
    ; L4043: variable total_pushes: ent64 = usa_rbp + n_regs_pres;
    mov rax, [rbp - 32]
    add rax, [rbp - 24]
    mov [rbp - 40], rax
    ; L4044: variable pila_sub: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4045: si est_pila > 0:
    mov rax, [rbp - 16]
    cmp rax, 0
    jle .L2355
    ; L4046: pila_sub = ((est_pila + 15) / 16) * 16;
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
    ; L4047: si (total_pushes % 2) == 0:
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
    jne .L2357
    ; L4048: pila_sub += 8;
    add qword [rbp - 48], 8
    jmp .L2356
.L2357:
.L2356:
    jmp .L2354
.L2355:
    mov rax, [rel glob_func_hace_call]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2359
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
.L2359:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2358
    ; L4050: pila_sub = 8;
    mov rax, 8
    mov qword [rbp - 48], rax
    jmp .L2354
.L2358:
.L2354:
    ; L4052: em_texto("global hu_");
    lea rax, [rel str_682]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4053: si rec_s >= 0:
    cmp r14, 0
    jl .L2361
    ; L4054: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4055: em_texto("__");
    lea rax, [rel str_683]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2360
.L2361:
.L2360:
    ; L4056: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L4057: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L4058: em_texto("hu_");
    lea rax, [rel str_684]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4059: si rec_s >= 0:
    cmp r14, 0
    jl .L2363
    ; L4060: em_rango(est_ini[rec_s], est_len[rec_s]);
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
    ; L4061: em_texto("__");
    lea rax, [rel str_685]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2362
.L2363:
.L2362:
    ; L4062: em_rango(f_ini, f_len);
    mov rax, r15
    push rax
    mov rax, [rbp - 8]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_em_rango
    add rsp, 32
    ; L4063: em_texto(":\n");
    lea rax, [rel str_686]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4064: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2365
    ; L4065: em_texto("    push rbp\n");
    lea rax, [rel str_687]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2364
.L2365:
.L2364:
    ; L4066: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2367
    ; L4067: em_texto("    push r12\n");
    lea rax, [rel str_688]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2366
.L2367:
.L2366:
    ; L4068: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2369
    ; L4069: em_texto("    push r13\n");
    lea rax, [rel str_689]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2368
.L2369:
.L2368:
    ; L4070: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2371
    ; L4071: em_texto("    push r14\n");
    lea rax, [rel str_690]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2370
.L2371:
.L2370:
    ; L4072: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2373
    ; L4073: em_texto("    push r15\n");
    lea rax, [rel str_691]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2372
.L2373:
.L2372:
    ; L4074: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2375
    ; L4075: em_texto("    mov rbp, rsp\n");
    lea rax, [rel str_692]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2374
.L2375:
.L2374:
    ; L4076: si pila_sub > 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jle .L2377
    ; L4077: em_texto("    sub rsp, ");
    lea rax, [rel str_693]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4078: em_ent(pila_sub);
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4079: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2376
.L2377:
.L2376:
    ; L4081: variable p_idx: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4082: si rec_s >= 0:
    cmp r14, 0
    jl .L2379
    ; L4083: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4084: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4085: variable r_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 64], rax
    ; L4086: variable r_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4087: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4088: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4089: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4090: variable r_off: ent64 = agregar_local_tam(r_ini, r_len, 8, 0);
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
    ; L4091: variable r_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 88], rax
    ; L4092: si loc_reg[r_loc_i] > 0:
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2381
    ; L4093: em_texto("    mov ");
    lea rax, [rel str_694]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4094: em_reg(loc_reg[r_loc_i]);
    mov rax, [rbp - 88]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L4095: em_texto(", ");
    lea rax, [rel str_695]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2380
.L2381:
    ; L4097: em_texto("    mov [rbp - ");
    lea rax, [rel str_696]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4098: em_ent(r_off);
    mov rax, [rbp - 80]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4099: em_texto("], ");
    lea rax, [rel str_697]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2380:
    ; L4100: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2383
    ; L4101: em_texto("rcx\n");
    lea rax, [rel str_698]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2382
.L2383:
    ; L4103: em_texto("rdi\n");
    lea rax, [rel str_699]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2382:
    ; L4104: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4105: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4106: p_idx = 1;
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2378
.L2379:
.L2378:
    ; L4108: esperar(52);
    mov rax, 52
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4109: mientras tt() != 53 && tt() != 0:
.L2384:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2386
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2386:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2385
    ; L4110: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4111: variable p_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 96], rax
    ; L4112: variable p_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 104], rax
    ; L4113: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4114: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4115: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4116: variable p_off: ent64 = agregar_local_tam(p_ini, p_len, 8, 0);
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
    ; L4117: variable p_loc_i: ent64 = num_loc - 1;
    mov rax, [rel glob_num_loc]
    sub rax, 1
    mov [rbp - 120], rax
    ; L4118: si loc_reg[p_loc_i] > 0:
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2388
    ; L4119: em_texto("    mov ");
    lea rax, [rel str_700]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4120: em_reg(loc_reg[p_loc_i]);
    mov rax, [rbp - 120]
    shl rax, 3
    lea rcx, [rel glob_loc_reg]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_reg
    add rsp, 32
    ; L4121: em_texto(", ");
    lea rax, [rel str_701]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2387
.L2388:
    ; L4123: em_texto("    mov [rbp - ");
    lea rax, [rel str_702]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4124: em_ent(p_off);
    mov rax, [rbp - 112]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4125: em_texto("], ");
    lea rax, [rel str_703]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2387:
    ; L4126: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2390
    ; L4127: si p_idx == 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2392
    ; L4128: em_texto("rcx\n");
    lea rax, [rel str_704]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2391
.L2392:
    mov rax, [rbp - 56]
    cmp rax, 1
    jne .L2393
    ; L4130: em_texto("rdx\n");
    lea rax, [rel str_705]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2391
.L2393:
    mov rax, [rbp - 56]
    cmp rax, 2
    jne .L2394
    ; L4132: em_texto("r8\n");
    lea rax, [rel str_706]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2391
.L2394:
    ; L4134: em_texto("r9\n");
    lea rax, [rel str_707]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2391:
    jmp .L2389
.L2390:
    ; L4136: si p_idx == 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2396
    ; L4137: em_texto("rdi\n");
    lea rax, [rel str_708]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2395
.L2396:
    mov rax, [rbp - 56]
    cmp rax, 1
    jne .L2397
    ; L4139: em_texto("rsi\n");
    lea rax, [rel str_709]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2395
.L2397:
    mov rax, [rbp - 56]
    cmp rax, 2
    jne .L2398
    ; L4141: em_texto("rdx\n");
    lea rax, [rel str_710]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2395
.L2398:
    ; L4143: em_texto("rcx\n");
    lea rax, [rel str_711]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2395:
.L2389:
    ; L4144: p_idx += 1;
    add qword [rbp - 56], 1
    ; L4145: si tt() != 53:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    je .L2400
    ; L4146: esperar(58);
    mov rax, 58
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2399
.L2400:
.L2399:
    jmp .L2384
.L2385:
    ; L4147: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4149: si tt() == 83:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 83
    jne .L2402
    ; L4150: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4151: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    jmp .L2401
.L2402:
.L2401:
    ; L4152: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4153: parse_bloque();
    sub rsp, 32
    call hu_parse_bloque
    add rsp, 32
    ; L4155: em_texto(".Lret_");
    lea rax, [rel str_712]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4156: em_ent(func_etq);
    mov rax, [rel glob_func_etq]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4157: em_texto(":\n");
    lea rax, [rel str_713]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4158: si pila_sub > 0:
    mov rax, [rbp - 48]
    cmp rax, 0
    jle .L2404
    ; L4159: em_texto("    add rsp, ");
    lea rax, [rel str_714]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4160: em_ent(pila_sub);
    mov rax, [rbp - 48]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4161: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2403
.L2404:
.L2403:
    ; L4162: si n_regs_pres >= 4:
    mov rax, [rbp - 24]
    cmp rax, 4
    jl .L2406
    ; L4163: em_texto("    pop r15\n");
    lea rax, [rel str_715]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2405
.L2406:
.L2405:
    ; L4164: si n_regs_pres >= 3:
    mov rax, [rbp - 24]
    cmp rax, 3
    jl .L2408
    ; L4165: em_texto("    pop r14\n");
    lea rax, [rel str_716]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2407
.L2408:
.L2407:
    ; L4166: si n_regs_pres >= 2:
    mov rax, [rbp - 24]
    cmp rax, 2
    jl .L2410
    ; L4167: em_texto("    pop r13\n");
    lea rax, [rel str_717]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2409
.L2410:
.L2409:
    ; L4168: si n_regs_pres >= 1:
    mov rax, [rbp - 24]
    cmp rax, 1
    jl .L2412
    ; L4169: em_texto("    pop r12\n");
    lea rax, [rel str_718]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2411
.L2412:
.L2411:
    ; L4170: si usa_rbp == 1:
    mov rax, [rbp - 32]
    cmp rax, 1
    jne .L2414
    ; L4171: em_texto("    pop rbp\n");
    lea rax, [rel str_719]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2413
.L2414:
.L2413:
    ; L4172: em_texto("    ret\n\n");
    lea rax, [rel str_720]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4173: optimizar_funcion_ir(fn_ini_asm);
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
    ; L4177: si usa_pot_ent == 1:
    mov rax, [rel glob_usa_pot_ent]
    cmp rax, 1
    jne .L2417
    ; L4178: em_texto("rt_mate_potencia_ent:\n    mov rdx, rax\n    mov rax, 1\n    test rcx, rcx\n    js .neg_pe
    lea rax, [rel str_721]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2416
.L2417:
.L2416:
    ; L4179: si usa_pot == 1:
    mov rax, [rel glob_usa_pot]
    cmp rax, 1
    jne .L2419
    ; L4180: em_texto("rt_mate_potencia:\n    sub rsp, 40\n    xor ecx, ecx\n    xorpd xmm2, xmm2\n    ucomisd xm
    lea rax, [rel str_722]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2418
.L2419:
.L2418:
    add rsp, 8
    ret

global hu_emitir_runtime_memoria
hu_emitir_runtime_memoria:
    sub rsp, 8
    ; L4183: si (usa_mem & 9) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 9
    cmp rax, 0
    je .L2422
    ; L4184: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2424
    ; L4185: em_texto("extern VirtualAlloc\nrt_mem_pide:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    s
    lea rax, [rel str_723]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2423
.L2424:
    ; L4187: em_texto("rt_mem_pide:\n    push rdi\n    push rsi\n    mov rsi, rax\n    xor edi, edi\n    mov edx,
    lea rax, [rel str_724]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2423:
    jmp .L2421
.L2422:
.L2421:
    ; L4188: si (usa_mem & 20) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 20
    cmp rax, 0
    je .L2426
    ; L4189: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2428
    ; L4190: em_texto("extern VirtualFree\nrt_mem_suelta:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    
    lea rax, [rel str_725]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2427
.L2428:
    ; L4192: em_texto("rt_mem_suelta:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov ea
    lea rax, [rel str_726]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2427:
    jmp .L2425
.L2426:
.L2425:
    ; L4193: si (usa_mem & 1) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 1
    cmp rax, 0
    je .L2430
    ; L4194: em_texto("rt_mem_creaarena:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_ca\n    add r
    lea rax, [rel str_727]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2429
.L2430:
.L2429:
    ; L4195: si (usa_mem & 2) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 2
    cmp rax, 0
    je .L2432
    ; L4196: em_texto("rt_mem_damebytes:\n    test rax, rax\n    jz .fin_db\n    mov rdx, [rax]\n    mov r8, [rax
    lea rax, [rel str_728]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2431
.L2432:
.L2431:
    ; L4197: si (usa_mem & 4) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 4
    cmp rax, 0
    je .L2434
    ; L4198: em_texto("rt_mem_terminaarena:\n    test rax, rax\n    jz .fin_ta\n    mov rcx, [rax + 8]\n    jmp r
    lea rax, [rel str_729]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2433
.L2434:
.L2433:
    ; L4199: si (usa_mem & 8) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 8
    cmp rax, 0
    je .L2436
    ; L4200: em_texto("rt_mem_damebloque:\n    mov rcx, 0x7FFFFFFFFFFF\n    cmp rax, rcx\n    ja .no_dq\n    add 
    lea rax, [rel str_730]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2435
.L2436:
.L2435:
    ; L4201: si (usa_mem & 16) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 16
    cmp rax, 0
    je .L2438
    ; L4202: em_texto("rt_mem_adiosbloque:\n    test rax, rax\n    jz .fin_ab\n    sub rax, 16\n    mov rcx, [rax
    lea rax, [rel str_731]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2437
.L2438:
.L2437:
    ; L4203: si (usa_mem & 24) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 24
    cmp rax, 0
    je .L2440
    ; L4204: em_texto("section .bss\n    alignb 8\n    rt_libres: resq 8\n    rt_trozo_pos: resq 1\n    rt_trozo_
    lea rax, [rel str_732]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2439
.L2440:
.L2439:
    ; L4205: si (usa_mem & 32) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 32
    cmp rax, 0
    je .L2442
    ; L4206: em_texto("rt_mem_copialoya:\n    push rdi\n    push rsi\n    mov rdi, rax\n    mov rsi, rcx\n    mov
    lea rax, [rel str_733]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2441
.L2442:
.L2441:
    ; L4207: si (usa_mem & 64) != 0:
    mov rax, [rel glob_usa_mem]
    and rax, 64
    cmp rax, 0
    je .L2444
    ; L4208: em_texto("rt_mem_llenaloya:\n    push rdi\n    mov rdi, rax\n    mov rax, rcx\n    mov rcx, rdx\n   
    lea rax, [rel str_734]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2443
.L2444:
.L2443:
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
    ; L4211: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2447
    ; L4212: variable usa_win_out: ent64 = 0;
    mov r12, 0
    ; L4213: variable usa_win_in: ent64 = 0;
    mov r13, 0
    ; L4214: si usa_esc == 1 || usa_esc_ent == 1 || usa_esc_nat == 1 || usa_esc_real == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2450
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2450:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2451
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    sete al
    movzx rax, al
.L2451:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2452
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
.L2452:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2449
    ; L4215: usa_win_out = 1;
    mov rax, 1
    mov r12, rax
    ; L4216: em_texto("extern SetConsoleOutputCP\n");
    lea rax, [rel str_735]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2448
.L2449:
.L2448:
    ; L4217: si usa_llin == 1 || usa_lcar == 1 || usa_lent == 1 || usa_lreal == 1 || usa_tecla == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2455
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    sete al
    movzx rax, al
.L2455:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2456
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2456:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2457
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2457:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2458
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    sete al
    movzx rax, al
.L2458:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2454
    ; L4218: usa_win_in = 1;
    mov rax, 1
    mov r13, rax
    ; L4219: em_texto("extern SetConsoleCP\n");
    lea rax, [rel str_736]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2453
.L2454:
.L2453:
    ; L4220: em_texto("global mainCRTStartup\nmainCRTStartup:\n    sub rsp, 40\n");
    lea rax, [rel str_737]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4221: si usa_win_out == 1:
    cmp r12, 1
    jne .L2460
    ; L4222: em_texto("    mov ecx, 65001\n    call SetConsoleOutputCP\n");
    lea rax, [rel str_738]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2459
.L2460:
.L2459:
    ; L4223: si usa_win_in == 1:
    cmp r13, 1
    jne .L2462
    ; L4224: em_texto("    mov ecx, 65001\n    call SetConsoleCP\n");
    lea rax, [rel str_739]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2461
.L2462:
.L2461:
    ; L4225: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2464
    ; L4226: em_texto("    call rt_init_args_win\n");
    lea rax, [rel str_740]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2463
.L2464:
.L2463:
    ; L4227: em_texto("    call hu_principal\n    mov ecx, eax\n    call ExitProcess\n\n");
    lea rax, [rel str_741]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2446
.L2447:
    ; L4229: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2466
    ; L4230: em_texto("global _start\n_start:\n    mov rax, [rsp]\n    mov [rel rt_argc], rax\n    lea rax, [rsp 
    lea rax, [rel str_742]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4231: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2468
    ; L4232: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_743]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2467
.L2468:
.L2467:
    ; L4233: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_744]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2465
.L2466:
    ; L4235: em_texto("global _start\n_start:\n    call hu_principal\n");
    lea rax, [rel str_745]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4236: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2470
    ; L4237: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_746]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2469
.L2470:
.L2469:
    ; L4238: em_texto("    mov rdi, rax\n    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_747]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2465:
.L2446:
    ; L4240: emitir_runtime_mate();
    sub rsp, 32
    call hu_emitir_runtime_mate
    add rsp, 32
    ; L4241: emitir_runtime_memoria();
    sub rsp, 32
    call hu_emitir_runtime_memoria
    add rsp, 32
    ; L4243: si usa_esc == 1 || usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2473
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    sete al
    movzx rax, al
.L2473:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2472
    ; L4244: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2475
    ; L4245: em_texto("rt_consola_escribir:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n 
    lea rax, [rel str_748]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2474
.L2475:
    ; L4247: em_texto("rt_consola_escribir:\n    xor rdx, rdx\n.ll:\n    cmp byte [rdi + rdx], 0\n    je .el\n   
    lea rax, [rel str_749]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2474:
    jmp .L2471
.L2472:
.L2471:
    ; L4249: si usa_esc_ent == 1:
    mov rax, [rel glob_usa_esc_ent]
    cmp rax, 1
    jne .L2477
    ; L4250: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2479
    ; L4251: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rax, [rel str_750]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2478
.L2479:
    ; L4253: em_texto("rt_consola_escribir_ent:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rax, [rel str_751]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2478:
    jmp .L2476
.L2477:
.L2476:
    ; L4255: si usa_esc_nat == 1:
    mov rax, [rel glob_usa_esc_nat]
    cmp rax, 1
    jne .L2481
    ; L4256: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2483
    ; L4257: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 64\n    mov rax, rcx\n    lea rbx, [r
    lea rax, [rel str_752]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2482
.L2483:
    ; L4259: em_texto("rt_consola_escribir_nat:\n    push rbx\n    sub rsp, 32\n    mov rax, rdi\n    lea rbx, [r
    lea rax, [rel str_753]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2482:
    jmp .L2480
.L2481:
.L2480:
    ; L4261: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2485
    ; L4262: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2487
    ; L4263: em_texto("rt_init_args_win:\n    push rbx\n    push r12\n    sub rsp, 40\n    call GetCommandLineA\n
    lea rax, [rel str_754]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4264: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rax, [rel str_755]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2486
.L2487:
    ; L4266: em_texto("rt_sis_queargumentos:\n    mov rax, [rel rt_argc]\n    ret\n\nrt_sis_cualargumento:\n    c
    lea rax, [rel str_756]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2486:
    jmp .L2484
.L2485:
.L2484:
    ; L4268: si usa_arch_leelo == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    jne .L2489
    ; L4269: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2491
    ; L4270: em_texto("rt_arch_leelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n    cal
    lea rax, [rel str_757]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2490
.L2491:
    ; L4272: em_texto("rt_arch_leelo:\n    push rbx\n    mov rax, 2\n    xor rsi, rsi\n    xor rdx, rdx\n    sysc
    lea rax, [rel str_758]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2490:
    jmp .L2488
.L2489:
.L2488:
    ; L4274: si usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    jne .L2493
    ; L4275: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2495
    ; L4276: em_texto("rt_arch_escribelo:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32\n   
    lea rax, [rel str_759]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2494
.L2495:
    ; L4278: em_texto("rt_arch_escribelo:\n    push rbx\n    push r12\n    mov r12, rsi\n    mov rax, 2\n    mov 
    lea rax, [rel str_760]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2494:
    jmp .L2492
.L2493:
.L2492:
    ; L4280: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2497
    ; L4281: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2499
    ; L4282: em_texto("extern GetFileType\nextern PeekNamedPipe\nextern GetNumberOfConsoleInputEvents\nextern Rea
    lea rax, [rel str_761]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2498
.L2499:
    ; L4284: em_texto("rt_consola_tecla:\n    cmp qword [rel rt_tty_estado], 0\n    jne .listo_tl\n    call rt_tt
    lea rax, [rel str_762]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2498:
    jmp .L2496
.L2497:
.L2496:
    ; L4286: si usa_dormir == 1:
    mov rax, [rel glob_usa_dormir]
    cmp rax, 1
    jne .L2501
    ; L4287: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2503
    ; L4288: em_texto("extern Sleep\nrt_sis_dormir_ms:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub
    lea rax, [rel str_763]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2502
.L2503:
    ; L4290: em_texto("rt_sis_dormir_ms:\n    test rdi, rdi\n    jle .fin_dl\n    mov rax, rdi\n    xor rdx, rdx
    lea rax, [rel str_764]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2502:
    jmp .L2500
.L2501:
.L2500:
    ; L4292: si usa_quees == 1:
    mov rax, [rel glob_usa_quees]
    cmp rax, 1
    jne .L2505
    ; L4293: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2507
    ; L4294: em_texto("extern GetEnvironmentVariableA\nrt_sis_quees:\n    push rbp\n    mov rbp, rsp\n    push rb
    lea rax, [rel str_765]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2506
.L2507:
    ; L4296: em_texto("rt_sis_quees:\n    mov rax, [rel rt_argc]\n    mov rsi, [rel rt_argv]\n    lea rsi, [rsi +
    lea rax, [rel str_766]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2506:
    jmp .L2504
.L2505:
.L2504:
    ; L4298: si usa_term == 1:
    mov rax, [rel glob_usa_term]
    cmp rax, 1
    jne .L2509
    ; L4299: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2511
    ; L4300: em_texto("rt_sis_terminalo:\n    and rsp, -16\n    sub rsp, 32\n    call ExitProcess\n\n");
    lea rax, [rel str_767]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2510
.L2511:
    ; L4302: em_texto("rt_sis_terminalo:\n");
    lea rax, [rel str_768]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4303: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2513
    ; L4304: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_769]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2512
.L2513:
.L2512:
    ; L4305: em_texto("    mov rax, 60\n    syscall\n\n");
    lea rax, [rel str_770]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2510:
    jmp .L2508
.L2509:
.L2508:
    ; L4307: si usa_esc_real == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    jne .L2515
    ; L4308: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2517
    ; L4309: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rax, [rel str_771]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2516
.L2517:
    ; L4311: em_texto("rt_consola_escribir_real:\n    push rbp\n    mov rbp, rsp\n    push rbx\n    push r12\n   
    lea rax, [rel str_772]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2516:
    jmp .L2514
.L2515:
.L2514:
    ; L4313: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2519
    ; L4314: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2521
    ; L4315: em_texto("rt_consola_leer_linea:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rax, [rel str_773]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2520
.L2521:
    ; L4318: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2523
    ; L4319: em_texto("rt_consola_leer_linea:\n    call rt_tty_restaurar\n    jmp rt_consola_leer_linea_i\n\nrt_c
    lea rax, [rel str_774]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2522
.L2523:
    ; L4321: em_texto("rt_consola_leer_linea:\n");
    lea rax, [rel str_775]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2522:
    ; L4322: em_texto("    push rbx\n    push r12\n    sub rsp, 16\n    mov rbx, [rel rt_pos_in]\n    cmp rbx, 76
    lea rax, [rel str_776]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2520:
    jmp .L2518
.L2519:
.L2518:
    ; L4324: si usa_lcar == 1:
    mov rax, [rel glob_usa_lcar]
    cmp rax, 1
    jne .L2525
    ; L4325: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2527
    ; L4326: em_texto("rt_consola_leer_carac:\n    push rbp\n    mov rbp, rsp\n    and rsp, -16\n    sub rsp, 32
    lea rax, [rel str_777]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2526
.L2527:
    ; L4328: em_texto("rt_consola_leer_carac:\n");
    lea rax, [rel str_778]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4329: si usa_tecla == 1:
    mov rax, [rel glob_usa_tecla]
    cmp rax, 1
    jne .L2529
    ; L4330: em_texto("    call rt_tty_restaurar\n");
    lea rax, [rel str_779]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2528
.L2529:
.L2528:
    ; L4331: em_texto("    sub rsp, 16\n    xor rax, rax\n    xor rdi, rdi\n    mov rsi, rsp\n    mov rdx, 1\n   
    lea rax, [rel str_780]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2526:
    jmp .L2524
.L2525:
.L2524:
    ; L4333: si usa_lent == 1:
    mov rax, [rel glob_usa_lent]
    cmp rax, 1
    jne .L2531
    ; L4334: em_texto("rt_consola_leer_ent:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n 
    lea rax, [rel str_781]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2530
.L2531:
.L2530:
    ; L4335: si usa_lreal == 1:
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    jne .L2533
    ; L4336: em_texto("rt_consola_leer_real:\n    sub rsp, 40\n    call rt_consola_leer_linea\n    mov rsi, rax\n
    lea rax, [rel str_782]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2532
.L2533:
.L2532:
    ; L4338: si usa_esc_real == 1 || usa_lreal == 1:
    mov rax, [rel glob_usa_esc_real]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2536
    mov rax, [rel glob_usa_lreal]
    cmp rax, 1
    sete al
    movzx rax, al
.L2536:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2535
    ; L4339: em_texto("\nsection .rodata\n    align 16\n    rt_f_neg_mask: dq 0x8000000000000000, 0\n    rt_f_1e6
    lea rax, [rel str_783]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2534
.L2535:
.L2534:
    ; L4341: si num_cte > 0:
    mov rax, [rel glob_num_cte]
    cmp rax, 0
    jle .L2538
    ; L4342: em_texto("\nsection .rodata\n    align 8\n");
    lea rax, [rel str_784]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4343: variable c: ent64 = 0;
    mov r14, 0
    ; L4344: mientras c < num_cte:
.L2539:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_cte]
    pop rcx
    cmp rcx, rax
    jge .L2540
    ; L4345: em_texto("    flt_");
    lea rax, [rel str_785]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4346: em_ent(c);
    mov rax, r14
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4347: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2542
    ; L4348: em_texto(": dd ");
    lea rax, [rel str_786]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2541
.L2542:
    ; L4350: em_texto(": dq ");
    lea rax, [rel str_787]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2541:
    ; L4351: si cte_len[c] > 0:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_len]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jle .L2544
    ; L4352: em_rango(cte_ini[c], cte_len[c]);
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
    jmp .L2543
.L2544:
    ; L4354: em_ent(cte_val[c]);
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4355: em_texto(".0");
    lea rax, [rel str_788]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2543:
    ; L4356: si cte_32[c] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_cte_32]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2546
    ; L4357: em_texto(", 0");
    lea rax, [rel str_789]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2545
.L2546:
.L2545:
    ; L4358: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    ; L4359: c += 1;
    add r14, 1
    jmp .L2539
.L2540:
    jmp .L2537
.L2538:
.L2537:
    ; L4361: si num_cad > 0:
    mov rax, [rel glob_num_cad]
    cmp rax, 0
    jle .L2548
    ; L4362: em_texto("\nsection .rodata\n");
    lea rax, [rel str_790]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4363: variable i: ent64 = 0;
    mov r15, 0
    ; L4364: mientras i < num_cad:
.L2549:
    mov rax, r15
    push rax
    mov rax, [rel glob_num_cad]
    pop rcx
    cmp rcx, rax
    jge .L2550
    ; L4365: em_texto("    str_");
    lea rax, [rel str_791]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4366: em_ent(i);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4367: em_texto(": db ");
    lea rax, [rel str_792]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4368: variable j: ent64 = 0;
    mov rax, 0
    mov [rbp - 8], rax
    ; L4369: variable ini: ent64 = cad_ini[i];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 16], rax
    ; L4370: variable len: ent64 = cad_len[i];
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_cad_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 24], rax
    ; L4371: mientras j < len:
.L2551:
    mov rax, [rbp - 8]
    cmp rax, [rbp - 24]
    jge .L2552
    ; L4372: variable b: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 32], rax
    ; L4373: si b == '\\' && (j + 1) < len:
    movzx eax, byte [rbp - 32]
    cmp rax, 92
    sete al
    movzx rax, al
    test rax, rax
    jz .L2555
    mov rax, [rbp - 8]
    add rax, 1
    cmp rax, [rbp - 24]
    setl al
    movzx rax, al
.L2555:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2554
    ; L4374: j += 1;
    add qword [rbp - 8], 1
    ; L4375: variable esc: carac = fuente_src[ini + j];
    mov rax, [rbp - 16]
    add rax, [rbp - 8]
    mov rcx, [rel glob_fuente_src]
    add rcx, rax
    movzx eax, byte [rcx]
    mov [rbp - 40], rax
    ; L4376: si esc == 'n':
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 110
    pop rcx
    cmp rcx, rax
    jne .L2557
    ; L4377: em_ent(10);
    mov rax, 10
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2556
.L2557:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 116
    pop rcx
    cmp rcx, rax
    jne .L2558
    ; L4379: em_ent(9);
    mov rax, 9
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2556
.L2558:
    movzx eax, byte [rbp - 40]
    push rax
    mov rax, 48
    pop rcx
    cmp rcx, rax
    jne .L2559
    ; L4381: em_ent(0);
    mov rax, 0
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2556
.L2559:
    ; L4383: em_ent(ent64(esc));
    movzx eax, byte [rbp - 40]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2556:
    jmp .L2553
.L2554:
    ; L4385: em_ent(ent64(b));
    movzx eax, byte [rbp - 32]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
.L2553:
    ; L4386: em_texto(", ");
    lea rax, [rel str_793]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4387: j += 1;
    add qword [rbp - 8], 1
    jmp .L2551
.L2552:
    ; L4388: em_texto("0\n");
    lea rax, [rel str_794]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4389: i += 1;
    add r15, 1
    jmp .L2549
.L2550:
    jmp .L2547
.L2548:
.L2547:
    ; L4391: variable hay_data: ent64 = 0;
    mov rax, 0
    mov [rbp - 48], rax
    ; L4392: variable hay_bss: ent64 = usa_sis_args + usa_arch_leelo + usa_arch_esc + usa_llin;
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
    ; L4393: variable g: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4394: mientras g < num_glob:
.L2560:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2561
    ; L4395: si glob_usada[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2563
    ; L4396: si glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
    test rax, rax
    jz .L2566
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2566:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2565
    ; L4397: hay_data = 1;
    mov rax, 1
    mov qword [rbp - 48], rax
    jmp .L2564
.L2565:
    ; L4399: hay_bss += 1;
    add qword [rbp - 56], 1
.L2564:
    jmp .L2562
.L2563:
.L2562:
    ; L4400: g += 1;
    add qword [rbp - 64], 1
    jmp .L2560
.L2561:
    ; L4402: si hay_data == 1:
    mov rax, [rbp - 48]
    cmp rax, 1
    jne .L2568
    ; L4403: em_texto("\nsection .data\n");
    lea rax, [rel str_795]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4404: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4405: mientras g < num_glob:
.L2569:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2570
    ; L4406: si glob_usada[g] == 1 && glob_es_arr[g] == 0 && glob_tipo[g] < 100:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2573
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2573:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2574
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setl al
    movzx rax, al
.L2574:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2572
    ; L4407: em_texto("    glob_");
    lea rax, [rel str_796]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4408: em_rango(glob_ini[g], glob_len[g]);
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
    ; L4409: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2576
    ; L4410: em_texto(": dd ");
    lea rax, [rel str_797]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2575
.L2576:
    ; L4412: em_texto(": dq ");
    lea rax, [rel str_798]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2575:
    ; L4413: si es_flotante(glob_tipo[g]) == 0:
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
    jne .L2578
    ; L4414: em_ent(glob_val[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    jmp .L2577
.L2578:
    ; L4416: si glob_fneg[g] == 1:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_fneg]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2580
    ; L4417: em_texto("-");
    lea rax, [rel str_799]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2579
.L2580:
.L2579:
    ; L4418: variable ft: ent64 = glob_ftok[g];
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_ftok]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 72], rax
    ; L4419: si ft == -1:
    mov rax, [rbp - 72]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    jne .L2582
    ; L4420: em_texto("0.0");
    lea rax, [rel str_800]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2581
.L2582:
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 7
    jne .L2583
    ; L4422: em_rango(tok_ini[ft], tok_len[ft]);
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
    jmp .L2581
.L2583:
    ; L4424: em_ent(tok_val[ft]);
    mov rax, [rbp - 72]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4425: em_texto(".0");
    lea rax, [rel str_801]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2581:
.L2577:
    ; L4426: si glob_tipo[g] == 10:
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 10
    jne .L2585
    ; L4427: em_texto(", 0");
    lea rax, [rel str_802]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2584
.L2585:
.L2584:
    ; L4428: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2571
.L2572:
.L2571:
    ; L4429: g += 1;
    add qword [rbp - 64], 1
    jmp .L2569
.L2570:
    jmp .L2567
.L2568:
.L2567:
    ; L4431: si hay_bss > 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jle .L2587
    ; L4432: em_texto("\nsection .bss\n");
    lea rax, [rel str_803]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4433: si usa_sis_args == 1:
    mov rax, [rel glob_usa_sis_args]
    cmp rax, 1
    jne .L2589
    ; L4434: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2591
    ; L4435: em_texto("    rt_argc: resq 1\n    rt_argv: resq 64\n    rt_cmd_buf: resb 4096\n    rt_arg_vacio: re
    lea rax, [rel str_804]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2590
.L2591:
    ; L4437: em_texto("    rt_argc: resq 1\n    rt_argv: resq 1\n    rt_arg_vacio: resb 1\n");
    lea rax, [rel str_805]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
.L2590:
    jmp .L2588
.L2589:
.L2588:
    ; L4438: si usa_llin == 1:
    mov rax, [rel glob_usa_llin]
    cmp rax, 1
    jne .L2593
    ; L4439: em_texto("    rt_buf_in: resb 8192\n    rt_pos_in: resq 1\n");
    lea rax, [rel str_806]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2592
.L2593:
.L2592:
    ; L4440: si usa_arch_leelo == 1 || usa_arch_esc == 1:
    mov rax, [rel glob_usa_arch_leelo]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2596
    mov rax, [rel glob_usa_arch_esc]
    cmp rax, 1
    sete al
    movzx rax, al
.L2596:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2595
    ; L4441: em_texto("    rt_buf_arch: resb 524288\n    rt_arch_io: resd 1\n");
    lea rax, [rel str_807]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2594
.L2595:
.L2594:
    ; L4442: g = 0;
    mov rax, 0
    mov qword [rbp - 64], rax
    ; L4443: mientras g < num_glob:
.L2597:
    mov rax, [rbp - 64]
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2598
    ; L4444: si glob_usada[g] == 1 && (glob_es_arr[g] == 1 || glob_tipo[g] >= 100):
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2601
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_es_arr]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2602
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 100
    setge al
    movzx rax, al
.L2602:
    test rax, rax
    setne al
    movzx rax, al
.L2601:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2600
    ; L4445: em_texto("    alignb 8\n    glob_");
    lea rax, [rel str_808]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4446: em_rango(glob_ini[g], glob_len[g]);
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
    ; L4447: em_texto(": resb ");
    lea rax, [rel str_809]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4448: em_ent(glob_bytes[g]);
    mov rax, [rbp - 64]
    shl rax, 3
    lea rcx, [rel glob_glob_bytes]
    add rcx, rax
    mov rax, [rcx]
    mov rcx, rax
    sub rsp, 32
    call hu_em_ent
    add rsp, 32
    ; L4449: em_nl();
    sub rsp, 32
    call hu_em_nl
    add rsp, 32
    jmp .L2599
.L2600:
.L2599:
    ; L4450: g += 1;
    add qword [rbp - 64], 1
    jmp .L2597
.L2598:
    jmp .L2586
.L2587:
.L2586:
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
    ; L4454: variable i: ent64 = 0;
    mov r12, 0
    ; L4455: mientras i < num_func:
.L2604:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2605
    ; L4456: si func_exp[i] == 1 || rango_igual_cstr(func_ini[i], func_len[i], "principal") || opt_activo == 0:
    mov rax, r12
    shl rax, 3
    lea rcx, [rel glob_func_exp]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2608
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
    lea rax, [rel str_810]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2608:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2609
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    sete al
    movzx rax, al
.L2609:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2607
    ; L4457: func_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2606
.L2607:
.L2606:
    ; L4458: i += 1;
    add r12, 1
    jmp .L2604
.L2605:
    ; L4460: si opt_activo == 0:
    mov rax, [rel glob_opt_activo]
    cmp rax, 0
    jne .L2611
    ; L4461: i = 0;
    mov rax, 0
    mov r12, rax
    ; L4462: mientras i < num_glob:
.L2612:
    mov rax, r12
    push rax
    mov rax, [rel glob_num_glob]
    pop rcx
    cmp rcx, rax
    jge .L2613
    ; L4463: glob_usada[i] = 1;
    mov rax, r12
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4464: i += 1;
    add r12, 1
    jmp .L2612
.L2613:
    ; L4465: retornar;
    jmp .Lret_2603
.L2611:
    ; L4468: variable cambio: ent64 = 1;
    mov r13, 1
    ; L4469: mientras cambio == 1:
.L2614:
    cmp r13, 1
    jne .L2615
    ; L4470: cambio = 0;
    mov rax, 0
    mov r13, rax
    ; L4471: variable fi: ent64 = 0;
    mov r14, 0
    ; L4472: mientras fi < num_func:
.L2616:
    mov rax, r14
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2617
    ; L4473: si func_usada[fi] == 1:
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2619
    ; L4474: variable p: ent64 = func_tok_ini[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4475: variable fin_p: ent64 = func_tok_fin[fi];
    mov rax, r14
    shl rax, 3
    lea rcx, [rel glob_func_tok_fin]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4476: mientras p < fin_p:
.L2620:
    mov rax, r15
    cmp rax, [rbp - 8]
    jge .L2621
    ; L4477: si tok_tipo[p] == 3:
    mov rax, r15
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 3
    jne .L2623
    ; L4478: variable fj: ent64 = buscar_func(tok_ini[p], tok_len[p]);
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
    ; L4479: si fj != -1 && func_usada[fj] == 0:
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2626
    mov rax, [rbp - 16]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2626:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2625
    ; L4480: func_usada[fj] = 1;
    mov rax, [rbp - 16]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4481: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2624
.L2625:
.L2624:
    ; L4482: si p > 0 && tok_tipo[p - 1] == 59 && tok_tipo[p + 1] == 52:
    mov rax, r15
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2629
    mov rax, r15
    sub rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 59
    sete al
    movzx rax, al
.L2629:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2630
    mov rax, r15
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 52
    sete al
    movzx rax, al
.L2630:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2628
    ; L4483: variable mk: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4484: mientras mk < num_func:
.L2631:
    mov rax, [rbp - 24]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2632
    ; L4485: si func_rec_est[mk] >= 0 && func_usada[mk] == 0 && rangos_iguales(func_ini[mk], func_len[mk], tok_in
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_rec_est]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2635
    mov rax, [rbp - 24]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2635:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2636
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
.L2636:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2634
    ; L4486: func_usada[mk] = 1;
    mov rax, [rbp - 24]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4487: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2633
.L2634:
.L2633:
    ; L4488: mk += 1;
    add qword [rbp - 24], 1
    jmp .L2631
.L2632:
    jmp .L2627
.L2628:
.L2627:
    ; L4489: variable gi: ent64 = buscar_global(tok_ini[p], tok_len[p]);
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
    ; L4490: si gi != -1 && glob_usada[gi] == 0:
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2639
    mov rax, [rbp - 32]
    shl rax, 3
    lea rcx, [rel glob_glob_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    sete al
    movzx rax, al
.L2639:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2638
    ; L4491: glob_usada[gi] = 1;
    mov rax, [rbp - 32]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4492: cambio = 1;
    mov rax, 1
    mov r13, rax
    jmp .L2637
.L2638:
.L2637:
    jmp .L2622
.L2623:
.L2622:
    ; L4493: p += 1;
    add r15, 1
    jmp .L2620
.L2621:
    jmp .L2618
.L2619:
.L2618:
    ; L4494: fi += 1;
    add r14, 1
    jmp .L2616
.L2617:
    jmp .L2614
.L2615:
.Lret_2603:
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
    ; L4500: copia[0] = pos_asm;
    mov rax, 0
    push rax
    mov rax, [rel glob_pos_asm]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4501: copia[1] = num_cad;
    mov rax, 1
    push rax
    mov rax, [rel glob_num_cad]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4502: copia[2] = cont_etq;
    mov rax, 2
    push rax
    mov rax, [rel glob_cont_etq]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4503: copia[3] = usa_esc;
    mov rax, 3
    push rax
    mov rax, [rel glob_usa_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4504: copia[4] = usa_esc_ent;
    mov rax, 4
    push rax
    mov rax, [rel glob_usa_esc_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4505: copia[5] = usa_sis_args;
    mov rax, 5
    push rax
    mov rax, [rel glob_usa_sis_args]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4506: copia[6] = usa_arch_leelo;
    mov rax, 6
    push rax
    mov rax, [rel glob_usa_arch_leelo]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4507: copia[7] = usa_arch_esc;
    mov rax, 7
    push rax
    mov rax, [rel glob_usa_arch_esc]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4508: copia[8] = usa_tecla;
    mov rax, 8
    push rax
    mov rax, [rel glob_usa_tecla]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4509: copia[9] = usa_dormir;
    mov rax, 9
    push rax
    mov rax, [rel glob_usa_dormir]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4510: copia[10] = usa_quees;
    mov rax, 10
    push rax
    mov rax, [rel glob_usa_quees]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4511: copia[11] = usa_term;
    mov rax, 11
    push rax
    mov rax, [rel glob_usa_term]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4512: copia[12] = usa_esc_real;
    mov rax, 12
    push rax
    mov rax, [rel glob_usa_esc_real]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4513: copia[13] = usa_lent;
    mov rax, 13
    push rax
    mov rax, [rel glob_usa_lent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4514: copia[14] = usa_lreal;
    mov rax, 14
    push rax
    mov rax, [rel glob_usa_lreal]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4515: copia[15] = usa_llin;
    mov rax, 15
    push rax
    mov rax, [rel glob_usa_llin]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4516: copia[16] = usa_lcar;
    mov rax, 16
    push rax
    mov rax, [rel glob_usa_lcar]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4517: copia[17] = num_cte;
    mov rax, 17
    push rax
    mov rax, [rel glob_num_cte]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4518: copia[18] = usa_esc_nat;
    mov rax, 18
    push rax
    mov rax, [rel glob_usa_esc_nat]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4519: copia[19] = usa_pot;
    mov rax, 19
    push rax
    mov rax, [rel glob_usa_pot]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4520: copia[20] = usa_pot_ent;
    mov rax, 20
    push rax
    mov rax, [rel glob_usa_pot_ent]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4521: copia[21] = usa_mem;
    mov rax, 21
    push rax
    mov rax, [rel glob_usa_mem]
    pop rdx
    lea rcx, [rel glob_copia]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4522: parse_funcion(f_idx);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    ; L4523: pos_asm = copia[0];
    mov rax, 0
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_pos_asm], rax
    ; L4524: num_cad = copia[1];
    mov rax, 1
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cad], rax
    ; L4525: cont_etq = copia[2];
    mov rax, 2
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_cont_etq], rax
    ; L4526: usa_esc = copia[3];
    mov rax, 3
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc], rax
    ; L4527: usa_esc_ent = copia[4];
    mov rax, 4
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_ent], rax
    ; L4528: usa_sis_args = copia[5];
    mov rax, 5
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_sis_args], rax
    ; L4529: usa_arch_leelo = copia[6];
    mov rax, 6
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4530: usa_arch_esc = copia[7];
    mov rax, 7
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_arch_esc], rax
    ; L4531: usa_tecla = copia[8];
    mov rax, 8
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_tecla], rax
    ; L4532: usa_dormir = copia[9];
    mov rax, 9
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_dormir], rax
    ; L4533: usa_quees = copia[10];
    mov rax, 10
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_quees], rax
    ; L4534: usa_term = copia[11];
    mov rax, 11
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_term], rax
    ; L4535: usa_esc_real = copia[12];
    mov rax, 12
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_real], rax
    ; L4536: usa_lent = copia[13];
    mov rax, 13
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lent], rax
    ; L4537: usa_lreal = copia[14];
    mov rax, 14
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lreal], rax
    ; L4538: usa_llin = copia[15];
    mov rax, 15
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_llin], rax
    ; L4539: usa_lcar = copia[16];
    mov rax, 16
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_lcar], rax
    ; L4540: num_cte = copia[17];
    mov rax, 17
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_num_cte], rax
    ; L4541: usa_esc_nat = copia[18];
    mov rax, 18
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_esc_nat], rax
    ; L4542: usa_pot = copia[19];
    mov rax, 19
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot], rax
    ; L4543: usa_pot_ent = copia[20];
    mov rax, 20
    shl rax, 3
    lea rcx, [rel glob_copia]
    add rcx, rax
    mov rax, [rcx]
    mov qword [rel glob_usa_pot_ent], rax
    ; L4544: usa_mem = copia[21];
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
    ; L4548: variable r: ent64 = tipo_de_token(tk);
    mov rax, r12
    mov rcx, rax
    sub rsp, 32
    call hu_tipo_de_token
    add rsp, 32
    mov r13, rax
    ; L4549: si r == -1 || tk == 32:
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2644
    mov rax, r12
    cmp rax, 32
    sete al
    movzx rax, al
.L2644:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2643
    ; L4550: retornar 0;
    mov rax, 0
    jmp .Lret_2641
.L2643:
    ; L4551: retornar r;
    mov rax, r13
.Lret_2641:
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
    ; L4554: pos_asm = 0;
    mov rax, 0
    mov qword [rel glob_pos_asm], rax
    ; L4555: idx_tok = 0;
    mov rax, 0
    mov qword [rel glob_idx_tok], rax
    ; L4556: num_cad = 0;
    mov rax, 0
    mov qword [rel glob_num_cad], rax
    ; L4557: num_glob = 0;
    mov rax, 0
    mov qword [rel glob_num_glob], rax
    ; L4558: num_cglob = 0;
    mov rax, 0
    mov qword [rel glob_num_cglob], rax
    ; L4559: num_func = 0;
    mov rax, 0
    mov qword [rel glob_num_func], rax
    ; L4560: num_est = 0;
    mov rax, 0
    mov qword [rel glob_num_est], rax
    ; L4561: num_cam = 0;
    mov rax, 0
    mov qword [rel glob_num_cam], rax
    ; L4562: cont_etq = 1;
    mov rax, 1
    mov qword [rel glob_cont_etq], rax
    ; L4563: usa_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc], rax
    ; L4564: usa_esc_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_ent], rax
    ; L4565: usa_sis_args = 0;
    mov rax, 0
    mov qword [rel glob_usa_sis_args], rax
    ; L4566: usa_arch_leelo = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_leelo], rax
    ; L4567: usa_arch_esc = 0;
    mov rax, 0
    mov qword [rel glob_usa_arch_esc], rax
    ; L4568: usa_tecla = 0;
    mov rax, 0
    mov qword [rel glob_usa_tecla], rax
    ; L4569: usa_dormir = 0;
    mov rax, 0
    mov qword [rel glob_usa_dormir], rax
    ; L4570: usa_quees = 0;
    mov rax, 0
    mov qword [rel glob_usa_quees], rax
    ; L4571: usa_term = 0;
    mov rax, 0
    mov qword [rel glob_usa_term], rax
    ; L4572: usa_esc_real = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_real], rax
    ; L4573: usa_lent = 0;
    mov rax, 0
    mov qword [rel glob_usa_lent], rax
    ; L4574: usa_lreal = 0;
    mov rax, 0
    mov qword [rel glob_usa_lreal], rax
    ; L4575: usa_llin = 0;
    mov rax, 0
    mov qword [rel glob_usa_llin], rax
    ; L4576: usa_lcar = 0;
    mov rax, 0
    mov qword [rel glob_usa_lcar], rax
    ; L4577: num_cte = 0;
    mov rax, 0
    mov qword [rel glob_num_cte], rax
    ; L4578: usa_esc_nat = 0;
    mov rax, 0
    mov qword [rel glob_usa_esc_nat], rax
    ; L4579: usa_pot = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot], rax
    ; L4580: usa_pot_ent = 0;
    mov rax, 0
    mov qword [rel glob_usa_pot_ent], rax
    ; L4581: usa_mem = 0;
    mov rax, 0
    mov qword [rel glob_usa_mem], rax
    ; L4582: num_dif = 0;
    mov rax, 0
    mov qword [rel glob_num_dif], rax
    ; L4583: en_diferido = 0;
    mov rax, 0
    mov qword [rel glob_en_diferido], rax
    ; L4584: fun_tipo = 0;
    mov rax, 0
    mov qword [rel glob_fun_tipo], rax
    ; L4585: cod_mods = 0;
    mov rax, 0
    mov qword [rel glob_cod_mods], rax
    ; L4586: prof_bucle = 0;
    mov rax, 0
    mov qword [rel glob_prof_bucle], rax
    ; L4588: em_texto("; Generado por Xochiquetzal v0.6 (optimizador en .hu)\nbits 64\ndefault rel\n\n");
    lea rax, [rel str_811]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4589: si destino_win == 1:
    mov rax, [rel glob_destino_win]
    cmp rax, 1
    jne .L2647
    ; L4590: em_texto("extern GetStdHandle\nextern WriteFile\nextern ReadFile\nextern GetCommandLineA\nextern Cre
    lea rax, [rel str_812]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    jmp .L2646
.L2647:
.L2646:
    ; L4591: em_texto("section .text\n");
    lea rax, [rel str_813]
    mov rcx, rax
    sub rsp, 32
    call hu_em_texto
    add rsp, 32
    ; L4594: variable prox_exp: ent64 = 0;
    mov r12, 0
    ; L4595: mientras tt() != 0:
.L2648:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    je .L2649
    ; L4596: si tt() == 10:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 10
    jne .L2651
    ; L4597: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4598: esperar(60);
    mov rax, 60
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4599: si !rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "tenoch"):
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
    lea rax, [rel str_814]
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
    jz .L2653
    ; L4600: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rax, [rel str_815]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2652
.L2653:
.L2652:
    ; L4601: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4602: si tt() == 59:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 59
    jne .L2655
    ; L4603: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4604: variable mb: ent64 = bit_modulo(tok_ini[idx_tok], tok_len[idx_tok]);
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
    ; L4605: si mb == 0:
    cmp r13, 0
    jne .L2657
    ; L4606: error_tok("módulo desconocido (disponibles: consola, sistema, archivo, memoria, mate)");
    lea rax, [rel str_816]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2656
.L2657:
.L2656:
    ; L4607: si (cod_mods / mb) % 2 == 0:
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
    jne .L2659
    ; L4608: cod_mods += mb;
    mov rax, r13
    add qword [rel glob_cod_mods], rax
    jmp .L2658
.L2659:
.L2658:
    ; L4609: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2654
.L2655:
    ; L4611: cod_mods = 63;
    mov rax, 63
    mov qword [rel glob_cod_mods], rax
.L2654:
    ; L4612: esperar(61);
    mov rax, 61
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4613: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2650
.L2651:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 15
    jne .L2660
    ; L4615: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2650
.L2660:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 16
    jne .L2661
    ; L4617: prox_exp = 1;
    mov rax, 1
    mov r12, rax
    ; L4618: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2650
.L2661:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 47
    jne .L2662
    ; L4620: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4621: variable e_modo: ent64 = 0;
    mov r14, 0
    ; L4622: si tt() == 3 && rango_igual_cstr(tok_ini[idx_tok], tok_len[idx_tok], "fija"):
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2665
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
    lea rax, [rel str_817]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2665:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2664
    ; L4623: e_modo = 1;
    mov rax, 1
    mov r14, rax
    ; L4624: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2663
.L2664:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2667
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
    lea rax, [rel str_818]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2667:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2666
    ; L4626: e_modo = 2;
    mov rax, 2
    mov r14, rax
    ; L4627: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2663
.L2666:
.L2663:
    ; L4628: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4629: variable e_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov r15, rax
    ; L4630: variable e_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 8], rax
    ; L4631: si buscar_estructura(e_ini, e_len) != -1:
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
    je .L2669
    ; L4632: error_tok("estructura declarada dos veces");
    lea rax, [rel str_819]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2668
.L2669:
.L2668:
    ; L4633: si num_est >= 128:
    mov rax, [rel glob_num_est]
    cmp rax, 128
    jl .L2671
    ; L4634: error_tok("demasiadas estructuras");
    lea rax, [rel str_820]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2670
.L2671:
.L2670:
    ; L4635: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4636: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4637: esperar(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4638: variable c_ini: ent64 = num_cam;
    mov rax, [rel glob_num_cam]
    mov [rbp - 16], rax
    ; L4639: variable c_num: ent64 = 0;
    mov rax, 0
    mov [rbp - 24], rax
    ; L4640: mientras tt() != 2 && tt() != 0:
.L2672:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    setne al
    movzx rax, al
    test rax, rax
    jz .L2674
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2674:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2673
    ; L4641: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4642: variable fn_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 32], rax
    ; L4643: variable fn_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 40], rax
    ; L4644: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4645: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4646: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4647: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2676
    ; L4648: error_tok("arreglos dentro de estructuras aún no están soportados");
    lea rax, [rel str_821]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2675
.L2676:
.L2675:
    ; L4649: si num_cam >= 1024:
    mov rax, [rel glob_num_cam]
    cmp rax, 1024
    jl .L2678
    ; L4650: error_tok("demasiados campos de estructura");
    lea rax, [rel str_822]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2677
.L2678:
.L2677:
    ; L4651: cam_ini[num_cam] = fn_ini;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 32]
    pop rdx
    lea rcx, [rel glob_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4652: cam_len[num_cam] = fn_len;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rbp - 40]
    pop rdx
    lea rcx, [rel glob_cam_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4653: cam_tipo[num_cam] = tp_tipo;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cam_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4654: cam_apunta[num_cam] = tp_apunta;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_cam_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4655: cam_off[num_cam] = 0;
    mov rax, [rel glob_num_cam]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4656: num_cam += 1;
    add qword [rel glob_num_cam], 1
    ; L4657: c_num += 1;
    add qword [rbp - 24], 1
    ; L4658: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    jmp .L2672
.L2673:
    ; L4659: esperar(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4660: variable max_al: ent64 = 1;
    mov rax, 1
    mov [rbp - 48], rax
    ; L4661: variable off_cur: ent64 = 0;
    mov rax, 0
    mov [rbp - 56], rax
    ; L4662: si e_modo == 2:
    cmp r14, 2
    jne .L2680
    ; L4663: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 64], rax
    ; L4664: mientras ci < c_num:
.L2681:
    mov rax, [rbp - 64]
    cmp rax, [rbp - 24]
    jge .L2682
    ; L4665: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 64]
    mov [rbp - 72], rax
    ; L4666: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 72]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4667: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    ; L4668: ci += 1;
    add qword [rbp - 64], 1
    jmp .L2681
.L2682:
    jmp .L2679
.L2680:
    cmp r14, 1
    jne .L2683
    ; L4670: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 80], rax
    ; L4671: mientras ci < c_num:
.L2684:
    mov rax, [rbp - 80]
    cmp rax, [rbp - 24]
    jge .L2685
    ; L4672: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 80]
    mov [rbp - 88], rax
    ; L4673: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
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
    ; L4674: si al_c > max_al:
    mov rax, [rbp - 96]
    cmp rax, [rbp - 48]
    jle .L2687
    ; L4675: max_al = al_c;
    mov rax, [rbp - 96]
    mov qword [rbp - 48], rax
    jmp .L2686
.L2687:
.L2686:
    ; L4676: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 56]
    add rax, [rbp - 96]
    sub rax, 1
    mov rcx, [rbp - 96]
    cqo
    idiv rcx
    imul rax, [rbp - 96]
    mov qword [rbp - 56], rax
    ; L4677: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 88]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4678: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    ; L4679: ci += 1;
    add qword [rbp - 80], 1
    jmp .L2684
.L2685:
    ; L4680: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
    jmp .L2679
.L2683:
    ; L4682: variable p_al: ent64 = 8;
    mov rax, 8
    mov [rbp - 104], rax
    ; L4683: mientras p_al >= 1:
.L2688:
    mov rax, [rbp - 104]
    cmp rax, 1
    jl .L2689
    ; L4684: variable ci: ent64 = 0;
    mov rax, 0
    mov [rbp - 112], rax
    ; L4685: mientras ci < c_num:
.L2690:
    mov rax, [rbp - 112]
    cmp rax, [rbp - 24]
    jge .L2691
    ; L4686: variable idx_c: ent64 = c_ini + ci;
    mov rax, [rbp - 16]
    add rax, [rbp - 112]
    mov [rbp - 120], rax
    ; L4687: variable al_c: ent64 = alin_tipo(cam_tipo[idx_c]);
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
    ; L4688: si (p_al == 8 && al_c >= 8) || al_c == p_al:
    mov rax, [rbp - 104]
    cmp rax, 8
    sete al
    movzx rax, al
    test rax, rax
    jz .L2694
    mov rax, [rbp - 128]
    cmp rax, 8
    setge al
    movzx rax, al
.L2694:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2695
    mov rax, [rbp - 128]
    cmp rax, [rbp - 104]
    sete al
    movzx rax, al
.L2695:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2693
    ; L4689: si al_c > max_al:
    mov rax, [rbp - 128]
    cmp rax, [rbp - 48]
    jle .L2697
    ; L4690: max_al = al_c;
    mov rax, [rbp - 128]
    mov qword [rbp - 48], rax
    jmp .L2696
.L2697:
.L2696:
    ; L4691: off_cur = ((off_cur + al_c - 1) / al_c) * al_c;
    mov rax, [rbp - 56]
    add rax, [rbp - 128]
    sub rax, 1
    mov rcx, [rbp - 128]
    cqo
    idiv rcx
    imul rax, [rbp - 128]
    mov qword [rbp - 56], rax
    ; L4692: cam_off[idx_c] = off_cur;
    mov rax, [rbp - 120]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_cam_off]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4693: off_cur += tam_tipo(cam_tipo[idx_c]);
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
    jmp .L2692
.L2693:
.L2692:
    ; L4694: ci += 1;
    add qword [rbp - 112], 1
    jmp .L2690
.L2691:
    ; L4695: p_al /= 2;
    mov rax, 2
    mov rcx, rax
    mov rax, [rbp - 104]
    cqo
    idiv rcx
    mov qword [rbp - 104], rax
    jmp .L2688
.L2689:
    ; L4696: off_cur = ((off_cur + max_al - 1) / max_al) * max_al;
    mov rax, [rbp - 56]
    add rax, [rbp - 48]
    sub rax, 1
    mov rcx, [rbp - 48]
    cqo
    idiv rcx
    imul rax, [rbp - 48]
    mov qword [rbp - 56], rax
.L2679:
    ; L4697: si off_cur == 0:
    mov rax, [rbp - 56]
    cmp rax, 0
    jne .L2699
    ; L4698: off_cur = 1;
    mov rax, 1
    mov qword [rbp - 56], rax
    jmp .L2698
.L2699:
.L2698:
    ; L4699: est_ini[num_est] = e_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, r15
    pop rdx
    lea rcx, [rel glob_est_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4700: est_len[num_est] = e_len;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 8]
    pop rdx
    lea rcx, [rel glob_est_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4701: est_tam[num_est] = off_cur;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 56]
    pop rdx
    lea rcx, [rel glob_est_tam]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4702: est_alin[num_est] = max_al;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 48]
    pop rdx
    lea rcx, [rel glob_est_alin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4703: est_cam_ini[num_est] = c_ini;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 16]
    pop rdx
    lea rcx, [rel glob_est_cam_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4704: est_cam_num[num_est] = c_num;
    mov rax, [rel glob_num_est]
    push rax
    mov rax, [rbp - 24]
    pop rdx
    lea rcx, [rel glob_est_cam_num]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4705: num_est += 1;
    add qword [rel glob_num_est], 1
    ; L4706: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2650
.L2662:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 14
    jne .L2700
    ; L4708: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4709: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4710: variable g_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 136], rax
    ; L4711: variable g_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 144], rax
    ; L4712: si buscar_global(g_ini, g_len) != -1:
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
    je .L2702
    ; L4713: error_tok("global declarada dos veces");
    lea rax, [rel str_823]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2701
.L2702:
.L2701:
    ; L4714: si num_glob >= 512:
    mov rax, [rel glob_num_glob]
    cmp rax, 512
    jl .L2704
    ; L4715: error_tok("demasiadas globales");
    lea rax, [rel str_824]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2703
.L2704:
.L2703:
    ; L4716: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4717: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4718: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4719: glob_ini[num_glob] = g_ini;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 136]
    pop rdx
    lea rcx, [rel glob_glob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4720: glob_len[num_glob] = g_len;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 144]
    pop rdx
    lea rcx, [rel glob_glob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4721: glob_es_arr[num_glob] = tp_es_arr;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_es_arr]
    pop rdx
    lea rcx, [rel glob_glob_es_arr]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4722: glob_bytes[num_glob] = tp_count * tam_tipo(tp_tipo);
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
    ; L4723: glob_tipo[num_glob] = tp_tipo;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_glob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4724: glob_apunta[num_glob] = tp_apunta;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_tp_apunta]
    pop rdx
    lea rcx, [rel glob_glob_apunta]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4725: glob_usada[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4726: variable gv: ent64 = 0;
    mov rax, 0
    mov [rbp - 152], rax
    ; L4727: glob_ftok[num_glob] = -1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    neg rax
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4728: glob_fneg[num_glob] = 0;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4729: si tt() == 66:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 66
    jne .L2706
    ; L4730: si tp_es_arr == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    jne .L2708
    ; L4731: error_tok("los arreglos aún no aceptan valor inicial");
    lea rax, [rel str_825]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2707
.L2708:
.L2707:
    ; L4732: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4733: variable sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 160], rax
    ; L4734: lit_neg = 0;
    mov rax, 0
    mov qword [rel glob_lit_neg], rax
    ; L4735: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2710
    ; L4736: sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 160], rax
    ; L4737: lit_neg = 1;
    mov rax, 1
    mov qword [rel glob_lit_neg], rax
    ; L4738: glob_fneg[num_glob] = 1;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, 1
    pop rdx
    lea rcx, [rel glob_glob_fneg]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4739: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2709
.L2710:
.L2709:
    ; L4740: si es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    jne .L2712
    ; L4741: si tt() != 4 && tt() != 7:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    setne al
    movzx rax, al
    test rax, rax
    jz .L2715
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 7
    setne al
    movzx rax, al
.L2715:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2714
    ; L4742: error_tok("el valor inicial de una global real debe ser un número");
    lea rax, [rel str_826]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2713
.L2714:
.L2713:
    ; L4743: glob_ftok[num_glob] = idx_tok;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_glob_ftok]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2711
.L2712:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2717
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2717:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2716
    ; L4745: gv = tok_val[idx_tok] * sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 160]
    mov qword [rbp - 152], rax
    ; L4746: si cabe_literal(tp_tipo, gv) == 0:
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
    jne .L2719
    ; L4747: error_no_cabe(gv, tp_tipo);
    mov rax, [rbp - 152]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2718
.L2719:
.L2718:
    jmp .L2711
.L2716:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2720
    ; L4749: gv = 1;
    mov rax, 1
    mov qword [rbp - 152], rax
    jmp .L2711
.L2720:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    setne al
    movzx rax, al
    test rax, rax
    jz .L2722
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 27
    setne al
    movzx rax, al
.L2722:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2721
    ; L4751: error_tok("el valor inicial de una global debe ser una constante entera");
    lea rax, [rel str_827]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2711
.L2721:
.L2711:
    ; L4752: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2705
.L2706:
.L2705:
    ; L4753: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4754: glob_val[num_glob] = gv;
    mov rax, [rel glob_num_glob]
    push rax
    mov rax, [rbp - 152]
    pop rdx
    lea rcx, [rel glob_glob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4755: num_glob += 1;
    add qword [rel glob_num_glob], 1
    ; L4756: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2650
.L2700:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 11
    jne .L2723
    ; L4758: variable f_tok_ini: ent64 = idx_tok;
    mov rax, [rel glob_idx_tok]
    mov [rbp - 168], rax
    ; L4759: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4760: variable rec_est: ent64 = -1;
    mov rax, 1
    neg rax
    mov [rbp - 176], rax
    ; L4761: variable np: ent64 = 0;
    mov rax, 0
    mov [rbp - 184], rax
    ; L4762: si tt() == 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    jne .L2725
    ; L4763: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4764: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4765: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4766: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4767: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4768: si tp_tipo != 0 || tp_apunta < 100:
    mov rax, [rel glob_tp_tipo]
    cmp rax, 0
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2728
    mov rax, [rel glob_tp_apunta]
    cmp rax, 100
    setl al
    movzx rax, al
.L2728:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2727
    ; L4769: error_tok("el receptor de un método debe ser puntero a una estructura (ejemplo: puntero Vector2D)")
    lea rax, [rel str_828]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2726
.L2727:
.L2726:
    ; L4770: rec_est = tp_apunta - 100;
    mov rax, [rel glob_tp_apunta]
    sub rax, 100
    mov qword [rbp - 176], rax
    ; L4771: esperar(53);
    mov rax, 53
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4772: func_ptipo[num_func * 4] = 0;
    mov rax, [rel glob_num_func]
    shl rax, 2
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_ptipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4773: np = 1;
    mov rax, 1
    mov qword [rbp - 184], rax
    jmp .L2724
.L2725:
.L2724:
    ; L4774: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4775: variable f_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 192], rax
    ; L4776: variable f_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 200], rax
    ; L4777: si rec_est == -1 && buscar_func(f_ini, f_len) != -1:
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
    test rax, rax
    jz .L2731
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
.L2731:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2730
    ; L4778: error_tok("función declarada dos veces");
    lea rax, [rel str_829]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2729
.L2730:
.L2729:
    ; L4779: si rec_est >= 0 && buscar_metodo(rec_est, f_ini, f_len) != -1:
    mov rax, [rbp - 176]
    cmp rax, 0
    setge al
    movzx rax, al
    test rax, rax
    jz .L2734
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
.L2734:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2733
    ; L4780: error_tok("método declarado dos veces en la estructura");
    lea rax, [rel str_830]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2732
.L2733:
.L2732:
    ; L4781: si num_func >= 512:
    mov rax, [rel glob_num_func]
    cmp rax, 512
    jl .L2736
    ; L4782: error_tok("demasiadas funciones");
    lea rax, [rel str_831]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2735
.L2736:
.L2735:
    ; L4783: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4784: si tt() != 52:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 52
    je .L2738
    ; L4785: error_tok("falta '('");
    lea rax, [rel str_832]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2737
.L2738:
.L2737:
    ; L4786: mientras tt() != 53 && tt() != 0 && tt() != 1:
.L2739:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    setne al
    movzx rax, al
    test rax, rax
    jz .L2741
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2741:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2742
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
.L2742:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2740
    ; L4787: si tt() == 50:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 50
    jne .L2744
    ; L4788: si np < 4:
    mov rax, [rbp - 184]
    cmp rax, 4
    jge .L2746
    ; L4789: func_ptipo[num_func * 4 + np] = tipo_de_firma(tok_tipo[idx_tok + 1]);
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
    jmp .L2745
.L2746:
.L2745:
    ; L4790: np += 1;
    add qword [rbp - 184], 1
    jmp .L2743
.L2744:
.L2743:
    ; L4791: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2739
.L2740:
    ; L4792: func_rtipo[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4793: si tt() == 53 && tok_tipo[idx_tok + 1] == 83:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 53
    sete al
    movzx rax, al
    test rax, rax
    jz .L2749
    mov rax, [rel glob_idx_tok]
    add rax, 1
    shl rax, 3
    lea rcx, [rel glob_tok_tipo]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 83
    sete al
    movzx rax, al
.L2749:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2748
    ; L4794: variable rt: ent64 = tipo_de_firma(tok_tipo[idx_tok + 2]);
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
    ; L4795: si es_flotante(rt) == 1 && rec_est == -1 && rango_igual_cstr(f_ini, f_len, "principal"):
    mov rax, [rbp - 208]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jz .L2752
    mov rax, [rbp - 176]
    push rax
    mov rax, 1
    neg rax
    pop rcx
    cmp rcx, rax
    sete al
    movzx rax, al
.L2752:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2753
    mov rax, [rbp - 192]
    push rax
    mov rax, [rbp - 200]
    push rax
    lea rax, [rel str_833]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
.L2753:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2751
    ; L4796: error_tok("'principal' debe retornar un entero (ejemplo: funcion principal() -> ent64:)");
    lea rax, [rel str_834]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2750
.L2751:
.L2750:
    ; L4797: func_rtipo[num_func] = rt;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 208]
    pop rdx
    lea rcx, [rel glob_func_rtipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    jmp .L2747
.L2748:
.L2747:
    ; L4798: si np > 4:
    mov rax, [rbp - 184]
    cmp rax, 4
    jle .L2755
    ; L4799: error_prev("máximo 4 parámetros en", f_ini, f_len);
    lea rax, [rel str_835]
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
    jmp .L2754
.L2755:
.L2754:
    ; L4800: func_npar[num_func] = np;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 184]
    pop rdx
    lea rcx, [rel glob_func_npar]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4801: func_rec_est[num_func] = rec_est;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 176]
    pop rdx
    lea rcx, [rel glob_func_rec_est]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4803: mientras tt() != 1 && tt() != 0:
.L2756:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    setne al
    movzx rax, al
    test rax, rax
    jz .L2758
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2758:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2757
    ; L4804: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2756
.L2757:
    ; L4805: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2760
    ; L4806: variable prof: ent64 = 1;
    mov rax, 1
    mov [rbp - 216], rax
    ; L4807: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4808: mientras prof > 0 && tt() != 0:
.L2761:
    mov rax, [rbp - 216]
    cmp rax, 0
    setg al
    movzx rax, al
    test rax, rax
    jz .L2763
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 0
    setne al
    movzx rax, al
.L2763:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2762
    ; L4809: si tt() == 1:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 1
    jne .L2765
    ; L4810: prof += 1;
    add qword [rbp - 216], 1
    jmp .L2764
.L2765:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 2
    jne .L2766
    ; L4812: prof -= 1;
    sub qword [rbp - 216], 1
    jmp .L2764
.L2766:
.L2764:
    ; L4813: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2761
.L2762:
    jmp .L2759
.L2760:
.L2759:
    ; L4814: func_ini[num_func] = f_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 192]
    pop rdx
    lea rcx, [rel glob_func_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4815: func_len[num_func] = f_len;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 200]
    pop rdx
    lea rcx, [rel glob_func_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4816: func_tok_ini[num_func] = f_tok_ini;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rbp - 168]
    pop rdx
    lea rcx, [rel glob_func_tok_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4817: func_tok_fin[num_func] = idx_tok;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, [rel glob_idx_tok]
    pop rdx
    lea rcx, [rel glob_func_tok_fin]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4818: func_exp[num_func] = prox_exp;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, r12
    pop rdx
    lea rcx, [rel glob_func_exp]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4819: func_usada[num_func] = 0;
    mov rax, [rel glob_num_func]
    push rax
    mov rax, 0
    pop rdx
    lea rcx, [rel glob_func_usada]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4820: num_func += 1;
    add qword [rel glob_num_func], 1
    ; L4821: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2650
.L2723:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 17
    jne .L2767
    ; L4823: error_tok("las funciones externas aún no están implementadas");
    lea rax, [rel str_836]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2650
.L2767:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 13
    jne .L2768
    ; L4825: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4826: esperar_nombre();
    sub rsp, 32
    call hu_esperar_nombre
    add rsp, 32
    ; L4827: variable cg_ini: ent64 = tok_ini[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_ini]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 224], rax
    ; L4828: variable cg_len: ent64 = tok_len[idx_tok];
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_len]
    add rcx, rax
    mov rax, [rcx]
    mov [rbp - 232], rax
    ; L4829: si buscar_global(cg_ini, cg_len) != -1 || buscar_cglob(cg_ini, cg_len) != -1:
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
    jnz .L2771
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
.L2771:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2770
    ; L4830: error_tok("constante declarada dos veces");
    lea rax, [rel str_837]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2769
.L2770:
.L2769:
    ; L4831: si num_cglob >= 256:
    mov rax, [rel glob_num_cglob]
    cmp rax, 256
    jl .L2773
    ; L4832: error_tok("demasiadas constantes globales");
    lea rax, [rel str_838]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2772
.L2773:
.L2772:
    ; L4833: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4834: esperar(50);
    mov rax, 50
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4835: saltar_tipo();
    sub rsp, 32
    call hu_saltar_tipo
    add rsp, 32
    ; L4836: si tp_es_arr == 1 || tp_tipo >= 100 || es_flotante(tp_tipo) == 1:
    mov rax, [rel glob_tp_es_arr]
    cmp rax, 1
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2776
    mov rax, [rel glob_tp_tipo]
    cmp rax, 100
    setge al
    movzx rax, al
.L2776:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jnz .L2777
    mov rax, [rel glob_tp_tipo]
    mov rcx, rax
    sub rsp, 32
    call hu_es_flotante
    add rsp, 32
    cmp rax, 1
    sete al
    movzx rax, al
.L2777:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2775
    ; L4837: error_tok("una constante global debe ser de tipo entero, carac o logico");
    lea rax, [rel str_839]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2774
.L2775:
.L2774:
    ; L4838: esperar(66);
    mov rax, 66
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4839: variable cg_sig: ent64 = 1;
    mov rax, 1
    mov [rbp - 240], rax
    ; L4840: si tt() == 70:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 70
    jne .L2779
    ; L4841: cg_sig = -1;
    mov rax, 1
    neg rax
    mov qword [rbp - 240], rax
    ; L4842: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    jmp .L2778
.L2779:
.L2778:
    ; L4843: variable cg_val: ent64 = 0;
    mov rax, 0
    mov [rbp - 248], rax
    ; L4844: si tt() == 4 || tt() == 6:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 4
    sete al
    movzx rax, al
    test rax, rax
    jnz .L2782
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 6
    sete al
    movzx rax, al
.L2782:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2781
    ; L4845: cg_val = tok_val[idx_tok] * cg_sig;
    mov rax, [rel glob_idx_tok]
    shl rax, 3
    lea rcx, [rel glob_tok_val]
    add rcx, rax
    mov rax, [rcx]
    imul rax, [rbp - 240]
    mov qword [rbp - 248], rax
    jmp .L2780
.L2781:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 25
    jne .L2783
    ; L4847: cg_val = 1;
    mov rax, 1
    mov qword [rbp - 248], rax
    jmp .L2780
.L2783:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 26
    jne .L2784
    ; L4849: cg_val = 0;
    mov rax, 0
    mov qword [rbp - 248], rax
    jmp .L2780
.L2784:
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2786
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
.L2786:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2785
    ; L4851: cg_val = cglob_val[buscar_cglob(tok_ini[idx_tok], tok_len[idx_tok])] * cg_sig;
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
    jmp .L2780
.L2785:
    ; L4853: error_tok("el valor de una constante global debe ser una constante entera");
    lea rax, [rel str_840]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2780:
    ; L4854: si cabe_literal(tp_tipo, cg_val) == 0:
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
    jne .L2788
    ; L4855: error_no_cabe(cg_val, tp_tipo);
    mov rax, [rbp - 248]
    push rax
    mov rax, [rel glob_tp_tipo]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_error_no_cabe
    add rsp, 32
    jmp .L2787
.L2788:
.L2787:
    ; L4856: avanzar();
    sub rsp, 32
    call hu_avanzar
    add rsp, 32
    ; L4857: esperar(51);
    mov rax, 51
    mov rcx, rax
    sub rsp, 32
    call hu_esperar
    add rsp, 32
    ; L4858: cglob_ini[num_cglob] = cg_ini;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 224]
    pop rdx
    lea rcx, [rel glob_cglob_ini]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4859: cglob_len[num_cglob] = cg_len;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 232]
    pop rdx
    lea rcx, [rel glob_cglob_len]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4860: cglob_val[num_cglob] = cg_val;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rbp - 248]
    pop rdx
    lea rcx, [rel glob_cglob_val]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4861: cglob_tipo[num_cglob] = tp_tipo;
    mov rax, [rel glob_num_cglob]
    push rax
    mov rax, [rel glob_tp_tipo]
    pop rdx
    lea rcx, [rel glob_cglob_tipo]
    shl rdx, 3
    add rcx, rdx
    mov [rcx], rax
    ; L4862: num_cglob += 1;
    add qword [rel glob_num_cglob], 1
    ; L4863: prox_exp = 0;
    mov rax, 0
    mov r12, rax
    jmp .L2650
.L2768:
    ; L4865: si tt() == 3 && es_pendiente(tok_ini[idx_tok], tok_len[idx_tok]):
    sub rsp, 32
    call hu_tt
    add rsp, 32
    cmp rax, 3
    sete al
    movzx rax, al
    test rax, rax
    jz .L2791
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
.L2791:
    test rax, rax
    setne al
    movzx rax, al
    test rax, rax
    jz .L2790
    ; L4866: error_tok("aún no está implementado en Xochiquetzal:");
    lea rax, [rel str_841]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
    jmp .L2789
.L2790:
.L2789:
    ; L4867: error_tok("error de sintaxis");
    lea rax, [rel str_842]
    mov rcx, rax
    sub rsp, 32
    call hu_error_tok
    add rsp, 32
.L2650:
    jmp .L2648
.L2649:
    ; L4869: variable hay_principal: ent64 = 0;
    mov rax, 0
    mov [rbp - 256], rax
    ; L4870: variable h: ent64 = 0;
    mov rax, 0
    mov [rbp - 264], rax
    ; L4871: mientras h < num_func:
.L2792:
    mov rax, [rbp - 264]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2793
    ; L4872: si rango_igual_cstr(func_ini[h], func_len[h], "principal"):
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
    lea rax, [rel str_843]
    push rax
    pop r8
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_rango_igual_cstr
    add rsp, 32
    test rax, rax
    jz .L2795
    ; L4873: hay_principal = 1;
    mov rax, 1
    mov qword [rbp - 256], rax
    jmp .L2794
.L2795:
.L2794:
    ; L4874: h += 1;
    add qword [rbp - 264], 1
    jmp .L2792
.L2793:
    ; L4875: si hay_principal == 0:
    mov rax, [rbp - 256]
    cmp rax, 0
    jne .L2797
    ; L4876: error_prev("falta la función 'principal' (ejemplo: funcion principal() -> ent64:)", 0, 0);
    lea rax, [rel str_844]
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
    jmp .L2796
.L2797:
.L2796:
    ; L4879: ejecutar_purga();
    sub rsp, 32
    call hu_ejecutar_purga
    add rsp, 32
    ; L4882: variable fi: ent64 = 0;
    mov rax, 0
    mov [rbp - 272], rax
    ; L4883: mientras fi < num_func:
.L2798:
    mov rax, [rbp - 272]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2799
    ; L4884: si func_usada[fi] == 0:
    mov rax, [rbp - 272]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 0
    jne .L2801
    ; L4885: revisar_funcion(fi);
    mov rax, [rbp - 272]
    mov rcx, rax
    sub rsp, 32
    call hu_revisar_funcion
    add rsp, 32
    jmp .L2800
.L2801:
.L2800:
    ; L4886: fi += 1;
    add qword [rbp - 272], 1
    jmp .L2798
.L2799:
    ; L4889: fi = 0;
    mov rax, 0
    mov qword [rbp - 272], rax
    ; L4890: mientras fi < num_func:
.L2802:
    mov rax, [rbp - 272]
    push rax
    mov rax, [rel glob_num_func]
    pop rcx
    cmp rcx, rax
    jge .L2803
    ; L4891: si func_usada[fi] == 1:
    mov rax, [rbp - 272]
    shl rax, 3
    lea rcx, [rel glob_func_usada]
    add rcx, rax
    mov rax, [rcx]
    cmp rax, 1
    jne .L2805
    ; L4892: parse_funcion(fi);
    mov rax, [rbp - 272]
    mov rcx, rax
    sub rsp, 32
    call hu_parse_funcion
    add rsp, 32
    jmp .L2804
.L2805:
.L2804:
    ; L4893: fi += 1;
    add qword [rbp - 272], 1
    jmp .L2802
.L2803:
    ; L4895: emitir_runtime_y_datos();
    sub rsp, 32
    call hu_emitir_runtime_y_datos
    add rsp, 32
    ; L4896: buf_asm[pos_asm] = '\0';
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
    ; L4902: variable nargs: ent64 = sistema.queargumentos();
    sub rsp, 32
    call rt_sis_queargumentos
    add rsp, 32
    mov r12, rax
    ; L4903: si nargs < 3:
    cmp r12, 3
    jge .L2808
    ; L4904: consola.escribir("Xochiquetzal v0.6 (.hu)\nUso: xochiquetzal <entrada.hu> <salida.asm> [windows-x64]
    lea rax, [rel str_845]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4905: retornar 1;
    mov rax, 1
    jmp .Lret_2806
.L2808:
    ; L4907: variable ruta_in: texto = sistema.cualargumento(1);
    mov rax, 1
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r13, rax
    ; L4908: variable ruta_out: texto = sistema.cualargumento(2);
    mov rax, 2
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov r14, rax
    ; L4909: destino_win = 0;
    mov rax, 0
    mov qword [rel glob_destino_win], rax
    ; L4910: opt_activo = 1;
    mov rax, 1
    mov qword [rel glob_opt_activo], rax
    ; L4911: ver_ir = 0;
    mov rax, 0
    mov qword [rel glob_ver_ir], rax
    ; L4913: variable ai: ent64 = 3;
    mov r15, 3
    ; L4914: mientras ai < nargs:
.L2809:
    cmp r15, r12
    jge .L2810
    ; L4915: variable arg: texto = sistema.cualargumento(ai);
    mov rax, r15
    mov rcx, rax
    sub rsp, 32
    call rt_sis_cualargumento
    add rsp, 32
    mov [rbp - 8], rax
    ; L4916: si texto_igual(arg, "windows-x64"):
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_846]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2812
    ; L4917: destino_win = 1;
    mov rax, 1
    mov qword [rel glob_destino_win], rax
    jmp .L2811
.L2812:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_847]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2813
    ; L4919: opt_activo = 0;
    mov rax, 0
    mov qword [rel glob_opt_activo], rax
    jmp .L2811
.L2813:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_848]
    push rax
    pop rdx
    pop rcx
    sub rsp, 32
    call hu_texto_igual
    add rsp, 32
    test rax, rax
    jz .L2814
    ; L4921: ver_ir = 1;
    mov rax, 1
    mov qword [rel glob_ver_ir], rax
    jmp .L2811
.L2814:
    mov rax, [rbp - 8]
    push rax
    lea rax, [rel str_849]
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
    jz .L2815
    ; L4923: consola.escribir("Error: opcion no reconocida: ");
    lea rax, [rel str_850]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4924: consola.escribir(arg);
    mov rax, [rbp - 8]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4925: consola.escribir("\n");
    lea rax, [rel str_851]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4926: retornar 1;
    mov rax, 1
    jmp .Lret_2806
.L2815:
.L2811:
    ; L4927: ai += 1;
    add r15, 1
    jmp .L2809
.L2810:
    ; L4929: variable src: texto = archivo.leelo(ruta_in);
    mov rax, r13
    mov rcx, rax
    sub rsp, 32
    call rt_arch_leelo
    add rsp, 32
    mov [rbp - 16], rax
    ; L4930: si src == nulo:
    mov rax, [rbp - 16]
    push rax
    xor rax, rax
    pop rcx
    cmp rcx, rax
    jne .L2817
    ; L4931: consola.escribir("Error: no se pudo leer entrada\n");
    lea rax, [rel str_852]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4932: retornar 1;
    mov rax, 1
    jmp .Lret_2806
.L2817:
    ; L4934: ruta_fuente = ruta_in;
    mov rax, r13
    mov qword [rel glob_ruta_fuente], rax
    ; L4935: fuente_src = src;
    mov rax, [rbp - 16]
    mov qword [rel glob_fuente_src], rax
    ; L4936: si longitud_texto(src) >= 524287:
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_longitud_texto
    add rsp, 32
    cmp rax, 524287
    jl .L2819
    ; L4937: error_en(0, "el archivo fuente es demasiado grande", 0, 0);
    mov rax, 0
    push rax
    lea rax, [rel str_853]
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
    jmp .L2818
.L2819:
.L2818:
    ; L4938: tokenizar(src);
    mov rax, [rbp - 16]
    mov rcx, rax
    sub rsp, 32
    call hu_tokenizar
    add rsp, 32
    ; L4939: compilar_programa();
    sub rsp, 32
    call hu_compilar_programa
    add rsp, 32
    ; L4941: si archivo.escribelo(ruta_out, dir(buf_asm)) != 0:
    mov rax, r14
    push rax
    lea rax, [rel glob_buf_asm]
    mov rdx, rax
    pop rcx
    sub rsp, 32
    call rt_arch_escribelo
    add rsp, 32
    cmp rax, 0
    je .L2821
    ; L4942: consola.escribir("Error: no se pudo escribir salida\n");
    lea rax, [rel str_854]
    mov rcx, rax
    sub rsp, 32
    call rt_consola_escribir
    add rsp, 32
    ; L4943: retornar 1;
    mov rax, 1
    jmp .Lret_2806
.L2821:
    ; L4945: retornar 0;
    mov rax, 0
.Lret_2806:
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
    str_649: db 32, 32, 32, 32, 59, 32, 76, 0
    str_650: db 58, 32, 0
    str_651: db 97, 108, 95, 115, 97, 108, 105, 114, 0
    str_652: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_653: db 39, 114, 111, 109, 112, 101, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_654: db 39, 99, 111, 110, 116, 105, 110, 117, 97, 114, 39, 32, 102, 117, 101, 114, 97, 32, 100, 101, 32, 117, 110, 32, 99, 105, 99, 108, 111, 0
    str_655: db 32, 32, 32, 32, 106, 109, 112, 0
    str_656: db 32, 32, 32, 32, 106, 109, 112, 0
    str_657: db 59, 0
    str_658: db 32, 32, 32, 32, 59, 0
    str_659: db 46, 76, 0
    str_660: db 32, 32, 32, 32, 106, 109, 112, 32, 46, 76, 0
    str_661: db 32, 32, 32, 32, 106, 0
    str_662: db 32, 32, 32, 32, 114, 101, 116, 0
    str_663: db 103, 108, 111, 98, 97, 108, 32, 0
    str_664: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_665: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_666: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 0
    str_667: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 0
    str_668: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 0
    str_669: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 0
    str_670: db 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 0
    str_671: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 0
    str_672: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 0
    str_673: db 59, 32, 61, 61, 61, 32, 73, 82, 32, 61, 61, 61, 10, 0
    str_674: db 91, 72, 68, 82, 93, 32, 0
    str_675: db 91, 76, 65, 66, 93, 32, 0
    str_676: db 91, 74, 77, 80, 93, 32, 0
    str_677: db 91, 74, 67, 67, 93, 32, 0
    str_678: db 91, 82, 69, 84, 93, 32, 0
    str_679: db 91, 67, 79, 77, 93, 32, 0
    str_680: db 91, 73, 78, 83, 93, 32, 0
    str_681: db 10, 0
    str_682: db 103, 108, 111, 98, 97, 108, 32, 104, 117, 95, 0
    str_683: db 95, 95, 0
    str_684: db 104, 117, 95, 0
    str_685: db 95, 95, 0
    str_686: db 58, 10, 0
    str_687: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 0
    str_688: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 0
    str_689: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 0
    str_690: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 52, 10, 0
    str_691: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 53, 10, 0
    str_692: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 0
    str_693: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 0
    str_694: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_695: db 44, 32, 0
    str_696: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_697: db 93, 44, 32, 0
    str_698: db 114, 99, 120, 10, 0
    str_699: db 114, 100, 105, 10, 0
    str_700: db 32, 32, 32, 32, 109, 111, 118, 32, 0
    str_701: db 44, 32, 0
    str_702: db 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 112, 32, 45, 32, 0
    str_703: db 93, 44, 32, 0
    str_704: db 114, 99, 120, 10, 0
    str_705: db 114, 100, 120, 10, 0
    str_706: db 114, 56, 10, 0
    str_707: db 114, 57, 10, 0
    str_708: db 114, 100, 105, 10, 0
    str_709: db 114, 115, 105, 10, 0
    str_710: db 114, 100, 120, 10, 0
    str_711: db 114, 99, 120, 10, 0
    str_712: db 46, 76, 114, 101, 116, 95, 0
    str_713: db 58, 10, 0
    str_714: db 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 0
    str_715: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 53, 10, 0
    str_716: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 52, 10, 0
    str_717: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 0
    str_718: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 0
    str_719: db 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 0
    str_720: db 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_721: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 101, 103, 95, 112, 101, 10, 46, 99, 105, 99, 108, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 112, 97, 114, 95, 112, 101, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 112, 97, 114, 95, 112, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 104, 114, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 112, 101, 10, 46, 110, 101, 103, 95, 112, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 101, 114, 111, 95, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 101, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 101, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 101, 114, 111, 95, 112, 101, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_722: db 114, 116, 95, 109, 97, 116, 101, 95, 112, 111, 116, 101, 110, 99, 105, 97, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 50, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 112, 119, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 100, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 100, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 52, 51, 52, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 51, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 114, 111, 116, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 101, 99, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 97, 98, 115, 95, 112, 119, 10, 46, 114, 111, 116, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 98, 115, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 110, 95, 112, 119, 10, 46, 97, 98, 115, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 32, 32, 32, 32, 106, 101, 32, 46, 117, 110, 111, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 102, 110, 115, 116, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 44, 32, 48, 120, 48, 51, 55, 70, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 102, 108, 100, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 121, 108, 50, 120, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 97, 120, 93, 10, 32, 32, 32, 32, 106, 97, 32, 46, 105, 110, 102, 95, 112, 119, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 49, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 109, 105, 110, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 99, 101, 114, 111, 95, 112, 119, 10, 32, 32, 32, 32, 102, 108, 100, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 114, 110, 100, 105, 110, 116, 10, 32, 32, 32, 32, 102, 115, 117, 98, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 120, 99, 104, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 50, 120, 109, 49, 10, 32, 32, 32, 32, 102, 108, 100, 49, 10, 32, 32, 32, 32, 102, 97, 100, 100, 112, 32, 115, 116, 49, 44, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 115, 99, 97, 108, 101, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 49, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 105, 110, 102, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 105, 110, 102, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 99, 101, 114, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 102, 115, 116, 112, 32, 115, 116, 48, 10, 32, 32, 32, 32, 102, 108, 100, 99, 119, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 110, 111, 95, 112, 119, 10, 46, 117, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 117, 110, 111, 93, 10, 46, 115, 105, 103, 110, 111, 95, 112, 119, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 98, 116, 99, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 120, 109, 109, 48, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 97, 110, 95, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 95, 110, 97, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 117, 110, 111, 58, 32, 100, 113, 32, 49, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 97, 120, 58, 32, 100, 113, 32, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 109, 105, 110, 58, 32, 100, 113, 32, 45, 49, 49, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 105, 110, 102, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 114, 116, 95, 112, 95, 110, 97, 110, 58, 32, 100, 113, 32, 48, 120, 55, 70, 70, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_723: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 99, 120, 44, 32, 101, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 51, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 57, 100, 44, 32, 52, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 65, 108, 108, 111, 99, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_724: db 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 105, 44, 32, 101, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 100, 44, 32, 48, 120, 50, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 57, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 48, 57, 53, 10, 32, 32, 32, 32, 106, 98, 32, 46, 111, 107, 95, 109, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 111, 107, 95, 109, 112, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_725: db 101, 120, 116, 101, 114, 110, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 100, 120, 44, 32, 101, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 48, 120, 56, 48, 48, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 86, 105, 114, 116, 117, 97, 108, 70, 114, 101, 101, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_726: db 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 49, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_727: db 114, 116, 95, 109, 101, 109, 95, 99, 114, 101, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 99, 97, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 99, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 46, 102, 105, 110, 95, 99, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 99, 97, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_728: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 121, 116, 101, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 100, 98, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 56, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 98, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 49, 53, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 99, 120, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 111, 118, 97, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 46, 102, 105, 110, 95, 100, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 98, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_729: db 114, 116, 95, 109, 101, 109, 95, 116, 101, 114, 109, 105, 110, 97, 97, 114, 101, 110, 97, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 116, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 46, 102, 105, 110, 95, 116, 97, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_730: db 114, 116, 95, 109, 101, 109, 95, 100, 97, 109, 101, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 97, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 106, 97, 32, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 51, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 99, 108, 97, 115, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 104, 97, 121, 95, 100, 113, 10, 32, 32, 32, 32, 115, 104, 108, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 97, 115, 101, 95, 100, 113, 10, 46, 104, 97, 121, 95, 100, 113, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 114, 116, 97, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 56, 32, 42, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 99, 111, 114, 116, 97, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 112, 97, 114, 116, 101, 95, 100, 113, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 56, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 54, 53, 53, 51, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 93, 44, 32, 114, 97, 120, 10, 46, 112, 97, 114, 116, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 93, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 100, 113, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 109, 101, 109, 95, 112, 105, 100, 101, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 99, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 100, 113, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 100, 113, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_731: db 114, 116, 95, 109, 101, 109, 95, 97, 100, 105, 111, 115, 98, 108, 111, 113, 117, 101, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 98, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 97, 120, 32, 43, 32, 49, 54, 93, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 57, 32, 43, 32, 114, 99, 120, 32, 42, 32, 56, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 46, 102, 105, 110, 95, 97, 98, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 103, 114, 97, 110, 100, 101, 95, 97, 98, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 109, 101, 109, 95, 115, 117, 101, 108, 116, 97, 10, 10, 0
    str_732: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 108, 105, 98, 114, 101, 115, 58, 32, 114, 101, 115, 113, 32, 56, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 114, 111, 122, 111, 95, 102, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_733: db 114, 116, 95, 109, 101, 109, 95, 99, 111, 112, 105, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 99, 108, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 98, 10, 46, 102, 105, 110, 95, 99, 108, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_734: db 114, 116, 95, 109, 101, 109, 95, 108, 108, 101, 110, 97, 108, 111, 121, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 108, 108, 95, 109, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 115, 116, 111, 115, 98, 10, 46, 102, 105, 110, 95, 108, 108, 95, 109, 58, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_735: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_736: db 101, 120, 116, 101, 114, 110, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_737: db 103, 108, 111, 98, 97, 108, 32, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 10, 109, 97, 105, 110, 67, 82, 84, 83, 116, 97, 114, 116, 117, 112, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 0
    str_738: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 79, 117, 116, 112, 117, 116, 67, 80, 10, 0
    str_739: db 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 54, 53, 48, 48, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 101, 116, 67, 111, 110, 115, 111, 108, 101, 67, 80, 10, 0
    str_740: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 10, 0
    str_741: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_742: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_743: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_744: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_745: db 103, 108, 111, 98, 97, 108, 32, 95, 115, 116, 97, 114, 116, 10, 95, 115, 116, 97, 114, 116, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 104, 117, 95, 112, 114, 105, 110, 99, 105, 112, 97, 108, 10, 0
    str_746: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_747: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_748: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 32, 43, 32, 114, 49, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 119, 10, 46, 101, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 49, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 114, 49, 50, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_749: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 108, 10, 46, 101, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_750: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 119, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 119, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_751: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 110, 101, 103, 32, 114, 97, 120, 10, 46, 112, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 52, 53, 10, 46, 102, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_752: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 51, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_753: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 110, 97, 116, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 46, 99, 110, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 99, 110, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_754: db 114, 116, 95, 105, 110, 105, 116, 95, 97, 114, 103, 115, 95, 119, 105, 110, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 50, 44, 32, 114, 49, 50, 10, 46, 115, 112, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 97, 119, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 105, 110, 105, 95, 97, 119, 10, 46, 97, 118, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 105, 110, 105, 95, 97, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 54, 51, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 49, 50, 42, 56, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 100, 105, 93, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 109, 95, 97, 119, 10, 46, 115, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 110, 95, 97, 119, 10, 46, 99, 111, 109, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 108, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 101, 114, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 51, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 99, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 108, 95, 97, 119, 10, 46, 102, 99, 95, 97, 119, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 105, 10, 46, 99, 101, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 97, 119, 10, 46, 102, 105, 110, 95, 97, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_755: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 99, 120, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_756: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 97, 114, 103, 117, 109, 101, 110, 116, 111, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 115, 105, 115, 95, 99, 117, 97, 108, 97, 114, 103, 117, 109, 101, 110, 116, 111, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 118, 97, 99, 105, 111, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 97, 120, 32, 43, 32, 114, 100, 105, 42, 56, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 118, 97, 99, 105, 111, 95, 97, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_757: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 97, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_758: db 114, 116, 95, 97, 114, 99, 104, 95, 108, 101, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 115, 105, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 53, 50, 52, 50, 56, 55, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 97, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 97, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 97, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_759: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 100, 120, 44, 32, 48, 120, 52, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 120, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 46, 108, 101, 110, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 119, 10, 46, 119, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 114, 114, 95, 101, 119, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 55, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_760: db 114, 116, 95, 97, 114, 99, 104, 95, 101, 115, 99, 114, 105, 98, 101, 108, 111, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 50, 52, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 52, 50, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 46, 108, 101, 110, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 49, 50, 32, 43, 32, 114, 100, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 119, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 108, 101, 110, 95, 101, 119, 108, 10, 46, 119, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 101, 114, 114, 95, 101, 119, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 114, 114, 95, 101, 119, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 45, 49, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_761: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 56, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 70, 105, 108, 101, 84, 121, 112, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 101, 97, 120, 44, 32, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 101, 101, 114, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 100, 44, 32, 114, 56, 100, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 57, 100, 44, 32, 114, 57, 100, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 80, 101, 101, 107, 78, 97, 109, 101, 100, 80, 105, 112, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 46, 108, 101, 101, 114, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 78, 117, 109, 98, 101, 114, 79, 102, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 69, 118, 101, 110, 116, 115, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 56, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 67, 111, 110, 115, 111, 108, 101, 73, 110, 112, 117, 116, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 97, 100, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 53, 54, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 55, 48, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 99, 111, 110, 115, 111, 108, 97, 95, 116, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 119, 10, 46, 110, 97, 100, 97, 95, 116, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_762: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 116, 101, 99, 108, 97, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 108, 105, 115, 116, 111, 95, 116, 108, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 10, 46, 108, 105, 115, 116, 111, 95, 116, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 49, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 55, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 49, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 50, 55, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 116, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 116, 108, 10, 46, 110, 97, 100, 97, 95, 116, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 46, 102, 105, 110, 95, 116, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 99, 114, 117, 100, 111, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 115, 32, 46, 110, 111, 95, 116, 116, 121, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 56, 10, 32, 32, 32, 32, 99, 108, 100, 10, 32, 32, 32, 32, 114, 101, 112, 32, 109, 111, 118, 115, 113, 10, 32, 32, 32, 32, 97, 110, 100, 32, 100, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 49, 50, 93, 44, 32, 48, 120, 70, 70, 70, 70, 70, 70, 70, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 32, 43, 32, 50, 51, 93, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 48, 120, 48, 52, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 49, 54, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 50, 52, 93, 44, 32, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 48, 44, 32, 56, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 110, 111, 95, 116, 116, 121, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 110, 97, 100, 97, 95, 116, 114, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 97, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 48, 120, 53, 52, 48, 50, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 93, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 101, 108, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 93, 44, 32, 48, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 120, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 115, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 100, 105, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 97, 120, 10, 46, 110, 97, 100, 97, 95, 116, 114, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 116, 116, 121, 95, 115, 101, 110, 97, 108, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 49, 51, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 101, 115, 116, 97, 100, 111, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 111, 114, 105, 103, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 116, 116, 121, 95, 110, 117, 101, 118, 111, 58, 32, 114, 101, 115, 98, 32, 54, 52, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_763: db 101, 120, 116, 101, 114, 110, 32, 83, 108, 101, 101, 112, 10, 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 48, 120, 55, 70, 70, 70, 70, 70, 70, 70, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 109, 111, 118, 103, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 83, 108, 101, 101, 112, 10, 46, 102, 105, 110, 95, 100, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_764: db 114, 116, 95, 115, 105, 115, 95, 100, 111, 114, 109, 105, 114, 95, 109, 115, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 100, 120, 44, 32, 114, 100, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 93, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 56, 93, 44, 32, 114, 100, 120, 10, 46, 111, 116, 114, 97, 95, 100, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 51, 53, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 45, 52, 10, 32, 32, 32, 32, 106, 101, 32, 46, 111, 116, 114, 97, 95, 100, 108, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 46, 102, 105, 110, 95, 100, 108, 58, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_765: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 51, 50, 55, 54, 56, 10, 32, 32, 32, 32, 106, 98, 101, 32, 46, 99, 97, 98, 101, 95, 113, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 99, 97, 98, 101, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 69, 110, 118, 105, 114, 111, 110, 109, 101, 110, 116, 86, 97, 114, 105, 97, 98, 108, 101, 65, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 51, 50, 55, 54, 55, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 110, 111, 95, 113, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 100, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 98, 120, 44, 32, 91, 114, 98, 120, 32, 43, 32, 114, 97, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 113, 119, 10, 46, 110, 111, 95, 113, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 46, 102, 105, 110, 95, 113, 119, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 112, 111, 115, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 101, 110, 118, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 54, 53, 53, 51, 54, 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 10, 0
    str_766: db 114, 116, 95, 115, 105, 115, 95, 113, 117, 101, 101, 115, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 99, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 118, 93, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 115, 105, 44, 32, 91, 114, 115, 105, 32, 43, 32, 114, 97, 120, 42, 56, 32, 43, 32, 56, 93, 10, 46, 118, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 110, 111, 95, 113, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 46, 99, 97, 114, 95, 113, 108, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 100, 105, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 97, 108, 44, 32, 97, 108, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 97, 114, 95, 113, 108, 10, 46, 102, 105, 110, 95, 113, 108, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 99, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 93, 44, 32, 54, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 111, 116, 114, 97, 95, 113, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 56, 32, 43, 32, 114, 99, 120, 32, 43, 32, 49, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 111, 116, 114, 97, 95, 113, 108, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 105, 44, 32, 56, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 118, 97, 114, 95, 113, 108, 10, 46, 110, 111, 95, 113, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 97, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 93, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_767: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_768: db 114, 116, 95, 115, 105, 115, 95, 116, 101, 114, 109, 105, 110, 97, 108, 111, 58, 10, 0
    str_769: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_770: db 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 54, 48, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 10, 0
    str_771: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_772: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 57, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 106, 112, 32, 46, 110, 97, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 106, 110, 115, 32, 46, 112, 111, 115, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 68, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 98, 116, 114, 32, 114, 97, 120, 44, 32, 54, 51, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 44, 32, 114, 97, 120, 10, 46, 112, 111, 115, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 115, 112, 32, 43, 32, 54, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 113, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 48, 120, 55, 70, 70, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 106, 101, 32, 46, 105, 110, 102, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 46, 101, 115, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 106, 97, 101, 32, 46, 101, 115, 99, 95, 101, 114, 10, 32, 32, 32, 32, 117, 99, 111, 109, 105, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 93, 10, 32, 32, 32, 32, 106, 98, 32, 46, 102, 105, 106, 111, 95, 101, 114, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 49, 51, 10, 46, 102, 105, 106, 111, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 101, 54, 93, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 93, 10, 32, 32, 32, 32, 99, 118, 116, 116, 115, 100, 50, 115, 105, 32, 114, 97, 120, 44, 32, 120, 109, 109, 48, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 48, 48, 48, 48, 48, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 52, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 120, 44, 32, 114, 100, 120, 10, 32, 32, 32, 32, 100, 105, 118, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 100, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 100, 108, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 110, 122, 32, 46, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 54, 10, 46, 114, 101, 99, 95, 101, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 49, 50, 44, 32, 49, 10, 32, 32, 32, 32, 106, 108, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 93, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 10, 32, 32, 32, 32, 100, 101, 99, 32, 114, 49, 50, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 114, 101, 99, 95, 101, 114, 10, 46, 102, 105, 110, 95, 100, 105, 103, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 32, 43, 32, 114, 49, 50, 32, 43, 32, 49, 93, 44, 32, 48, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 49, 51, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 101, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 50, 66, 54, 53, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 105, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 95, 101, 110, 116, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 110, 97, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 69, 54, 49, 54, 69, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 105, 110, 95, 101, 114, 10, 46, 105, 110, 102, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 120, 54, 54, 54, 69, 54, 57, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 105, 44, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 101, 115, 99, 114, 105, 98, 105, 114, 10, 46, 102, 105, 110, 95, 101, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 98, 112, 32, 45, 32, 56, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 50, 44, 32, 91, 114, 98, 112, 32, 45, 32, 49, 54, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 91, 114, 98, 112, 32, 45, 32, 50, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_773: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 51, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 49, 51, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 119, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 119, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 49, 51, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 119, 10, 46, 102, 105, 110, 95, 108, 119, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 54, 52, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 51, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_774: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 95, 105, 58, 10, 0
    str_775: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 58, 10, 0
    str_776: db 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 120, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 49, 50, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 55, 54, 56, 48, 10, 32, 32, 32, 32, 106, 108, 32, 46, 111, 107, 95, 112, 111, 115, 95, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 98, 120, 44, 32, 114, 98, 120, 10, 46, 111, 107, 95, 112, 111, 115, 95, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 49, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 49, 50, 44, 32, 114, 98, 120, 10, 46, 99, 105, 99, 108, 111, 95, 108, 108, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 98, 120, 44, 32, 56, 49, 57, 48, 10, 32, 32, 32, 32, 106, 103, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 109, 111, 118, 32, 97, 108, 44, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 102, 105, 110, 95, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 97, 108, 44, 32, 49, 51, 10, 32, 32, 32, 32, 106, 101, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 97, 108, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 99, 105, 99, 108, 111, 95, 108, 108, 10, 46, 102, 105, 110, 95, 108, 108, 58, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 99, 120, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 98, 121, 116, 101, 32, 91, 114, 99, 120, 32, 43, 32, 114, 98, 120, 93, 44, 32, 48, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 91, 114, 101, 108, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 93, 44, 32, 114, 98, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 97, 120, 44, 32, 114, 49, 50, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 49, 50, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 120, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_777: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 32, 32, 32, 32, 112, 117, 115, 104, 32, 114, 98, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 98, 112, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 97, 110, 100, 32, 114, 115, 112, 44, 32, 45, 49, 54, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 51, 50, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 112, 44, 32, 114, 98, 112, 10, 32, 32, 32, 32, 112, 111, 112, 32, 114, 98, 112, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 95, 105, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 109, 111, 118, 32, 101, 99, 120, 44, 32, 45, 49, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 99, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 100, 120, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 100, 44, 32, 49, 10, 32, 32, 32, 32, 108, 101, 97, 32, 114, 57, 44, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 10, 32, 32, 32, 32, 109, 111, 118, 32, 113, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 51, 50, 93, 44, 32, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 101, 97, 120, 44, 32, 101, 97, 120, 10, 32, 32, 32, 32, 106, 122, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 99, 109, 112, 32, 100, 119, 111, 114, 100, 32, 91, 114, 115, 112, 32, 43, 32, 52, 48, 93, 44, 32, 48, 10, 32, 32, 32, 32, 106, 101, 32, 46, 101, 111, 102, 95, 99, 119, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 32, 43, 32, 52, 52, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 119, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 53, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_778: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 99, 97, 114, 97, 99, 58, 10, 0
    str_779: db 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 116, 116, 121, 95, 114, 101, 115, 116, 97, 117, 114, 97, 114, 10, 0
    str_780: db 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 100, 105, 44, 32, 114, 100, 105, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 115, 112, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 100, 120, 44, 32, 49, 10, 32, 32, 32, 32, 115, 121, 115, 99, 97, 108, 108, 10, 32, 32, 32, 32, 99, 109, 112, 32, 114, 97, 120, 44, 32, 49, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 111, 102, 95, 99, 108, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 97, 120, 44, 32, 98, 121, 116, 101, 32, 91, 114, 115, 112, 93, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 46, 101, 111, 102, 95, 99, 108, 58, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 49, 54, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_781: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 101, 110, 116, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 97, 120, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 46, 115, 112, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 101, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 101, 10, 46, 97, 118, 95, 101, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 101, 10, 46, 115, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 101, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 45, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 109, 97, 115, 95, 101, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 100, 105, 103, 95, 101, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 100, 105, 103, 95, 101, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 101, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 97, 120, 44, 32, 49, 48, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 97, 120, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 100, 105, 103, 95, 101, 10, 46, 102, 105, 110, 95, 101, 58, 10, 32, 32, 32, 32, 105, 109, 117, 108, 32, 114, 97, 120, 44, 32, 114, 56, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_782: db 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 114, 101, 97, 108, 58, 10, 32, 32, 32, 32, 115, 117, 98, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 99, 97, 108, 108, 32, 114, 116, 95, 99, 111, 110, 115, 111, 108, 97, 95, 108, 101, 101, 114, 95, 108, 105, 110, 101, 97, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 115, 105, 44, 32, 114, 97, 120, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 93, 10, 32, 32, 32, 32, 120, 111, 114, 32, 114, 56, 44, 32, 114, 56, 10, 46, 115, 112, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 51, 50, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 57, 10, 32, 32, 32, 32, 106, 101, 32, 46, 97, 118, 95, 108, 114, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 105, 103, 95, 108, 114, 10, 46, 97, 118, 95, 108, 114, 58, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 115, 112, 95, 108, 114, 10, 46, 115, 105, 103, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 53, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 109, 97, 115, 95, 108, 114, 10, 32, 32, 32, 32, 109, 111, 118, 32, 114, 56, 44, 32, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 109, 97, 115, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 51, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 101, 110, 116, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 46, 101, 110, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 112, 116, 111, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 101, 110, 116, 95, 108, 114, 10, 46, 112, 116, 111, 95, 108, 114, 58, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 54, 10, 32, 32, 32, 32, 106, 110, 101, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 109, 111, 118, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 46, 102, 114, 97, 99, 95, 108, 114, 58, 10, 32, 32, 32, 32, 109, 111, 118, 32, 99, 108, 44, 32, 91, 114, 115, 105, 93, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 106, 108, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 99, 109, 112, 32, 99, 108, 44, 32, 53, 55, 10, 32, 32, 32, 32, 106, 103, 32, 46, 102, 105, 110, 95, 108, 114, 10, 32, 32, 32, 32, 115, 117, 98, 32, 99, 108, 44, 32, 52, 56, 10, 32, 32, 32, 32, 109, 111, 118, 122, 120, 32, 114, 99, 120, 44, 32, 99, 108, 10, 32, 32, 32, 32, 99, 118, 116, 115, 105, 50, 115, 100, 32, 120, 109, 109, 49, 44, 32, 114, 99, 120, 10, 32, 32, 32, 32, 100, 105, 118, 115, 100, 32, 120, 109, 109, 49, 44, 32, 120, 109, 109, 50, 10, 32, 32, 32, 32, 97, 100, 100, 115, 100, 32, 120, 109, 109, 48, 44, 32, 120, 109, 109, 49, 10, 32, 32, 32, 32, 109, 117, 108, 115, 100, 32, 120, 109, 109, 50, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 49, 48, 93, 10, 32, 32, 32, 32, 105, 110, 99, 32, 114, 115, 105, 10, 32, 32, 32, 32, 106, 109, 112, 32, 46, 102, 114, 97, 99, 95, 108, 114, 10, 46, 102, 105, 110, 95, 108, 114, 58, 10, 32, 32, 32, 32, 116, 101, 115, 116, 32, 114, 56, 44, 32, 114, 56, 10, 32, 32, 32, 32, 106, 122, 32, 46, 114, 101, 116, 95, 108, 114, 10, 32, 32, 32, 32, 120, 111, 114, 112, 100, 32, 120, 109, 109, 48, 44, 32, 91, 114, 101, 108, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 93, 10, 46, 114, 101, 116, 95, 108, 114, 58, 10, 32, 32, 32, 32, 97, 100, 100, 32, 114, 115, 112, 44, 32, 52, 48, 10, 32, 32, 32, 32, 114, 101, 116, 10, 10, 0
    str_783: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 49, 54, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 110, 101, 103, 95, 109, 97, 115, 107, 58, 32, 100, 113, 32, 48, 120, 56, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 48, 44, 32, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 54, 58, 32, 100, 113, 32, 49, 48, 48, 48, 48, 48, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 104, 97, 108, 102, 58, 32, 100, 113, 32, 48, 46, 53, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 48, 58, 32, 100, 113, 32, 49, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 122, 101, 114, 111, 58, 32, 100, 113, 32, 48, 46, 48, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 49, 101, 49, 50, 58, 32, 100, 113, 32, 49, 46, 48, 101, 49, 50, 10, 32, 32, 32, 32, 114, 116, 95, 102, 95, 99, 97, 115, 105, 49, 48, 58, 32, 100, 113, 32, 57, 46, 57, 57, 57, 57, 57, 57, 53, 10, 0
    str_784: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 32, 32, 32, 32, 97, 108, 105, 103, 110, 32, 56, 10, 0
    str_785: db 32, 32, 32, 32, 102, 108, 116, 95, 0
    str_786: db 58, 32, 100, 100, 32, 0
    str_787: db 58, 32, 100, 113, 32, 0
    str_788: db 46, 48, 0
    str_789: db 44, 32, 48, 0
    str_790: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 114, 111, 100, 97, 116, 97, 10, 0
    str_791: db 32, 32, 32, 32, 115, 116, 114, 95, 0
    str_792: db 58, 32, 100, 98, 32, 0
    str_793: db 44, 32, 0
    str_794: db 48, 10, 0
    str_795: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 100, 97, 116, 97, 10, 0
    str_796: db 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_797: db 58, 32, 100, 100, 32, 0
    str_798: db 58, 32, 100, 113, 32, 0
    str_799: db 45, 0
    str_800: db 48, 46, 48, 0
    str_801: db 46, 48, 0
    str_802: db 44, 32, 48, 0
    str_803: db 10, 115, 101, 99, 116, 105, 111, 110, 32, 46, 98, 115, 115, 10, 0
    str_804: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 54, 52, 10, 32, 32, 32, 32, 114, 116, 95, 99, 109, 100, 95, 98, 117, 102, 58, 32, 114, 101, 115, 98, 32, 52, 48, 57, 54, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_805: db 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 99, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 118, 58, 32, 114, 101, 115, 113, 32, 49, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 103, 95, 118, 97, 99, 105, 111, 58, 32, 114, 101, 115, 98, 32, 49, 10, 0
    str_806: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 105, 110, 58, 32, 114, 101, 115, 98, 32, 56, 49, 57, 50, 10, 32, 32, 32, 32, 114, 116, 95, 112, 111, 115, 95, 105, 110, 58, 32, 114, 101, 115, 113, 32, 49, 10, 0
    str_807: db 32, 32, 32, 32, 114, 116, 95, 98, 117, 102, 95, 97, 114, 99, 104, 58, 32, 114, 101, 115, 98, 32, 53, 50, 52, 50, 56, 56, 10, 32, 32, 32, 32, 114, 116, 95, 97, 114, 99, 104, 95, 105, 111, 58, 32, 114, 101, 115, 100, 32, 49, 10, 0
    str_808: db 32, 32, 32, 32, 97, 108, 105, 103, 110, 98, 32, 56, 10, 32, 32, 32, 32, 103, 108, 111, 98, 95, 0
    str_809: db 58, 32, 114, 101, 115, 98, 32, 0
    str_810: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_811: db 59, 32, 71, 101, 110, 101, 114, 97, 100, 111, 32, 112, 111, 114, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 111, 112, 116, 105, 109, 105, 122, 97, 100, 111, 114, 32, 101, 110, 32, 46, 104, 117, 41, 10, 98, 105, 116, 115, 32, 54, 52, 10, 100, 101, 102, 97, 117, 108, 116, 32, 114, 101, 108, 10, 10, 0
    str_812: db 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 83, 116, 100, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 87, 114, 105, 116, 101, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 82, 101, 97, 100, 70, 105, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 71, 101, 116, 67, 111, 109, 109, 97, 110, 100, 76, 105, 110, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 114, 101, 97, 116, 101, 70, 105, 108, 101, 65, 10, 101, 120, 116, 101, 114, 110, 32, 67, 108, 111, 115, 101, 72, 97, 110, 100, 108, 101, 10, 101, 120, 116, 101, 114, 110, 32, 69, 120, 105, 116, 80, 114, 111, 99, 101, 115, 115, 10, 10, 0
    str_813: db 115, 101, 99, 116, 105, 111, 110, 32, 46, 116, 101, 120, 116, 10, 0
    str_814: db 116, 101, 110, 111, 99, 104, 0
    str_815: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_816: db 109, 195, 179, 100, 117, 108, 111, 32, 100, 101, 115, 99, 111, 110, 111, 99, 105, 100, 111, 32, 40, 100, 105, 115, 112, 111, 110, 105, 98, 108, 101, 115, 58, 32, 99, 111, 110, 115, 111, 108, 97, 44, 32, 115, 105, 115, 116, 101, 109, 97, 44, 32, 97, 114, 99, 104, 105, 118, 111, 44, 32, 109, 101, 109, 111, 114, 105, 97, 44, 32, 109, 97, 116, 101, 41, 0
    str_817: db 102, 105, 106, 97, 0
    str_818: db 101, 109, 112, 97, 113, 117, 101, 116, 97, 100, 97, 0
    str_819: db 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_820: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 0
    str_821: db 97, 114, 114, 101, 103, 108, 111, 115, 32, 100, 101, 110, 116, 114, 111, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 115, 111, 112, 111, 114, 116, 97, 100, 111, 115, 0
    str_822: db 100, 101, 109, 97, 115, 105, 97, 100, 111, 115, 32, 99, 97, 109, 112, 111, 115, 32, 100, 101, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_823: db 103, 108, 111, 98, 97, 108, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_824: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_825: db 108, 111, 115, 32, 97, 114, 114, 101, 103, 108, 111, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 97, 99, 101, 112, 116, 97, 110, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 0
    str_826: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 114, 101, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 32, 110, 195, 186, 109, 101, 114, 111, 0
    str_827: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 105, 110, 105, 99, 105, 97, 108, 32, 100, 101, 32, 117, 110, 97, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_828: db 101, 108, 32, 114, 101, 99, 101, 112, 116, 111, 114, 32, 100, 101, 32, 117, 110, 32, 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 112, 117, 110, 116, 101, 114, 111, 32, 97, 32, 117, 110, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 112, 117, 110, 116, 101, 114, 111, 32, 86, 101, 99, 116, 111, 114, 50, 68, 41, 0
    str_829: db 102, 117, 110, 99, 105, 195, 179, 110, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_830: db 109, 195, 169, 116, 111, 100, 111, 32, 100, 101, 99, 108, 97, 114, 97, 100, 111, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 32, 101, 110, 32, 108, 97, 32, 101, 115, 116, 114, 117, 99, 116, 117, 114, 97, 0
    str_831: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 0
    str_832: db 102, 97, 108, 116, 97, 32, 39, 40, 39, 0
    str_833: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_834: db 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 100, 101, 98, 101, 32, 114, 101, 116, 111, 114, 110, 97, 114, 32, 117, 110, 32, 101, 110, 116, 101, 114, 111, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_835: db 109, 195, 161, 120, 105, 109, 111, 32, 52, 32, 112, 97, 114, 195, 161, 109, 101, 116, 114, 111, 115, 32, 101, 110, 0
    str_836: db 108, 97, 115, 32, 102, 117, 110, 99, 105, 111, 110, 101, 115, 32, 101, 120, 116, 101, 114, 110, 97, 115, 32, 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 110, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 97, 115, 0
    str_837: db 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 100, 101, 99, 108, 97, 114, 97, 100, 97, 32, 100, 111, 115, 32, 118, 101, 99, 101, 115, 0
    str_838: db 100, 101, 109, 97, 115, 105, 97, 100, 97, 115, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 115, 32, 103, 108, 111, 98, 97, 108, 101, 115, 0
    str_839: db 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 100, 101, 32, 116, 105, 112, 111, 32, 101, 110, 116, 101, 114, 111, 44, 32, 99, 97, 114, 97, 99, 32, 111, 32, 108, 111, 103, 105, 99, 111, 0
    str_840: db 101, 108, 32, 118, 97, 108, 111, 114, 32, 100, 101, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 103, 108, 111, 98, 97, 108, 32, 100, 101, 98, 101, 32, 115, 101, 114, 32, 117, 110, 97, 32, 99, 111, 110, 115, 116, 97, 110, 116, 101, 32, 101, 110, 116, 101, 114, 97, 0
    str_841: db 97, 195, 186, 110, 32, 110, 111, 32, 101, 115, 116, 195, 161, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 97, 100, 111, 32, 101, 110, 32, 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 58, 0
    str_842: db 101, 114, 114, 111, 114, 32, 100, 101, 32, 115, 105, 110, 116, 97, 120, 105, 115, 0
    str_843: db 112, 114, 105, 110, 99, 105, 112, 97, 108, 0
    str_844: db 102, 97, 108, 116, 97, 32, 108, 97, 32, 102, 117, 110, 99, 105, 195, 179, 110, 32, 39, 112, 114, 105, 110, 99, 105, 112, 97, 108, 39, 32, 40, 101, 106, 101, 109, 112, 108, 111, 58, 32, 102, 117, 110, 99, 105, 111, 110, 32, 112, 114, 105, 110, 99, 105, 112, 97, 108, 40, 41, 32, 45, 62, 32, 101, 110, 116, 54, 52, 58, 41, 0
    str_845: db 88, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 118, 48, 46, 54, 32, 40, 46, 104, 117, 41, 10, 85, 115, 111, 58, 32, 120, 111, 99, 104, 105, 113, 117, 101, 116, 122, 97, 108, 32, 60, 101, 110, 116, 114, 97, 100, 97, 46, 104, 117, 62, 32, 60, 115, 97, 108, 105, 100, 97, 46, 97, 115, 109, 62, 32, 91, 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 93, 32, 91, 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 93, 10, 0
    str_846: db 119, 105, 110, 100, 111, 119, 115, 45, 120, 54, 52, 0
    str_847: db 45, 45, 115, 105, 110, 45, 111, 112, 116, 105, 109, 105, 122, 97, 114, 0
    str_848: db 45, 45, 118, 101, 114, 45, 105, 114, 0
    str_849: db 108, 105, 110, 117, 120, 45, 120, 54, 52, 0
    str_850: db 69, 114, 114, 111, 114, 58, 32, 111, 112, 99, 105, 111, 110, 32, 110, 111, 32, 114, 101, 99, 111, 110, 111, 99, 105, 100, 97, 58, 32, 0
    str_851: db 10, 0
    str_852: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 108, 101, 101, 114, 32, 101, 110, 116, 114, 97, 100, 97, 10, 0
    str_853: db 101, 108, 32, 97, 114, 99, 104, 105, 118, 111, 32, 102, 117, 101, 110, 116, 101, 32, 101, 115, 32, 100, 101, 109, 97, 115, 105, 97, 100, 111, 32, 103, 114, 97, 110, 100, 101, 0
    str_854: db 69, 114, 114, 111, 114, 58, 32, 110, 111, 32, 115, 101, 32, 112, 117, 100, 111, 32, 101, 115, 99, 114, 105, 98, 105, 114, 32, 115, 97, 108, 105, 100, 97, 10, 0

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
