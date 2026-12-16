; ============================================================================
; Emisor de codigo ASM NASM para linux-x64 y windows-x64
; ============================================================================

section .rodata
    asm_cabecera:
        db "; Generado por semilla Huitzilopochtli", 10
        db "bits 64", 10
        db "default rel", 10, 10, 0

    asm_ext_win:
        db "extern GetStdHandle", 10
        db "extern WriteFile", 10
        db "extern ExitProcess", 10, 0

    asm_ext_win_read:
        db "extern ReadFile", 10
        db "extern GetCommandLineA", 10
        db "extern CreateFileA", 10
        db "extern CloseHandle", 10, 0

    asm_sec_text:
        db "section .text", 10, 0

    asm_entry_lin:
        db "global _start", 10
        db "_start:", 10
        db "    call hu_principal", 10, 0
    asm_entry_lin_fin:
        db "    mov rdi, rax", 10
        db "    mov rax, 60", 10
        db "    syscall", 10, 10, 0

    asm_entry_lin_args:
        db "global _start", 10
        db "_start:", 10
        db "    mov rax, [rsp]", 10
        db "    mov [rel rt_argc], rax", 10
        db "    lea rax, [rsp + 8]", 10
        db "    mov [rel rt_argv], rax", 10
        db "    call hu_principal", 10, 0
    asm_entry_lin_args_fin:
        db "    mov rdi, rax", 10
        db "    mov rax, 60", 10
        db "    syscall", 10, 10, 0

    asm_entry_win:
        db "global mainCRTStartup", 10
        db "mainCRTStartup:", 10
        db "    sub rsp, 40", 10
        db "    call hu_principal", 10
        db "    mov ecx, eax", 10
        db "    call ExitProcess", 10, 10, 0

    asm_entry_win_args:
        db "global mainCRTStartup", 10
        db "mainCRTStartup:", 10
        db "    sub rsp, 40", 10
        db "    call rt_init_args_win", 10
        db "    call hu_principal", 10
        db "    mov ecx, eax", 10
        db "    call ExitProcess", 10, 10, 0

    asm_rt_esc_lin:
        db "rt_consola_escribir:", 10
        db "    xor rdx, rdx", 10
        db ".len_l:", 10
        db "    cmp byte [rdi + rdx], 0", 10
        db "    je .esc_l", 10
        db "    inc rdx", 10
        db "    jmp .len_l", 10
        db ".esc_l:", 10
        db "    mov rsi, rdi", 10
        db "    mov rdi, 1", 10
        db "    mov rax, 1", 10
        db "    syscall", 10
        db "    ret", 10, 10, 0

    asm_rt_esc_win:
        db "rt_consola_escribir:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 56", 10
        db "    mov rbx, rcx", 10
        db "    xor r12, r12", 10
        db ".len_w:", 10
        db "    cmp byte [rbx + r12], 0", 10
        db "    je .esc_w", 10
        db "    inc r12", 10
        db "    jmp .len_w", 10
        db ".esc_w:", 10
        db "    mov ecx, -11", 10
        db "    call GetStdHandle", 10
        db "    mov rcx, rax", 10
        db "    mov rdx, rbx", 10
        db "    mov r8d, r12d", 10
        db "    lea r9, [rsp + 40]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call WriteFile", 10
        db "    add rsp, 56", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_ent_lin:
        db "rt_consola_escribir_ent:", 10
        db "    push rbx", 10
        db "    sub rsp, 32", 10
        db "    mov rax, rdi", 10
        db "    lea rbx, [rsp + 31]", 10
        db "    mov byte [rbx], 0", 10
        db "    xor r8, r8", 10
        db "    test rax, rax", 10
        db "    jns .pos_l", 10
        db "    mov r8, 1", 10
        db "    neg rax", 10
        db ".pos_l:", 10
        db "    mov rcx, 10", 10
        db ".conv_l:", 10
        db "    xor rdx, rdx", 10
        db "    div rcx", 10
        db "    add dl, 48", 10
        db "    dec rbx", 10
        db "    mov [rbx], dl", 10
        db "    test rax, rax", 10
        db "    jnz .conv_l", 10
        db "    test r8, r8", 10
        db "    jz .fin_l", 10
        db "    dec rbx", 10
        db "    mov byte [rbx], 45", 10
        db ".fin_l:", 10
        db "    mov rdi, rbx", 10
        db "    call rt_consola_escribir", 10
        db "    add rsp, 32", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_ent_win:
        db "rt_consola_escribir_ent:", 10
        db "    push rbx", 10
        db "    sub rsp, 64", 10
        db "    mov rax, rcx", 10
        db "    lea rbx, [rsp + 63]", 10
        db "    mov byte [rbx], 0", 10
        db "    xor r8, r8", 10
        db "    test rax, rax", 10
        db "    jns .pos_w", 10
        db "    mov r8, 1", 10
        db "    neg rax", 10
        db ".pos_w:", 10
        db "    mov rcx, 10", 10
        db ".conv_w:", 10
        db "    xor rdx, rdx", 10
        db "    div rcx", 10
        db "    add dl, 48", 10
        db "    dec rbx", 10
        db "    mov [rbx], dl", 10
        db "    test rax, rax", 10
        db "    jnz .conv_w", 10
        db "    test r8, r8", 10
        db "    jz .fin_w", 10
        db "    dec rbx", 10
        db "    mov byte [rbx], 45", 10
        db ".fin_w:", 10
        db "    mov rcx, rbx", 10
        db "    call rt_consola_escribir", 10
        db "    add rsp, 64", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_sec_rodata: db 10, "section .rodata", 10, 0
    asm_sec_data:   db 10, "section .data", 10, 0
    asm_pref_str:   db "    str_", 0
    asm_db_esp:     db ": db ", 0
    asm_coma_cero:  db ", 0", 10, 0
    asm_pref_flt:   db "    flt_", 0
    asm_pref_glob:  db "    glob_", 0
    asm_dq_esp:     db ": dq ", 0
    asm_resb_esp:   db ": resb ", 0

    asm_rt_f_consts:
        db "    align 16", 10
        db "    rt_f_1e6:      dq 1000000.0", 10
        db "    rt_f_half:     dq 0.5", 10
        db "    rt_f_10:       dq 10.0", 10
        db "    rt_f_zero:     dq 0.0", 10
        db "    rt_f_abs_mask: dq 0x7FFFFFFFFFFFFFFF, 0", 10
        db "    rt_f_neg_mask: dq 0x8000000000000000, 0", 10, 0

    asm_rt_ereal_lin:
        db "rt_consola_escribir_real:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 40", 10
        db "    movq rax, xmm0", 10
        db "    bt rax, 63", 10
        db "    jnc .pos_rl", 10
        db "    andpd xmm0, [rel rt_f_abs_mask]", 10
        db "    movsd [rsp + 24], xmm0", 10
        db "    mov word [rsp], 0x002D", 10
        db "    mov rdi, rsp", 10
        db "    call rt_consola_escribir", 10
        db "    movsd xmm0, [rsp + 24]", 10
        db ".pos_rl:", 10
        db "    mulsd xmm0, [rel rt_f_1e6]", 10
        db "    addsd xmm0, [rel rt_f_half]", 10
        db "    cvttsd2si rax, xmm0", 10
        db "    xor rdx, rdx", 10
        db "    mov rcx, 1000000", 10
        db "    div rcx", 10
        db "    mov rbx, rdx", 10
        db "    mov rdi, rax", 10
        db "    call rt_consola_escribir_ent", 10
        db "    mov byte [rsp], 46", 10
        db "    mov rax, rbx", 10
        db "    mov rcx, 10", 10
        db "    mov r12, 6", 10
        db ".dig_rl:", 10
        db "    xor rdx, rdx", 10
        db "    div rcx", 10
        db "    add dl, 48", 10
        db "    mov [rsp + r12], dl", 10
        db "    dec r12", 10
        db "    test r12, r12", 10
        db "    jnz .dig_rl", 10
        db "    mov r12, 6", 10
        db ".trim_rl:", 10
        db "    cmp r12, 1", 10
        db "    jle .out_rl", 10
        db "    cmp byte [rsp + r12], 48", 10
        db "    jne .out_rl", 10
        db "    dec r12", 10
        db "    jmp .trim_rl", 10
        db ".out_rl:", 10
        db "    mov byte [rsp + r12 + 1], 0", 10
        db "    mov rdi, rsp", 10
        db "    call rt_consola_escribir", 10
        db "    add rsp, 40", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_ereal_win:
        db "rt_consola_escribir_real:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 72", 10
        db "    movq rax, xmm0", 10
        db "    bt rax, 63", 10
        db "    jnc .pos_rw", 10
        db "    andpd xmm0, [rel rt_f_abs_mask]", 10
        db "    movsd [rsp + 56], xmm0", 10
        db "    mov word [rsp + 32], 0x002D", 10
        db "    lea rcx, [rsp + 32]", 10
        db "    call rt_consola_escribir", 10
        db "    movsd xmm0, [rsp + 56]", 10
        db ".pos_rw:", 10
        db "    mulsd xmm0, [rel rt_f_1e6]", 10
        db "    addsd xmm0, [rel rt_f_half]", 10
        db "    cvttsd2si rax, xmm0", 10
        db "    xor rdx, rdx", 10
        db "    mov rcx, 1000000", 10
        db "    div rcx", 10
        db "    mov rbx, rdx", 10
        db "    mov rcx, rax", 10
        db "    call rt_consola_escribir_ent", 10
        db "    mov byte [rsp + 32], 46", 10
        db "    mov rax, rbx", 10
        db "    mov rcx, 10", 10
        db "    mov r12, 6", 10
        db ".dig_rw:", 10
        db "    xor rdx, rdx", 10
        db "    div rcx", 10
        db "    add dl, 48", 10
        db "    mov [rsp + 32 + r12], dl", 10
        db "    dec r12", 10
        db "    test r12, r12", 10
        db "    jnz .dig_rw", 10
        db "    mov r12, 6", 10
        db ".trim_rw:", 10
        db "    cmp r12, 1", 10
        db "    jle .out_rw", 10
        db "    cmp byte [rsp + 32 + r12], 48", 10
        db "    jne .out_rw", 10
        db "    dec r12", 10
        db "    jmp .trim_rw", 10
        db ".out_rw:", 10
        db "    mov byte [rsp + 32 + r12 + 1], 0", 10
        db "    lea rcx, [rsp + 32]", 10
        db "    call rt_consola_escribir", 10
        db "    add rsp, 72", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_lreal:
        db "rt_consola_leer_real:", 10
        db "    sub rsp, 40", 10
        db "    call rt_consola_leer_linea", 10
        db "    mov rsi, rax", 10
        db "    movsd xmm0, [rel rt_f_zero]", 10
        db "    xor r8, r8", 10
        db ".sp_lr:", 10
        db "    mov cl, [rsi]", 10
        db "    cmp cl, 32", 10
        db "    je .av_lr", 10
        db "    cmp cl, 9", 10
        db "    je .av_lr", 10
        db "    jmp .sig_lr", 10
        db ".av_lr:", 10
        db "    inc rsi", 10
        db "    jmp .sp_lr", 10
        db ".sig_lr:", 10
        db "    cmp cl, 45", 10
        db "    jne .mas_lr", 10
        db "    mov r8, 1", 10
        db "    inc rsi", 10
        db "    jmp .ent_lr", 10
        db ".mas_lr:", 10
        db "    cmp cl, 43", 10
        db "    jne .ent_lr", 10
        db "    inc rsi", 10
        db ".ent_lr:", 10
        db "    mov cl, [rsi]", 10
        db "    cmp cl, 48", 10
        db "    jl .pto_lr", 10
        db "    cmp cl, 57", 10
        db "    jg .pto_lr", 10
        db "    sub cl, 48", 10
        db "    movzx rcx, cl", 10
        db "    mulsd xmm0, [rel rt_f_10]", 10
        db "    cvtsi2sd xmm1, rcx", 10
        db "    addsd xmm0, xmm1", 10
        db "    inc rsi", 10
        db "    jmp .ent_lr", 10
        db ".pto_lr:", 10
        db "    cmp cl, 46", 10
        db "    jne .fin_lr", 10
        db "    inc rsi", 10
        db "    movsd xmm2, [rel rt_f_10]", 10
        db ".frac_lr:", 10
        db "    mov cl, [rsi]", 10
        db "    cmp cl, 48", 10
        db "    jl .fin_lr", 10
        db "    cmp cl, 57", 10
        db "    jg .fin_lr", 10
        db "    sub cl, 48", 10
        db "    movzx rcx, cl", 10
        db "    cvtsi2sd xmm1, rcx", 10
        db "    divsd xmm1, xmm2", 10
        db "    addsd xmm0, xmm1", 10
        db "    mulsd xmm2, [rel rt_f_10]", 10
        db "    inc rsi", 10
        db "    jmp .frac_lr", 10
        db ".fin_lr:", 10
        db "    test r8, r8", 10
        db "    jz .ret_lr", 10
        db "    xorpd xmm0, [rel rt_f_neg_mask]", 10
        db ".ret_lr:", 10
        db "    add rsp, 40", 10
        db "    ret", 10, 10, 0

    asm_rt_lcar_lin_et:
        db "rt_consola_leer_carac:", 10, 0
    asm_rt_lcar_lin:
        db "    sub rsp, 16", 10
        db "    xor rax, rax", 10
        db "    xor rdi, rdi", 10
        db "    mov rsi, rsp", 10
        db "    mov rdx, 1", 10
        db "    syscall", 10
        db "    cmp rax, 1", 10
        db "    jne .eof_cl", 10
        db "    movzx rax, byte [rsp]", 10
        db "    add rsp, 16", 10
        db "    ret", 10
        db ".eof_cl:", 10
        db "    xor rax, rax", 10
        db "    add rsp, 16", 10
        db "    ret", 10, 10, 0

    asm_rt_lcar_win:
        db "rt_consola_leer_carac:", 10
        db "    sub rsp, 56", 10
        db "    mov ecx, -10", 10
        db "    call GetStdHandle", 10
        db "    mov rcx, rax", 10
        db "    lea rdx, [rsp + 44]", 10
        db "    mov r8d, 1", 10
        db "    lea r9, [rsp + 40]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call ReadFile", 10
        db "    test eax, eax", 10
        db "    jz .eof_cw", 10
        db "    cmp dword [rsp + 40], 0", 10
        db "    je .eof_cw", 10
        db "    movzx rax, byte [rsp + 44]", 10
        db "    add rsp, 56", 10
        db "    ret", 10
        db ".eof_cw:", 10
        db "    xor rax, rax", 10
        db "    add rsp, 56", 10
        db "    ret", 10, 10, 0

    asm_rt_llin_lin_et:
        db "rt_consola_leer_linea:", 10, 0
    asm_rt_llin_lin:
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 16", 10
        db "    mov rbx, [rel rt_pos_in]", 10
        db "    cmp rbx, 7680", 10
        db "    jl .ok_pos_l", 10
        db "    xor rbx, rbx", 10
        db ".ok_pos_l:", 10
        db "    lea r12, [rel rt_buf_in]", 10
        db "    add r12, rbx", 10
        db ".ciclo_ll:", 10
        db "    cmp rbx, 8190", 10
        db "    jge .fin_ll", 10
        db "    xor rax, rax", 10
        db "    xor rdi, rdi", 10
        db "    mov rsi, rsp", 10
        db "    mov rdx, 1", 10
        db "    syscall", 10
        db "    cmp rax, 1", 10
        db "    jne .fin_ll", 10
        db "    mov al, [rsp]", 10
        db "    cmp al, 10", 10
        db "    je .fin_ll", 10
        db "    cmp al, 13", 10
        db "    je .ciclo_ll", 10
        db "    lea rcx, [rel rt_buf_in]", 10
        db "    mov [rcx + rbx], al", 10
        db "    inc rbx", 10
        db "    jmp .ciclo_ll", 10
        db ".fin_ll:", 10
        db "    lea rcx, [rel rt_buf_in]", 10
        db "    mov byte [rcx + rbx], 0", 10
        db "    inc rbx", 10
        db "    mov [rel rt_pos_in], rbx", 10
        db "    mov rax, r12", 10
        db "    add rsp, 16", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_llin_win:
        db "rt_consola_leer_linea:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    push r13", 10
        db "    sub rsp, 64", 10
        db "    mov ecx, -10", 10
        db "    call GetStdHandle", 10
        db "    mov r13, rax", 10
        db "    mov rbx, [rel rt_pos_in]", 10
        db "    cmp rbx, 7680", 10
        db "    jl .ok_pos_w", 10
        db "    xor rbx, rbx", 10
        db ".ok_pos_w:", 10
        db "    lea r12, [rel rt_buf_in]", 10
        db "    add r12, rbx", 10
        db ".ciclo_lw:", 10
        db "    cmp rbx, 8190", 10
        db "    jge .fin_lw", 10
        db "    mov rcx, r13", 10
        db "    lea rdx, [rsp + 44]", 10
        db "    mov r8d, 1", 10
        db "    lea r9, [rsp + 40]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call ReadFile", 10
        db "    test eax, eax", 10
        db "    jz .fin_lw", 10
        db "    cmp dword [rsp + 40], 0", 10
        db "    je .fin_lw", 10
        db "    mov al, [rsp + 44]", 10
        db "    cmp al, 10", 10
        db "    je .fin_lw", 10
        db "    cmp al, 13", 10
        db "    je .ciclo_lw", 10
        db "    lea rcx, [rel rt_buf_in]", 10
        db "    mov [rcx + rbx], al", 10
        db "    inc rbx", 10
        db "    jmp .ciclo_lw", 10
        db ".fin_lw:", 10
        db "    lea rcx, [rel rt_buf_in]", 10
        db "    mov byte [rcx + rbx], 0", 10
        db "    inc rbx", 10
        db "    mov [rel rt_pos_in], rbx", 10
        db "    mov rax, r12", 10
        db "    add rsp, 64", 10
        db "    pop r13", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_lent:
        db "rt_consola_leer_ent:", 10
        db "    sub rsp, 40", 10
        db "    call rt_consola_leer_linea", 10
        db "    mov rsi, rax", 10
        db "    xor rax, rax", 10
        db "    mov r8, 1", 10
        db ".sp_e:", 10
        db "    mov cl, [rsi]", 10
        db "    cmp cl, 32", 10
        db "    je .av_e", 10
        db "    cmp cl, 9", 10
        db "    je .av_e", 10
        db "    jmp .sig_e", 10
        db ".av_e:", 10
        db "    inc rsi", 10
        db "    jmp .sp_e", 10
        db ".sig_e:", 10
        db "    cmp cl, 45", 10
        db "    jne .mas_e", 10
        db "    mov r8, -1", 10
        db "    inc rsi", 10
        db "    jmp .dig_e", 10
        db ".mas_e:", 10
        db "    cmp cl, 43", 10
        db "    jne .dig_e", 10
        db "    inc rsi", 10
        db ".dig_e:", 10
        db "    mov cl, [rsi]", 10
        db "    cmp cl, 48", 10
        db "    jl .fin_e", 10
        db "    cmp cl, 57", 10
        db "    jg .fin_e", 10
        db "    sub cl, 48", 10
        db "    movzx rcx, cl", 10
        db "    imul rax, rax, 10", 10
        db "    add rax, rcx", 10
        db "    inc rsi", 10
        db "    jmp .dig_e", 10
        db ".fin_e:", 10
        db "    imul rax, r8", 10
        db "    add rsp, 40", 10
        db "    ret", 10, 10, 0

    asm_sec_bss_in:
        db 10, "section .bss", 10
        db "    rt_buf_in: resb 8192", 10
        db "    rt_pos_in: resq 1", 10, 0

    asm_sec_bss_hdr:
        db 10, "section .bss", 10, 0
    asm_bss_in_vars:
        db "    rt_buf_in: resb 8192", 10
        db "    rt_pos_in: resq 1", 10, 0
    asm_bss_args_lin:
        db "    rt_argc: resq 1", 10
        db "    rt_argv: resq 1", 10
        db "    rt_arg_vacio: resb 1", 10, 0
    asm_bss_args_win:
        db "    rt_argc: resq 1", 10
        db "    rt_argv: resq 64", 10
        db "    rt_cmd_buf: resb 4096", 10
        db "    rt_arg_vacio: resb 1", 10, 0
    asm_bss_arch_vars:
        db "    rt_buf_arch: resb 524288", 10
        db "    rt_arch_io: resd 1", 10, 0

    asm_rt_sis_args_lin:
        db "rt_sis_queargumentos:", 10
        db "    mov rax, [rel rt_argc]", 10
        db "    ret", 10, 10
        db "rt_sis_cualargumento:", 10
        db "    cmp rdi, 0", 10
        db "    jl .vacio_al", 10
        db "    cmp rdi, [rel rt_argc]", 10
        db "    jge .vacio_al", 10
        db "    mov rax, [rel rt_argv]", 10
        db "    mov rax, [rax + rdi*8]", 10
        db "    ret", 10
        db ".vacio_al:", 10
        db "    lea rax, [rel rt_arg_vacio]", 10
        db "    ret", 10, 10, 0

    asm_rt_sis_args_win:
        db "rt_init_args_win:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 40", 10
        db "    call GetCommandLineA", 10
        db "    mov rdi, rax", 10
        db "    lea rbx, [rel rt_cmd_buf]", 10
        db "    xor r12, r12", 10
        db ".sp_aw:", 10
        db "    mov al, [rdi]", 10
        db "    test al, al", 10
        db "    jz .fin_aw", 10
        db "    cmp al, 32", 10
        db "    je .av_aw", 10
        db "    cmp al, 9", 10
        db "    je .av_aw", 10
        db "    jmp .ini_aw", 10
        db ".av_aw:", 10
        db "    inc rdi", 10
        db "    jmp .sp_aw", 10
        db ".ini_aw:", 10
        db "    cmp r12, 63", 10
        db "    jge .fin_aw", 10
        db "    lea rcx, [rel rt_argv]", 10
        db "    mov [rcx + r12*8], rbx", 10
        db "    inc r12", 10
        db "    cmp byte [rdi], 34", 10
        db "    je .com_aw", 10
        db ".sin_aw:", 10
        db "    mov al, [rdi]", 10
        db "    test al, al", 10
        db "    jz .cer_aw", 10
        db "    cmp al, 32", 10
        db "    je .cer_aw", 10
        db "    cmp al, 9", 10
        db "    je .cer_aw", 10
        db "    mov [rbx], al", 10
        db "    inc rbx", 10
        db "    inc rdi", 10
        db "    jmp .sin_aw", 10
        db ".com_aw:", 10
        db "    inc rdi", 10
        db ".cl_aw:", 10
        db "    mov al, [rdi]", 10
        db "    test al, al", 10
        db "    jz .cer_aw", 10
        db "    cmp al, 34", 10
        db "    je .fc_aw", 10
        db "    mov [rbx], al", 10
        db "    inc rbx", 10
        db "    inc rdi", 10
        db "    jmp .cl_aw", 10
        db ".fc_aw:", 10
        db "    inc rdi", 10
        db ".cer_aw:", 10
        db "    mov byte [rbx], 0", 10
        db "    inc rbx", 10
        db "    jmp .sp_aw", 10
        db ".fin_aw:", 10
        db "    mov [rel rt_argc], r12", 10
        db "    add rsp, 40", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10
        db "rt_sis_queargumentos:", 10
        db "    mov rax, [rel rt_argc]", 10
        db "    ret", 10, 10
        db "rt_sis_cualargumento:", 10
        db "    cmp rcx, 0", 10
        db "    jl .vacio_aw", 10
        db "    cmp rcx, [rel rt_argc]", 10
        db "    jge .vacio_aw", 10
        db "    lea rax, [rel rt_argv]", 10
        db "    mov rax, [rax + rcx*8]", 10
        db "    ret", 10
        db ".vacio_aw:", 10
        db "    lea rax, [rel rt_arg_vacio]", 10
        db "    ret", 10, 10, 0

    asm_rt_sis_term_lin_et:
        db "rt_sis_terminalo:", 10, 0
    asm_rt_sis_term_lin:
        db "    mov rax, 60", 10
        db "    syscall", 10, 10, 0

    asm_rt_sis_term_win:
        db "rt_sis_terminalo:", 10
        db "    sub rsp, 40", 10
        db "    call ExitProcess", 10, 10, 0

    asm_rt_arch_leelo_lin:
        db "rt_arch_leelo:", 10
        db "    push rbx", 10
        db "    mov rax, 2", 10
        db "    xor rsi, rsi", 10
        db "    xor rdx, rdx", 10
        db "    syscall", 10
        db "    test rax, rax", 10
        db "    js .err_al", 10
        db "    mov rbx, rax", 10
        db "    xor rax, rax", 10
        db "    mov rdi, rbx", 10
        db "    lea rsi, [rel rt_buf_arch]", 10
        db "    mov rdx, 524287", 10
        db "    syscall", 10
        db "    push rax", 10
        db "    mov rax, 3", 10
        db "    mov rdi, rbx", 10
        db "    syscall", 10
        db "    pop rax", 10
        db "    test rax, rax", 10
        db "    js .err_al", 10
        db "    lea rcx, [rel rt_buf_arch]", 10
        db "    mov byte [rcx + rax], 0", 10
        db "    mov rax, rcx", 10
        db "    pop rbx", 10
        db "    ret", 10
        db ".err_al:", 10
        db "    xor rax, rax", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_arch_leelo_win:
        db "rt_arch_leelo:", 10
        db "    push rbx", 10
        db "    sub rsp, 64", 10
        db "    mov edx, 0x80000000", 10
        db "    mov r8d, 1", 10
        db "    xor r9d, r9d", 10
        db "    mov qword [rsp + 32], 3", 10
        db "    mov qword [rsp + 40], 0x80", 10
        db "    mov qword [rsp + 48], 0", 10
        db "    call CreateFileA", 10
        db "    cmp rax, -1", 10
        db "    je .err_aw", 10
        db "    mov rbx, rax", 10
        db "    mov rcx, rbx", 10
        db "    lea rdx, [rel rt_buf_arch]", 10
        db "    mov r8d, 524287", 10
        db "    lea r9, [rel rt_arch_io]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call ReadFile", 10
        db "    mov [rsp + 56], rax", 10
        db "    mov rcx, rbx", 10
        db "    call CloseHandle", 10
        db "    mov rax, [rsp + 56]", 10
        db "    test eax, eax", 10
        db "    jz .err_aw", 10
        db "    mov eax, [rel rt_arch_io]", 10
        db "    lea rcx, [rel rt_buf_arch]", 10
        db "    mov byte [rcx + rax], 0", 10
        db "    mov rax, rcx", 10
        db "    add rsp, 64", 10
        db "    pop rbx", 10
        db "    ret", 10
        db ".err_aw:", 10
        db "    xor rax, rax", 10
        db "    add rsp, 64", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_arch_esc_lin:
        db "rt_arch_escribelo:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    mov r12, rsi", 10
        db "    mov rax, 2", 10
        db "    mov rsi, 0x241", 10
        db "    mov rdx, 420", 10
        db "    syscall", 10
        db "    test rax, rax", 10
        db "    js .err_ewl", 10
        db "    mov rbx, rax", 10
        db "    xor rdx, rdx", 10
        db ".len_ewl:", 10
        db "    cmp byte [r12 + rdx], 0", 10
        db "    je .wr_ewl", 10
        db "    inc rdx", 10
        db "    jmp .len_ewl", 10
        db ".wr_ewl:", 10
        db "    mov rax, 1", 10
        db "    mov rdi, rbx", 10
        db "    mov rsi, r12", 10
        db "    syscall", 10
        db "    push rax", 10
        db "    mov rax, 3", 10
        db "    mov rdi, rbx", 10
        db "    syscall", 10
        db "    pop rax", 10
        db "    test rax, rax", 10
        db "    js .err_ewl", 10
        db "    xor rax, rax", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10
        db ".err_ewl:", 10
        db "    mov rax, -1", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_rt_arch_esc_win:
        db "rt_arch_escribelo:", 10
        db "    push rbx", 10
        db "    push r12", 10
        db "    sub rsp, 72", 10
        db "    mov r12, rdx", 10
        db "    mov edx, 0x40000000", 10
        db "    xor r8d, r8d", 10
        db "    xor r9d, r9d", 10
        db "    mov qword [rsp + 32], 2", 10
        db "    mov qword [rsp + 40], 0x80", 10
        db "    mov qword [rsp + 48], 0", 10
        db "    call CreateFileA", 10
        db "    cmp rax, -1", 10
        db "    je .err_eww", 10
        db "    mov rbx, rax", 10
        db "    xor r8d, r8d", 10
        db ".len_eww:", 10
        db "    cmp byte [r12 + r8], 0", 10
        db "    je .wr_eww", 10
        db "    inc r8", 10
        db "    jmp .len_eww", 10
        db ".wr_eww:", 10
        db "    mov rcx, rbx", 10
        db "    mov rdx, r12", 10
        db "    lea r9, [rel rt_arch_io]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call WriteFile", 10
        db "    mov [rsp + 56], rax", 10
        db "    mov rcx, rbx", 10
        db "    call CloseHandle", 10
        db "    mov rax, [rsp + 56]", 10
        db "    test eax, eax", 10
        db "    jz .err_eww", 10
        db "    xor rax, rax", 10
        db "    add rsp, 72", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10
        db ".err_eww:", 10
        db "    mov rax, -1", 10
        db "    add rsp, 72", 10
        db "    pop r12", 10
        db "    pop rbx", 10
        db "    ret", 10, 10, 0

    asm_call_restaurar:
        db "    call rt_tty_restaurar", 10, 0

    asm_rt_tecla_lin:
        db "rt_consola_tecla:", 10
        db "    cmp qword [rel rt_tty_estado], 0", 10
        db "    jne .listo_tl", 10
        db "    call rt_tty_crudo", 10
        db ".listo_tl:", 10
        db "    sub rsp, 16", 10
        db "    mov rax, 0x100000000", 10
        db "    mov [rsp], rax", 10
        db "    mov rax, 7", 10
        db "    mov rdi, rsp", 10
        db "    mov rsi, 1", 10
        db "    xor rdx, rdx", 10
        db "    syscall", 10
        db "    cmp rax, 1", 10
        db "    jne .nada_tl", 10
        db "    xor rax, rax", 10
        db "    xor rdi, rdi", 10
        db "    lea rsi, [rsp + 8]", 10
        db "    mov rdx, 1", 10
        db "    syscall", 10
        db "    cmp rax, 1", 10
        db "    jne .nada_tl", 10
        db "    movzx rax, byte [rsp + 8]", 10
        db "    cmp rax, 127", 10
        db "    jne .fin_tl", 10
        db "    mov rax, 8", 10
        db "    jmp .fin_tl", 10
        db ".nada_tl:", 10
        db "    xor rax, rax", 10
        db ".fin_tl:", 10
        db "    add rsp, 16", 10
        db "    ret", 10
        db "", 10
        db "rt_tty_crudo:", 10
        db "    sub rsp, 32", 10
        db "    mov rax, 16", 10
        db "    xor rdi, rdi", 10
        db "    mov rsi, 0x5401", 10
        db "    lea rdx, [rel rt_tty_orig]", 10
        db "    syscall", 10
        db "    test rax, rax", 10
        db "    js .no_tty", 10
        db "    lea rsi, [rel rt_tty_orig]", 10
        db "    lea rdi, [rel rt_tty_nuevo]", 10
        db "    mov rcx, 8", 10
        db "    cld", 10
        db "    rep movsq", 10
        db "    and dword [rel rt_tty_nuevo + 12], 0xFFFFFFF5", 10
        db "    mov byte [rel rt_tty_nuevo + 22], 0", 10
        db "    mov byte [rel rt_tty_nuevo + 23], 1", 10
        db "    lea rax, [rel rt_tty_senal]", 10
        db "    mov [rsp], rax", 10
        db "    mov qword [rsp + 8], 0x04000000", 10
        db "    mov [rsp + 16], rax", 10
        db "    mov qword [rsp + 24], 0", 10
        db "    mov rax, 13", 10
        db "    mov rdi, 2", 10
        db "    mov rsi, rsp", 10
        db "    xor rdx, rdx", 10
        db "    mov r10, 8", 10
        db "    syscall", 10
        db "    mov rax, 13", 10
        db "    mov rdi, 15", 10
        db "    mov rsi, rsp", 10
        db "    xor rdx, rdx", 10
        db "    mov r10, 8", 10
        db "    syscall", 10
        db "    mov qword [rel rt_tty_estado], 1", 10
        db "    mov rax, 16", 10
        db "    xor rdi, rdi", 10
        db "    mov rsi, 0x5402", 10
        db "    lea rdx, [rel rt_tty_nuevo]", 10
        db "    syscall", 10
        db "    add rsp, 32", 10
        db "    ret", 10
        db ".no_tty:", 10
        db "    mov qword [rel rt_tty_estado], 2", 10
        db "    add rsp, 32", 10
        db "    ret", 10
        db "", 10
        db "rt_tty_restaurar:", 10
        db "    cmp qword [rel rt_tty_estado], 1", 10
        db "    jne .nada_tr", 10
        db "    push rax", 10
        db "    push rdi", 10
        db "    push rsi", 10
        db "    push rdx", 10
        db "    mov rax, 16", 10
        db "    xor rdi, rdi", 10
        db "    mov rsi, 0x5402", 10
        db "    lea rdx, [rel rt_tty_orig]", 10
        db "    syscall", 10
        db "    mov qword [rel rt_tty_estado], 0", 10
        db "    pop rdx", 10
        db "    pop rsi", 10
        db "    pop rdi", 10
        db "    pop rax", 10
        db ".nada_tr:", 10
        db "    ret", 10
        db "", 10
        db "rt_tty_senal:", 10
        db "    call rt_tty_restaurar", 10
        db "    mov rdi, 130", 10
        db "    mov rax, 60", 10
        db "    syscall", 10
        db "", 10
        db "section .bss", 10
        db "    rt_tty_estado: resq 1", 10
        db "    rt_tty_orig: resb 64", 10
        db "    rt_tty_nuevo: resb 64", 10
        db "section .text", 10
        db "", 10, 0

    asm_rt_tecla_win:
        db "extern GetFileType", 10
        db "extern PeekNamedPipe", 10
        db "extern GetNumberOfConsoleInputEvents", 10
        db "extern ReadConsoleInputA", 10
        db "rt_consola_tecla:", 10
        db "    push rbp", 10
        db "    mov rbp, rsp", 10
        db "    push rbx", 10
        db "    and rsp, -16", 10
        db "    sub rsp, 80", 10
        db "    mov ecx, -10", 10
        db "    call GetStdHandle", 10
        db "    mov rbx, rax", 10
        db "    mov rcx, rbx", 10
        db "    call GetFileType", 10
        db "    cmp eax, 2", 10
        db "    je .consola_tw", 10
        db "    cmp eax, 3", 10
        db "    jne .leer_tw", 10
        db "    mov rcx, rbx", 10
        db "    xor rdx, rdx", 10
        db "    xor r8d, r8d", 10
        db "    xor r9d, r9d", 10
        db "    lea rax, [rsp + 48]", 10
        db "    mov [rsp + 32], rax", 10
        db "    mov qword [rsp + 40], 0", 10
        db "    call PeekNamedPipe", 10
        db "    test eax, eax", 10
        db "    jz .nada_tw", 10
        db "    cmp dword [rsp + 48], 0", 10
        db "    je .nada_tw", 10
        db ".leer_tw:", 10
        db "    mov rcx, rbx", 10
        db "    lea rdx, [rsp + 56]", 10
        db "    mov r8d, 1", 10
        db "    lea r9, [rsp + 48]", 10
        db "    mov qword [rsp + 32], 0", 10
        db "    call ReadFile", 10
        db "    test eax, eax", 10
        db "    jz .nada_tw", 10
        db "    cmp dword [rsp + 48], 0", 10
        db "    je .nada_tw", 10
        db "    movzx rax, byte [rsp + 56]", 10
        db "    jmp .fin_tw", 10
        db ".consola_tw:", 10
        db "    mov rcx, rbx", 10
        db "    lea rdx, [rsp + 48]", 10
        db "    call GetNumberOfConsoleInputEvents", 10
        db "    test eax, eax", 10
        db "    jz .nada_tw", 10
        db "    cmp dword [rsp + 48], 0", 10
        db "    je .nada_tw", 10
        db "    mov rcx, rbx", 10
        db "    lea rdx, [rsp + 56]", 10
        db "    mov r8d, 1", 10
        db "    lea r9, [rsp + 48]", 10
        db "    call ReadConsoleInputA", 10
        db "    test eax, eax", 10
        db "    jz .nada_tw", 10
        db "    cmp word [rsp + 56], 1", 10
        db "    jne .consola_tw", 10
        db "    cmp dword [rsp + 60], 0", 10
        db "    je .consola_tw", 10
        db "    movzx rax, byte [rsp + 70]", 10
        db "    test rax, rax", 10
        db "    jz .consola_tw", 10
        db "    cmp rax, 13", 10
        db "    jne .fin_tw", 10
        db "    mov rax, 10", 10
        db "    jmp .fin_tw", 10
        db ".nada_tw:", 10
        db "    xor rax, rax", 10
        db ".fin_tw:", 10
        db "    mov rbx, [rbp - 8]", 10
        db "    mov rsp, rbp", 10
        db "    pop rbp", 10
        db "    ret", 10
        db "", 10, 0

    asm_rt_dormir_lin:
        db "rt_sis_dormir_ms:", 10
        db "    test rdi, rdi", 10
        db "    jle .fin_dl", 10
        db "    mov rax, rdi", 10
        db "    xor rdx, rdx", 10
        db "    mov rcx, 1000", 10
        db "    div rcx", 10
        db "    imul rdx, rdx, 1000000", 10
        db "    sub rsp, 16", 10
        db "    mov [rsp], rax", 10
        db "    mov [rsp + 8], rdx", 10
        db ".otra_dl:", 10
        db "    mov rax, 35", 10
        db "    mov rdi, rsp", 10
        db "    mov rsi, rsp", 10
        db "    syscall", 10
        db "    cmp rax, -4", 10
        db "    je .otra_dl", 10
        db "    add rsp, 16", 10
        db ".fin_dl:", 10
        db "    ret", 10
        db "", 10, 0

    asm_rt_dormir_win:
        db "extern Sleep", 10
        db "rt_sis_dormir_ms:", 10
        db "    push rbp", 10
        db "    mov rbp, rsp", 10
        db "    and rsp, -16", 10
        db "    sub rsp, 32", 10
        db "    test rcx, rcx", 10
        db "    jle .fin_dw", 10
        db "    mov rax, 0x7FFFFFFF", 10
        db "    cmp rcx, rax", 10
        db "    cmovg rcx, rax", 10
        db "    call Sleep", 10
        db ".fin_dw:", 10
        db "    mov rsp, rbp", 10
        db "    pop rbp", 10
        db "    ret", 10
        db "", 10, 0

    asm_rt_quees_lin:
        db "rt_sis_quees:", 10
        db "    mov rax, [rel rt_argc]", 10
        db "    mov rsi, [rel rt_argv]", 10
        db "    lea rsi, [rsi + rax*8 + 8]", 10
        db ".var_ql:", 10
        db "    mov r8, [rsi]", 10
        db "    test r8, r8", 10
        db "    jz .no_ql", 10
        db "    xor rcx, rcx", 10
        db ".car_ql:", 10
        db "    mov al, [rdi + rcx]", 10
        db "    test al, al", 10
        db "    jz .fin_ql", 10
        db "    cmp al, [r8 + rcx]", 10
        db "    jne .otra_ql", 10
        db "    inc rcx", 10
        db "    jmp .car_ql", 10
        db ".fin_ql:", 10
        db "    test rcx, rcx", 10
        db "    jz .otra_ql", 10
        db "    cmp byte [r8 + rcx], 61", 10
        db "    jne .otra_ql", 10
        db "    lea rax, [r8 + rcx + 1]", 10
        db "    ret", 10
        db ".otra_ql:", 10
        db "    add rsi, 8", 10
        db "    jmp .var_ql", 10
        db ".no_ql:", 10
        db "    lea rax, [rel rt_arg_vacio]", 10
        db "    ret", 10
        db "", 10, 0

    asm_rt_quees_win:
        db "extern GetEnvironmentVariableA", 10
        db "rt_sis_quees:", 10
        db "    push rbp", 10
        db "    mov rbp, rsp", 10
        db "    push rbx", 10
        db "    and rsp, -16", 10
        db "    sub rsp, 32", 10
        db "    mov rbx, [rel rt_env_pos]", 10
        db "    cmp rbx, 32768", 10
        db "    jbe .cabe_qw", 10
        db "    xor rbx, rbx", 10
        db ".cabe_qw:", 10
        db "    lea rdx, [rel rt_env_buf]", 10
        db "    add rdx, rbx", 10
        db "    mov r8d, 32767", 10
        db "    call GetEnvironmentVariableA", 10
        db "    test rax, rax", 10
        db "    jz .no_qw", 10
        db "    cmp rax, 32767", 10
        db "    jae .no_qw", 10
        db "    lea rdx, [rel rt_env_buf]", 10
        db "    add rdx, rbx", 10
        db "    lea rbx, [rbx + rax + 1]", 10
        db "    mov [rel rt_env_pos], rbx", 10
        db "    mov rax, rdx", 10
        db "    jmp .fin_qw", 10
        db ".no_qw:", 10
        db "    lea rax, [rel rt_arg_vacio]", 10
        db ".fin_qw:", 10
        db "    mov rbx, [rbp - 8]", 10
        db "    mov rsp, rbp", 10
        db "    pop rbp", 10
        db "    ret", 10
        db "", 10
        db "section .bss", 10
        db "    rt_env_pos: resq 1", 10
        db "    rt_env_buf: resb 65536", 10
        db "section .text", 10
        db "", 10, 0

