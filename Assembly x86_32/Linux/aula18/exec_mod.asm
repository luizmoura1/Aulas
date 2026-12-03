; início do módulo
		section .data
exec:	db	10, 10, 'ATRIBUIÇÃO EM TEMPO DE EXECUÇÃO', 10
exc_len	equ	$ - exec

prompt:	db	'Informe seu nome: '
ppt_len	equ	$ - prompt

		section .text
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

    	cmp     [var + eax - 1], 10     ; byte?
    	je      greeting                ; jz

flushing:
    	mov     ecx, ovrflw
    	mov     edx, 1
    	call    leitura

    	cmp     [ovrflw], 10			; byte?
    	jne     flushing                ; jnz 

    	mov     [var + 16 -1], 10       ; byte?

greeting:
    	mov     ecx, k
    	mov     edx, 4
    	call    escrita

    	mov     ecx, var
    	pop     edx
    	call    escrita
; final do módulo

