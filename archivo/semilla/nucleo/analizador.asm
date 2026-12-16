; ============================================================================
; Analizador sintactico y generador de codigo directo x86-64
; Soporta: codice<...>, global, funcion, variable, constante, si/sino_si/sino,
;          mientras, romper, continuar, retornar, =/+=/-=, llamadas y expresiones
; ============================================================================

section .rodata
    err_leer_in:    db "Error: no se pudo leer el archivo de entrada", 10, 0
    err_esc_out:    db "Error: no se pudo escribir el archivo de salida", 10, 0
    err_sintaxis:   db "Error de sintaxis cerca del token: ", 0
    err_id_desc:    db "Error: identificador no declarado", 10, 0

    str_consola:    db "consola", 0
    str_escribir:   db "escribir", 0
    str_esc_ent:    db "escribir_ent", 0
    str_esc_real:   db "escribir_real", 0
    str_leer_ent:   db "leer_ent", 0
    str_leer_lin:   db "leer_linea", 0
    str_leer_car:   db "leer_carac", 0
    str_leer_real:  db "leer_real", 0
    str_queargs:    db "queargumentos", 0
    str_cualarg:    db "cualargumento", 0
    str_terminalo:  db "terminalo", 0
    str_leelo:      db "leelo", 0
    str_escribelo:  db "escribelo", 0
    str_tecla:      db "tecla_sin_espera", 0
    str_dormir:     db "dormir_ms", 0
    str_quees:      db "quees", 0

    ; Plantillas ASM
    s_global_lbl:   db "global ", 0
    s_hu_pref:      db "hu_", 0
    s_dosp_nl:      db ":", 10, 0
    s_prologo:      db "    push rbp", 10, "    mov rbp, rsp", 10, "    sub rsp, 1024", 10, 0
    s_epilogo_lbl:  db ".Lret_", 0
    s_epilogo_end:  db "    mov rsp, rbp", 10, "    pop rbp", 10, "    ret", 10, 10, 0
    s_jmp_ret:      db "    jmp .Lret_", 0
    s_mov_rax:      db "    mov rax, ", 0
    s_xor_rax:      db "    xor rax, rax", 10, 0
    s_lea_str:      db "    lea rax, [rel str_", 0
    s_lea_glob_rax: db "    lea rax, [rel glob_", 0
    s_lea_glob_rcx: db "    lea rcx, [rel glob_", 0
    s_mov_glob_rcx: db "    mov rcx, [rel glob_", 0
    s_cor_nl:       db "]", 10, 0
    s_and_loc:      db "    and rax, [rbp - ", 0
    s_or_loc:       db "    or  rax, [rbp - ", 0
    s_xor_loc:      db "    xor rax, [rbp - ", 0
    s_and_glob:     db "    and rax, [rel glob_", 0
    s_or_glob:      db "    or  rax, [rel glob_", 0
    s_xor_glob:     db "    xor rax, [rel glob_", 0
    s_despl_loc_pre:  db "    mov rcx, rax", 10, "    mov rax, [rbp - ", 0
    s_despl_glob_pre: db "    mov rcx, rax", 10, "    mov rax, [rel glob_", 0
    s_shl_post:     db "]", 10, "    shl rax, cl", 10, 0
    s_sar_post:     db "]", 10, "    sar rax, cl", 10, 0
    s_mov_loc_a:    db "    mov rax, [rbp - ", 0
    s_mov_a_loc:    db "    mov [rbp - ", 0
    s_add_a_loc:    db "    add [rbp - ", 0
    s_sub_a_loc:    db "    sub [rbp - ", 0
    s_imul_loc_pre: db "    imul rax, [rbp - ", 0
    s_div_loc_pre:  db "    mov rcx, rax", 10, "    mov rax, [rbp - ", 0
    s_div_loc_post: db "]", 10, "    cqo", 10, "    idiv rcx", 10, 0
    s_mod_loc_post: db "]", 10, "    cqo", 10, "    idiv rcx", 10, "    mov rax, rdx", 10, 0
    s_cor_rax:      db "], rax", 10, 0
    s_mov_glob_a:   db "    mov rax, [rel glob_", 0
    s_mov_a_glob:   db "    mov [rel glob_", 0
    s_add_a_glob:   db "    add [rel glob_", 0
    s_sub_a_glob:   db "    sub [rel glob_", 0
    s_imul_glb_pre: db "    imul rax, [rel glob_", 0
    s_div_glb_pre:  db "    mov rcx, rax", 10, "    mov rax, [rel glob_", 0
    s_push_rax:     db "    push rax", 10, 0
    s_pop_rcx:      db "    pop rcx", 10, 0
    s_pop_rdi:      db "    pop rdi", 10, 0
    s_pop_rsi:      db "    pop rsi", 10, 0
    s_pop_rdx:      db "    pop rdx", 10, 0
    s_pop_r8:       db "    pop r8", 10, 0
    s_pop_r9:       db "    pop r9", 10, 0
    s_mov_rdi_rax:  db "    mov rdi, rax", 10, 0
    s_mov_rcx_rax:  db "    mov rcx, rax", 10, 0
    s_sub_rsp_32:   db "    sub rsp, 32", 10, 0
    s_add_rsp_32:   db "    add rsp, 32", 10, 0
    s_call_hu:      db "    call hu_", 0
    s_call_rt_esc:  db "    call rt_consola_escribir", 10, 0
    s_call_rt_ent:  db "    call rt_consola_escribir_ent", 10, 0
    s_call_rt_eral: db "    call rt_consola_escribir_real", 10, 0
    s_call_rt_lent: db "    call rt_consola_leer_ent", 10, 0
    s_call_rt_llin: db "    call rt_consola_leer_linea", 10, 0
    s_call_rt_lcar: db "    call rt_consola_leer_carac", 10, 0
    s_call_rt_lral: db "    call rt_consola_leer_real", 10, 0
    s_call_sis_qa:  db "    call rt_sis_queargumentos", 10, 0
    s_call_sis_ca:  db "    call rt_sis_cualargumento", 10, 0
    s_call_sis_tm:  db "    call rt_sis_terminalo", 10, 0
    s_call_arch_le: db "    call rt_arch_leelo", 10, 0
    s_call_arch_es: db "    call rt_arch_escribelo", 10, 0
    s_call_tecla:   db "    call rt_consola_tecla", 10, 0
    s_call_dormir:  db "    call rt_sis_dormir_ms", 10, 0
    s_call_quees:   db "    call rt_sis_quees", 10, 0
    s_mov_rsi_rax:  db "    mov rsi, rax", 10, 0
    s_mov_rdx_rax:  db "    mov rdx, rax", 10, 0
    s_movsd_flt:    db "    movsd xmm0, [rel flt_", 0
    s_movsd_loc_a:  db "    movsd xmm0, [rbp - ", 0
    s_movsd_a_loc:  db "    movsd [rbp - ", 0
    s_cor_xmm0:     db "], xmm0", 10, 0
    s_cvtsi2sd_0:   db "    cvtsi2sd xmm0, rax", 10, 0
    s_cvtsi2sd_1:   db "    cvtsi2sd xmm1, rcx", 10, 0
    s_cvttsd2si:    db "    cvttsd2si rax, xmm0", 10, 0
    s_push_xmm0:    db "    sub rsp, 8", 10, "    movsd [rsp], xmm0", 10, 0
    s_pop_xmm1:     db "    movsd xmm1, [rsp]", 10, "    add rsp, 8", 10, 0
    s_neg_xmm0:     db "    xorpd xmm1, xmm1", 10, "    subsd xmm1, xmm0", 10, "    movapd xmm0, xmm1", 10, 0
    s_addsd_op:     db "    addsd xmm0, xmm1", 10, 0
    s_subsd_op:     db "    subsd xmm1, xmm0", 10, "    movapd xmm0, xmm1", 10, 0
    s_mulsd_op:     db "    mulsd xmm0, xmm1", 10, 0
    s_divsd_op:     db "    divsd xmm1, xmm0", 10, "    movapd xmm0, xmm1", 10, 0
    s_ucomisd:      db "    ucomisd xmm1, xmm0", 10, 0
    s_setb:         db "    setb al", 10, "    movzx rax, al", 10, 0
    s_setbe:        db "    setbe al", 10, "    movzx rax, al", 10, 0
    s_seta:         db "    seta al", 10, "    movzx rax, al", 10, 0
    s_setae:        db "    setae al", 10, "    movzx rax, al", 10, 0
    s_lea_loc_rax:  db "    lea rax, [rbp - ", 0
    s_lea_loc_rcx:  db "    lea rcx, [rbp - ", 0
    s_mov_loc_rcx:  db "    mov rcx, [rbp - ", 0
    s_shl_rax_3:    db "    shl rax, 3", 10, 0
    s_add_rcx_rax:  db "    add rcx, rax", 10, 0
    s_load_q_rcx:   db "    mov rax, [rcx]", 10, 0
    s_load_b_rcx:   db "    movzx rax, byte [rcx]", 10, 0
    s_store_q_rcx:  db "    mov [rcx], rax", 10, 0
    s_store_b_rcx:  db "    mov [rcx], al", 10, 0
    s_and_ff:       db "    and rax, 255", 10, 0
    s_lbl_L:        db ".L", 0
    s_jmp_L:        db "    jmp .L", 0
    s_jz_L:         db "    test rax, rax", 10, "    jz .L", 0
    s_jnz_L:        db "    test rax, rax", 10, "    jnz .L", 0

    ; Operaciones
    s_neg_rax:      db "    neg rax", 10, 0
    s_not_log:      db "    test rax, rax", 10, "    sete al", 10, "    movzx rax, al", 10, 0
    s_not_bit:      db "    not rax", 10, 0
    s_add_op:       db "    add rax, rcx", 10, 0
    s_sub_op:       db "    xchg rax, rcx", 10, "    sub rax, rcx", 10, 0
    s_imul_op:      db "    imul rax, rcx", 10, 0
    s_idiv_op:      db "    xchg rax, rcx", 10, "    cqo", 10, "    idiv rcx", 10, 0
    s_imod_op:      db "    xchg rax, rcx", 10, "    cqo", 10, "    idiv rcx", 10, "    mov rax, rdx", 10, 0
    s_and_op:       db "    and rax, rcx", 10, 0
    s_or_op:        db "    or rax, rcx", 10, 0
    s_xor_op:       db "    xor rax, rcx", 10, 0
    s_shl_op:       db "    mov rdx, rax", 10, "    mov rax, rcx", 10, "    mov cl, dl", 10, "    shl rax, cl", 10, 0
    s_shr_op:       db "    mov rdx, rax", 10, "    mov rax, rcx", 10, "    mov cl, dl", 10, "    sar rax, cl", 10, 0
    s_cmp_pre:      db "    cmp rcx, rax", 10, 0
    s_sete:         db "    sete al", 10, "    movzx rax, al", 10, 0
    s_setne:        db "    setne al", 10, "    movzx rax, al", 10, 0
    s_setl:         db "    setl al", 10, "    movzx rax, al", 10, 0
    s_setle:        db "    setle al", 10, "    movzx rax, al", 10, 0
    s_setg:         db "    setg al", 10, "    movzx rax, al", 10, 0
    s_setge:        db "    setge al", 10, "    movzx rax, al", 10, 0

