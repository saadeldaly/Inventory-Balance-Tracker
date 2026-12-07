; masm-p02: net movements and balances
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    openingBalance WORD 10
    received       WORD 4, 0, 6, 2
    issued         WORD 3, 20, 1, 2

    netMovement    SDWORD 4 DUP(?)
    runningBalance SDWORD 4 DUP(?)
    closingBalance SDWORD ?

    titleText      BYTE "INVENTORY MOVEMENT AND BALANCE TRACKER",0
    openingLabel   BYTE "Opening balance: ",0
    receivedLabel  BYTE "Received: ",0
    issuedLabel    BYTE "Issued: ",0
    netLabel       BYTE "Net movements: ",0
    runningLabel   BYTE "Running balances: ",0
    closingLabel   BYTE "Closing balance: ",0

.code
main PROC
    ; Stage 1: Initialize the period count and index.
    mov ecx, LENGTHOF received
    mov esi, 0

    ; Stage 2: Subtract the unsigned quantities as 32-bit operands.
nextPeriod:
    movzx eax, received[esi*2]
    movzx edx, issued[esi*2]
    sub eax, edx
    mov netMovement[esi*4], eax
    inc esi
    loop nextPeriod

    ; calculate running balances
    movzx eax, openingBalance
    mov ecx, LENGTHOF netMovement
    mov esi, 0
nextBalance:
    add eax, netMovement[esi*4]
    mov runningBalance[esi*4], eax
    inc esi
    loop nextBalance

    mov closingBalance, eax

    ; stage 3: all results stored
resultsReady:
    nop

    ; stage 4: display inputs and results
    mov edx, OFFSET titleText
    call WriteString
    call Crlf
    call Crlf
    COA_PrintArray openingLabel, openingBalance, 1, TYPE openingBalance, 0, 0
    COA_PrintArray receivedLabel, received, LENGTHOF received, TYPE received, 0, 0
    COA_PrintArray issuedLabel, issued, LENGTHOF issued, TYPE issued, 0, 0
    COA_PrintArray netLabel, netMovement, LENGTHOF netMovement, TYPE netMovement, 1, 0
    COA_PrintArray runningLabel, runningBalance, LENGTHOF runningBalance, TYPE runningBalance, 1, 0
    COA_PrintArray closingLabel, closingBalance, 1, TYPE closingBalance, 1, 0

    exit
main ENDP
END main
