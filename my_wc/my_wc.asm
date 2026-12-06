SYS_WRITE equ 1
SYS_EXIT equ 60

STDOUT equ 1
STDERR equ 2

BUF_SIZE equ 4096				; buf, 4kb

global _start

section .data
	read_err db "error: cannot read file", 10		; err msg
	read_err_len equ $ - read_err
	
	write_err db "error: cannot write file", 10		; err msg
	write_err_len equ $ - write_err
	
section .text
_start:
	sub rsp, BUF_SIZE			; buf in stack
	xor r12, r12				; total bytes read counter

.read_loop:
	; read from terminal
	xor eax, eax 				; sys_read, 0
	xor edi, edi				; stdin, 0
	mov rsi, rsp				; buf
	mov edx, BUF_SIZE			; count
	syscall

	test rax, rax				; checking result of sys_read
	js .read_err				; if < 0, goto err handling
	jz .done					; if = 0, eof, goto .done (ctrl + d)
	
	add r12, rax 				; add number of bytes read
	jmp .read_loop				; repeat reading
	
.done:
	add rsp, BUF_SIZE			; clean stack
	
	sub rsp, 32					; little buf for utoa
	lea rdi, [rsp + 31] 		; end addres of the buf
	mov byte [rdi], 10			; \n 
	
	mov rax, r12 				; count of read bytes
	call utoa
	
	; write num of bytes read 
	mov rsi, rax				; pointer
	inc rdx						; +1 to the len to include the \n
	mov eax, SYS_WRITE			; sys_write
	mov edi, STDOUT 			; stdout
	syscall
	
	test rax, rax
	js .write_err
	
	add rsp, 32 				; clean stack
	
.no_err:
	xor edi, edi				; errcode 0
	jmp .exit
.read_err:
	add rsp, BUF_SIZE			; clean stack
	mov esi, read_err			
	mov edx, read_err_len
	jmp .write_err_tty
.write_err:
	add rsp, 32					; clean stack
	mov esi, write_err				
	mov edx, write_err_len
.write_err_tty:
	mov eax, SYS_WRITE
	mov edi, STDERR				; write err to stderr
	syscall
	mov edi, 1
.exit:							; exit
	mov eax, SYS_EXIT
	syscall

; converts uint to ascii string
; input: rax = uint; rdi = pointer to the end of the buffer
; output: rax = pointer to the begining of the string in the buffer,
; rdx = length of the string in bytes
utoa: 
	mov rcx, 10					; divider = 10
	mov r8, rdi					; save current end of buf, to calc len
	
.div_loop:
	xor edx, edx				; rdx = 0
	div rcx						; rax = rax / 10, rdx = rax % 10
	add dl, '0'					; uint to ascii
	dec rdi						; pointer--
	mov [rdi], dl				; save char
	test rax, rax				; is this the end?
	jnz .div_loop				; if no - repeat
	
	mov rax, rdi				; output pointer to rax
	mov rdx, r8
	sub rdx, rdi				; str len = end of buf - start of str
	ret							; return
