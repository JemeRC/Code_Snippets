; ============================================================================
; HEADER - EXERCITIUL B4 (Beginner)
; Enunt: Ai un vector in .data numit "scoruri" de tip DWORD cu 5 elemente
;         (100, 250, 300, 450, 600). Folosind LEA si adresare bazata +
;         indexata + scalata (TYPE), incarca in EBX elementul de la indexul 3
;         (450) si adauga-i 50.
; ============================================================================
.data
    scoruri dword 100, 250, 300, 450, 600

.code
    mov rsi, 3          ; Indexul tinta

    lea rbx, [scoruri + rsi * TYPE scoruri]   ; RBX = adresa lui scoruri[3]
    mov ebx, [rbx]                            ; EBX = 450
    add ebx, 50                               ; EBX = 500
    mov [scoruri + rsi * TYPE scoruri], ebx   ; Optional: actualizeaza si in vector