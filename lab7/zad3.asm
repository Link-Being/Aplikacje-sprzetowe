.nolist
.include "m16def.inc"
.list
.listmac
.device ATmega16

; Definicja stanów dla portu B:
; PB7..PB4 -> wybór cyfry (0 = aktywny tranzystor anody)
; PB3..PB0 -> kod BCD cyfry podawany na dekoder BCD/7-seg
.equ c_1 = 0b11100001   ; pozycja 1 (PB4=0), cyfra 1 (0001)
.equ c_2 = 0b11010010   ; pozycja 2 (PB5=0), cyfra 2 (0010)
.equ c_3 = 0b10110011   ; pozycja 3 (PB6=0), cyfra 3 (0011)
.equ c_4 = 0b01110100   ; pozycja 4 (PB7=0), cyfra 4 (0100)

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
    ; Ustawienie całego portu B jako wyjście (PB0..3 BCD, PB4..7 wybór pozycji)
    ldi r16, 0b11111111
    out DDRB, r16

loop:
    ; Wyświetlenie '1' na 1. pozycji
    ldi r16, c_1
    out PORTB, r16
    call DELAY

    ; Wyświetlenie '2' na 2. pozycji
    ldi r16, c_2
    out PORTB, r16
    call DELAY

    ; Wyświetlenie '3' na 3. pozycji
    ldi r16, c_3
    out PORTB, r16
    call DELAY

    ; Wyświetlenie '4' na 4. pozycji
    ldi r16, c_4
    out PORTB, r16
    call DELAY

    jmp loop

; Podprogram opóźnienia (~1 s przy taktowaniu 4 MHz)
.org 0x0100
DELAY:
    ldi r18, 21
    ldi r19, 75
    ldi r20, 188
L1: dec r20
    brne L1
    dec r19
    brne L1
    dec r18
    brne L1
    ret