section .text

emitir_restaurar_si_tecla:
    cmp qword [rel usa_tecla], 0
    je .no
    lea rdi, [rel asm_call_restaurar]
    jmp emitir_cstr
.no:
    ret

emisor_inicio:
    lea rdi, [rel asm_cabecera]
    call emitir_cstr
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .sec_t
    lea rdi, [rel asm_ext_win]
    call emitir_cstr
    lea rdi, [rel asm_ext_win_read]
    call emitir_cstr
    call emitir_nl
.sec_t:
    lea rdi, [rel asm_sec_text]
    call emitir_cstr
    ret

emisor_fin:
    ; Emitir punto de entrada (_start / mainCRTStartup) segun si usa args
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .entry_win
    cmp qword [rel usa_sis_args], 0
    jne .entry_lin_a
    lea rdi, [rel asm_entry_lin]
    call emitir_cstr
    call emitir_restaurar_si_tecla
    lea rdi, [rel asm_entry_lin_fin]
    call emitir_cstr
    jmp .check_rt
.entry_lin_a:
    lea rdi, [rel asm_entry_lin_args]
    call emitir_cstr
    call emitir_restaurar_si_tecla
    lea rdi, [rel asm_entry_lin_args_fin]
    call emitir_cstr
    jmp .check_rt
