; Assembly Z80 - Soma de inteiros
org 30000
; ETAPA 1: Carga e soma no acumulador A, e carga do resultado em BC
; Fase 1: bytes baixos, menos significativos
    ld  a, 128      ; 3E 80
    add a, 192      ; C6 C0
    ld  c, a        ; 4F
; Fase 2: bytes altos, mais significativos
    ld  a, 64       ; 3E 40
    adc a, 128      ; CE 80   
    ld  b, a        ; 47
; ETAPA 2: Retorno ao BASIC
    ret             ; C9
