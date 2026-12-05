; ============================================================================
; HEADER - EXERCITIUL B1 (Beginner)
; Enunt: Verifica valoarea din registrul EAX (interpretata CU SEMN, pe 32
;         de biti) si pune in AL un cod de stare:
;           - 1  daca EAX > 0
;           - 0  daca EAX == 0
;           - -1 (sau 0FFh) daca EAX < 0
; ============================================================================
.code
    mov eax, -12


.if sdword ptr eax > 0
    mov al, 1
.elseif sdword ptr eax == 0
    mov al, 0
.else
    mov al, -1
.endif