section .bss
    idx_tok:         resq 1
    func_id_actual:  resq 1
    ruta_salida_ptr: resq 1
    tipo_parse_es_arr: resq 1
    tipo_parse_count:  resq 1
    tipo_parse_elem:   resq 1

section .text

; tok_actual_tipo() -> rax
tok_tipo:
    mov rax, [rel idx_tok]
    imul rax, TAM_TOKEN
    lea rcx, [rel tokens]
    mov rax, [rcx + rax]
    ret

; tok_actual_ptr() -> rax
tok_ptr:
    mov rax, [rel idx_tok]
    imul rax, TAM_TOKEN
    lea rcx, [rel tokens]
    mov rax, [rcx + rax + 8]
    ret

; tok_actual_len() -> rax
tok_len:
    mov rax, [rel idx_tok]
    imul rax, TAM_TOKEN
    lea rcx, [rel tokens]
    mov rax, [rcx + rax + 16]
    ret

; tok_siguiente_tipo() -> rax (lookahead +1)
tok_sig_tipo:
    mov rax, [rel idx_tok]
    inc rax
    imul rax, TAM_TOKEN
    lea rcx, [rel tokens]
    mov rax, [rcx + rax]
    ret

tok_avanzar:
    inc qword [rel idx_tok]
    ret

error_sintaxis:
    mov rsi, e_sintaxis
    jmp err_actual

esperar_tok:
    call tok_tipo
    cmp rax, rdi
    jne .falta
    jmp tok_avanzar
.falta:
    cmp rdi, TOK_PUNTOYCOMA
    mov rsi, e_falta_pc
    je .previo
    cmp rdi, TOK_DOSPUNTOS
    mov rsi, e_falta_dp
    je .previo
    cmp rdi, TOK_PAR_DER
    mov rsi, e_falta_par
    je .previo
    cmp rdi, TOK_COR_DER
    mov rsi, e_falta_cor
    je .previo
    cmp rdi, TOK_INDENT
    mov rsi, e_falta_blq
    je err_actual
    jmp error_sintaxis
.previo:
    xor rdx, rdx
    xor rcx, rcx
    jmp err_previo

; nucleo_compilar(ruta_in: rdi, ruta_out: rsi, destino: rdx) -> 0 ok, 1 err
nucleo_compilar:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov [rel ruta_entrada_ptr], rdi
    mov qword [rel codices], 0
    mov [rel ruta_salida_ptr], rsi
    mov [rel destino_actual], rdx

    call emitir_reiniciar
    call tablas_reiniciar

    ; Leer entrada
    mov rdi, r12
    lea rsi, [rel buf_fuente]
    mov rdx, MAX_FUENTE
    call so_leer_archivo
    test rax, rax
    js .err_leer

    ; Tokenizar
    mov rdi, rax
    call lexico_tokenizar
    test rax, rax
    jnz .err_ret

    call preescanear_funciones
    call emisor_inicio

    ; Ciclo de declaraciones de nivel superior
.ciclo_top:
    call tok_tipo
    cmp rax, TOK_EOF
    je .fin_top

    cmp rax, KW_CODICE
    je .top_codice
    cmp rax, KW_GLOBAL
    je .top_global
    cmp rax, KW_FUNCION
    je .top_funcion
    cmp rax, KW_PUBLICO
    je .top_modif
    cmp rax, KW_EXPORTAR
    je .top_modif
    jmp error_sintaxis

.top_modif:
    call tok_avanzar
    jmp .ciclo_top

.top_codice:
    call parse_codice
    jmp .ciclo_top

.top_global:
    call parse_global
    jmp .ciclo_top

.top_funcion:
    call parse_funcion
    jmp .ciclo_top

.fin_top:
    call emisor_fin

    ; Escribir salida
    mov rdi, [rel ruta_salida_ptr]
    lea rsi, [rel buf_salida]
    mov rdx, [rel pos_salida]
    call so_escribir_archivo
    test rax, rax
    js .err_esc

    xor rax, rax
    pop r13
    pop r12
    pop rbx
    ret

.err_leer:
    lea rdi, [rel err_leer_in]
    call so_escribir_err
    mov rax, 1
    pop r13
    pop r12
    pop rbx
    ret
.err_esc:
    lea rdi, [rel err_esc_out]
    call so_escribir_err
.err_ret:
    mov rax, 1
    pop r13
    pop r12
    pop rbx
    ret

; saltar_tipo(): consume tipo y devuelve TIPO_REAL o TIPO_ENT en rax
; Tambien rellena tipo_parse_es_arr, tipo_parse_count, tipo_parse_elem
saltar_tipo:
    mov qword [rel tipo_parse_es_arr], 0
    mov qword [rel tipo_parse_count], 1
    mov qword [rel tipo_parse_elem], 8
.st_reentry:
    call tok_tipo
    cmp rax, KW_PUNTERO
    jne .st_no_ptr
    call tok_avanzar
    call .st_reentry
    mov qword [rel tipo_parse_es_arr], 0
    mov rax, TIPO_ENT
    ret
