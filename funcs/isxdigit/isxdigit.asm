global isxdigit

section .rodata
hex_table:
        times 48 db 0               ; 0..47
        times 10 db 1               ; 48..57
        times 7  db 0               ; 58..64
        times 6  db 1               ; 65..70
        times 26 db 0               ; 71..96
        times 6  db 1               ; 97..102
        times 153 db 0              ; 103..255

section .text

; int isxdigit(int c);
; checks whether the passed character is a hex digit
; input: rdi -> int (unsigned char value)
; output: rax -> > 0 if digit, 0 if a not digit

isxdigit:				
	movzx eax, dil					; safely get char
	movzx eax, byte [hex_table + rax]	; ret true / false
	ret
