; ============================================================================
; Analizador lexico ASCII con pila de sangria (INDENT / DEDENT)
; ============================================================================

section .rodata
    err_tab_sangria: db "tabulador prohibido en la sangria", 0
    err_num_mal: db "numero mal formado", 0
    err_sangria_inc: db "sangria inconsistente", 0
    err_cad_sin_cer: db "cadena de texto sin cerrar", 0

    ; Tabla de palabras clave (cstr, codigo)
    kw_codice_s:      db "codice", 0
    kw_funcion_s:     db "funcion", 0
    kw_variable_s:    db "variable", 0
    kw_constante_s:   db "constante", 0
    kw_global_s:      db "global", 0
    kw_publico_s:     db "publico", 0
    kw_exportar_s:    db "exportar", 0
    kw_externa_s:     db "externa", 0
    kw_si_s:          db "si", 0
    kw_sino_si_s:     db "sino_si", 0
    kw_sino_s:        db "sino", 0
    kw_mientras_s:    db "mientras", 0
    kw_romper_s:      db "romper", 0
    kw_continuar_s:   db "continuar", 0
    kw_retornar_s:    db "retornar", 0
    kw_verdadero_s:   db "verdadero", 0
    kw_falso_s:       db "falso", 0
    kw_nulo_s:        db "nulo", 0
    kw_ent64_s:       db "ent64", 0
    kw_nat8_s:        db "nat8", 0
    kw_carac_s:       db "carac", 0
    kw_logico_s:      db "logico", 0
    kw_texto_s:       db "texto", 0
    kw_puntero_s:     db "puntero", 0
    kw_estructura_s:  db "estructura", 0
    kw_fija_s:        db "fija", 0
    kw_dir_s:         db "dir", 0
    kw_real64_s:      db "real64", 0

    align 8
    tabla_kw:
        dq kw_codice_s,     KW_CODICE
        dq kw_funcion_s,    KW_FUNCION
        dq kw_variable_s,   KW_VARIABLE
        dq kw_constante_s,  KW_CONSTANTE
        dq kw_global_s,     KW_GLOBAL
        dq kw_publico_s,    KW_PUBLICO
        dq kw_exportar_s,   KW_EXPORTAR
        dq kw_externa_s,    KW_EXTERNA
        dq kw_si_s,         KW_SI
        dq kw_sino_si_s,    KW_SINO_SI
        dq kw_sino_s,       KW_SINO
        dq kw_mientras_s,   KW_MIENTRAS
        dq kw_romper_s,     KW_ROMPER
        dq kw_continuar_s,  KW_CONTINUAR
        dq kw_retornar_s,   KW_RETORNAR
        dq kw_verdadero_s,  KW_VERDADERO
        dq kw_falso_s,      KW_FALSO
        dq kw_nulo_s,       KW_NULO
        dq kw_ent64_s,      KW_ENT64
        dq kw_nat8_s,       KW_NAT8
        dq kw_carac_s,      KW_CARAC
        dq kw_logico_s,     KW_LOGICO
        dq kw_texto_s,      KW_TEXTO
        dq kw_puntero_s,    KW_PUNTERO
        dq kw_estructura_s, KW_ESTRUCTURA
        dq kw_fija_s,       KW_FIJA
        dq kw_dir_s,        KW_DIR
        dq kw_real64_s,     KW_REAL64
        dq 0, 0

section .bss
    buf_fuente:     resb MAX_FUENTE
    tokens:         resb MAX_TOKENS * TAM_TOKEN
    num_tokens:     resq 1
    pila_sangria:   resq MAX_PILA_SANGRIA
    tope_sangria:   resq 1
    nivel_agrup:    resq 1
    al_inicio_lin:  resq 1

section .text

