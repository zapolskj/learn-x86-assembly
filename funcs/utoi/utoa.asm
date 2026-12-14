section .text
global utoa

; converts uint to ascii string (System V AMD64 ABI)
; C signature: char* utoa(uint64_t value, char* buf_end)
; input: rdi = uint; rsi = pointer to the end of the buffer
; output: rax = pointer to the begining of the string in the buffer
utoa:
	mov rax, rdi				; move uint to rax for div
	mov rcx, 10					; divider = 10

.div_loop:
	xor edx, edx				; rdx = 0
	div rcx						; rax = rax / 10, rdx = rax % 10
	add dl, '0'					; uint to ascii
	dec rsi						; pointer--
	mov [rsi], dl				; save char
	test rax, rax				; is this the end?
	jnz .div_loop				; if no - repeat

	mov rax, rsi				; output pointer to rax
	ret							; return