.st_no_ptr:
    cmp rax, KW_ENT64
    je .st_valido
    cmp rax, KW_NAT8
    je .st_valido
    cmp rax, KW_CARAC
    je .st_valido
    cmp rax, KW_LOGICO
    je .st_valido
    cmp rax, KW_TEXTO
    je .st_valido
    cmp rax, KW_REAL64
    je .sin_reales
    mov rsi, e_tipo
    call err_actual
.sin_reales:
    mov rsi, e_sin_reales
    call err_actual
.st_valido:
    cmp rax, KW_TEXTO
    je .st_elem1
    cmp rax, KW_NAT8
    je .st_elem1
    cmp rax, KW_CARAC
    je .st_elem1
    cmp rax, KW_LOGICO
    je .st_elem1
    jmp .st_check_real
.st_elem1:
    mov qword [rel tipo_parse_elem], 1
.st_check_real:
    xor rdx, rdx                ; TIPO_ENT
    cmp rax, KW_REAL64
    jne .st_av
    mov rdx, TIPO_REAL
.st_av:
    push rdx
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_COR_IZQ
    jne .st_fin
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_ENT
    jne error_sintaxis
    call tok_ptr
    mov [rel tipo_parse_count], rax
    mov qword [rel tipo_parse_es_arr], 1
    call tok_avanzar
    mov rdi, TOK_COR_DER
    call esperar_tok
    pop rdx
    mov rax, TIPO_ENT
    ret
.st_fin:
    pop rax
    ret

; parse_global(): global IDENT : tipo = [-]ENT ;
parse_global:
    push rbx
    push r12
    push r13
    call tok_avanzar            ; 'global'
    call tok_tipo
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r12, rax
    call tok_avanzar

    mov rdi, TOK_DOSPUNTOS
    call esperar_tok
    call saltar_tipo

    cmp qword [rel tipo_parse_es_arr], 1
    jne .g_escalar
    ; Arreglo global en .bss
    mov rdx, [rel tipo_parse_count]
    imul rdx, [rel tipo_parse_elem]
    mov rcx, [rel tipo_parse_elem]
    mov rdi, rbx
    mov rsi, r12
    call agregar_global_arr
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    pop r13
    pop r12
    pop rbx
    ret

.g_escalar:
    push qword [rel tipo_parse_elem]
    xor r13, r13                ; valor por defecto 0
    call tok_tipo
    cmp rax, TOK_ASIG
    jne .cerrar
    call tok_avanzar
    mov r8, 1
    call tok_tipo
    cmp rax, TOK_MENOS
    jne .leer_v
    mov r8, -1
    call tok_avanzar
.leer_v:
    call tok_tipo
    cmp rax, TOK_ENT
    jne .check_bool
    call tok_ptr
    imul rax, r8
    mov r13, rax
    call tok_avanzar
    jmp .cerrar
.check_bool:
    cmp rax, KW_VERDADERO
    jne .check_falso
    mov r13, 1
    call tok_avanzar
    jmp .cerrar
.check_falso:
    call tok_avanzar
.cerrar:
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok

    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call agregar_global
    ; Ajustar elem (1 para texto/carac) de la global recien agregada
    pop rdx
    mov rax, [rel num_globales]
    dec rax
    lea rcx, [rel tabla_glob_elem]
    mov [rcx + rax*8], rdx

    pop r13
    pop r12
    pop rbx
    ret

; parse_funcion(): funcion IDENT ( params ) [-> tipo] : INDENT bloque DEDENT
parse_funcion:
    push rbx
    push r12
    push r13
    push r14
    push r15

    call tok_avanzar            ; 'funcion'
    call tok_tipo
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov r12, rax                ; nombre ptr
    call tok_len
    mov r13, rax                ; nombre len
    call tok_avanzar

    call locales_reiniciar
    call nueva_etiqueta
    mov [rel func_id_actual], rax

    ; Emitir etiqueta global hu_<nombre>:
    lea rdi, [rel s_global_lbl]
    call emitir_cstr
    lea rdi, [rel s_hu_pref]
    call emitir_cstr
    mov rdi, r12
    mov rsi, r13
    call emitir_texto
    call emitir_nl

    lea rdi, [rel s_hu_pref]
    call emitir_cstr
    mov rdi, r12
    mov rsi, r13
    call emitir_texto
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr

    lea rdi, [rel s_prologo]
    call emitir_cstr

    ; Parametros
    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    xor r14, r14                ; contador de parametros
.ciclo_params:
    call tok_tipo
    cmp rax, TOK_PAR_DER
    je .fin_params
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r15, rax
    call tok_avanzar

    mov rdi, TOK_DOSPUNTOS
    call esperar_tok
    call saltar_tipo

    ; Registrar parametro como local y mover desde registro ABI
    mov rdi, rbx
    mov rsi, r15
    call agregar_local
    mov rbx, rax                ; offset [rbp - rbx]
    xor rdi, rdi
    mov rsi, [rel tipo_parse_elem]
    call set_local_meta_ultimo

    cmp qword [rel destino_actual], DEST_WINDOWS
    je .param_win

    ; Linux: rdi, rsi, rdx, rcx, r8, r9
    cmp r14, 0
    je .p_lin_0
    cmp r14, 1
    je .p_lin_1
    cmp r14, 2
    je .p_lin_2
    cmp r14, 3
    je .p_lin_3
    jmp .next_param
.p_lin_0:
    lea rdi, [rel .s_m_rdi]
    jmp .emit_p
.p_lin_1:
    lea rdi, [rel .s_m_rsi]
    jmp .emit_p
.p_lin_2:
    lea rdi, [rel .s_m_rdx]
    jmp .emit_p
.p_lin_3:
    lea rdi, [rel .s_m_rcx]
    jmp .emit_p

.param_win:
    ; Windows: rcx, rdx, r8, r9
    cmp r14, 0
    je .p_win_0
    cmp r14, 1
    je .p_win_1
    cmp r14, 2
    je .p_win_2
    cmp r14, 3
    je .p_win_3
    jmp .next_param
.p_win_0:
    lea rdi, [rel .s_m_rcx]
    jmp .emit_p
.p_win_1:
    lea rdi, [rel .s_m_rdx]
    jmp .emit_p
.p_win_2:
    lea rdi, [rel .s_m_r8]
    jmp .emit_p
.p_win_3:
    lea rdi, [rel .s_m_r9]

.emit_p:
    push rdi
    lea rdi, [rel s_mov_a_loc]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel .s_cer_p]
    call emitir_cstr
    pop rdi
    call emitir_cstr
    call emitir_nl

.next_param:
    inc r14
    call tok_tipo
    cmp rax, TOK_COMA
    jne .ciclo_params
    call tok_avanzar
    jmp .ciclo_params

.fin_params:
    call tok_avanzar            ; ')'

    mov rdi, r12
    mov rsi, r13
    mov rdx, r14
    call agregar_funcion

    call tok_tipo
    cmp rax, TOK_FLECHA
    jne .esperar_cuerpo
    call tok_avanzar
    call saltar_tipo

.esperar_cuerpo:
    mov rdi, TOK_DOSPUNTOS
    call esperar_tok
    call parse_bloque

    ; Epilogo
    lea rdi, [rel s_epilogo_lbl]
    call emitir_cstr
    mov rdi, [rel func_id_actual]
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr
    lea rdi, [rel s_epilogo_end]
    call emitir_cstr

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.s_m_rdi: db "rdi", 0
.s_m_rsi: db "rsi", 0
.s_m_rdx: db "rdx", 0
.s_m_rcx: db "rcx", 0
.s_m_r8:  db "r8", 0
.s_m_r9:  db "r9", 0
.s_cer_p: db "], ", 0

; parse_bloque(): INDENT { sentencia } DEDENT
parse_bloque:
    mov rdi, TOK_INDENT
    call esperar_tok
.ciclo:
    call tok_tipo
    cmp rax, TOK_DEDENT
    je .fin
    cmp rax, TOK_EOF
    je error_sintaxis
    call parse_sentencia
    jmp .ciclo
.fin:
    jmp tok_avanzar

