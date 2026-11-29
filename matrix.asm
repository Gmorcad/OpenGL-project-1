default rel

section .data
    one dd 1.0
    neg_one dd -1.0

section .text

    global generate_model_matrix

    extern sinf
    extern cosf

; generate_model_matrix(angle, scale, x, y, matrix_address)
generate_model_matrix:

    ; reserve 32 bytes shadow space to call functions sinf and cosf
    ; extra 24 bytes for own storage (first 4 params 4 bytes each, matrix_address 8 bytes)
    ; extra 8 required to store results from sinf and cosf
    ; total 64, but need 72 because 72 mod 16 is congruent to 40 mod 16

    ; at function entry rsp+0 is the return address, +8 to +39 is the shadow space and +40 is the fifth argument. 
    sub rsp, 72

    movss [rsp+32], xmm0
    movss [rsp+36], xmm1
    movss [rsp+40], xmm2
    movss [rsp+44], xmm3
    mov rax, [rsp+112]
    mov [rsp+48], rax

    movss xmm0, [rsp+32]
    call sinf
    movss [rsp+56], xmm0

    movss xmm0, [rsp+32]
    call cosf
    movss [rsp+60], xmm0

    ; Transformation matrix
    ; Write in column order
    ; s cos x  -s sin x  tx
    ; s sin x  s cos x   0
    ;    0        0      1

    movss xmm0, [rsp+36]
    mulss xmm0, [rsp+60]
    movss xmm1, [rsp+36]
    mulss xmm1, [rsp+56]
    xorps xmm2, xmm2
    mov rax, [rsp+48]
    movss [rax + 0], xmm0
    movss [rax + 4], xmm1
    movss [rax + 8], xmm2

    movss xmm0, [rsp+36]
    mulss xmm0, [rsp+56]
    movss xmm1, [neg_one]
    mulss xmm0, xmm1
    movss xmm1, [rsp+36]
    mulss xmm1, [rsp+60]
    xorps xmm2, xmm2
    movss [rax + 12], xmm0
    movss [rax + 16], xmm1
    movss [rax + 20], xmm2

    movss xmm0, [rsp+40]
    movss xmm1, [rsp+44]
    movss xmm2, [one]
    movss [rax + 24], xmm0
    movss [rax + 28], xmm1
    movss [rax + 32], xmm2

    add rsp, 72

    ret
