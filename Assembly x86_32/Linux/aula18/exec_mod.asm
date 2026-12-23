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

        ;As próximas 2 instruções foram adicionadas para evitar ler [var - 1]
        cmp     eax, 0
        jle     greeting                ; C: n > 0 && ... (n = eax); se n <= 0, pula o bloco

    	cmp     byte [var + eax - 1], 10
    	je      greeting                ; jz

flushing:
    	mov     ecx, ovrflw
    	mov     edx, 1
    	call    leitura

        ; As próximas 3 linhas comentadas seriam adicionadas para evitar travamento se EOF sem '\n' (ex.: pipe)
        ;cmp     eax, 0                  ; eax = retorno de leitura
        ;jle     fim_flushing            ; EOF ou erro: desiste de descartar

    	cmp     byte [ovrflw], 10
    	jne     flushing                ; jnz 
;fim_flushing:
    	mov     byte [var + 16 - 1], 10

greeting:
    	mov     ecx, k
    	mov     edx, 4
    	call    escrita

    	mov     ecx, var
    	pop     edx
    	call    escrita
; final do módulo

