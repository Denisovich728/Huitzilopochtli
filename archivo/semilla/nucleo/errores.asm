; ============================================================================
; Errores de compilacion (archivo:linea) y validaciones antes de emitir
; ============================================================================

section .rodata
    e_dos:        db ":", 0
    e_error:      db ": error: ", 0
    e_comi:       db " '", 0
    e_comf:       db "'", 0
    e_nl:         db 10, 0
    e_sintaxis:   db "error de sintaxis", 0
    e_falta_pc:   db "falta ';'", 0
    e_falta_dp:   db "falta ':'", 0
    e_falta_par:  db "falta ')'", 0
    e_falta_cor:  db "falta ']'", 0
    e_falta_blq:  db "se esperaba un bloque con sangria", 0
    e_no_decl:    db "identificador no declarado", 0
    e_tipo:       db "tipo no reconocido", 0
    e_romper:     db "'romper' fuera de un ciclo", 0
    e_continuar:  db "'continuar' fuera de un ciclo", 0
    e_modulo:     db "modulo desconocido", 0
    e_fun_mod:    db "funcion desconocida", 0
    e_sin_codice: db "falta declarar codice<tenoch...> para usar", 0
    e_nargs:      db "numero de argumentos incorrecto en", 0
    e_fun:        db "funcion no declarada", 0
    e_fun_dup:    db "funcion declarada dos veces", 0
    e_max_par:    db "maximo 4 parametros en", 0
    e_max_fun:    db "demasiadas funciones", 0
    e_externa:    db "las funciones externas aun no estan implementadas", 0
    e_principal:  db "falta la funcion 'principal'", 0
    e_sin_reales: db "la semilla no compila real64; usa ./xochi (Xochiquetzal)", 0
    str_tenoch:    db "tenoch", 0
    str_principal: db "principal", 0
    t_mod_consola: db "consola", 0
    t_mod_sistema: db "sistema", 0
    t_mod_archivo: db "archivo", 0
    t_mod_memoria: db "memoria", 0
    t_mod_mate: db "mate", 0
    t_mod_texto: db "texto", 0
    t_fun_0: db "escribir", 0
    t_fun_1: db "escribir_ent", 0
    t_fun_2: db "escribir_real", 0
    t_fun_3: db "leer_ent", 0
    t_fun_4: db "leer_real", 0
    t_fun_5: db "leer_linea", 0
    t_fun_6: db "leer_carac", 0
    t_fun_7: db "tecla_sin_espera", 0
    t_fun_8: db "queargumentos", 0
    t_fun_9: db "cualargumento", 0
    t_fun_10: db "terminalo", 0
    t_fun_11: db "quees", 0
    t_fun_12: db "dormir_ms", 0
    t_fun_13: db "leelo", 0
    t_fun_14: db "escribelo", 0
    align 8
    tabla_modulos:
        dq t_mod_consola
        dq t_mod_sistema
        dq t_mod_archivo
        dq t_mod_memoria
        dq t_mod_mate
        dq t_mod_texto
        dq 0
    tabla_funciones_mod:
        dq 0, t_fun_0, 1
        dq 0, t_fun_1, 1
        dq 0, t_fun_2, 1
        dq 0, t_fun_3, 0
        dq 0, t_fun_4, 0
        dq 0, t_fun_5, 0
        dq 0, t_fun_6, 0
        dq 0, t_fun_7, 0
        dq 1, t_fun_8, 0
        dq 1, t_fun_9, 1
        dq 1, t_fun_10, 1
        dq 1, t_fun_11, 1
        dq 1, t_fun_12, 1
        dq 2, t_fun_13, 1
        dq 2, t_fun_14, 2
        dq -1, 0, 0

section .bss
    tok_pos:          resq MAX_TOKENS
    ruta_entrada_ptr: resq 1
    e_num_buf:        resb 32
    e_nom_buf:        resb 128
    codices:          resq 1
    pre_ptr:          resq MAX_FUNCIONES
    pre_len:          resq MAX_FUNCIONES
    pre_np:           resq MAX_FUNCIONES
    num_pre:          resq 1

section .text

; err_en_pos(pos: rdi, msg: rsi, nombre: rdx o 0, len: rcx) -> no retorna
err_en_pos:
    mov r12, rsi
    mov r13, rdx
    mov r14, rcx
    and rsp, -16
    ; linea = 1 + saltos de linea antes de pos
    mov r15, 1
    lea rsi, [rel buf_fuente]
.cuenta:
    cmp rsi, rdi
    jae .lista
    cmp byte [rsi], 10
    jne .sig
    inc r15
.sig:
    inc rsi
    jmp .cuenta
.lista:
    mov rdi, [rel ruta_entrada_ptr]
    call so_escribir_err
    lea rdi, [rel e_dos]
    call so_escribir_err
    lea rbx, [rel e_num_buf + 31]
    mov byte [rbx], 0
    mov rax, r15
    mov rcx, 10