parse_sentencia:
    call tok_tipo
    cmp rax, KW_VARIABLE
    je .s_var
    cmp rax, KW_CONSTANTE
    je .s_var
    cmp rax, KW_SI
    je parse_si
    cmp rax, KW_MIENTRAS
    je parse_mientras
    cmp rax, KW_ROMPER
    je .s_romper
    cmp rax, KW_CONTINUAR
    je .s_continuar
    cmp rax, KW_RETORNAR
    je .s_retornar

    ; Puede ser asignacion (IDENT (=|+=|-=|*=|/=|%=) expr ;) o expresion ;
    cmp rax, TOK_IDENT
    jne .s_expr
    call tok_sig_tipo
    cmp rax, TOK_ASIG
    je .s_asig
    cmp rax, TOK_MAS_ASIG
    je .s_asig
    cmp rax, TOK_MENOS_ASIG
    je .s_asig
    cmp rax, TOK_POR_ASIG
    je .s_asig
    cmp rax, TOK_DIV_ASIG
    je .s_asig
    cmp rax, TOK_MOD_ASIG
    je .s_asig
    cmp rax, TOK_AND_ASIG
    jb .no_asig_bits
    cmp rax, TOK_SHR_ASIG
    jbe .s_asig
.no_asig_bits:
    cmp rax, TOK_COR_IZQ
    je .s_asig_idx

.s_expr:
    call parse_expr
    mov rdi, TOK_PUNTOYCOMA
    jmp esperar_tok

.s_asig_idx:
    push rbx
    push r12
    push r13
    push r14
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r12, rax
    call tok_avanzar            ; IDENT
    call tok_avanzar            ; '['
    call parse_expr             ; indice en rax
    mov rdi, TOK_COR_DER
    call esperar_tok
    mov rdi, TOK_ASIG
    call esperar_tok

    mov rdi, rbx
    mov rsi, r12
    call buscar_local_idx
    cmp rax, -1
    je .ai_glob
    mov r13, rax                ; idx local
    jmp .ai_cont
.ai_glob:
    mov rdi, rbx
    mov rsi, r12
    call buscar_global
    cmp rax, -1
    je .err_desc
    push rax                    ; idx global (pila del compilador)
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_expr
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    lea rdi, [rel s_pop_rdx]
    call emitir_cstr
    pop r13
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call emitir_base_glob_rcx
    lea rcx, [rel tabla_glob_elem]
    cmp qword [rcx + r13*8], 1
    je .ai_elem1
    lea rdi, [rel .s_shl_rdx_3]
    call emitir_cstr
    lea rdi, [rel .s_add_rcx_rdx]
    call emitir_cstr
    lea rdi, [rel s_store_q_rcx]
    call emitir_cstr
    jmp .ai_fin

.ai_cont:
    ; Guardar indice en pila de ejecucion
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    ; Evaluar valor a asignar en rax
    call parse_expr
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok

    ; Recuperar indice en rdx (pop rcx -> mov rdx, rcx? mejor pop rdx)
    lea rdi, [rel s_pop_rdx]
    call emitir_cstr

    ; Direccion base en rcx
    lea rcx, [rel tabla_loc_off]
    mov r14, [rcx + r13*8]      ; offset
    lea rcx, [rel tabla_loc_es_arr]
    cmp qword [rcx + r13*8], 1
    je .ai_arr
    lea rdi, [rel s_mov_loc_rcx]
    jmp .ai_base
.ai_arr:
    lea rdi, [rel s_lea_loc_rcx]
.ai_base:
    call emitir_cstr
    mov rdi, r14
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr

    ; Escalar indice rdx por elem_tam (1 u 8) y sumar a rcx
    lea rcx, [rel tabla_loc_elem]
    cmp qword [rcx + r13*8], 1
    je .ai_elem1
    lea rdi, [rel .s_shl_rdx_3]
    call emitir_cstr
    lea rdi, [rel .s_add_rcx_rdx]
    call emitir_cstr
    lea rdi, [rel s_store_q_rcx]
    call emitir_cstr
    jmp .ai_fin
.ai_elem1:
    lea rdi, [rel .s_add_rcx_rdx]
    call emitir_cstr
    lea rdi, [rel s_store_b_rcx]
    call emitir_cstr
.ai_fin:
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.s_shl_rdx_3:   db "    shl rdx, 3", 10, 0
.s_add_rcx_rdx: db "    add rcx, rdx", 10, 0

.s_var:
    push rbx
    push r12
    push r13
    call tok_avanzar            ; variable / constante
    call tok_tipo
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r12, rax
    call tok_avanzar

    mov rdi, TOK_DOSPUNTOS
    call esperar_tok
    call saltar_tipo
    mov r13, rax                ; tipo_var

    mov rdx, [rel tipo_parse_count]
    imul rdx, [rel tipo_parse_elem]
    mov rcx, [rel tipo_parse_es_arr]
    mov r8, [rel tipo_parse_elem]
    mov rdi, rbx
    mov rsi, r12
    call agregar_local_tam
    mov rbx, rax                ; offset
    mov rdi, r13
    call set_local_tipo_ultimo

    call tok_tipo
    cmp rax, TOK_ASIG
    jne .var_fin
    call tok_avanzar
    call parse_expr
    cmp r13, TIPO_REAL
    je .var_real
    lea rdi, [rel s_mov_a_loc]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_cor_rax]
    call emitir_cstr
    jmp .var_fin
.var_real:
    cmp qword [rel expr_tipo], TIPO_REAL
    je .var_real_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.var_real_ok:
    lea rdi, [rel s_movsd_a_loc]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_cor_xmm0]
    call emitir_cstr
.var_fin:
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    pop r13
    pop r12
    pop rbx
    ret

.s_asig:
    push rbx
    push r12
    push r13
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r12, rax
    call tok_avanzar
    call tok_tipo
    mov r13, rax                ; operador =, +=, -=
    call tok_avanzar
    call parse_expr
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok

    ; Buscar en locales, sino en globales
    mov rdi, rbx
    mov rsi, r12
    call buscar_local
    cmp rax, -1
    je .asig_glob
    mov rbx, rax

    ; &= |= ^= <<= >>= : se calcula en rax y se guarda como una asignacion simple
    cmp r13, TOK_AND_ASIG
    jb .al_simple
    cmp r13, TOK_SHL_ASIG
    jae .al_despl
    lea rdi, [rel s_and_loc]
    cmp r13, TOK_AND_ASIG
    je .al_bit
    lea rdi, [rel s_or_loc]
    cmp r13, TOK_OR_ASIG
    je .al_bit
    lea rdi, [rel s_xor_loc]
.al_bit:
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    jmp .al_listo
.al_despl:
    lea rdi, [rel s_despl_loc_pre]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_shl_post]
    cmp r13, TOK_SHL_ASIG
    je .al_despl_fin
    lea rdi, [rel s_sar_post]
.al_despl_fin:
    call emitir_cstr
.al_listo:
    mov r13, TOK_ASIG
.al_simple:
    cmp r13, TOK_ASIG
    jne .al_mas
    lea rdi, [rel s_mov_a_loc]
    jmp .al_emit
.al_mas:
    cmp r13, TOK_MAS_ASIG
    jne .al_men
    lea rdi, [rel s_add_a_loc]
    jmp .al_emit
.al_men:
    cmp r13, TOK_MENOS_ASIG
    jne .al_mul
    lea rdi, [rel s_sub_a_loc]
    jmp .al_emit
.al_mul:
    cmp r13, TOK_POR_ASIG
    jne .al_div
    lea rdi, [rel s_imul_loc_pre]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    lea rdi, [rel s_mov_a_loc]
    jmp .al_emit
.al_div:
    lea rdi, [rel s_div_loc_pre]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    cmp r13, TOK_DIV_ASIG
    jne .al_mod_post
    lea rdi, [rel s_div_loc_post]
    jmp .al_div_fin
.al_mod_post:
    lea rdi, [rel s_mod_loc_post]
.al_div_fin:
    call emitir_cstr
    lea rdi, [rel s_mov_a_loc]
.al_emit:
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_cor_rax]
    call emitir_cstr
    pop r13
    pop r12
    pop rbx
    ret