; agregar_token(tipo: rdi, ptr_o_val: rsi, len: rdx)
agregar_token:
    mov rax, [rel num_tokens]
    cmp rax, MAX_TOKENS - 1
    jge .fin
    imul rcx, rax, TAM_TOKEN
    lea r8, [rel tokens]
    add r8, rcx
    mov [r8], rdi
    mov [r8 + 8], rsi
    mov [r8 + 16], rdx
    lea r8, [rel tok_pos]
    mov [r8 + rax*8], r12
    inc rax
    mov [rel num_tokens], rax
.fin:
    ret

; buscar_kw(ptr: rdi, len: rsi) -> codigo KW o TOK_IDENT
buscar_kw:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    lea rbx, [rel tabla_kw]
.ciclo:
    mov rdx, [rbx]
    test rdx, rdx
    jz .no
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    add rbx, 16
    jmp .ciclo
.si:
    mov rax, [rbx + 8]
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, TOK_IDENT
    pop r13
    pop r12
    pop rbx
    ret

; lexico_tokenizar(len_fuente: rdi) -> 0 ok, 1 error
lexico_tokenizar:
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov qword [rel num_tokens], 0
    mov qword [rel pila_sangria], 0
    mov qword [rel tope_sangria], 0
    mov qword [rel nivel_agrup], 0
    mov qword [rel al_inicio_lin], 1

    lea r12, [rel buf_fuente]   ; cursor actual
    lea r13, [r12 + rdi]        ; fin del buffer

.ciclo_principal:
    cmp r12, r13
    jge .fin_archivo

    ; Si estamos al inicio de linea y nivel_agrup == 0, procesar sangria
    cmp qword [rel al_inicio_lin], 1
    jne .saltar_espacios
    cmp qword [rel nivel_agrup], 0
    jne .saltar_espacios

    ; Contar espacios iniciales
    xor r14, r14                ; contador de espacios
.contar_sp:
    cmp r12, r13
    jge .fin_archivo
    mov al, [r12]
    cmp al, ' '
    je .es_sp
    cmp al, 9                   ; tabulador prohibido en sangria
    je .error_tab
    jmp .fin_sp
.es_sp:
    inc r14
    inc r12
    jmp .contar_sp

.fin_sp:
    ; Verificar si la linea esta vacia o es comentario
    cmp r12, r13
    jge .fin_archivo
    mov al, [r12]
    cmp al, 10
    je .linea_vacia_nl
    cmp al, 13
    je .linea_vacia_cr
    cmp al, '#'
    je .posible_comentario_hash
    cmp al, '/'
    jne .procesar_sangria
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .procesar_sangria
    cmp byte [rcx], '*'
    je .saltar_com_bloque_inicio
    jmp .procesar_sangria

.posible_comentario_hash:
    ; Puede ser ### ... ### o # linea
    lea rcx, [r12 + 2]
    cmp rcx, r13
    jge .linea_vacia_com
    cmp byte [r12 + 1], '#'
    jne .linea_vacia_com
    cmp byte [r12 + 2], '#'
    je .saltar_com_triple_inicio
.linea_vacia_com:
    call .saltar_hasta_nl
    jmp .ciclo_principal

.linea_vacia_cr:
    inc r12
    jmp .fin_sp
.linea_vacia_nl:
    inc r12
    jmp .ciclo_principal

.saltar_com_bloque_inicio:
    add r12, 2
.cb_loop:
    cmp r12, r13
    jge .fin_archivo
    cmp byte [r12], '*'
    jne .cb_next
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .fin_archivo
    cmp byte [rcx], '/'
    je .cb_fin
.cb_next:
    inc r12
    jmp .cb_loop
.cb_fin:
    add r12, 2
    jmp .ciclo_principal

.saltar_com_triple_inicio:
    add r12, 3
.ct_loop:
    cmp r12, r13
    jge .fin_archivo
    cmp byte [r12], '#'
    jne .ct_next
    lea rcx, [r12 + 2]
    cmp rcx, r13
    jge .fin_archivo
    cmp byte [r12 + 1], '#'
    jne .ct_next
    cmp byte [r12 + 2], '#'
    je .ct_fin
