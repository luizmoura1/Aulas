; início do módulo
        section .data
        extern escrita, k, space
        global invo_est
invo:	db	10, 10, 'ATRIBUIÇÃO EM TEMPO DE INVOCAÇÃO', 10
nvc_len	equ	$ - invo

msg:	db	'Entrada por linha de comando:', 10
msg_len	equ	$ - msg

        section .text
invo_est:
        mov	ecx, invo
        mov	edx, nvc_len
        call	escrita

        mov	ecx, msg
        mov	edx, msg_len
        call 	escrita

        mov 	ecx, k
        mov 	edx, 4
        call 	escrita

        mov 	esi, 12      ; 8 -> 12 por causa do call   
.args:
        mov 	ecx, [esp + esi]
        cmp 	ecx, 0
        jz 	.fim_args

        xor 	edx, edx
.chars:
        cmp 	byte [ecx + edx], 0
        jz 	.fim_chars

        inc 	edx
        jmp 	.chars

.fim_chars:
        call 	escrita

        mov 	ecx, space
        mov 	edx, 1
        call 	escrita

        add 	esi, 4
        jmp 	.args

.fim_args:
        ret
; final do módulo
