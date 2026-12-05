; ============================================================================
; HEADER - EXERCITIUL T1 (Stil test x64: proc, PTR, LENGTHOF, .while)
; Enunt: Ai un vector "date" de tip SDWORD si doua variabile "minVal" si
;         "maxVal" de tip SDWORD. Completeaza procedura "AnalizaInterval" care
;         primeste pointerul catre vector, lungimea (QWORD) si pointerii catre
;         minVal si maxVal, parcurge elementele cu .while si scrie in minVal
;         cel mai mic element, iar in maxVal cel mai mare element.
; ============================================================================
include win64.inc
option win64:7
option literals:on

AnalizaInterval proto :PTR, :QWORD, :PTR, :PTR

.data
    date   SDWORD 15, -4, 28, 7, -19, 12
    minVal SDWORD ?
    maxVal SDWORD ?

.code
main proc
    AnalizaInterval(&date, LENGTHOF(date), &minVal, &maxVal)
    printf("min = %ld, max = %ld\n", minVal, maxVal)
    exit(0)
main endp

AnalizaInterval proc using rbx, pArr:PTR, qwLen:QWORD, pMin:PTR, pMax:PTR
    mov rsi, pArr
    mov rcx, qwLen

    mov ebx, [rsi]
    mov edx, [rsi]

    add rsi, sizeof(SDWORD)
    dec rcx

    .while rcx != 0
        mov eax, [rsi]
        .if sdword ptr eax < sdword ptr ebx
            mov ebx, eax
        .endif

        .if sdword ptr eax > sdword ptr edx
            mov edx, eax
        .endif

        add rsi, sizeof(SDWORD)
        dec rcx
    .endw

    mov rax, pMin
    mov [rax], ebx

    mov rax, pMax
    mov [rax], edx

    ret
AnalizaInterval endp
end