.ct_next:
    inc r12
    jmp .ct_loop
.ct_fin:
    add r12, 3
    jmp .ciclo_principal

.procesar_sangria:
    mov qword [rel al_inicio_lin], 0
    mov rbx, [rel tope_sangria]
    lea rcx, [rel pila_sangria]
    mov r15, [rcx + rbx*8]      ; sangria actual
    cmp r14, r15
    je .saltar_espacios
    jg .hacer_indent

    ; DEDENTs
.ciclo_dedent:
    cmp r14, r15
    je .saltar_espacios
    jl .pop_dedent
    jmp .error_sangria
.pop_dedent:
    test rbx, rbx
    jz .error_sangria
    dec rbx
    mov [rel tope_sangria], rbx
    mov r15, [rcx + rbx*8]
    push rcx
    mov rdi, TOK_DEDENT
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token
    pop rcx
    jmp .ciclo_dedent

.hacer_indent:
    inc rbx
    cmp rbx, MAX_PILA_SANGRIA
    jge .error_sangria
    mov [rcx + rbx*8], r14
    mov [rel tope_sangria], rbx
    mov rdi, TOK_INDENT
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token

.saltar_espacios:
    cmp r12, r13
    jge .fin_archivo
    mov al, [r12]
    cmp al, ' '
    je .av_sp
    cmp al, 9
    je .av_sp
    cmp al, 13
    je .av_sp
    cmp al, 10
    je .es_nl
    jmp .leer_token
.av_sp:
    inc r12
    jmp .saltar_espacios
.es_nl:
    inc r12
    mov qword [rel al_inicio_lin], 1
    jmp .ciclo_principal

.leer_token:
    mov al, [r12]

    ; Comentarios en medio de linea
    cmp al, '#'
    je .com_linea_o_triple
    cmp al, '/'
    jne .no_com_c
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .no_com_c
    cmp byte [rcx], '*'
    je .com_bloque_medio
.no_com_c:

    ; Cadena "..."
    cmp al, '"'
    je .leer_cadena

    ; Caracter '...'
    cmp al, 39                  ; '\''
    je .leer_carac

    ; Digito 0..9
    cmp al, '0'
    jl .no_dig
    cmp al, '9'
    jle .leer_numero
.no_dig:

    ; Identificador o palabra clave [a-zA-Z_]
    call .es_inicio_ident
    test rax, rax
    jnz .leer_ident

    ; Operadores y puntuacion
    jmp .leer_operador

.com_linea_o_triple:
    lea rcx, [r12 + 2]
    cmp rcx, r13
    jge .com_linea_solo
    cmp byte [r12 + 1], '#'
    jne .com_linea_solo
    cmp byte [r12 + 2], '#'
    jne .com_linea_solo
    add r12, 3
.cm_t:
    cmp r12, r13
    jge .fin_archivo
    cmp byte [r12], '#'
    jne .cm_tn
    lea rcx, [r12 + 2]
    cmp rcx, r13
    jge .fin_archivo
    cmp byte [r12 + 1], '#'
    jne .cm_tn
    cmp byte [r12 + 2], '#'
    je .cm_tf
.cm_tn:
    inc r12
    jmp .cm_t
.cm_tf:
    add r12, 3
    jmp .saltar_espacios
.com_linea_solo:
    call .saltar_hasta_nl
    jmp .ciclo_principal

.com_bloque_medio:
    add r12, 2
.cm_b:
    cmp r12, r13
    jge .fin_archivo
    cmp byte [r12], '*'
    jne .cm_bn
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .fin_archivo
    cmp byte [rcx], '/'
    je .cm_bf
.cm_bn:
    inc r12
    jmp .cm_b
.cm_bf:
    add r12, 2
    jmp .saltar_espacios

.leer_cadena:
    inc r12
    mov r14, r12                ; inicio contenido
