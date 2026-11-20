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
    ; wpisanie 10 cyfr fikcyjnego numeru PESEL 9705251234
    ldi r16, 9      ; wpisanie cyfry a
    ldi r17, 7      ; wpisanie cyfry b
    ldi r18, 0      ; wpisanie cyfry c
    ldi r19, 5      ; wpisanie cyfry d
    ldi r20, 2      ; wpisanie cyfry e
    ldi r21, 5      ; wpisanie cyfry f
    ldi r22, 1      ; wpisanie cyfry g
    ldi r23, 2      ; wpisanie cyfry h
    ldi r24, 3      ; wpisanie cyfry i
    ldi r25, 4      ; wpisanie cyfry j

    ldi r26, 3      ; wspolczynnik pomocniczy 3
    ldi r27, 7      ; wspolczynnik pomocniczy 7
    ldi r28, 9      ; wspolczynnik pomocniczy 9

    ldi r30, 0      ; zerowanie mlodszego bajtu sumy
    ldi r31, 0      ; zerowanie starszego bajtu sumy

    mul r16, r28    ; mnozenie a razy 9
    add r30, r0     ; dodanie do mlodszego bajtu sumy

    mul r17, r27    ; mnozenie b razy 7
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia do starszego bajtu

    mul r18, r26    ; mnozenie c razy 3
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    add r30, r19    ; dodanie d o wadze 1
    adc r31, r1     ; dodanie przeniesienia

    mul r20, r28    ; mnozenie e razy 9
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    mul r21, r27    ; mnozenie f razy 7
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    mul r22, r26    ; mnozenie g razy 3
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    add r30, r23    ; dodanie h o wadze 1
    adc r31, r1     ; dodanie przeniesienia

    mul r24, r28    ; mnozenie i razy 9
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    mul r25, r27    ; mnozenie j razy 7
    add r30, r0     ; dodanie do mlodszego bajtu
    adc r31, r1     ; dodanie przeniesienia

    call DZIELENIE10 ; wywolanie wlasnego podprogramu dzielenia przez 10

KONIEC:
    jmp PC          ; zatrzymanie programu

.org 0x0100
DZIELENIE10:
    ldi r29, 255    ; licznik wyniku zaczynamy od 255

LICZDALEJ:
    inc r29         ; zwiekszenie wyniku o 1
    subi r30, 10    ; odjecie 10 od mlodszego bajtu
    sbci r31, 0     ; odjecie pozyczki od starszego bajtu
    brcc LICZDALEJ  ; powtarzaj dopoki nie ma pozyczki

    ldi r16, 10     ; wartosc kompensujaca do odtworzenia reszty
    add r30, r16    ; dodanie 10 do mlodszego bajtu
    ldi r16, 0      ; zero do uwzglednienia przeniesienia
    adc r31, r16    ; dodanie przeniesienia do starszego bajtu
    ret             ; powrot z podprogramu
