; ============================================================================
; HEADER - EXERCITIUL I1 (Intermediar - Bucla .FOR, .CONTINUE si .BREAK)
; Enunt: Parcurge un contor de la 1 la 50. Aduna in RAX doar numerele
;         divizibile cu 3 (folosind .CONTINUE pentru cele care nu sunt
;         divizibile cu 3). Daca suma din RAX depaseste 120 (> 120),
;         opreste imediat bucla folosind .BREAK.
; ============================================================================
.code
    xor rax, rax        ; Suma initiala = 0
    xor rbx, rbx
    mov r8, 3
.FOR (rcx=1 : rcx<=50 : rcx++)
    mov rax, rcx
    xor rdx, rdx
    div r8

    .IF rdx != 0
        .CONTINUE
    .ENDIF
    add rbx, rcx
.ENDFOR 

mov rax, rbx