.cad_loop:
    cmp r12, r13
    jge .cad_abierta
    mov al, [r12]
    cmp al, 10
    je .cad_abierta
    cmp al, '\'
    jne .cad_no_esc
    add r12, 2
    jmp .cad_loop
.cad_no_esc:
    cmp al, '"'
    je .cad_fin
    inc r12
    jmp .cad_loop
.cad_abierta:
    lea r12, [r14 - 1]
    jmp .error_cadena
.cad_fin:
    mov rdx, r12
    sub rdx, r14                ; len
    mov rdi, TOK_TEXTO
    mov rsi, r14
    call agregar_token
    inc r12
    jmp .saltar_espacios

.leer_carac:
    inc r12
    xor r14, r14
    cmp r12, r13
    jge .error_cadena
    mov al, [r12]
    cmp al, '\'
    jne .car_normal
    inc r12
    cmp r12, r13
    jge .error_cadena
    mov al, [r12]
    cmp al, 'n'
    jne .c_t
    mov al, 10
    jmp .car_normal
.c_t:
    cmp al, 't'
    jne .c_0
    mov al, 9
    jmp .car_normal
.c_0:
    cmp al, '0'
    jne .car_normal
    xor al, al
.car_normal:
    movzx r14, al
    inc r12
    cmp r12, r13
    jge .car_emit
    cmp byte [r12], 39
    jne .car_emit
    inc r12
.car_emit:
    mov rdi, TOK_CARAC
    mov rsi, r14
    xor rdx, rdx
    call agregar_token
    jmp .saltar_espacios

.leer_numero:
    mov r15, r12                ; inicio del literal numerico
    xor r14, r14                ; acumulador entero
    ; Revisar 0x o 0b
    cmp byte [r12], '0'
    jne .num_dec
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .num_dec
    mov al, [rcx]
    or al, 0x20                 ; acepta 0X y 0B
    cmp al, 'x'
    je .num_hex
    cmp al, 'b'
    je .num_bin

.num_dec:
    cmp r12, r13
    jge .num_emit
    mov al, [r12]
    cmp al, '_'
    je .num_dec_skip
    cmp al, '.'
    je .posible_real
    cmp al, '0'
    jl .num_emit
    cmp al, '9'
    jg .num_emit
    sub al, '0'
    movzx rcx, al
    imul r14, r14, 10
    add r14, rcx
.num_dec_skip:
    inc r12
    jmp .num_dec

.posible_real:
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .num_emit
    mov al, [rcx]
    cmp al, '0'
    jl .num_emit
    cmp al, '9'
    jg .num_emit
    ; Es literal real64: consumir '.' y digitos fraccionarios
    inc r12
.real_frac:
    cmp r12, r13
    jge .real_emit
    mov al, [r12]
    cmp al, '0'
    jl .real_emit
    cmp al, '9'
    jg .real_emit
    inc r12
    jmp .real_frac
.real_emit:
    mov rdx, r12
    sub rdx, r15                ; len
    mov rdi, TOK_REAL
    mov rsi, r15
    call agregar_token
    jmp .saltar_espacios

.num_hex:
    add r12, 2
    ; exigir al menos un digito hexadecimal
    call .salta_guiones
    jae .error_numero
    mov al, [rcx]
    cmp al, '0'
    jb .error_numero
    cmp al, '9'
    jbe .hex_l
    or al, 0x20
    cmp al, 'a'
    jb .error_numero
    cmp al, 'f'
    ja .error_numero
.hex_l:
    cmp r12, r13
    jge .num_emit
    mov al, [r12]
    cmp al, '_'
    je .hex_skip
    cmp al, '0'
    jl .hex_a
    cmp al, '9'
    jg .hex_a
    sub al, '0'
    jmp .hex_acc
.hex_a:
    cmp al, 'a'
    jl .hex_A
    cmp al, 'f'
    jg .num_emit
    sub al, 'a' - 10
    jmp .hex_acc
