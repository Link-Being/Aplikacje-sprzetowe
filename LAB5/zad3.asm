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

MAIN:
    ; wpisanie 12 cyfr numeru ISBN 978030640615
    ldi r16, 9      ; cyfra 1 waga 1
    ldi r17, 7      ; cyfra 2 waga 3
    ldi r18, 8      ; cyfra 3 waga 1
    ldi r19, 0      ; cyfra 4 waga 3
    ldi r20, 3      ; cyfra 5 waga 1
    ldi r21, 0      ; cyfra 6 waga 3
    ldi r22, 6      ; cyfra 7 waga 1
    ldi r23, 4      ; cyfra 8 waga 3
    ldi r24, 0      ; cyfra 9 waga 1
    ldi r25, 6      ; cyfra 10 waga 3
    ldi r26, 1      ; cyfra 11 waga 1
    ldi r27, 5      ; cyfra 12 waga 3

    ; sumowanie cyfr o wadze 1 do rejestru r28
    ldi r28, 0      ; zerowanie sumy nieparzystych
    add r28, r16    ; dodanie cyfry 1
    add r28, r18    ; dodanie cyfry 3
    add r28, r20    ; dodanie cyfry 5
    add r28, r22    ; dodanie cyfry 7
    add r28, r24    ; dodanie cyfry 9
    add r28, r26    ; dodanie cyfry 11

    ; sumowanie cyfr o wadze 3 do rejestru r29
    ldi r29, 0      ; zerowanie sumy parzystych
    add r29, r17    ; dodanie cyfry 2
    add r29, r19    ; dodanie cyfry 4
    add r29, r21    ; dodanie cyfry 6
    add r29, r23    ; dodanie cyfry 8
    add r29, r25    ; dodanie cyfry 10
    add r29, r27    ; dodanie cyfry 12

    ; pomnozenie sumy parzystych przez 3 i dodanie do r28
    add r28, r29    ; dodanie pierwszej sumy parzystych
    add r28, r29    ; dodanie drugiej sumy parzystych
    add r28, r29    ; dodanie trzeciej sumy parzystych
    mov r31, r28    ; zapisanie pelnej sumy w r31

MOD10:
    cpi r28, 10     ; sprawdzenie czy wynik mniejszy od 10
    brlo CYFRA      ; skok gdy mamy juz reszte
    subi r28, 10    ; odjecie 10 od sumy
    jmp MOD10       ; powrot do kolejnego odejmowania

CYFRA:
    ldi r30, 0      ; domyslna cyfra kontrolna to 0
    cpi r28, 0      ; sprawdzenie czy reszta wynosi 0
    breq KONIEC     ; jesli reszta to zero konczymy
    ldi r30, 10     ; zaladowanie 10 do obliczenia roznicy
    sub r30, r28    ; cyfra kontrolna to 10 minus reszta

KONIEC:
    jmp PC          ; zatrzymanie programu
