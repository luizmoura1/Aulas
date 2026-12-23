; início do módulo
		section .data
        extern escrita, var, leitura, ovrflw, k
        global exec_est
exec:	db	10, 10, 'ATRIBUIÇÃO EM TEMPO DE EXECUÇÃO', 10
exc_len	equ	$ - exec

prompt:	db	'Informe seu nome: '
ppt_len	equ	$ - prompt

		section .text
exec_est:
    	mov     ecx, exec
    	mov     edx, exc_len
    	call    escrita

    	mov     ecx, prompt
    	mov     edx, ppt_len
    	call    escrita

    	mov     ecx, var
    	mov     edx, 16
    	call    leitura
    	push    eax 

; ver melhoria em exec_mod.asm
    	cmp     byte [var + eax - 1], 10
    	je      greeting                ; jz

flushing:
    	mov     ecx, ovrflw
    	mov     edx, 1
    	call    leitura

; ver melhoria em exec_mod.asm
    	cmp     byte [ovrflw], 10
    	jne     flushing                ; jnz 

    	mov     byte [var + 16 - 1], 10

greeting:
    	mov     ecx, k
    	mov     edx, 4
    	call    escrita

    	mov     ecx, var
    	pop     edx
    	call    escrita

        ret
; final do módulo

