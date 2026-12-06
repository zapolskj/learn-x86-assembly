SYS_EXIT equ 60
SYS_WRITE equ 1

STDOUT equ 1

global _start

section .text
_start:
	sub rsp, 64
	
	; sys_read to stack
	xor eax, eax			; sys_read (0) 
	xor edi, edi 			; stdin
	mov rsi, rsp			; stack pointer
	mov edx, 64				; count
	syscall
	
	; sys_write from stack
	mov edx, eax
	mov edi, STDOUT
	mov eax, SYS_WRITE
	syscall
	
	; sys_exit
	mov eax, SYS_EXIT
	xor edi, edi 			; errcode 0
	syscall
