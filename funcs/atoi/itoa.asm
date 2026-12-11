section .text
global itoa

; converts int to ascii string
; input: rax = int; rdi = pointer to the end of the buffer
; output: rax = pointer to the begining of the string in the buffer,
; rdx = length of the string in bytes
itoa: 
	mov rcx, 10					; divider = 10
	mov r8, rdi					; save current end of buf, to calc len
	xor r9, r9					; negative flag
	
	test rax, rax				; test on sign
	jns .div_loop				; if not sign -> div_loop				
	inc r9						; r9 = 1 (negative flag == true)
	neg rax						; rax = -rax
	
.div_loop:
	xor edx, edx				; rdx = 0
	div rcx						; rax = rax / 10, rdx = rax % 10
	add dl, '0'					; int to ascii
	dec rdi						; pointer--
	mov [rdi], dl				; save char
	test rax, rax				; is this the end?
	jnz .div_loop				; if no - repeat
	
	test r9, r9					; test on sign
	jz .done					; if positive -> done
	dec rdi						; pointer--
	mov byte [rdi], '-'			; add '-'
	
.done:
	mov rax, rdi				; output pointer to rax
	mov rdx, r8
	sub rdx, rdi				; str len = end of buf - start of str
	ret							; return
