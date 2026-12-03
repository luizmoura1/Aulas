        global _start

        section .rodata
space:  db      32          ; ' '
lf:     db      10          ; '\n'
k:      db      'Oi, '      ; length = 4

        section .bss
var:    resb    16
ovrflw  resb    1        

        section .text
_start:

%include 'exec_mod.asm'
%include 'proj_mod.asm'
%include 'invo_mod.asm'

fim:
        mov     ecx, lf
        mov     edx, 1
        call    escrita
    
        mov     eax, 1      ; sys_exit
        xor     ebx, ebx	; status 
        int     128         ; 0x80 ; 80h

escrita:
        mov     eax, 4      ; sys_write
        mov     ebx, 1      ; STDOUT, tela, terminal
        int     128         ; syscall_rq
        ret

leitura:
        mov     eax, 3		; SYS_READ
        mov     ebx, 0  	; STDIN, teclado
        int     128     	; SYSCALL_RQ
        ret;  
