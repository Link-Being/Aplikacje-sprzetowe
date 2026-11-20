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
    ; Inicjalizacja wskaźnika stosu (wymagana przed użyciem call/ret)
    ldi r16, high(RAMEND)
    out SPH, r16
    ldi r16, low(RAMEND)
    out SPL, r16

    ; Konfiguracja całego portu B jako wyjście
    ldi r16, 0b11111111
    out DDRB, r16

    ; Pozycja startowa - zapalona dioda na PB0
    ldi r17, 0b00000001

LOOP:
    ; Przesuwanie w lewo (od PB0 do PB6, 7 kroków)
    ldi r21, 7
LEFT:
    mov r16, r17
    com r16             ; Negacja bitów (diody sterowane stanem niskim '0')
    out PORTB, r16
    call DELAY
    lsl r17             ; Przesunięcie jedynki o 1 bit w lewo
    dec r21
    brne LEFT

    ; Przesuwanie w prawo (od PB7 do PB1, 7 kroków)
    ldi r21, 7
RIGHT:
    mov r16, r17
    com r16
    out PORTB, r16
    call DELAY
    lsr r17             ; Przesunięcie jedynki o 1 bit w prawo
    dec r21
    brne RIGHT

    jmp LOOP

; Podprogram opóźniający (~1 s przy taktowaniu 4 MHz)
.org 0x0100
DELAY:
    ldi r18, 21         ; Zmniejsz tę wartość (np. na 3 lub 4), aby przyspieszyć efekt
    ldi r19, 75
    ldi r20, 188
L1: dec r20
    brne L1
    dec r19
    brne L1
    dec r18
    brne L1
    ret
