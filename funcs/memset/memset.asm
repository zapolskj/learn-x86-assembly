global memset

section .text
; void *memset(void *s, int c, size_t n);
; input: rdi -> void *s (mem region), rsi -> int c (byte), 
; rdx -> size_t n (count)
; output: rax -> void * ( == void s*) 

memset:
	mov r8, rdi 			; save s
	mov rax, rsi			; byte being written
	mov rcx, rdx			; counter
	cld						; DF = 0
	rep stosb				; memset
	mov rax, r8				; return s
	retы
