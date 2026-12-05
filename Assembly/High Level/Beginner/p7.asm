; ============================================================================
; HEADER - EXERCITIUL B7 (Beginner - Procedura cu .IF)
; Enunt: Scrie o procedura numita "EstePar" care primeste "numar: DWORD".
;         Folosind .IF, pune 1 in EAX daca numarul este par (restul la
;         impartirea cu 2 este 0), altfel pune 0 in EAX. Apeleaza procedura
;         din "main" cu valoarea 14.
; ============================================================================
.code

EstePar PROC numar:DWORD
    .IF (numar & 1) == 0
        MOV EAX, 1
    .ELSE
        MOV EAX, 0
    .ENDIF
    ret
EstePar ENDP

main PROC

    invoke EstePar, 14
    ; EstePar(14)
    ret
main ENDP