.entry_win:
    cmp qword [rel usa_sis_args], 0
    jne .entry_win_a
    lea rdi, [rel asm_entry_win]
    call emitir_cstr
    jmp .check_rt
.entry_win_a:
    lea rdi, [rel asm_entry_win_args]
    call emitir_cstr

.check_rt:
    ; Emitir runtime solo si fue usado (mini-Purga)
    cmp qword [rel usa_escribir], 0
    jne .si_esc
    cmp qword [rel usa_escribir_ent], 0
    jne .si_esc
    cmp qword [rel usa_escribir_real], 0
    je .check_ent
.si_esc:
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .esc_w
    lea rdi, [rel asm_rt_esc_lin]
    call emitir_cstr
    jmp .check_ent
.esc_w:
    lea rdi, [rel asm_rt_esc_win]
    call emitir_cstr

.check_ent:
    cmp qword [rel usa_escribir_ent], 0
    jne .si_ent
    cmp qword [rel usa_escribir_real], 0
    je .check_ereal
.si_ent:
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .ent_w
    lea rdi, [rel asm_rt_ent_lin]
    call emitir_cstr
    jmp .check_ereal
.ent_w:
    lea rdi, [rel asm_rt_ent_win]
    call emitir_cstr

.check_ereal:
    cmp qword [rel usa_escribir_real], 0
    je .check_lcar
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .ereal_w
    lea rdi, [rel asm_rt_ereal_lin]
    call emitir_cstr
    jmp .check_lcar
