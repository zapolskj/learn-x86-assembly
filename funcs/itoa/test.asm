global _start
extern itoa

section .bss
    buf resb 22             ; max int64 + \n + -

section .text
_start:
    ; \n to end
    mov rdi, buf + 21           ; 21 buffers byte
    mov byte [rdi], 10          ; write \n

    ; test num
    mov rax, -1844674407370955161
    ; itoa(rax: int64, rdi: buf_end) -> (rax: str_ptr, rdx: len)
    call itoa

    ; sys_write
    mov rsi, rax                ; rsi = *str
    inc rdx                     ; rdx++ (\n)
    mov eax, 1                  ; sys_write
    mov edi, 1                  ; stdout
    syscall

    ; exit
    mov eax, 60                 ; sys_exit
    xor edi, edi                ; errcode 0
    syscall
