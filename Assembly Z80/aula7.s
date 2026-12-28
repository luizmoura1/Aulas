; Assembly Z80 - Somando termos em DE e HL para mostrar o resultado em BC
org 30000               ; 7530
; ETAPA 1: Carga dos dados em DE e HL
; forma 3 - 8 bits via A como acumulador; immediate & register addressing
    ld  a, 64   ; n1
    ld  d, a
    
    ld  a, 128  ; n2
    ld  e, a

    ld  a, 128  ; n3
    ld  h, a

    ld  a, 192  ; n4
    ld  l, a 
; ETAPA 2: Soma de DE e HL
; forma 1 - HL como acumulador; register addressing
    add hl, de          ; 49472 ; c140
; ETAPA 3: Retorno ao BASIC
; forma 1 - Carga do resultado em BC; register addressing
    ld  b, h
    ld  c, l 
    ret