.asig_glob:
    mov rdi, rbx
    mov rsi, r12
    call buscar_global
    cmp rax, -1
    je .err_desc

    cmp r13, TOK_AND_ASIG
    jb .ag_simple
    cmp r13, TOK_SHL_ASIG
    jae .ag_despl
    lea rdi, [rel s_and_glob]
    cmp r13, TOK_AND_ASIG
    je .ag_bit
    lea rdi, [rel s_or_glob]
    cmp r13, TOK_OR_ASIG
    je .ag_bit
    lea rdi, [rel s_xor_glob]
.ag_bit:
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    jmp .ag_listo
.ag_despl:
    lea rdi, [rel s_despl_glob_pre]
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_shl_post]
    cmp r13, TOK_SHL_ASIG
    je .ag_despl_fin
    lea rdi, [rel s_sar_post]
.ag_despl_fin:
    call emitir_cstr
.ag_listo:
    mov r13, TOK_ASIG
.ag_simple:
    cmp r13, TOK_ASIG
    jne .ag_mas
    lea rdi, [rel s_mov_a_glob]
    jmp .ag_emit
.ag_mas:
    cmp r13, TOK_MAS_ASIG
    jne .ag_men
    lea rdi, [rel s_add_a_glob]
    jmp .ag_emit
.ag_men:
    cmp r13, TOK_MENOS_ASIG
    jne .ag_mul
    lea rdi, [rel s_sub_a_glob]
    jmp .ag_emit
.ag_mul:
    cmp r13, TOK_POR_ASIG
    jne .ag_div
    lea rdi, [rel s_imul_glb_pre]
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    lea rdi, [rel s_mov_a_glob]
    jmp .ag_emit
.ag_div:
    lea rdi, [rel s_div_glb_pre]
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    cmp r13, TOK_DIV_ASIG
    jne .ag_mod_post
    lea rdi, [rel s_div_loc_post]
    jmp .ag_div_fin
.ag_mod_post:
    lea rdi, [rel s_mod_loc_post]
.ag_div_fin:
    call emitir_cstr
    lea rdi, [rel s_mov_a_glob]
.ag_emit:
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_cor_rax]
    call emitir_cstr
    pop r13
    pop r12
    pop rbx
    ret

.err_desc:
    mov rsi, e_no_decl
    mov rdx, rbx
    mov rcx, r12
    call err_previo

.s_romper:
    push rbx
    call tok_avanzar
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    mov rax, [rel prof_bucles]
    test rax, rax
    jnz .s_romperen_ciclo
    mov rsi, e_romper
    xor rdx, rdx
    xor rcx, rcx
    call err_previo
.s_romperen_ciclo:
    dec rax
    lea rcx, [rel pila_bucle_fin]
    mov rbx, [rcx + rax*8]
    lea rdi, [rel s_jmp_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl
    pop rbx
    ret

.s_continuar:
    push rbx
    call tok_avanzar
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    mov rax, [rel prof_bucles]
    test rax, rax
    jnz .s_continuaren_ciclo
    mov rsi, e_continuar
    xor rdx, rdx
    xor rcx, rcx
    call err_previo
.s_continuaren_ciclo:
    dec rax
    lea rcx, [rel pila_bucle_ini]
    mov rbx, [rcx + rax*8]
    lea rdi, [rel s_jmp_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl
    pop rbx
    ret

.s_retornar:
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_PUNTOYCOMA
    je .ret_vacio
    call parse_expr
.ret_vacio:
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    lea rdi, [rel s_jmp_ret]
    call emitir_cstr
    mov rdi, [rel func_id_actual]
    call emitir_ent
    call emitir_nl
    ret

; parse_si(): si expr : bloque { sino_si expr : bloque } [ sino : bloque ]
parse_si:
    push rbx
    push r12
    call nueva_etiqueta
    mov r12, rax                ; L_fin_si

.rama:
    call tok_avanzar            ; 'si' o 'sino_si'
    call parse_expr
    mov rdi, TOK_DOSPUNTOS
    call esperar_tok

    call nueva_etiqueta
    mov rbx, rax                ; L_sig_rama
    lea rdi, [rel s_jz_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl

    call parse_bloque

    lea rdi, [rel s_jmp_L]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    call emitir_nl

    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr

    call tok_tipo
    cmp rax, KW_SINO_SI
    je .rama
    cmp rax, KW_SINO
    jne .fin
    call tok_avanzar
    mov rdi, TOK_DOSPUNTOS
    call esperar_tok
    call parse_bloque

.fin:
    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr

    pop r12
    pop rbx
    ret

; parse_mientras(): mientras expr : bloque
parse_mientras:
    push rbx
    push r12
    call tok_avanzar            ; 'mientras'
    call nueva_etiqueta
    mov rbx, rax                ; L_ini
    call nueva_etiqueta
    mov r12, rax                ; L_fin

    mov rax, [rel prof_bucles]
    lea rcx, [rel pila_bucle_ini]
    mov [rcx + rax*8], rbx
    lea rcx, [rel pila_bucle_fin]
    mov [rcx + rax*8], r12
    inc qword [rel prof_bucles]

    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr

    call parse_expr
    mov rdi, TOK_DOSPUNTOS
    call esperar_tok

    lea rdi, [rel s_jz_L]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    call emitir_nl

    call parse_bloque

    lea rdi, [rel s_jmp_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl

    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr

    dec qword [rel prof_bucles]
    pop r12
    pop rbx
    ret

; ============================================================================
; Expresiones (resultado siempre en rax)
; ============================================================================
parse_expr:
    jmp parse_or

parse_or:
    push rbx
    call parse_and
.ciclo:
    call tok_tipo
    cmp rax, TOK_OR_LOG
    jne .fin
    call tok_avanzar
    call nueva_etiqueta
    mov rbx, rax
    lea rdi, [rel s_jnz_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl
    call parse_and
    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr
    lea rdi, [rel .s_norm]
    call emitir_cstr
    jmp .ciclo
.fin:
    pop rbx
    ret
.s_norm: db "    test rax, rax", 10, "    setne al", 10, "    movzx rax, al", 10, 0

parse_and:
    push rbx
    call parse_or_bit
.ciclo:
    call tok_tipo
    cmp rax, TOK_AND_LOG
    jne .fin
    call tok_avanzar
    call nueva_etiqueta
    mov rbx, rax
    lea rdi, [rel s_jz_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    call emitir_nl
    call parse_or_bit
    lea rdi, [rel s_lbl_L]
    call emitir_cstr
    mov rdi, rbx
    call emitir_ent
    lea rdi, [rel s_dosp_nl]
    call emitir_cstr
    lea rdi, [rel .s_norm]
    call emitir_cstr
    jmp .ciclo
.fin:
    pop rbx
    ret
.s_norm: db "    test rax, rax", 10, "    setne al", 10, "    movzx rax, al", 10, 0

parse_or_bit:
    push rbx
    call parse_xor_bit
.ciclo:
    call tok_tipo
    cmp rax, TOK_OR_BIT
    jne .fin
    call tok_avanzar
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_xor_bit
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_or_op]
    call emitir_cstr
    jmp .ciclo
.fin:
    pop rbx
    ret

parse_xor_bit:
    push rbx
    call parse_and_bit
.ciclo:
    call tok_tipo
    cmp rax, TOK_XOR_BIT
    jne .fin
    call tok_avanzar
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_and_bit
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_xor_op]
    call emitir_cstr
    jmp .ciclo
.fin:
    pop rbx
    ret

parse_and_bit:
    push rbx
    call parse_igualdad
.ciclo:
    call tok_tipo
    cmp rax, TOK_AND_BIT
    jne .fin
    call tok_avanzar
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_igualdad
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_and_op]
    call emitir_cstr
    jmp .ciclo
.fin:
    pop rbx
    ret

parse_igualdad:
    push rbx
    push r12
    call parse_rel
.ciclo:
    call tok_tipo
    cmp rax, TOK_IGUAL_IGUAL
    je .op
    cmp rax, TOK_NO_IGUAL
    je .op
    pop r12
    pop rbx
    ret
.op:
    mov rbx, rax
    call tok_avanzar
    mov r12, [rel expr_tipo]
    cmp r12, TIPO_REAL
    je .push_real
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    jmp .eval_der
.push_real:
    lea rdi, [rel s_push_xmm0]
    call emitir_cstr
.eval_der:
    call parse_rel
    cmp r12, TIPO_REAL
    je .cmp_real
    cmp qword [rel expr_tipo], TIPO_REAL
    je .cmp_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cmp_pre]
    call emitir_cstr
    jmp .emit_flags
.cmp_real:
    cmp qword [rel expr_tipo], TIPO_REAL
    je .der_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.der_ok:
    cmp r12, TIPO_REAL
    je .izq_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cvtsi2sd_1]
    call emitir_cstr
    jmp .hacer_ucom
.izq_real:
    lea rdi, [rel s_pop_xmm1]
    call emitir_cstr
.hacer_ucom:
    lea rdi, [rel s_ucomisd]
    call emitir_cstr
.emit_flags:
    mov qword [rel expr_tipo], TIPO_ENT
    cmp rbx, TOK_IGUAL_IGUAL
    jne .ne
    lea rdi, [rel s_sete]
    jmp .em
.ne:
    lea rdi, [rel s_setne]
.em:
    call emitir_cstr
    jmp .ciclo

parse_rel:
    push rbx
    push r12
    call parse_shift
.ciclo:
    call tok_tipo
    cmp rax, TOK_MENOR
    je .op
    cmp rax, TOK_MENOR_IG
    je .op
    cmp rax, TOK_MAYOR
    je .op
    cmp rax, TOK_MAYOR_IG
    je .op
    pop r12
    pop rbx
    ret
.op:
    mov rbx, rax
    call tok_avanzar
    mov r12, [rel expr_tipo]
    cmp r12, TIPO_REAL
    je .push_real
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    jmp .eval_der
.push_real:
    lea rdi, [rel s_push_xmm0]
    call emitir_cstr
.eval_der:
    call parse_shift
    cmp r12, TIPO_REAL
    je .cmp_real
    cmp qword [rel expr_tipo], TIPO_REAL
    je .cmp_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cmp_pre]
    call emitir_cstr
    cmp rbx, TOK_MENOR
    je .l
    cmp rbx, TOK_MENOR_IG
    je .le
    cmp rbx, TOK_MAYOR
    je .g
    lea rdi, [rel s_setge]
    jmp .em