.dig:
    xor rdx, rdx
    div rcx
    add dl, '0'
    dec rbx
    mov [rbx], dl
    test rax, rax
    jnz .dig
    mov rdi, rbx
    call so_escribir_err
    lea rdi, [rel e_error]
    call so_escribir_err
    mov rdi, r12
    call so_escribir_err
    test r13, r13
    jz .fin
    lea rdi, [rel e_comi]
    call so_escribir_err
    cmp r14, 120
    jbe .copiar
    mov r14, 120
.copiar:
    lea rdi, [rel e_nom_buf]
    xor rcx, rcx
.c1:
    cmp rcx, r14
    jae .c2
    mov al, [r13 + rcx]
    mov [rdi + rcx], al
    inc rcx
    jmp .c1
.c2:
    mov byte [rdi + rcx], 0
    call so_escribir_err
    lea rdi, [rel e_comf]
    call so_escribir_err
.fin:
    lea rdi, [rel e_nl]
    call so_escribir_err
    mov rdi, 1
    call so_salir

; pos_de_tok(indice: rax) -> rdi
pos_de_tok:
    mov rcx, [rel num_tokens]
    dec rcx
    cmp rax, rcx
    jle .a
    mov rax, rcx
.a:
    test rax, rax
    jns .b
    xor rax, rax
.b:
    lea rcx, [rel tok_pos]
    mov rdi, [rcx + rax*8]
    ret

; err_actual(msg: rsi): error en el token actual (muestra el nombre si es palabra)
err_actual:
    push rsi
    call tok_tipo
    xor rdx, rdx
    xor rcx, rcx
    cmp rax, TOK_IDENT
    jne .sin
    call tok_ptr
    mov rdx, rax
    push rdx
    call tok_len
    mov rcx, rax
    pop rdx
.sin:
    push rdx
    push rcx
    mov rax, [rel idx_tok]
    call pos_de_tok
    pop rcx
    pop rdx
    pop rsi
    jmp err_en_pos

; err_previo(msg: rsi, nombre: rdx o 0, len: rcx): error en la linea del token anterior
err_previo:
    push rsi
    push rdx
    push rcx
    mov rax, [rel idx_tok]
    dec rax
    call pos_de_tok
    pop rcx
    pop rdx
    pop rsi
    jmp err_en_pos

; contar_args() -> rax: argumentos desde el token actual (ya pasado '(')
contar_args:
    mov r8, [rel idx_tok]
    xor r9, r9                  ; profundidad
    xor r10, r10                ; comas
    xor r11, r11                ; hay algo
.ciclo:
    imul rax, r8, TAM_TOKEN
    lea rcx, [rel tokens]
    mov rax, [rcx + rax]
    cmp rax, TOK_EOF
    je .fin
    cmp rax, TOK_PUNTOYCOMA
    je .fin
    cmp rax, TOK_PAR_IZQ
    je .abre
    cmp rax, TOK_COR_IZQ
    je .abre
    cmp rax, TOK_COR_DER
    je .cierra
    cmp rax, TOK_PAR_DER
    je .par_der
    cmp rax, TOK_COMA
    jne .algo
    test r9, r9
    jnz .algo
    inc r10
    jmp .algo
.par_der:
    test r9, r9
    jz .fin
.cierra:
    dec r9
    jmp .algo
.abre:
    inc r9
.algo:
    mov r11, 1
    inc r8
    jmp .ciclo
.fin:
    xor rax, rax
    test r11, r11
    jz .r
    lea rax, [r10 + 1]
.r:
    ret

; buscar_pre(ptr: rdi, len: rsi) -> rax indice o -1
buscar_pre:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    xor rbx, rbx
.c:
    cmp rbx, [rel num_pre]
    jae .no
    lea rax, [rel pre_len]
    cmp r13, [rax + rbx*8]
    jne .s
    lea rax, [rel pre_ptr]
    mov rcx, [rax + rbx*8]
    xor rdx, rdx
.b:
    cmp rdx, r13
    jae .si
    mov al, [rcx + rdx]
    cmp al, [r12 + rdx]
    jne .s
    inc rdx
    jmp .b
.s:
    inc rbx
    jmp .c
.si:
    mov rax, rbx
    jmp .f
.no:
    mov rax, -1
.f:
    pop r13
    pop r12
    pop rbx
    ret

; preescanear_funciones(): registra nombre y aridad de cada funcion y exige principal
preescanear_funciones:
    push rbx
    push r12
    push r13
    mov qword [rel num_pre], 0
    mov qword [rel idx_tok], 0
.c:
    call tok_tipo
    cmp rax, TOK_EOF
    je .fin
    cmp rax, KW_EXTERNA
    jne .no_ext
    mov rsi, e_externa
    call err_actual
.no_ext:
    cmp rax, KW_FUNCION
    jne .av
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_IDENT
    je .id
    mov rsi, e_sintaxis
    call err_actual
.id:
    call tok_ptr
    mov r12, rax
    call tok_len
    mov r13, rax
    mov rdi, r12
    mov rsi, r13
    call buscar_pre
    cmp rax, -1
    je .nueva
    mov rsi, e_fun_dup
    call err_actual
.nueva:
    cmp qword [rel num_pre], MAX_FUNCIONES
    jb .cabe
    mov rsi, e_max_fun
    call err_actual
