global _start
extern strlen

section .data
	test_str db "test string", 10, 0		; null-terminated string

section .text
_start:
	mov rdi, test_str						; prepare data
	call strlen								; call func
	
	mov rdx, rax							; len
	mov eax, 1								; sys_write
	mov edi, 1								; stdout
	mov esi, test_str						; str
	syscall	
	
	mov eax, 60								; sys_exit
	xor edi, edi							; errcode 0
	syscall
