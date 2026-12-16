; ============================================================================
; Tablas de simbolos, cadenas, globales, funciones y locales
; ============================================================================

section .bss
    destino_actual: resq 1
    cont_etiquetas: resq 1
    usa_escribir:   resq 1
    usa_escribir_ent: resq 1
    usa_leer_linea: resq 1
    usa_leer_ent:   resq 1
    usa_leer_carac: resq 1
    usa_tecla:      resq 1
    usa_dormir:     resq 1
    usa_quees:      resq 1
    usa_escribir_real: resq 1
    usa_leer_real:  resq 1
    usa_sis_args:   resq 1
    usa_sis_term:   resq 1
    usa_arch_leelo: resq 1
    usa_arch_esc:   resq 1
    expr_tipo:      resq 1

    ; Pool de cadenas literales
    pool_cadenas:   resb MAX_POOL_CAD
    pos_pool_cad:   resq 1
    tabla_cad_off:  resq MAX_CADENAS
    tabla_cad_len:  resq MAX_CADENAS
    num_cadenas:    resq 1

    ; Pool de literales real64 (puntero + longitud en buf_fuente)
    tabla_flt_ptr:  resq MAX_CADENAS
    tabla_flt_len:  resq MAX_CADENAS
    num_flotantes:  resq 1

    ; Globales (nombre 64B, valor inicial 8B, tipo 8B, es_arr 8B, bytes 8B, elem 8B)
    tabla_glob_nom:    resb MAX_GLOBALES * 64
    tabla_glob_val:    resq MAX_GLOBALES
    tabla_glob_tipo:   resq MAX_GLOBALES
    tabla_glob_es_arr: resq MAX_GLOBALES
    tabla_glob_bytes:  resq MAX_GLOBALES
    tabla_glob_elem:   resq MAX_GLOBALES
    num_globales:      resq 1

    ; Funciones (nombre 64B, num_params 8B, tipo_ret 8B)
    tabla_func_nom: resb MAX_FUNCIONES * 64
    tabla_func_par: resq MAX_FUNCIONES
    tabla_func_ret: resq MAX_FUNCIONES
    num_funciones:  resq 1

    ; Locales de la funcion actual (nombre 64B, offset_rbp 8B, tipo 8B, es_arr 8B, elem_tam 8B)
    tabla_loc_nom:    resb MAX_LOCALES * 64
    tabla_loc_off:    resq MAX_LOCALES
    tabla_loc_tipo:   resq MAX_LOCALES
    tabla_loc_es_arr: resq MAX_LOCALES
    tabla_loc_elem:   resq MAX_LOCALES
    num_locales:      resq 1
    tam_pila_func:    resq 1

    ; Pila de bucles para romper / continuar
    pila_bucle_ini: resq MAX_BUCLES
    pila_bucle_fin: resq MAX_BUCLES
    prof_bucles:    resq 1

section .text

tablas_reiniciar:
    mov qword [rel cont_etiquetas], 1
    mov qword [rel usa_escribir], 0
    mov qword [rel usa_escribir_ent], 0
    mov qword [rel usa_leer_linea], 0
    mov qword [rel usa_leer_ent], 0
    mov qword [rel usa_leer_carac], 0
    mov qword [rel usa_tecla], 0
    mov qword [rel usa_dormir], 0
    mov qword [rel usa_quees], 0
    mov qword [rel usa_escribir_real], 0
    mov qword [rel usa_leer_real], 0
    mov qword [rel usa_sis_args], 0
    mov qword [rel usa_sis_term], 0
    mov qword [rel usa_arch_leelo], 0
    mov qword [rel usa_arch_esc], 0
    mov qword [rel expr_tipo], TIPO_ENT
    mov qword [rel pos_pool_cad], 0
    mov qword [rel num_cadenas], 0
    mov qword [rel num_flotantes], 0
    mov qword [rel num_globales], 0
    mov qword [rel num_funciones], 0
    mov qword [rel num_locales], 0
    mov qword [rel tam_pila_func], 0
    mov qword [rel prof_bucles], 0
    ret