.l: lea rdi, [rel s_setl]
    jmp .em
.le: lea rdi, [rel s_setle]
    jmp .em
.g: lea rdi, [rel s_setg]
.em:
    mov qword [rel expr_tipo], TIPO_ENT
    call emitir_cstr
    jmp .ciclo
.cmp_real:
    cmp qword [rel expr_tipo], TIPO_REAL
    je .der_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.der_ok:
    cmp r12, TIPO_REAL
    je .izq_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cvtsi2sd_1]
    call emitir_cstr
    jmp .hacer_ucom
.izq_real:
    lea rdi, [rel s_pop_xmm1]
    call emitir_cstr
.hacer_ucom:
    lea rdi, [rel s_ucomisd]
    call emitir_cstr
    cmp rbx, TOK_MENOR
    je .rl
    cmp rbx, TOK_MENOR_IG
    je .rle
    cmp rbx, TOK_MAYOR
    je .rg
    lea rdi, [rel s_setae]
    jmp .em
.rl:  lea rdi, [rel s_setb]
    jmp .em
.rle: lea rdi, [rel s_setbe]
    jmp .em
.rg:  lea rdi, [rel s_seta]
    jmp .em

parse_shift:
    push rbx
    call parse_adit
.ciclo:
    call tok_tipo
    cmp rax, TOK_SHL
    je .op
    cmp rax, TOK_SHR
    je .op
    pop rbx
    ret
.op:
    mov rbx, rax
    call tok_avanzar
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_adit
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    cmp rbx, TOK_SHL
    jne .shr
    lea rdi, [rel s_shl_op]
    jmp .em
.shr:
    lea rdi, [rel s_shr_op]
.em:
    call emitir_cstr
    jmp .ciclo

parse_adit:
    push rbx
    push r12
    call parse_mult
.ciclo:
    call tok_tipo
    cmp rax, TOK_MAS
    je .op
    cmp rax, TOK_MENOS
    je .op
    pop r12
    pop rbx
    ret
.op:
    mov rbx, rax
    call tok_avanzar
    mov r12, [rel expr_tipo]
    cmp r12, TIPO_REAL
    je .push_real
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    jmp .eval_der
.push_real:
    lea rdi, [rel s_push_xmm0]
    call emitir_cstr
.eval_der:
    call parse_mult
    cmp r12, TIPO_REAL
    je .op_real
    cmp qword [rel expr_tipo], TIPO_REAL
    je .op_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    cmp rbx, TOK_MAS
    jne .sub
    lea rdi, [rel s_add_op]
    jmp .em
.sub:
    lea rdi, [rel s_sub_op]
.em:
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    jmp .ciclo
.op_real:
    cmp qword [rel expr_tipo], TIPO_REAL
    je .der_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.der_ok:
    cmp r12, TIPO_REAL
    je .izq_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cvtsi2sd_1]
    call emitir_cstr
    jmp .emit_r
.izq_real:
    lea rdi, [rel s_pop_xmm1]
    call emitir_cstr
.emit_r:
    cmp rbx, TOK_MAS
    jne .rsub
    lea rdi, [rel s_addsd_op]
    jmp .em_r
.rsub:
    lea rdi, [rel s_subsd_op]
.em_r:
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_REAL
    jmp .ciclo

parse_mult:
    push rbx
    push r12
    call parse_unario
.ciclo:
    call tok_tipo
    cmp rax, TOK_POR
    je .op
    cmp rax, TOK_DIV
    je .op
    cmp rax, TOK_MOD
    je .op
    pop r12
    pop rbx
    ret
.op:
    mov rbx, rax
    call tok_avanzar
    mov r12, [rel expr_tipo]
    cmp r12, TIPO_REAL
    je .push_real
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    jmp .eval_der
.push_real:
    lea rdi, [rel s_push_xmm0]
    call emitir_cstr
.eval_der:
    call parse_unario
    cmp r12, TIPO_REAL
    je .op_real
    cmp qword [rel expr_tipo], TIPO_REAL
    je .op_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    cmp rbx, TOK_POR
    je .mul
    cmp rbx, TOK_DIV
    je .div
    lea rdi, [rel s_imod_op]
    jmp .em
.mul:
    lea rdi, [rel s_imul_op]
    jmp .em
.div:
    lea rdi, [rel s_idiv_op]
.em:
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    jmp .ciclo
.op_real:
    cmp qword [rel expr_tipo], TIPO_REAL
    je .der_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.der_ok:
    cmp r12, TIPO_REAL
    je .izq_real
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
    lea rdi, [rel s_cvtsi2sd_1]
    call emitir_cstr
    jmp .emit_r
.izq_real:
    lea rdi, [rel s_pop_xmm1]
    call emitir_cstr
.emit_r:
    cmp rbx, TOK_POR
    je .rmul
    lea rdi, [rel s_divsd_op]
    jmp .em_r
.rmul:
    lea rdi, [rel s_mulsd_op]
.em_r:
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_REAL
    jmp .ciclo

parse_unario:
    call tok_tipo
    cmp rax, TOK_MENOS
    je .u_neg
    cmp rax, TOK_NOT_LOG
    je .u_not
    cmp rax, TOK_NOT_BIT
    je .u_bit
    jmp parse_primario
.u_neg:
    call tok_avanzar
    call parse_unario
    cmp qword [rel expr_tipo], TIPO_REAL
    je .u_neg_r
    lea rdi, [rel s_neg_rax]
    jmp emitir_cstr
.u_neg_r:
    lea rdi, [rel s_neg_xmm0]
    jmp emitir_cstr
.u_not:
    call tok_avanzar
    call parse_unario
    lea rdi, [rel s_not_log]
    jmp emitir_cstr
.u_bit:
    call tok_avanzar
    call parse_unario
    lea rdi, [rel s_not_bit]
    jmp emitir_cstr

