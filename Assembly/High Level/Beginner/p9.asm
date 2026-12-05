; ============================================================================
; HEADER - EXERCITIUL B9 (Beginner - Procedura cu USES si .IF)
; Enunt: Scrie o procedura numita "MaximDoua" care primeste doi parametri
;         "x: QWORD" si "y: QWORD" (cu semn) si returneaza maximul dintre ei
;         in RAX. Foloseste "USES rbx" in antetul procedurii si salveaza/
;         restaureaza corect procedura cu numele ei la ENDP. Apeleaza din
;         "main" cu 10 si 45.
; ============================================================================
.code

MaximDoua PROC USES rbx, x:SQWORD, y:SQWORD
    MOV RBX, x
    
    .IF RBX > y
        MOV RAX, RBX
    .ELSE
        MOV RAX, y
    .ENDIF

    ret
MaximDoua ENDP

main PROC

    invoke MaximDoua, 10, 45
    ; MaximDoua(10,45)

    ret
main ENDP