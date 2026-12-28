; Assembly Z80 - Somando termos em DE e HL para mostrar o resultado em BC
org 30000               ; 7530
; ETAPA 1: Carga dos dados em DE e HL
; forma 2 - 16 bits; immediate addressing
    ld  de, 256*64+128  ; 256*n1+n2 ; 16512 ; 4080
    ld  hl, 256*128+192 ; 256*n3+n4 ; 32960 ; 80c0
; ETAPA 2: Soma de DE e HL
; forma 2 -  como acumulador; register addressing
    ld  a, l
    add a, e
    ld  l, a

    ld  a, h
    adc a, d    ; carry the one ; vai um
    ld  h, a
; ETAPA 3: Retorno ao BASIC
; forma 1 - Carga do resultado em BC; register addressing
    ld  b, h
    ld  c, l 
    ret
