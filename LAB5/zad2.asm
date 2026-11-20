.include "m16def.inc"

.cseg
.org 0x0000
jmp START ; skok do poczatku programu

.org 0x0030
START:
    ldi r16, 0x04   ; starszy bajt adresu RAMEND dla ATmega16
    out SPH, r16
    ldi r16, 0x5F   ; mlodszy bajt adresu RAMEND dla ATmega16
    out SPL, r16

.equ DZIELNIK = 42  ; stala z zakresu od 1 do 63

MAIN:
    ldi r30, 0x54   ; mlodszy bajt dzielnej 340 dziesietnie
    ldi r31, 0x01   ; starszy bajt dzielnej 340 dziesietnie

    call DZIELENIE  ; wywolanie podprogramu dzielenia

KONIEC:
    jmp PC          ; zatrzymanie programu

.org 0x0100
DZIELENIE:
    ldi r28, 255    ; mlodszy bajt wyniku dzielenia
    ldi r29, 255    ; starszy bajt wyniku dzielenia

PETLA:
    adiw r29:r28, 1         ; zwiekszenie 16 bitowego wyniku o 1
    sbiw r31:r30, DZIELNIK  ; odjecie dzielnika od dzielnej
    brcc PETLA              ; skok powrotny gdy brak pozyczki

    adiw r31:r30, DZIELNIK  ; kompensacja reszty po przekroczeniu zera
    ret                     ; powrot z podprogramu
