; ============================================================================
; HEADER - EXERCITIUL B5 (Beginner - Proceduri HLL)
; Enunt: Scrie o procedura numita "SumaDoua" care primeste doi parametri de
;         tip DWORD ("a" si "b") si returneaza suma lor in registrul EAX.
;         Apoi apeleaza procedura folosind "invoke" din "main" cu valorile
;         17 si 25 (rezultatul in EAX va fi 42).
; ============================================================================
.code


SumaDoua PROC a:DWORD, b:DWORD 
    mov eax, a
    add eax, b
    ret 
SumaDoua ENDP

main PROC

    invoke SumaDoua, 17,  25
    ; SumaDoua(17, 25)

    ret
main ENDP