.hex_A:
    cmp al, 'A'
    jl .num_emit
    cmp al, 'F'
    jg .num_emit
    sub al, 'A' - 10
.hex_acc:
    movzx rcx, al
    shl r14, 4
    add r14, rcx
.hex_skip:
    inc r12
    jmp .hex_l

.num_bin:
    add r12, 2
    ; exigir al menos un digito binario
    call .salta_guiones
    jae .error_numero
    cmp byte [rcx], '0'
    je .bin_l
    cmp byte [rcx], '1'
    jne .error_numero
.bin_l:
    cmp r12, r13
    jge .num_emit
    mov al, [r12]
    cmp al, '_'
    je .bin_skip
    cmp al, '0'
    je .bin_0
    cmp al, '1'
    je .bin_1
    jmp .num_emit
.bin_0:
    shl r14, 1
    jmp .bin_skip
.bin_1:
    shl r14, 1
    or r14, 1
.bin_skip:
    inc r12
    jmp .bin_l

.num_emit:
    mov rdi, TOK_ENT
    mov rsi, r14
    xor rdx, rdx
    call agregar_token
    jmp .saltar_espacios

.leer_ident:
    mov r14, r12
.id_loop:
    inc r12
    cmp r12, r13
    jge .id_fin
    mov al, [r12]
    call .es_cont_ident
    test rax, rax
    jnz .id_loop
.id_fin:
    mov r15, r12
    sub r15, r14                ; len
    mov rdi, r14
    mov rsi, r15
    call buscar_kw
    mov rdi, rax
    mov rsi, r14
    mov rdx, r15
    call agregar_token
    jmp .saltar_espacios

.leer_operador:
    mov al, [r12]
    mov ah, 0
    lea rcx, [r12 + 1]
    cmp rcx, r13
    jge .un_char
    mov ah, [rcx]

    ; Operadores de 2 caracteres
    cmp ax, ('>' << 8) | '-'    ; ->
    je .op2_flecha
    cmp ax, ('=' << 8) | '<'    ; <=
    je .op2_men_ig
    cmp ax, ('=' << 8) | '>'    ; >=
    je .op2_may_ig
    cmp ax, ('=' << 8) | '='    ; ==
    je .op2_ig_ig
    cmp ax, ('=' << 8) | '!'    ; !=
    je .op2_no_ig
    cmp ax, ('=' << 8) | '+'    ; +=
    je .op2_mas_asig
    cmp ax, ('=' << 8) | '-'    ; -=
    je .op2_men_asig
    cmp ax, ('&' << 8) | '&'    ; &&
    je .op2_and_log
    cmp ax, ('|' << 8) | '|'    ; ||
    je .op2_or_log
    cmp ax, ('<' << 8) | '<'    ; <<
    je .op2_shl
    cmp ax, ('>' << 8) | '>'    ; >>
    je .op2_shr
    cmp ax, ('=' << 8) | '*'    ; *=
    je .op2_por_asig
    cmp ax, ('=' << 8) | '/'    ; /=
    je .op2_div_asig
    cmp ax, ('=' << 8) | '%'    ; %=
    je .op2_mod_asig
    cmp ax, ('=' << 8) | '&'    ; &=
    je .op2_and_asig
    cmp ax, ('=' << 8) | '|'    ; |=
    je .op2_or_asig
    cmp ax, ('=' << 8) | '^'    ; ^=
    je .op2_xor_asig

