; ============================================================================
; HEADER - EXERCITIUL I2 (Intermediar - Bucla .REPEAT ... .UNTIL)
; Enunt: Pornind cu EDX = 3, foloseste o bucla .REPEAT ... .UNTIL in care
;         aduni 7 la EDX si apoi dublezi valoarea lui EDX (shl edx, 1).
;         Bucla se executa cel putin o data si se opreste cand EDX >= 100.
; ============================================================================
.code
    mov edx, 3          ; Valoare initiala

.REPEAT
    add edx, 7
    shl edx, 1
.UNTIL EDX >= 100