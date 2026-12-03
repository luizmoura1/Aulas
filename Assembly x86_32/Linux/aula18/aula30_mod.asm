; início do módulo
		section .data
invo:	db	10, 10, 'ATRIBUIÇÃO EM TEMPO DE INVOCAÇÃO', 10
nvc_len	equ	$ - invo

msg:	db  'Entrada por linha de comando:', 10
msg_len	equ $ - msg

        section .text
        mov ecx, invo
        mov edx, nvc_len
        call escrita

        mov ecx, msg
        mov edx, msg_len
        call escrita

        mov ecx, k
        mov edx, 4
        call escrita

        mov esi, 8      ; contar (número de) argumentos      
.args:
        mov ecx, [esp + esi]          
        cmp ecx, 0
        jz .fim_args

        xor edx, edx    ; contar (número de) caracteres 
.chars:                 ; alternativas: push/pop ecx e mov esi-><-ecx 
        cmp byte [ecx + edx], 0   
        jz .fim_chars

        inc edx
        jmp .chars

.fim_chars:
        call escrita

        mov ecx, space
        mov edx, 1
        call escrita

        add esi, 4
        jmp .args

.fim_args:
; final do módulo
