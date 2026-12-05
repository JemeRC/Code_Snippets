; ============================================================================
; HEADER - EXERCITIUL B3 (Beginner)
; Enunt: Pornind cu ECX = 15 si EAX = 0, foloseste o bucla .WHILE pentru a
;         aduna in EAX toate valorile lui ECX cat timp ECX > 0, scazand cate
;         3 din ECX la fiecare pas.
; ============================================================================
.code
    mov ecx, 15
    xor eax, eax        ; EAX = 0

.while ecx > 0
    add eax, ecx
    sub ecx, 3
.endw