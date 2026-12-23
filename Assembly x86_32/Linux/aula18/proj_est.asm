; início do módulo
    	section .data
        extern escrita, k, var
        global proj_est
proj:	db	10, 10, 'ATRIBUIÇÃO EM TEMPO DE PROJETO', 10
prj_len	equ	$ - proj

init:	db	'Inicialização: ', 10
int_len	equ	$ - init

new:	db	10, 10, 'Nova atribuição: ', 10
new_len	equ	$ - new

        section .text
proj_est:
        mov     ecx, proj
        mov     edx, prj_len        ; 31
        call    escrita

        mov     ecx, init
        mov     edx, int_len        ; 16
        call    escrita

        mov     ecx, k
        mov     edx, 4
        call    escrita

        mov     dword [var], `Lara` ; little endian
        mov     ecx, var
        mov     edx, 4
        call    escrita

        mov     ecx, new
        mov     edx, new_len        ; 20
        call    escrita

        mov     ecx, k
        mov     edx, 4
        call    escrita

        mov     dword [var], `Ana ` ; Ana Liz'
        mov     word [var + 4], `Li` 
        mov     byte [var + 6], `z`
        mov     ecx, var
        mov     edx, 7
        call    escrita

        ret
; final do módulo