.ereal_w:
    lea rdi, [rel asm_rt_ereal_win]
    call emitir_cstr

.check_lcar:
    cmp qword [rel usa_leer_carac], 0
    je .check_llin
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .lcar_w
    lea rdi, [rel asm_rt_lcar_lin_et]
    call emitir_cstr
    call emitir_restaurar_si_tecla
    lea rdi, [rel asm_rt_lcar_lin]
    call emitir_cstr
    jmp .check_llin
.lcar_w:
    lea rdi, [rel asm_rt_lcar_win]
    call emitir_cstr

.check_llin:
    cmp qword [rel usa_leer_linea], 0
    jne .si_llin
    cmp qword [rel usa_leer_ent], 0
    jne .si_llin
    cmp qword [rel usa_leer_real], 0
    je .check_sis_args
.si_llin:
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .llin_w
    lea rdi, [rel asm_rt_llin_lin_et]
    call emitir_cstr
    call emitir_restaurar_si_tecla
    lea rdi, [rel asm_rt_llin_lin]
    call emitir_cstr
    jmp .check_lent
.llin_w:
    lea rdi, [rel asm_rt_llin_win]
    call emitir_cstr

.check_lent:
    cmp qword [rel usa_leer_ent], 0
    je .check_lreal
    lea rdi, [rel asm_rt_lent]
    call emitir_cstr

