; ============================================================================
; HEADER - EXERCITIUL B6 (Beginner - Proceduri HLL & USES)
; Enunt: Scrie o procedura numita "DubleazaInRBX" care primeste un parametru
;         "val: QWORD", dubleaza valoarea si o pune in RBX. Foloseste
;         directiva USES pentru a salva si restaura registrul RSI pe care il
;         folosesti intern in procedura. Apeleaza procedura din "main" cu 21.
; ============================================================================
.code


DubleazaInRBX PROC uses RSI, val:QWORD
    MOV RSI, val
    SHL RSI, 1

    MOV RBX, RSI
    RET
DubleazaInRBX ENDP

main PROC

    invoke DubleazaInRBX, 21
    ; DubleazaInRBX(21)

    ret
main ENDP