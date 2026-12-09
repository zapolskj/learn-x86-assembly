SYS_WRITE equ 1
SYS_EXIT equ 60

BUF_SIZE equ 4096

STDERR equ 2

global _start

section .bss
	buffer resb BUF_SIZE
	counter resq 1

section .data
	no_args db "no args", 10
	no_args_len equ $ - no_args

section .text
_start:
    cmp qword [rsp], 2      ; argc < 2, no_args
    jl .no_args

    lea rbx, [rsp + 16]     ; argv[1]
    mov rdi, buffer 		; buf
.args_loop:
    mov rsi, [rbx]          ; argv[i]
    test rsi, rsi           ; 
    jz .all_done             ; if NULL all done

    mov rcx, [counter]
    test rcx, rcx
    jz .copy_arg_chars 

    cmp rcx, BUF_SIZE - 1   ; checking buffer
    jge .all_done
    mov byte [rdi + rcx], ' ' ; add space
    inc qword [counter]

.copy_arg_chars:
    mov rcx, [counter]      ; index
    mov al, [rsi] 
    test al, al             ; is end? (null)
    jz .next_arg             ; if null next_arg

    cmp rcx, BUF_SIZE - 1   ; buffer overflow protection
    jge .all_done

    mov [rdi + rcx], al     ; write byte to buf
    inc qword [counter]     ; counter++
    inc rsi                 ; rsi++
    jmp .copy_arg_chars

.next_arg:
    add rbx, 8              ; next arg
    jmp .args_loop

.all_done:
    mov rcx, [counter]
    mov byte [rdi + rcx], 10
    inc rcx
    mov [counter], rcx
    mov byte [rdi + rcx], 0 ; close string by 0

    ; out
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    mov rsi, buffer
    mov rdx, [counter]      ; len
    syscall


.no_err:
	xor edi, edi			; errcode 0
	jmp .exit
.no_args:
	mov rsi, no_args
	mov rdx, no_args_len
.write_err:
	mov rax, SYS_WRITE
	mov rdi, STDERR
	syscall
.errcode1:
	mov edi, 1
.exit:
	; sys_exit
	mov eax, SYS_EXIT
	syscall
