global isdigit

section .text

; int isdigit(int c);
; checks whether the passed character is a decimal digit
; input: rdi -> int (unsigned char value)
; output: rax -> > 0 if digit, 0 if a not digit

isdidit:
	sub edi, '0'			; '0' - '9' to 0 - 9
	cmp edi, 9				; values less than '0' converts to large nums
	setbe al				; set byte if below or equals
	movzx eax, al			; expand al
	ret						; ret
