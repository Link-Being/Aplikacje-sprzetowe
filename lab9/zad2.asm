.nolist
.include "m16def.inc"
.list
.listmac
.device ATmega16

.cseg
.org 0x0000
jmp START

.org 0x0030
START:
    ; stos
    ldi r16, high(RAMEND)
    out SPH, r16
    ldi r16, low(RAMEND)
    out SPL, r16

    ; port B jako wyjscie, port A jako wejscie
    ldi r16, 0b11111111
    out DDRB, r16
    ldi r16, 0b00000000
    out DDRA, r16

    ; stan poczatkowy diod
    ldi r17, 0b11111110

MAIN:
    out PORTB, r17
    call DELAY

    ; sprawdzenie PA0
    sbis PINA, 0
    jmp PRAWO

LEWO:
    sec
    rol r17
    brcs MAIN
    ldi r17, 0b11111110
    jmp MAIN

PRAWO:
    sec
    ror r17
    brcs MAIN
    ldi r17, 0b01111111
    jmp MAIN

; opoznienie programowe
DELAY:
    ldi r20, 5
D1:
    ldi r21, 200
D2:
    ldi r22, 200
D3:
    dec r22
    brne D3
    dec r21
    brne D2
    dec r20
    brne D1
    ret
