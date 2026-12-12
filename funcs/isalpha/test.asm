global _start
extern isalpha

section .text
_start:
	mov edi, 'A'
	call isalpha