.un_char:
    inc r12
    cmp al, ':'
    je .t_dosp
    cmp al, ';'
    je .t_pyc
    cmp al, '('
    je .t_pari
    cmp al, ')'
    je .t_pard
    cmp al, '['
    je .t_cori
    cmp al, ']'
    je .t_cord
    cmp al, '{'
    je .t_llai
    cmp al, '}'
    je .t_llad
    cmp al, ','
    je .t_coma
    cmp al, '.'
    je .t_pto
    cmp al, '<'
    je .t_men
    cmp al, '>'
    je .t_may
    cmp al, '='
    je .t_asig
    cmp al, '+'
    je .t_mas
    cmp al, '-'
    je .t_menos
    cmp al, '*'
    je .t_por
    cmp al, '/'
    je .t_div
    cmp al, '%'
    je .t_mod
    cmp al, '!'
    je .t_not_log
    cmp al, '&'
    je .t_and_bit
    cmp al, '|'
    je .t_or_bit
    cmp al, '^'
    je .t_xor_bit
    cmp al, '~'
    je .t_not_bit
    jmp .saltar_espacios

.op2_flecha:    mov rdi, TOK_FLECHA
                jmp .emit_op2
.op2_men_ig:    mov rdi, TOK_MENOR_IG
                jmp .emit_op2
.op2_may_ig:    mov rdi, TOK_MAYOR_IG
                jmp .emit_op2
.op2_ig_ig:     mov rdi, TOK_IGUAL_IGUAL
                jmp .emit_op2
.op2_no_ig:     mov rdi, TOK_NO_IGUAL
                jmp .emit_op2
.op2_mas_asig:  mov rdi, TOK_MAS_ASIG
                jmp .emit_op2
.op2_men_asig:  mov rdi, TOK_MENOS_ASIG
                jmp .emit_op2
.op2_and_log:   mov rdi, TOK_AND_LOG
                jmp .emit_op2
.op2_or_log:    mov rdi, TOK_OR_LOG
                jmp .emit_op2
.op2_and_asig:  mov rdi, TOK_AND_ASIG
                jmp .emit_op2
.op2_or_asig:   mov rdi, TOK_OR_ASIG
                jmp .emit_op2
.op2_xor_asig:  mov rdi, TOK_XOR_ASIG
                jmp .emit_op2
.op2_shl:       mov rdi, TOK_SHL_ASIG
                call .sigue_igual
                je .emit_op3
                mov rdi, TOK_SHL
                jmp .emit_op2
.op2_shr:       mov rdi, TOK_SHR_ASIG
                call .sigue_igual
                je .emit_op3
                mov rdi, TOK_SHR
                jmp .emit_op2
; ZF=1 si el tercer caracter del operador es '='
.sigue_igual:   lea rcx, [r12 + 2]
                cmp rcx, r13
                jae .no_sigue
                cmp byte [rcx], '='
                ret
.no_sigue:      test rsp, rsp
                ret
.emit_op3:      inc r12
                jmp .emit_op2
.op2_por_asig:  mov rdi, TOK_POR_ASIG
                jmp .emit_op2
.op2_div_asig:  mov rdi, TOK_DIV_ASIG
                jmp .emit_op2
.op2_mod_asig:  mov rdi, TOK_MOD_ASIG
.emit_op2:
    add r12, 2
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token
    jmp .saltar_espacios

.t_dosp:    mov rdi, TOK_DOSPUNTOS
            jmp .emit_op1
.t_pyc:     mov rdi, TOK_PUNTOYCOMA
            jmp .emit_op1
.t_pari:    inc qword [rel nivel_agrup]
            mov rdi, TOK_PAR_IZQ
            jmp .emit_op1
.t_pard:    cmp qword [rel nivel_agrup], 0
            je .t_pard_ok
            dec qword [rel nivel_agrup]
.t_pard_ok: mov rdi, TOK_PAR_DER
            jmp .emit_op1
.t_cori:    inc qword [rel nivel_agrup]
            mov rdi, TOK_COR_IZQ
            jmp .emit_op1
.t_cord:    cmp qword [rel nivel_agrup], 0
            je .t_cord_ok
            dec qword [rel nivel_agrup]
.t_cord_ok: mov rdi, TOK_COR_DER
            jmp .emit_op1
