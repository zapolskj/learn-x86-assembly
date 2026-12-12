global isalpha

section .rodata
symbol_table:
        times 48 db 0               ; 0..47
        times 10 db 0               ; 48..57
        times 7  db 0               ; 58..64
        times 26  db 1              ; 65..90
        times 6 db 0                ; 91..96
        times 26  db 1              ; 97..122
        times 133 db 0              ; 123..255

section .text

; int isalpha(int c);
; checks whether the passed character is a ch
; input: rdi -> ch (unsinged char)
; output: rax -> > 0 if char, 0 if a not char

isalpha:				
	movzx eax, dil					; safely get char
	movzx eax, byte [symbol_table + rax]	; ret true / false
	ret
