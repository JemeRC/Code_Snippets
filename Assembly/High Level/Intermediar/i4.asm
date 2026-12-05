; ============================================================================
; HEADER - EXERCITIUL I4 (Intermediar - Lucrul cu STRUCT)
; Enunt: Defineste o structura PRODUS cu urmatoarele campuri:
;           - cod:  WORD
;           - pret: DWORD
;           - stoc: DWORD
;         In .data, declara o variabila "prod1" de tip PRODUS cu valorile
;         cod = 102, pret = 80, stoc = 4.
;         In .code, folosind structuri decizionale HLL (.IF / .ELSE / .ENDIF):
;           - verifica daca prod1.stoc < 5;
;           - daca da, incrementeaza prod1.stoc cu 10 si adauga 20 la prod1.pret;
;           - altfel, scade 5 din prod1.pret.
;         La final, incarca noul pret din prod1.pret in EAX si noul stoc din
;         prod1.stoc in EBX.
; ============================================================================

PRODUS STRUCT
    cod     dw ?
    pret    dd ?
    stoc    dd ?
PRODUS ENDS 

.data
    prod1 PRODUS <102, 80, 4>

.code
    LEA RSI, prod1

    .if dword ptr [RSI].PRODUS.stoc < 5
        ADD dword ptr [RSI].PRODUS.stoc, 10
        ADD dword ptr [RSI].PRODUS.pret, 20
    .else
        SUB dword ptr [RSI].PRODUS.pret, 5
    .endif

    MOV EAX, dword ptr [RSI].PRODUS.pret
    MOV EBX, dword ptr [RSI].PRODUS.stoc