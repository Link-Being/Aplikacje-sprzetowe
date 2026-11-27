.nolist
.include "m16def.inc"
.list
.listmac
.device ATmega16

; Kody pojedynczych segmentów dla wyświetlacza ze wspólną anodą (0 = włączony)
; Układ bitów: PB7..PB0 -> hgfedcba (segmenty g oraz h pozostają zgaszone)
.equ seg_a = 0b00000001
.equ seg_b = 0b00000010
.equ seg_c = 0b00000100
.equ seg_d = 0b00001000
.equ seg_e = 0b00010000
.equ seg_f = 0b00100000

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
    ; Ustawienie wszystkich linii portu B jako wyjścia
    ldi r16, 0b11111111
    out DDRB, r16

loop:
    ; Kolejne zapalanie segmentów po obwodzie (a -> b -> c -> d -> e -> f)
    ldi r16, seg_a
    out PORTB, r16
    call DELAY

    ldi r16, seg_b
    out PORTB, r16
    call DELAY

    ldi r16, seg_c
    out PORTB, r16
    call DELAY

    ldi r16, seg_d
    out PORTB, r16
    call DELAY

    ldi r16, seg_e
    out PORTB, r16
    call DELAY

    ldi r16, seg_f
    out PORTB, r16
    call DELAY

    jmp loop

; Podprogram opóźnienia (~0,2 s przy taktowaniu 4 MHz)
.org 0x0100
DELAY:
    ldi r18, 4          ; Zmniejszono z 21 na 4, aby przyspieszyć animację
    ldi r19, 75
    ldi r20, 188
L1: dec r20
    brne L1
    dec r19
    brne L1
    dec r18
    brne L1
    ret
