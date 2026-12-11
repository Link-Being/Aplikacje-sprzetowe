.nolist
.include "m16def.inc"
.list
.listmac
.device ATmega16

; kody cyfr 0..7 dla wspolnej anody
.equ c_0 = 0b11000000
.equ c_1 = 0b11111001
.equ c_2 = 0b10100100
.equ c_3 = 0b10110000
.equ c_4 = 0b10011001
.equ c_5 = 0b10010010
.equ c_6 = 0b10000010
.equ c_7 = 0b11111000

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

MAIN:
    ; domyslnie wyswietlacz wygaszony
    ldi r18, 0b11111111

    ; testowanie przyciskow PA0..PA7
    sbis PINA, 0
    ldi r18, c_0
    sbis PINA, 1
    ldi r18, c_1
    sbis PINA, 2
    ldi r18, c_2
    sbis PINA, 3
    ldi r18, c_3
    sbis PINA, 4
    ldi r18, c_4
    sbis PINA, 5
    ldi r18, c_5
    sbis PINA, 6
    ldi r18, c_6
    sbis PINA, 7
    ldi r18, c_7

    out PORTB, r18
    jmp MAIN