nueva_etiqueta:
    mov rax, [rel cont_etiquetas]
    inc qword [rel cont_etiquetas]
    ret

; copiar_nombre(dst_64b: rdi, src: rsi, len: rdx)
copiar_nombre:
    xor rcx, rcx
    cmp rdx, 63
    jle .ciclo
    mov rdx, 63
.ciclo:
    cmp rcx, rdx
    jge .fin
    mov al, [rsi + rcx]
    mov [rdi + rcx], al
    inc rcx
    jmp .ciclo
.fin:
    mov byte [rdi + rcx], 0
    ret

; registrar_cadena(ptr_raw: rdi, len_raw: rsi) -> id en rax
; Procesa escapes \n, \t, \\, \", \0
registrar_cadena:
    push rbx
    push r12
    push r13
    push r14

    mov r12, rdi                ; ptr_raw
    mov r13, rsi                ; len_raw
    mov r14, [rel pos_pool_cad] ; offset inicio en pool
    mov rbx, r14                ; cursor escritura

    xor rcx, rcx
.ciclo:
    cmp rcx, r13
    jge .cerrar
    cmp rbx, MAX_POOL_CAD - 2
    jge .cerrar
    mov al, [r12 + rcx]
    cmp al, '\'
    jne .normal
    inc rcx
    cmp rcx, r13
    jge .cerrar
    mov al, [r12 + rcx]
    cmp al, 'n'
    je .esc_n
    cmp al, 't'
    je .esc_t
    cmp al, '0'
    je .esc_0
    jmp .normal
.esc_n:
    mov al, 10
    jmp .normal
.esc_t:
    mov al, 9
    jmp .normal
.esc_0:
    xor al, al
.normal:
    lea rdx, [rel pool_cadenas]
    mov [rdx + rbx], al
    inc rbx
    inc rcx
    jmp .ciclo

.cerrar:
    lea rdx, [rel pool_cadenas]
    mov byte [rdx + rbx], 0
    mov [rel pos_pool_cad], rbx
    inc qword [rel pos_pool_cad]

    mov rax, [rel num_cadenas]
    lea rcx, [rel tabla_cad_off]
    mov [rcx + rax*8], r14
    sub rbx, r14
    lea rcx, [rel tabla_cad_len]
    mov [rcx + rax*8], rbx
    inc qword [rel num_cadenas]

    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; registrar_flotante(ptr: rdi, len: rsi) -> id en rax
registrar_flotante:
    mov rax, [rel num_flotantes]
    cmp rax, MAX_CADENAS
    jge .fin
    lea rcx, [rel tabla_flt_ptr]
    mov [rcx + rax*8], rdi
    lea rcx, [rel tabla_flt_len]
    mov [rcx + rax*8], rsi
    inc qword [rel num_flotantes]
.fin:
    ret

; agregar_global(ptr: rdi, len: rsi, val: rdx) -> tipo por defecto TIPO_ENT
agregar_global:
agregar_global:
    push rbx
    mov rbx, [rel num_globales]
    cmp rbx, MAX_GLOBALES
    jge .fin
    mov rax, rbx
    shl rax, 6                  ; * 64
    lea rcx, [rel tabla_glob_nom]
    add rcx, rax
    push rdx
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rcx
    call copiar_nombre
    pop rdx
    lea rcx, [rel tabla_glob_val]
    mov [rcx + rbx*8], rdx
    lea rcx, [rel tabla_glob_tipo]
    mov qword [rcx + rbx*8], TIPO_ENT
    lea rcx, [rel tabla_glob_es_arr]
    mov qword [rcx + rbx*8], 0
    lea rcx, [rel tabla_glob_bytes]
    mov qword [rcx + rbx*8], 8
    lea rcx, [rel tabla_glob_elem]
    mov qword [rcx + rbx*8], 8
    inc qword [rel num_globales]
.fin:
    pop rbx
    ret