.check_lreal:
    cmp qword [rel usa_leer_real], 0
    je .check_sis_args
    lea rdi, [rel asm_rt_lreal]
    call emitir_cstr

.check_sis_args:
    cmp qword [rel usa_sis_args], 0
    je .check_sis_term
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .sa_w
    lea rdi, [rel asm_rt_sis_args_lin]
    call emitir_cstr
    jmp .check_sis_term
.sa_w:
    lea rdi, [rel asm_rt_sis_args_win]
    call emitir_cstr

.check_sis_term:
    cmp qword [rel usa_sis_term], 0
    je .check_arch_leelo
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .st_w
    lea rdi, [rel asm_rt_sis_term_lin_et]
    call emitir_cstr
    call emitir_restaurar_si_tecla
    lea rdi, [rel asm_rt_sis_term_lin]
    call emitir_cstr
    jmp .check_arch_leelo
.st_w:
    lea rdi, [rel asm_rt_sis_term_win]
    call emitir_cstr

.check_arch_leelo:
    cmp qword [rel usa_arch_leelo], 0
    je .check_arch_esc
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .al_w
    lea rdi, [rel asm_rt_arch_leelo_lin]
    call emitir_cstr
    jmp .check_arch_esc
.al_w:
    lea rdi, [rel asm_rt_arch_leelo_win]
    call emitir_cstr