.cabe:
    xor rbx, rbx                ; parametros
.p:
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_EOF
    je .guardar
    cmp rax, TOK_PAR_DER
    je .guardar
    cmp rax, TOK_DOSPUNTOS
    jne .p
    inc rbx
    jmp .p
.guardar:
    cmp rbx, 4
    jbe .g
    mov rsi, e_max_par
    mov rdx, r12
    mov rcx, r13
    call err_previo
.g:
    mov rcx, [rel num_pre]
    lea rax, [rel pre_ptr]
    mov [rax + rcx*8], r12
    lea rax, [rel pre_len]
    mov [rax + rcx*8], r13
    lea rax, [rel pre_np]
    mov [rax + rcx*8], rbx
    inc qword [rel num_pre]
.av:
    call tok_avanzar
    jmp .c
.fin:
    mov rdi, str_principal
    mov rsi, 9
    call buscar_pre
    cmp rax, -1
    jne .ok
    mov rsi, e_principal
    xor rdx, rdx
    xor rcx, rcx
    call err_previo
.ok:
    mov qword [rel idx_tok], 0
    pop r13
    pop r12
    pop rbx
    ret

; validar_llamada_modulo(rbx/r12 = modulo, r13/r14 = funcion); token actual = tras '('
validar_llamada_modulo:
    push r15
    xor r15, r15                ; indice de modulo
.m:
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_modulos]
    mov rdx, [r11 + r15*8]
    pop r11
    test rdx, rdx
    jnz .m2
    mov rsi, e_modulo
    mov rdx, rbx
    mov rcx, r12
    call err_previo
.m2:
    mov rdi, rbx
    mov rsi, r12
    call util_mem_igual
    test rax, rax
    jnz .mod_ok
    inc r15
    jmp .m
.mod_ok:
    push rbp
    xor rbp, rbp                ; desplazamiento en tabla de funciones
.f:
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_funciones_mod]
    mov rax, [r11 + rbp]
    pop r11
    cmp rax, -1
    jne .f2
    mov rsi, e_fun_mod
    mov rdx, rbx
    lea rcx, [r13 + r14]
    sub rcx, rbx
    call err_previo
.f2:
    cmp rax, r15
    jne .fs
    mov rdi, r13
    mov rsi, r14
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_funciones_mod]
    mov rdx, [r11 + rbp + 8]
    pop r11
    call util_mem_igual
    test rax, rax
    jnz .hallada
.fs:
    add rbp, 24
    jmp .f
.hallada:
    mov rax, [rel codices]
    bt rax, r15
    jc .imp
    mov rsi, e_sin_codice
    mov rdx, rbx
    lea rcx, [r13 + r14]
    sub rcx, rbx
    call err_previo
.imp:
    call contar_args
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_funciones_mod]
    cmp rax, [r11 + rbp + 16]
    pop r11
    je .ok
    mov rsi, e_nargs
    mov rdx, rbx
    lea rcx, [r13 + r14]
    sub rcx, rbx
    call err_previo
.ok:
    pop rbp
    pop r15
    ret

; validar_llamada_funcion(rbx/r12 = nombre); token actual = tras '('
validar_llamada_funcion:
    mov rdi, rbx
    mov rsi, r12
    call buscar_pre
    cmp rax, -1
    jne .hay
    mov rsi, e_fun
    mov rdx, rbx
    mov rcx, r12
    call err_previo
.hay:
    push rax
    call contar_args
    pop rcx
    lea rdx, [rel pre_np]
    cmp rax, [rdx + rcx*8]
    je .ok
    mov rsi, e_nargs
    mov rdx, rbx
    mov rcx, r12
    call err_previo
.ok:
    ret

; parse_codice(): codice<tenoch[.modulo]>;  (token actual = 'codice')
parse_codice:
    push r12
    call tok_avanzar
    mov rdi, TOK_MENOR
    call esperar_tok
    call .palabra
    mov rdx, str_tenoch
    call util_mem_igual
    test rax, rax
    jz .malo
    call tok_avanzar
    call tok_tipo
    cmp rax, TOK_PUNTO
    je .con_mod
    or qword [rel codices], 63
    jmp .cierre
.con_mod:
    call tok_avanzar
    xor r12, r12
.m:
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_modulos]
    cmp qword [r11 + r12*8], 0
    pop r11
    je .malo
    call .palabra
    push r11                    ; Windows: indexar siempre a traves de lea
    lea r11, [rel tabla_modulos]
    mov rdx, [r11 + r12*8]
    pop r11
    call util_mem_igual
    test rax, rax
    jnz .hallado
    inc r12
    jmp .m
.hallado:
    bts qword [rel codices], r12
    call tok_avanzar
.cierre:
    mov rdi, TOK_MAYOR
    call esperar_tok
    mov rdi, TOK_PUNTOYCOMA
    call esperar_tok
    pop r12
    ret
.malo:
    mov rsi, e_modulo
    call err_actual
; devuelve el token actual como (rdi = ptr, rsi = len)
.palabra:
    call tok_ptr
    push rax
    call tok_len
    mov rsi, rax
    pop rdi
    ret
