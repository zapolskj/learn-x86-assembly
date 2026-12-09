SYS_EXIT equ 60

global _start

section .text
_start:
	; sys_exit
	mov eax, SYS_EXIT
	xor edi, edi 			; errcode 0
	syscall