.check_arch_esc:
    cmp qword [rel usa_arch_esc], 0
    je .check_tecla
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .ae_w
    lea rdi, [rel asm_rt_arch_esc_lin]
    call emitir_cstr
    jmp .check_tecla
.ae_w:
    lea rdi, [rel asm_rt_arch_esc_win]
    call emitir_cstr

.check_tecla:
    cmp qword [rel usa_tecla], 0
    je .check_dormir
    lea rdi, [rel asm_rt_tecla_lin]
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .tecla_emit
    lea rdi, [rel asm_rt_tecla_win]
.tecla_emit:
    call emitir_cstr

.check_dormir:
    cmp qword [rel usa_dormir], 0
    je .check_quees
    lea rdi, [rel asm_rt_dormir_lin]
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .dormir_emit
    lea rdi, [rel asm_rt_dormir_win]
.dormir_emit:
    call emitir_cstr

.check_quees:
    cmp qword [rel usa_quees], 0
    je .emitir_rodata
    lea rdi, [rel asm_rt_quees_lin]
    cmp qword [rel destino_actual], DEST_WINDOWS
    jne .quees_emit
    lea rdi, [rel asm_rt_quees_win]
.quees_emit:
    call emitir_cstr

.emitir_rodata:
    mov rbx, [rel num_cadenas]
    or rbx, [rel num_flotantes]
    or rbx, [rel usa_escribir_real]
    or rbx, [rel usa_leer_real]
    test rbx, rbx
    jz .emitir_data
    lea rdi, [rel asm_sec_rodata]
    call emitir_cstr

    cmp qword [rel usa_escribir_real], 0
    jne .si_rt_f
    cmp qword [rel usa_leer_real], 0
    je .solo_cads
