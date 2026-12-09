SYS_EXIT  equ 60
SYS_WRITE equ 1

STDOUT    equ 1
BUF_SIZE  equ 4096 			; 4kb buf 

global _start

section .text
_start:
	sub rsp, BUF_SIZE		; buf for loop

.read_loop:
	; 1. sys_read, input
	xor eax, eax 			; 0 (sys_read)
	xor edi, edi			; fd, stdin, 0
	mov rsi, rsp			; buf, stack
	mov edx, BUF_SIZE
	syscall

	test rax, rax
	jz .no_err				; EOF -> exit no err
	js .err					; err -> exit err
	
	; 2. upper
	xor ecx, ecx			; current byte index
.upper_loop:
	cmp rcx, rax			; is end?
	jge .done				; if greater or equals jmp to .done
	
	; is byte a lowercase char?
	mov dl, [rsp + rcx]
	cmp dl, 'a'
	jb .next_byte
	cmp dl, 'z'
	ja .next_byte

	; lowercase -> uppercase 
	sub byte [rsp + rcx], 32

.next_byte:
	inc ecx					; counter++
	jmp .upper_loop			; loop

.done:
	; 3. sys_write, output
	mov edx, eax			; count bytes read
	mov eax, SYS_WRITE
	mov edi, STDOUT			; fd, stdout, 1
	mov rsi, rsp			; buf, stack
	syscall

	test rax, rax			; test on errs
	js .err	

	jmp .read_loop

.no_err:
	xor edi, edi			; errcode 0
	jmp .exit
.err:
	mov edi, 1				; errcode 1
.exit:
	mov eax, SYS_EXIT
	syscall