.t_llai:    inc qword [rel nivel_agrup]
            mov rdi, TOK_LLA_IZQ
            jmp .emit_op1
.t_llad:    cmp qword [rel nivel_agrup], 0
            je .t_llad_ok
            dec qword [rel nivel_agrup]
.t_llad_ok: mov rdi, TOK_LLA_DER
            jmp .emit_op1
.t_coma:    mov rdi, TOK_COMA
            jmp .emit_op1
.t_pto:     mov rdi, TOK_PUNTO
            jmp .emit_op1
.t_men:     mov rdi, TOK_MENOR
            jmp .emit_op1
.t_may:     mov rdi, TOK_MAYOR
            jmp .emit_op1
.t_asig:    mov rdi, TOK_ASIG
            jmp .emit_op1
.t_mas:     mov rdi, TOK_MAS
            jmp .emit_op1
.t_menos:   mov rdi, TOK_MENOS
            jmp .emit_op1
.t_por:     mov rdi, TOK_POR
            jmp .emit_op1
.t_div:     mov rdi, TOK_DIV
            jmp .emit_op1
.t_mod:     mov rdi, TOK_MOD
            jmp .emit_op1
.t_not_log: mov rdi, TOK_NOT_LOG
            jmp .emit_op1
.t_and_bit: mov rdi, TOK_AND_BIT
            jmp .emit_op1
.t_or_bit:  mov rdi, TOK_OR_BIT
            jmp .emit_op1
.t_xor_bit: mov rdi, TOK_XOR_BIT
            jmp .emit_op1
.t_not_bit: mov rdi, TOK_NOT_BIT
.emit_op1:
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token
    jmp .saltar_espacios

.fin_archivo:
    mov rbx, [rel tope_sangria]
.cerrar_dedents:
    test rbx, rbx
    jz .emitir_eof
    dec rbx
    mov rdi, TOK_DEDENT
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token
    jmp .cerrar_dedents

.emitir_eof:
    mov rdi, TOK_EOF
    xor rsi, rsi
    xor rdx, rdx
    call agregar_token
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; rcx = primer caracter distinto de '_' desde r12; CF=0 si se acabo el fuente
.salta_guiones:
    mov rcx, r12
.sg_l:
    cmp rcx, r13
    jae .sg_fin
    cmp byte [rcx], '_'
    jne .sg_fin
    inc rcx
    jmp .sg_l
.sg_fin:
    cmp rcx, r13
    ret

.error_numero:
    mov rdi, r15
    mov rsi, err_num_mal
    xor rdx, rdx
    xor rcx, rcx
    call err_en_pos

.error_tab:
    mov rdi, r12
    mov rsi, err_tab_sangria
    xor rdx, rdx
    xor rcx, rcx
    call err_en_pos

.error_sangria:
    mov rdi, r12
    mov rsi, err_sangria_inc
    xor rdx, rdx
    xor rcx, rcx
    call err_en_pos

.error_cadena:
    mov rdi, r12
    mov rsi, err_cad_sin_cer
    xor rdx, rdx
    xor rcx, rcx
    call err_en_pos

.saltar_hasta_nl:
    cmp r12, r13
    jge .shn_fin
    cmp byte [r12], 10
    je .shn_nl
    inc r12
    jmp .saltar_hasta_nl
.shn_nl:
    inc r12
    mov qword [rel al_inicio_lin], 1
.shn_fin:
    ret

.es_inicio_ident:
    cmp al, '_'
    je .eii_si
    cmp al, 'a'
    jl .eii_M
    cmp al, 'z'
    jle .eii_si
.eii_M:
    cmp al, 'A'
    jl .eii_no
    cmp al, 'Z'
    jle .eii_si
.eii_no:
    xor rax, rax
    ret
.eii_si:
    mov rax, 1
    ret

.es_cont_ident:
    cmp al, '0'
    jl .es_inicio_ident
    cmp al, '9'
    jle .eii_si
    jmp .es_inicio_ident
