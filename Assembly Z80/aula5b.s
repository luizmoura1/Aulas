; Assembly Z80 - Somando termos em DE e HL para mostrar o resultado em BC
org 30000
; ETAPA 1: Carga dos dados em DE e HL
; forma 1 - 8 bits; immediate addressing
    ld  d, 64   ; n1
    ld  e, 128  ; n2
    ld  h, 128  ; n3
    ld  l, 192  ; n4
; ETAPA 2: Soma de DE e HL
; forma 1 - HL como acumulador; register addressing
    add hl, de
; ETAPA 3: Retorno ao BASIC
; forma 1 - Carga do resultado em BC; register addressing
    ld  b, h
    ld  c, l 
    ret