.si_rt_f:
    lea rdi, [rel asm_rt_f_consts]
    call emitir_cstr

.solo_cads:

    xor r12, r12                ; i = 0
.ciclo_cad:
    cmp r12, [rel num_cadenas]
    jge .emitir_data
    lea rdi, [rel asm_pref_str]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    lea rdi, [rel asm_db_esp]
    call emitir_cstr

    lea rax, [rel tabla_cad_off]
    mov r13, [rax + r12*8]      ; off
    lea rax, [rel tabla_cad_len]
    mov r14, [rax + r12*8]      ; len
    xor r15, r15                ; j = 0
    test r14, r14
    jz .solo_cero
.ciclo_bytes:
    cmp r15, r14
    jge .cerrar_cad
    test r15, r15
    jz .sin_coma
    mov rdi, ','
    call emitir_byte
    mov rdi, ' '
    call emitir_byte
.sin_coma:
    lea rax, [rel pool_cadenas]
    mov rcx, r13
    add rcx, r15
    movzx rdi, byte [rax + rcx]
    call emitir_ent
    inc r15
    jmp .ciclo_bytes
.cerrar_cad:
    lea rdi, [rel asm_coma_cero]
    call emitir_cstr
    inc r12
    jmp .ciclo_cad
.solo_cero:
    mov rdi, '0'
    call emitir_byte
    call emitir_nl
    inc r12
    jmp .ciclo_cad

