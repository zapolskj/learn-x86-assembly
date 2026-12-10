global _start
extern utoa

section .bss
    buf resb 21                 ; max uint64 = 18446744073709551615 + \n

section .text
_start:
    ; \n to end
    mov rdi, buf + 20           ; 21 buffers byte
    mov byte [rdi], 10          ; write \n

    ; test num
    mov rax, 18446744073709551614
    call utoa                   ; rax = *str, rdx = len

    ; sys_write
    mov rsi, rax                ; rsi = *str
    inc rdx                     ; rdx++ 
    mov eax, 1                  ; sys_write
    mov edi, 1                  ; stdout
    syscall

    ; exit
    mov eax, 60                 ; sys_exit
    xor edi, edi                ; errcode 0
    syscall
