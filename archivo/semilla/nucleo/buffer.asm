; ============================================================================
; Utilidades de cadenas y buffer de salida ASM
; ============================================================================

section .bss
    buf_salida: resb MAX_SALIDA
    pos_salida: resq 1

section .text

; util_cstr_len(cstr: rdi) -> len en rax
util_cstr_len:
    xor rax, rax
.ciclo:
    cmp byte [rdi + rax], 0
    je .fin
    inc rax
    jmp .ciclo
.fin:
    ret

; util_cstr_igual(a: rdi, b: rsi) -> 1 si igual, 0 si distinto
util_cstr_igual:
    xor rcx, rcx
.ciclo:
    mov al, [rdi + rcx]
    mov dl, [rsi + rcx]
    cmp al, dl
    jne .no
    test al, al
    jz .si
    inc rcx
    jmp .ciclo
.si:
    mov rax, 1
    ret
.no:
    xor rax, rax
    ret

; util_mem_igual(a: rdi, len_a: rsi, b_cstr: rdx) -> 1 si igual, 0 si distinto
util_mem_igual:
    xor rcx, rcx
.ciclo:
    cmp rcx, rsi
    jge .check_fin
    mov al, [rdx + rcx]
    test al, al
    jz .no
    cmp al, [rdi + rcx]
    jne .no
    inc rcx
    jmp .ciclo
.check_fin:
    cmp byte [rdx + rcx], 0
    jne .no
    mov rax, 1
    ret
.no:
    xor rax, rax
    ret

; util_mem_igual_raw(a: rdi, b: rsi, len: rdx) -> 1 si igual, 0 si distinto
util_mem_igual_raw:
    xor rcx, rcx
.ciclo:
    cmp rcx, rdx
    jge .si
    mov al, [rdi + rcx]
    cmp al, [rsi + rcx]
    jne .no
    inc rcx
    jmp .ciclo
.si:
    mov rax, 1
    ret
.no:
    xor rax, rax
    ret

; emitir_reiniciar()
emitir_reiniciar:
    mov qword [rel pos_salida], 0
    ret

; emitir_byte(c: rdi)
emitir_byte:
    mov rax, [rel pos_salida]
    cmp rax, MAX_SALIDA - 1
    jge .fin
    lea rcx, [rel buf_salida]
    mov [rcx + rax], dil
    inc rax
    mov [rel pos_salida], rax
.fin:
    ret

; emitir_nl()
emitir_nl:
    mov rdi, 10
    jmp emitir_byte

; emitir_texto(ptr: rdi, len: rsi)
emitir_texto:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    xor rcx, rcx
.ciclo:
    cmp rcx, r12
    jge .fin
    mov rax, [rel pos_salida]
    cmp rax, MAX_SALIDA - 1
    jge .fin
    lea rdx, [rel buf_salida]
    mov r8b, [rbx + rcx]
    mov [rdx + rax], r8b
    inc rax
    mov [rel pos_salida], rax
    inc rcx
    jmp .ciclo
.fin:
    pop r12
    pop rbx
    ret

; emitir_cstr(cstr: rdi)
emitir_cstr:
    push rbx
    mov rbx, rdi
    call util_cstr_len
    mov rdi, rbx
    mov rsi, rax
    call emitir_texto
    pop rbx
    ret

; emitir_ent(val: rdi)
emitir_ent:
    push rbx
    sub rsp, 32
    mov rax, rdi
    test rax, rax
    jns .positivo
    push rax
    mov rdi, '-'
    call emitir_byte
    pop rax
    neg rax
.positivo:
    lea rbx, [rsp + 31]
    mov byte [rbx], 0
    mov rcx, 10
.conv:
    xor rdx, rdx
    div rcx
    add dl, '0'
    dec rbx
    mov [rbx], dl
    test rax, rax
    jnz .conv

    mov rdi, rbx
    call emitir_cstr
    add rsp, 32
    pop rbx
    ret
