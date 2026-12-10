section .text
global utoa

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
