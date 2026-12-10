global strlen

; size_t strlen(const char *str) 
; input: rdi - address of start of a null-terminated string
; output: rax - len

section .text

strlen:
	xor rax, rax 			; len counter

.loop:
	cmp byte [rdi + rax], 0	; is end?
	je .done				; if end -> done
	inc rax					; counter++
	jmp .loop				; repeat
.done:
	ret						; return

