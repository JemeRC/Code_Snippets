; ============================================================================
; HEADER - EXERCITIUL B2 (Beginner)
; Enunt: Avand in RCX o optiune (1, 2 sau 3), actualizeaza RAX astfel:
;           - 1: aduna 25 la RAX
;           - 2: scade 10 din RAX
;           - 3: inmulteste RAX cu 4
;           - orice alta valoare: pune 0 in RAX
; ============================================================================
.code
    mov rcx, 2          ; Optiunea de test
    mov rax, 30         ; Valoarea initiala in RAX

option SWITCHSTYLE: ASMSTYLE
.switch rcx
    .case 1
        add rax, 25
    .case 2
        sub rax, 10
    .case 3
        shl rax, 2
    .default
        mov rax, 0
.endsw