section .bss
    buf resb 20

section .text
    extern utoa
    global _start

_start:
    mov rdi, 123456         ; integer to convert
    lea rsi, [buf + 20]     ; pointer to the end of buffer
    call utoa               ; return rax = pointer to string

    ; calculate string length for sys_write
    lea rdx, [buf + 20]     ; end of buffer
    sub rdx, rax            ; len (rdx) = buf_end - str_start

    ; erint via sys_write
    mov rsi, rax            ; string address
    mov rdi, 1              ; stdout
    mov rax, 1              ; sys_write
    syscall

    ; exit
    mov rax, 60             ; sys_exit
    xor rdi, rdi
    syscall