parse_primario:
    call tok_tipo
    cmp rax, TOK_ENT
    je .p_ent
    cmp rax, TOK_CARAC
    je .p_ent
    cmp rax, TOK_REAL
    je .p_real
    cmp rax, KW_REAL64
    je .p_cast_real
    cmp rax, KW_ENT64
    je .p_cast_ent
    cmp rax, KW_CARAC
    je .p_cast_carac
    cmp rax, KW_DIR
    je .p_dir
    cmp rax, KW_VERDADERO
    je .p_true
    cmp rax, KW_FALSO
    je .p_false
    cmp rax, KW_NULO
    je .p_false
    cmp rax, TOK_TEXTO
    je .p_texto
    cmp rax, TOK_PAR_IZQ
    je .p_paren
    cmp rax, TOK_IDENT
    je .p_ident
    jmp error_sintaxis

.p_real:
    mov rsi, e_sin_reales
    call err_actual
    call tok_ptr
    mov rdi, rax
    call tok_len
    mov rsi, rax
    call registrar_flotante
    push rax
    lea rdi, [rel s_movsd_flt]
    call emitir_cstr
    pop rdi
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_REAL
    jmp tok_avanzar

.p_cast_real:
    mov rsi, e_sin_reales
    call err_actual
    call tok_avanzar
    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    call parse_expr
    mov rdi, TOK_PAR_DER
    call esperar_tok
    cmp qword [rel expr_tipo], TIPO_REAL
    je .cr_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.cr_ok:
    mov qword [rel expr_tipo], TIPO_REAL
    ret

.p_cast_ent:
    call tok_avanzar
    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    call parse_expr
    mov rdi, TOK_PAR_DER
    call esperar_tok
    cmp qword [rel expr_tipo], TIPO_ENT
    je .ce_ok
    lea rdi, [rel s_cvttsd2si]
    call emitir_cstr
.ce_ok:
    mov qword [rel expr_tipo], TIPO_ENT
    ret

.p_cast_carac:
    call tok_avanzar
    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    call parse_expr
    mov rdi, TOK_PAR_DER
    call esperar_tok
    lea rdi, [rel s_and_ff]
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    ret

.p_dir:
    call tok_avanzar
    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    call tok_tipo
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov rdi, rax
    call tok_len
    mov rsi, rax
    call buscar_local
    cmp rax, -1
    je .p_dir_glob
    push rax
    call tok_avanzar
    mov rdi, TOK_PAR_DER
    call esperar_tok
    lea rdi, [rel s_lea_loc_rax]
    call emitir_cstr
    pop rdi
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    ret

.p_dir_glob:
    call tok_ptr
    push rax
    call tok_len
    push rax
    mov rsi, rax
    mov rdi, [rsp + 8]
    call buscar_global
    cmp rax, -1
    je .p_err
    call tok_avanzar
    mov rdi, TOK_PAR_DER
    call esperar_tok
    lea rdi, [rel s_lea_glob_rax]
    call emitir_cstr
    pop rsi
    pop rdi
    call emitir_texto
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    ret

.p_ent:
    mov qword [rel expr_tipo], TIPO_ENT
    lea rdi, [rel s_mov_rax]
    call emitir_cstr
    call tok_ptr
    mov rdi, rax
    call emitir_ent
    call emitir_nl
    jmp tok_avanzar

.p_true:
    mov qword [rel expr_tipo], TIPO_ENT
    lea rdi, [rel s_mov_rax]
    call emitir_cstr
    mov rdi, 1
    call emitir_ent
    call emitir_nl
    jmp tok_avanzar

.p_false:
    mov qword [rel expr_tipo], TIPO_ENT
    lea rdi, [rel s_xor_rax]
    call emitir_cstr
    jmp tok_avanzar

.p_texto:
    mov qword [rel expr_tipo], TIPO_ENT
    call tok_ptr
    mov rdi, rax
    call tok_len
    mov rsi, rax
    call registrar_cadena       ; id en rax
    push rax
    lea rdi, [rel s_lea_str]
    call emitir_cstr
    pop rdi
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    jmp emitir_cstr_y_avanzar

.p_paren:
    call tok_avanzar
    call parse_expr
    mov rdi, TOK_PAR_DER
    jmp esperar_tok

.p_ident:
    push rbx
    push r12
    push r13
    push r14
    push r15
    call tok_ptr
    mov rbx, rax
    call tok_len
    mov r12, rax
    call tok_avanzar

    call tok_tipo
    cmp rax, TOK_PUNTO
    je .p_modulo_llamada
    cmp rax, TOK_PAR_IZQ
    je .p_llamada_func
    cmp rax, TOK_COR_IZQ
    je .p_indexado

    ; Variable local o global
    mov rdi, rbx
    mov rsi, r12
    call buscar_local
    cmp rax, -1
    je .p_glob
    push rax
    mov rdi, rbx
    mov rsi, r12
    call buscar_local_tipo
    mov [rel expr_tipo], rax
    cmp rax, TIPO_REAL
    je .p_loc_real
    lea rdi, [rel s_mov_loc_a]
    jmp .p_loc_em
.p_loc_real:
    lea rdi, [rel s_movsd_loc_a]
.p_loc_em:
    call emitir_cstr
    pop rdi
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.p_indexado:
    call tok_avanzar            ; '['
    call parse_expr             ; indice en rax
    mov rdi, TOK_COR_DER
    call esperar_tok

    mov rdi, rbx
    mov rsi, r12
    call buscar_local_idx
    cmp rax, -1
    je .idx_glob
    mov r13, rax                ; idx local

    ; Escalar rax por elem_tam (1 u 8)
    lea rcx, [rel tabla_loc_elem]
    cmp qword [rcx + r13*8], 1
    je .idx_e1
    lea rdi, [rel s_shl_rax_3]
    call emitir_cstr
.idx_e1:
    ; Direccion base en rcx
    lea rcx, [rel tabla_loc_off]
    mov r14, [rcx + r13*8]
    lea rcx, [rel tabla_loc_es_arr]
    cmp qword [rcx + r13*8], 1
    je .idx_arr
    lea rdi, [rel s_mov_loc_rcx]
    jmp .idx_base
.idx_arr:
    lea rdi, [rel s_lea_loc_rcx]
.idx_base:
    call emitir_cstr
    mov rdi, r14
    call emitir_ent
    lea rdi, [rel s_cor_nl]
    call emitir_cstr

    lea rdi, [rel s_add_rcx_rax]
    call emitir_cstr
    lea rcx, [rel tabla_loc_elem]
    cmp qword [rcx + r13*8], 1
    je .idx_load1
    lea rdi, [rel s_load_q_rcx]
    jmp .idx_fin
.idx_load1:
    lea rdi, [rel s_load_b_rcx]
.idx_fin:
    call emitir_cstr
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.idx_glob:
    mov rdi, rbx
    mov rsi, r12
    call buscar_global
    cmp rax, -1
    je .p_err
    mov r13, rax
    lea rcx, [rel tabla_glob_elem]
    cmp qword [rcx + r13*8], 1
    je .ig_e1
    lea rdi, [rel s_shl_rax_3]
    call emitir_cstr
.ig_e1:
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call emitir_base_glob_rcx
    lea rdi, [rel s_add_rcx_rax]
    call emitir_cstr
    lea rcx, [rel tabla_glob_elem]
    cmp qword [rcx + r13*8], 1
    je .ig_l1
    lea rdi, [rel s_load_q_rcx]
    jmp .idx_fin
.ig_l1:
    lea rdi, [rel s_load_b_rcx]
    jmp .idx_fin

.p_glob:
    mov qword [rel expr_tipo], TIPO_ENT
    mov rdi, rbx
    mov rsi, r12
    call buscar_global
    cmp rax, -1
    je .p_err
    lea rdi, [rel s_mov_glob_a]
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.p_err:
    mov rsi, e_no_decl
    mov rdx, rbx
    mov rcx, r12
    call err_previo

