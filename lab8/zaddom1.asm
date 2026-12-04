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
    ; Inicjalizacja stosu i konfiguracja PORTB jako wyjście
    ldi r16, high(RAMEND)
    out SPH, r16
    ldi r16, low(RAMEND)
    out SPL, r16

    ldi r16, 0b11111111
    out DDRB, r16

MAIN:
    ; Zapis kodów 7-segmentowych cyfr 0..9 pod adresy 0x0060..0x0069
    ldi r26, low(0x0060)
    ldi r27, high(0x0060)

    ldi r16, 0b11111100
    st X+, r16
    ldi r16, 0b01100000
    st X+, r16
    ldi r16, 0b11011010
    st X+, r16
    ldi r16, 0b11110010
    st X+, r16
    ldi r16, 0b01100110
    st X+, r16
    ldi r16, 0b10110110
    st X+, r16
    ldi r16, 0b10111110
    st X+, r16
    ldi r16, 0b11100000
    st X+, r16
    ldi r16, 0b11111110
    st X+, r16
    ldi r16, 0b11110110
    st X+, r16

    ; Odczyt kodów cyfr indeksu (163948) do rejestrów r20..r25
    ldi r27, high(0x0060)

    ldi r26, 0x60 + 1
    ld r20, X
    ldi r26, 0x60 + 6
    ld r21, X
    ldi r26, 0x60 + 3
    ld r22, X
    ldi r26, 0x60 + 9
    ld r23, X
    ldi r26, 0x60 + 4
    ld r24, X
    ldi r26, 0x60 + 8
    ld r25, X

    ; Wyświetlanie kolejnych cyfr indeksu na PORTB w pętli
LOOP:
    out PORTB, r20
    call DELAY
    out PORTB, r21
    call DELAY
    out PORTB, r22
    call DELAY
    out PORTB, r23
    call DELAY
    out PORTB, r24
    call DELAY
    out PORTB, r25
    call DELAY
    rjmp LOOP

; Podprogram opóźniający
.org 0x0100
DELAY:
    ldi r17, 21
    ldi r18, 75
    ldi r19, 188
L1: dec r19
    brne L1
    dec r18
    brne L1
    dec r17
    brne L1
    ret
