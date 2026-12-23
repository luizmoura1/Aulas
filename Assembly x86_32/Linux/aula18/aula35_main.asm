        global _start
        extern proj_est, invo_est, exec_est
        global escrita, k, var, space, leitura, ovrflw

        section .rodata
space:  db      32          ; ' '
k:      db      'Oi, '      ; length = 4

        section .bss
var:    resb    16
ovrflw: resb    1

        section .text
_start:

call proj_est
call invo_est
call exec_est

        mov     ecx, 10
        mov     edx, 1
        call    escrita
    
        mov     eax, 1      ; sys_exit
        xor     ebx, ebx    ; status 
        int     128         ; 0x80 ; 80h

escrita:
        mov     eax, 4      ; sys_write
        mov     ebx, 1      ; STDOUT, tela, terminal
        int     128         ; syscall_rq
        ret

leitura:
        mov     eax, 3      ; SYS_READ
        mov     ebx, 0  	; STDIN, teclado
        int     128     	; SYSCALL_RQ
        ret