; agregar_global_arr(ptr: rdi, len: rsi, bytes: rdx, elem: rcx)
agregar_global_arr:
    push rbx
    push r12
    push r13
    mov r12, rdx
    mov r13, rcx
    mov rbx, [rel num_globales]
    cmp rbx, MAX_GLOBALES
    jge .fin_ga
    mov rax, rbx
    shl rax, 6
    lea rcx, [rel tabla_glob_nom]
    add rcx, rax
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rcx
    call copiar_nombre
    lea rcx, [rel tabla_glob_val]
    mov qword [rcx + rbx*8], 0
    lea rcx, [rel tabla_glob_tipo]
    mov qword [rcx + rbx*8], TIPO_ENT
    lea rcx, [rel tabla_glob_es_arr]
    mov qword [rcx + rbx*8], 1
    lea rcx, [rel tabla_glob_bytes]
    mov [rcx + rbx*8], r12
    lea rcx, [rel tabla_glob_elem]
    mov [rcx + rbx*8], r13
    inc qword [rel num_globales]
.fin_ga:
    pop r13
    pop r12
    pop rbx
    ret

; set_global_tipo(idx: rdi, tipo: rsi)
set_global_tipo:
    lea rcx, [rel tabla_glob_tipo]
    mov [rcx + rdi*8], rsi
    ret

; get_global_tipo(idx: rdi) -> tipo en rax
get_global_tipo:
    lea rcx, [rel tabla_glob_tipo]
    mov rax, [rcx + rdi*8]
    ret

; buscar_global(ptr: rdi, len: rsi) -> indice o -1
buscar_global:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    xor rbx, rbx
.ciclo:
    cmp rbx, [rel num_globales]
    jge .no
    mov rax, rbx
    shl rax, 6
    lea rdx, [rel tabla_glob_nom]
    add rdx, rax
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    inc rbx
    jmp .ciclo
.si:
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret

; agregar_funcion(ptr: rdi, len: rsi, num_params: rdx)
agregar_funcion:
    push rbx
    mov rbx, [rel num_funciones]
    cmp rbx, MAX_FUNCIONES
    jge .fin
    mov rax, rbx
    shl rax, 6
    lea rcx, [rel tabla_func_nom]
    add rcx, rax
    push rdx
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rcx
    call copiar_nombre
    pop rdx
    lea rcx, [rel tabla_func_par]
    mov [rcx + rbx*8], rdx
    lea rcx, [rel tabla_func_ret]
    mov qword [rcx + rbx*8], TIPO_ENT
    inc qword [rel num_funciones]
.fin:
    pop rbx
    ret

; set_func_ret(idx: rdi, tipo: rsi)
set_func_ret:
    lea rcx, [rel tabla_func_ret]
    mov [rcx + rdi*8], rsi
    ret

; get_func_ret(idx: rdi) -> tipo en rax
get_func_ret:
    lea rcx, [rel tabla_func_ret]
    mov rax, [rcx + rdi*8]
    ret

; buscar_funcion(ptr: rdi, len: rsi) -> indice o -1
buscar_funcion:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    xor rbx, rbx
.ciclo:
    cmp rbx, [rel num_funciones]
    jge .no
    mov rax, rbx
    shl rax, 6
    lea rdx, [rel tabla_func_nom]
    add rdx, rax
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    inc rbx
    jmp .ciclo
.si:
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret

; locales_reiniciar()
locales_reiniciar:
    mov qword [rel num_locales], 0
    mov qword [rel tam_pila_func], 0
    ret

; agregar_local(ptr: rdi, len: rsi) -> offset positivo desde rbp (8, 16, 24...)
agregar_local:
    push rbx
    mov rbx, [rel num_locales]
    cmp rbx, MAX_LOCALES
    jge .err
    mov rax, rbx
    shl rax, 6
    lea rcx, [rel tabla_loc_nom]
    add rcx, rax
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rcx
    call copiar_nombre

    mov rax, [rel tam_pila_func]
    add rax, 8
    mov [rel tam_pila_func], rax
    lea rcx, [rel tabla_loc_off]
    mov [rcx + rbx*8], rax
    lea rcx, [rel tabla_loc_tipo]
    mov qword [rcx + rbx*8], TIPO_ENT
    lea rcx, [rel tabla_loc_es_arr]
    mov qword [rcx + rbx*8], 0
    lea rcx, [rel tabla_loc_elem]
    mov qword [rcx + rbx*8], 8
    inc qword [rel num_locales]
    pop rbx
    ret