.p_modulo_llamada:
    ; modulo.funcion(arg) -> por ahora soporta consola.escribir y consola.escribir_ent
    call tok_avanzar            ; '.'
    call tok_tipo
    cmp rax, TOK_IDENT
    jne error_sintaxis
    call tok_ptr
    mov r13, rax
    call tok_len
    mov r14, rax
    call tok_avanzar

    mov rdi, TOK_PAR_IZQ
    call esperar_tok
    call validar_llamada_modulo
    call tok_tipo
    cmp rax, TOK_PAR_DER
    je .mod_0_args
    call parse_expr             ; 1er arg en rax
    call tok_tipo
    cmp rax, TOK_COMA
    je .mod_2_args
    mov rdi, TOK_PAR_DER
    call esperar_tok

    ; Verificar 1-arg funciones
    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_escribir]
    call util_mem_igual
    test rax, rax
    jnz .llamar_esc

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_esc_ent]
    call util_mem_igual
    test rax, rax
    jnz .llamar_esc_ent

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_esc_real]
    call util_mem_igual
    test rax, rax
    jnz .llamar_esc_real

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_cualarg]
    call util_mem_igual
    test rax, rax
    jnz .llamar_cualarg

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_terminalo]
    call util_mem_igual
    test rax, rax
    jnz .llamar_terminalo

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_leelo]
    call util_mem_igual
    test rax, rax
    jnz .llamar_leelo

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_dormir]
    call util_mem_igual
    test rax, rax
    jnz .llamar_dormir

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_quees]
    call util_mem_igual
    test rax, rax
    jnz .llamar_quees
    jmp error_sintaxis

.mod_2_args:
    call tok_avanzar            ; ','
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    call parse_expr             ; 2do arg en rax
    mov rdi, TOK_PAR_DER
    call esperar_tok

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_escribelo]
    call util_mem_igual
    test rax, rax
    jnz .llamar_escribelo
    jmp error_sintaxis

.llamar_escribelo:
    mov qword [rel usa_arch_esc], 1
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .ew_args
    lea rdi, [rel s_mov_rsi_rax]
    call emitir_cstr
    lea rdi, [rel s_pop_rdi]
    call emitir_cstr
    jmp .ew_call
.ew_args:
    lea rdi, [rel s_mov_rdx_rax]
    call emitir_cstr
    lea rdi, [rel s_pop_rcx]
    call emitir_cstr
.ew_call:
    call .shadow_pre
    lea rdi, [rel s_call_arch_es]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_cualarg:
    mov qword [rel usa_sis_args], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_sis_ca]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_terminalo:
    mov qword [rel usa_sis_term], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_sis_tm]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_leelo:
    mov qword [rel usa_arch_leelo], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_arch_le]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_quees:
    mov qword [rel usa_quees], 1
    mov qword [rel usa_sis_args], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_quees]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_dormir:
    mov qword [rel usa_dormir], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_dormir]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.mod_0_args:
    call tok_avanzar            ; ')'

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_queargs]
    call util_mem_igual
    test rax, rax
    jnz .llamar_queargs

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_leer_ent]
    call util_mem_igual
    test rax, rax
    jnz .llamar_leer_ent

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_leer_lin]
    call util_mem_igual
    test rax, rax
    jnz .llamar_leer_lin

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_leer_car]
    call util_mem_igual
    test rax, rax
    jnz .llamar_leer_car

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_leer_real]
    call util_mem_igual
    test rax, rax
    jnz .llamar_leer_real

    mov rdi, r13
    mov rsi, r14
    lea rdx, [rel str_tecla]
    call util_mem_igual
    test rax, rax
    jnz .llamar_tecla
    jmp error_sintaxis

.llamar_tecla:
    mov qword [rel usa_tecla], 1
    call .shadow_pre
    lea rdi, [rel s_call_tecla]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_queargs:
    mov qword [rel usa_sis_args], 1
    call .shadow_pre
    lea rdi, [rel s_call_sis_qa]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_leer_real:
    mov rsi, e_sin_reales
    call err_actual
    mov qword [rel usa_leer_real], 1
    call .shadow_pre
    lea rdi, [rel s_call_rt_lral]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_REAL
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_esc_real:
    mov rsi, e_sin_reales
    call err_actual
    mov qword [rel usa_escribir_real], 1
    cmp qword [rel expr_tipo], TIPO_REAL
    je .er_ok
    lea rdi, [rel s_cvtsi2sd_0]
    call emitir_cstr
.er_ok:
    call .shadow_pre
    lea rdi, [rel s_call_rt_eral]
    call emitir_cstr
    call .shadow_post
    mov qword [rel expr_tipo], TIPO_ENT
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_leer_ent:
    mov qword [rel usa_leer_ent], 1
    call .shadow_pre
    lea rdi, [rel s_call_rt_lent]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_leer_lin:
    mov qword [rel usa_leer_linea], 1
    call .shadow_pre
    lea rdi, [rel s_call_rt_llin]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_leer_car:
    mov qword [rel usa_leer_carac], 1
    call .shadow_pre
    lea rdi, [rel s_call_rt_lcar]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_esc:
    mov qword [rel usa_escribir], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_rt_esc]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.llamar_esc_ent:
    mov qword [rel usa_escribir_ent], 1
    call .poner_arg0
    call .shadow_pre
    lea rdi, [rel s_call_rt_ent]
    call emitir_cstr
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.poner_arg0:
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .pa_w
    lea rdi, [rel s_mov_rdi_rax]
    jmp emitir_cstr
.pa_w:
    lea rdi, [rel s_mov_rcx_rax]
    jmp emitir_cstr

.shadow_pre:
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .sp_ret
    lea rdi, [rel s_sub_rsp_32]
    jmp emitir_cstr
.sp_ret:
    ret

.shadow_post:
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .sp_ret
    lea rdi, [rel s_add_rsp_32]
    jmp emitir_cstr

.p_llamada_func:
    ; Llamada a funcion(arg0, arg1, ...)
    call tok_avanzar            ; '('
    call validar_llamada_funcion
    xor r15, r15                ; contador args
.ciclo_args:
    call tok_tipo
    cmp rax, TOK_PAR_DER
    je .fin_args
    call parse_expr
    lea rdi, [rel s_push_rax]
    call emitir_cstr
    inc r15
    call tok_tipo
    cmp rax, TOK_COMA
    jne .ciclo_args
    call tok_avanzar
    jmp .ciclo_args

.fin_args:
    call tok_avanzar            ; ')'
    ; Sacar argumentos en orden inverso hacia registros ABI
    mov r14, r15
.pop_args:
    test r14, r14
    jz .hacer_call
    dec r14
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .pop_win
    cmp r14, 0
    je .pr_rdi
    cmp r14, 1
    je .pr_rsi
    cmp r14, 2
    je .pr_rdx
    lea rdi, [rel s_pop_rcx]
    jmp .emit_pop
.pr_rdi: lea rdi, [rel s_pop_rdi]
    jmp .emit_pop
.pr_rsi: lea rdi, [rel s_pop_rsi]
    jmp .emit_pop
.pr_rdx: lea rdi, [rel s_pop_rdx]
    jmp .emit_pop

.pop_win:
    cmp r14, 0
    je .pw_rcx
    cmp r14, 1
    je .pw_rdx
    cmp r14, 2
    je .pw_r8
    lea rdi, [rel s_pop_r9]
    jmp .emit_pop
.pw_rcx: lea rdi, [rel s_pop_rcx]
    jmp .emit_pop
.pw_rdx: lea rdi, [rel s_pop_rdx]
    jmp .emit_pop
.pw_r8:  lea rdi, [rel s_pop_r8]
.emit_pop:
    call emitir_cstr
    jmp .pop_args

.hacer_call:
    call .shadow_pre
    lea rdi, [rel s_call_hu]
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    call emitir_nl
    call .shadow_post
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

emitir_cstr_y_avanzar:
    call emitir_cstr
    jmp tok_avanzar

; emitir_base_glob_rcx(ptr: rdi, len: rsi, idx: rdx)
emitir_base_glob_rcx:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    lea rcx, [rel tabla_glob_es_arr]
    cmp qword [rcx + rdx*8], 1
    je .arr
    lea rdi, [rel s_mov_glob_rcx]
    jmp .em
.arr:
    lea rdi, [rel s_lea_glob_rcx]
.em:
    call emitir_cstr
    mov rdi, rbx
    mov rsi, r12
    call emitir_texto
    lea rdi, [rel s_cor_nl]
    call emitir_cstr
    pop r12
    pop rbx
    ret
