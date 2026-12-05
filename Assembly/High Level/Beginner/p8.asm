; ============================================================================
; HEADER - EXERCITIUL B8 (Beginner - Procedura cu mai multi parametri)
; Enunt: Scrie o procedura numita "CalculeazaDiferenta" care primeste trei
;         parametri de tip DWORD ("a", "b", "c"). Calculeaza (a + b) - c in
;         registrul EAX. Apeleaza procedura din "main" folosind "invoke" cu
;         valorile 20, 15 si 8 (rezultatul in EAX va fi 27).
; ============================================================================
.code

CalculeazaDiferenta PROC a:DWORD, b:DWORD, c:DWORD
    MOV EAX, a
    ADD EAX, b
    SUB EAX, c

    ret
CalculeazaDiferenta ENDP

main PROC
    
    invoke CalculeazaDiferenta, 20, 15, 8
    ; CalculeazaDiferenta(20,15,8)

    ret
main ENDP