.err:
    mov rax, 8
    pop rbx
    ret

; agregar_local_tam(ptr: rdi, len: rsi, bytes: rdx, es_arr: rcx, elem_tam: r8) -> offset positivo desde rbp
agregar_local_tam:
    push rbx
    push r12
    push r13
    mov r12, rcx                ; es_arr
    mov r13, r8                 ; elem_tam
    mov rbx, [rel num_locales]
    cmp rbx, MAX_LOCALES
    jge .err_t
    push rdx
    mov rax, rbx
    shl rax, 6
    lea rcx, [rel tabla_loc_nom]
    add rcx, rax
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rcx
    call copiar_nombre
    pop rdx

    ; Alinear bytes a multiplo de 8 (minimo 8)
    add rdx, 7
    and rdx, -8
    cmp rdx, 8
    jge .ok_b
    mov rdx, 8
.ok_b:
    mov rax, [rel tam_pila_func]
    add rax, rdx
    mov [rel tam_pila_func], rax
    lea rcx, [rel tabla_loc_off]
    mov [rcx + rbx*8], rax
    lea rcx, [rel tabla_loc_tipo]
    mov qword [rcx + rbx*8], TIPO_ENT
    lea rcx, [rel tabla_loc_es_arr]
    mov [rcx + rbx*8], r12
    lea rcx, [rel tabla_loc_elem]
    mov [rcx + rbx*8], r13
    inc qword [rel num_locales]
    pop r13
    pop r12
    pop rbx
    ret
.err_t:
    mov rax, 8
    pop r13
    pop r12
    pop rbx
    ret

; set_local_meta_ultimo(es_arr: rdi, elem_tam: rsi)
set_local_meta_ultimo:
    mov rax, [rel num_locales]
    test rax, rax
    jz .fin
    dec rax
    lea rcx, [rel tabla_loc_es_arr]
    mov [rcx + rax*8], rdi
    lea rcx, [rel tabla_loc_elem]
    mov [rcx + rax*8], rsi
.fin:
    ret

; buscar_local_idx(ptr: rdi, len: rsi) -> indice o -1
buscar_local_idx:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    mov rbx, [rel num_locales]
.ciclo:
    test rbx, rbx
    jz .no
    dec rbx
    mov rax, rbx
    shl rax, 6
    lea rdx, [rel tabla_loc_nom]
    add rdx, rax
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    jmp .ciclo
.si:
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret

; set_local_tipo_ultimo(tipo: rdi)
set_local_tipo_ultimo:
    mov rax, [rel num_locales]
    test rax, rax
    jz .fin
    dec rax
    lea rcx, [rel tabla_loc_tipo]
    mov [rcx + rax*8], rdi
.fin:
    ret

; buscar_local_tipo(ptr: rdi, len: rsi) -> tipo en rax (o TIPO_ENT)
buscar_local_tipo:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    mov rbx, [rel num_locales]
.ciclo:
    test rbx, rbx
    jz .no
    dec rbx
    mov rax, rbx
    shl rax, 6
    lea rdx, [rel tabla_loc_nom]
    add rdx, rax
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    jmp .ciclo
.si:
    lea rcx, [rel tabla_loc_tipo]
    mov rax, [rcx + rbx*8]
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, TIPO_ENT
    pop r13
    pop r12
    pop rbx
    ret

; buscar_local(ptr: rdi, len: rsi) -> offset positivo desde rbp o -1
buscar_local:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13, rsi
    mov rbx, [rel num_locales]
.ciclo:
    test rbx, rbx
    jz .no
    dec rbx
    mov rax, rbx
    shl rax, 6
    lea rdx, [rel tabla_loc_nom]
    add rdx, rax
    mov rdi, r12
    mov rsi, r13
    call util_mem_igual
    test rax, rax
    jnz .si
    jmp .ciclo
.si:
    lea rcx, [rel tabla_loc_off]
    mov rax, [rcx + rbx*8]
    pop r13
    pop r12
    pop rbx
    ret
.no:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret
