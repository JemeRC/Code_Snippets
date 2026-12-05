; ============================================================================
; HEADER - EXERCITIUL I3 (Intermediar - Macro cu parametri si LOCAL)
; Enunt: Defineste un macro numit "ClampRange" cu parametrii:
;           - val:    registrul/variabila de verificat (cu semn)
;           - minVal: limita minima
;           - maxVal: limita maxima
;         Daca val < minVal, seteaza val la minVal; daca val > maxVal,
;         seteaza val la maxVal. Foloseste LOCAL pentru etichete si testeaza
;         macro-ul de doua ori in .code (de ex. pe RAX si RBX) fara erori
;         de etichete duplicate.
; ============================================================================
.code

ClampRange MACRO val:REQ, minVal:REQ, maxVal:REQ
    LOCAL check_max, done_clamp

    mov r8, val
    mov r9, minVal
    cmp r8, r9
    jge check_max

    mov val, r9
    jmp done_clamp

check_max:
    mov r9, maxVal
    cmp r8, r9
    jle done_clamp

    mov val, r9
    
done_clamp:
ENDM


    mov rax, -20
    mov rbx, 150

