; Assembly Z80 - Somando termos em DE e HL para mostrar o resultado em BC
org 30000               ; 7530
; ETAPA 1: Carga dos dados em DE e HL
; forma 2 - 16 bits; immediate addressing
    ld  de, 256*64+128  ; 16512 ; 4080
    ld  hl, 256*128+192 ; 32960 ; 80c0
; ETAPA 2: Soma de DE e HL
; forma 1 - HL como acumulador; register addressing
    add hl, de          ; 49472 ; c140
; ETAPA 3: Retorno ao BASIC
; forma 1 - Carga do resultado em BC; register addressing
    ld  b, h
    ld  c, l 
    ret







