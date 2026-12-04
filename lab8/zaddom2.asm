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
    ; Inicjalizacja wskaźnika stosu
    ldi r16, high(RAMEND)
    out SPH, r16
    ldi r16, low(RAMEND)
    out SPL, r16

MAIN:
    ; Zapis 10 próbek pod adresy 0x0090..0x0099
    ldi r26, low(0x0090)
    ldi r27, high(0x0090)

    ldi r16, 100
    st X+, r16
    ldi r16, 120
    st X+, r16
    ldi r16, 85
    st X+, r16
    ldi r16, 200
    st X+, r16
    ldi r16, 150
    st X+, r16
    ldi r16, 95
    st X+, r16
    ldi r16, 110
    st X+, r16
    ldi r16, 130
    st X+, r16
    ldi r16, 140
    st X+, r16
    ldi r16, 173
    st X+, r16

    ; Odczyt próbek i obliczenie sumy 16-bitowej (r19:r18)
    ldi r26, low(0x0090)
    ldi r27, high(0x0090)
    clr r18
    clr r19
    clr r20
    ldi r17, 10

SUMA_LOOP:
    ld r16, X+
    add r18, r16
    adc r19, r20
    dec r17
    brne SUMA_LOOP

    ; Obliczenie średniej i zapis wyniku (0x009A - iloraz, 0x009B - reszta)
    call DIV10_16BIT
    st X+, r21
    st X+, r18

    jmp PC

; Podprogram dzielenia liczby 16-bitowej (r19:r18) przez 10
.org 0x0100
DIV10_16BIT:
    clr r21
DIV_LOOP:
    cpi r19, 0
    brne ODEJMIJ_10
    cpi r18, 10
    brlo KONIEC_DIV

ODEJMIJ_10:
    subi r18, 10
    sbci r19, 0
    inc r21
    rjmp DIV_LOOP

KONIEC_DIV:
    ret
