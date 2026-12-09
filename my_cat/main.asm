SYS_READ equ 0
SYS_WRITE equ 1
SYS_OPEN equ 2
SYS_CLOSE equ 3
SYS_EXIT equ 60

STDOUT equ 1
STDERR equ 2

BUF_SIZE equ 65536 			; 64kb

global _start

section .bss
	buf resb BUF_SIZE

section .data
	no_args_err_msg db "error: no arguments provided, enter least 1 argument with a file path", 10
	no_args_err_msg_len equ $ - no_args_err_msg

	open_err_msg db "error: cannot open file", 10
	open_err_msg_len equ $ - open_err_msg
	
	read_err_msg db "error: cannot read file", 10
	read_err_msg_len equ $ - read_err_msg
section .text
_start:

	; check args
	cmp qword [rsp], 2
	jl .no_args_err_msg		; if no args, exit with err
	
	mov r14, [rsp + 16]		; saving first arg
	
	; sys_open file passed as arg
	mov eax, SYS_OPEN		
	mov rdi, r14			; filename from arg
	xor esi, esi			; o_rdonly, 0
	syscall
	
	test rax, rax			; test on open failure
	js .open_err_msg		
	mov r15, rax			; if there no err, save fd

.read_loop:
	mov eax, SYS_READ
	mov rdi, r15			; fd
	mov esi, buf			; buf
	mov edx, BUF_SIZE		; bufsize 64kb
	syscall
	
	test rax, rax			; test on errs
	js .read_err_msg		; if rax < 0, err
	jz .eof					; if rax = 0, end of file
							
	mov rdx, rax			; readed bytes
	mov eax, SYS_WRITE
	mov edi, STDOUT			; 1
	mov esi, buf			; write buf
	syscall
	
	jmp .read_loop			; loop
	
.eof:
	; close fd
	mov eax, SYS_CLOSE		
	mov rdi, r15
	syscall
	
.no_err:
	xor edi, edi			; errcode 0
	jmp .exit
.no_args_err_msg:
	mov esi, no_args_err_msg
	mov edx, no_args_err_msg_len
	jmp .write_err
.open_err_msg:
	mov esi, open_err_msg
	mov edx, open_err_msg_len
	jmp .write_err
.read_err_msg:
	mov esi, read_err_msg
	mov edx, read_err_msg_len
.write_err:
	mov eax, SYS_WRITE
	mov edi, STDERR			; write err to stderr
	syscall
.err:
	mov edi, 1				; errcode 1
.exit:
	; exit
	mov eax, SYS_EXIT		
	syscall					
