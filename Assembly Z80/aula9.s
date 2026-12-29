; Assembly Z80 - Somando termos em DE e HL para mostrar o resultado em BC
org 30000               ; 7530
; ETAPA 1: Carga dos dados em DE e HL
; forma 2 - 16 bits; immediate addressing
;    ld  de, 256*64+128  ; 256*n1+n2 ; 16512 ; 4080
;    ld  hl, 256*128+192 ; 256*n3+n4 ; 32960 ; 80c0
; ETAPA 2: Carga e Soma dos dados via acumulador A e carga do resultado em BC 
; forma 2 - A como acumulador; immediate & register addressing
    ld  a, 128
    add a, 192
    ld  c, a

    ld  a, 64
    adc a, 128    ; carry the one ; vai um
    ld  b, a
; ETAPA 3: Retorno ao BASIC
; forma 1 - Carga do resultado em BC; register addressing
;    ld  b, h
;    ld  c, l 
    ret