.emitir_data:
    ; Emitir literales flotantes en .rodata antes de .data
    xor r12, r12
.ciclo_flt:
    cmp r12, [rel num_flotantes]
    jge .sec_data_real
    lea rdi, [rel asm_pref_flt]
    call emitir_cstr
    mov rdi, r12
    call emitir_ent
    lea rdi, [rel asm_dq_esp]
    call emitir_cstr
    lea rax, [rel tabla_flt_ptr]
    mov rdi, [rax + r12*8]
    lea rax, [rel tabla_flt_len]
    mov rsi, [rax + r12*8]
    call emitir_texto
    call emitir_nl
    inc r12
    jmp .ciclo_flt

.sec_data_real:
    mov rbx, [rel num_globales]
    test rbx, rbx
    jz .fin
    ; Verificar si hay al menos una global escalar (es_arr == 0)
    xor r12, r12
    xor r13, r13
.chk_data_esc:
    cmp r12, [rel num_globales]
    jge .chk_data_fin
    lea rax, [rel tabla_glob_es_arr]
    cmp qword [rax + r12*8], 0
    jne .chk_data_sig
    mov r13, 1
    jmp .chk_data_fin
.chk_data_sig:
    inc r12
    jmp .chk_data_esc
.chk_data_fin:
    test r13, r13
    jz .fin

    lea rdi, [rel asm_sec_data]
    call emitir_cstr
    xor r12, r12
.ciclo_glob:
    cmp r12, [rel num_globales]
    jge .fin
    lea rax, [rel tabla_glob_es_arr]
    cmp qword [rax + r12*8], 0
    jne .skip_glob_data
    lea rdi, [rel asm_pref_glob]
    call emitir_cstr
    mov rax, r12
    shl rax, 6
    lea rdi, [rel tabla_glob_nom]
    add rdi, rax
    call emitir_cstr
    lea rdi, [rel asm_dq_esp]
    call emitir_cstr
    lea rax, [rel tabla_glob_val]
    mov rdi, [rax + r12*8]
    call emitir_ent
    call emitir_nl
.skip_glob_data:
    inc r12
    jmp .ciclo_glob
.fin:
    ; Verificar si hay al menos una global arreglo (es_arr == 1)
    xor r12, r12
    xor r13, r13
.chk_bss_arr:
    cmp r12, [rel num_globales]
    jge .chk_bss_fin
    lea rax, [rel tabla_glob_es_arr]
    cmp qword [rax + r12*8], 1
    jne .chk_bss_sig
    mov r13, 1
    jmp .chk_bss_fin
.chk_bss_sig:
    inc r12
    jmp .chk_bss_arr
.chk_bss_fin:
    mov rax, [rel usa_leer_linea]
    or rax, [rel usa_leer_ent]
    or rax, [rel usa_leer_real]
    or rax, [rel usa_sis_args]
    or rax, [rel usa_arch_leelo]
    or rax, [rel usa_arch_esc]
    or rax, r13
    test rax, rax
    jnz .emit_bss
    ret
.emit_bss:
    lea rdi, [rel asm_sec_bss_hdr]
    call emitir_cstr
    mov rax, [rel usa_leer_linea]
    or rax, [rel usa_leer_ent]
    or rax, [rel usa_leer_real]
    test rax, rax
    jz .bss_args
    lea rdi, [rel asm_bss_in_vars]
    call emitir_cstr
.bss_args:
    cmp qword [rel usa_sis_args], 0
    je .bss_arch
    cmp qword [rel destino_actual], DEST_WINDOWS
    je .bss_args_w
    lea rdi, [rel asm_bss_args_lin]
    call emitir_cstr
    jmp .bss_arch
.bss_args_w:
    lea rdi, [rel asm_bss_args_win]
    call emitir_cstr
.bss_arch:
    mov rax, [rel usa_arch_leelo]
    or rax, [rel usa_arch_esc]
    test rax, rax
    jz .bss_globs
    lea rdi, [rel asm_bss_arch_vars]
    call emitir_cstr
.bss_globs:
    xor r12, r12
.ciclo_bss_glob:
    cmp r12, [rel num_globales]
    jge .bss_done
    lea rax, [rel tabla_glob_es_arr]
    cmp qword [rax + r12*8], 1
    jne .skip_bss_glob
    lea rdi, [rel asm_pref_glob]
    call emitir_cstr
    mov rax, r12
    shl rax, 6
    lea rdi, [rel tabla_glob_nom]
    add rdi, rax
    call emitir_cstr
    lea rdi, [rel asm_resb_esp]
    call emitir_cstr
    lea rax, [rel tabla_glob_bytes]
    mov rdi, [rax + r12*8]
    call emitir_ent
    call emitir_nl
.skip_bss_glob:
    inc r12
    jmp .ciclo_bss_glob
.bss_done:
    ret
