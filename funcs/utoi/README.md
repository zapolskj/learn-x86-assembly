## `utoa.asm`

Converts a 64-bit unsigned integer (`uint64_t`) into a non-null-terminated ASCII string following the **System V AMD64 ABI** (x86-64 Linux, NASM syntax).

### C Signature & Interface

```c
char* utoa(uint64_t value, char* buf_end);
```

* **Inputs:**
  * `rdi` — unsigned 64-bit integer to convert.
  * `rsi` — pointer to the **end** of the output buffer (writes right-to-left).
* **Output:**
  * `rax` — pointer to the beginning of the resulting string within the buffer.
* **Clobbered registers:** `rcx`, `rdx`, `rsi`.

> **Note:** The destination buffer must be at least **20 bytes** long to accommodate the maximum `uint64_t` value (`18446744073709551615`). String length can be computed by the caller via pointer subtraction: `buf_end - str`.

---

### Usage Example (C)

```c
#include <stdio.h>
#include <stdint.h>
#include <stddef.h>
#include <unistd.h>

extern char* utoa(uint64_t value, char* buf_end);

int main(void) {
    char buf[20];
    char* end = buf + sizeof(buf);

    char* str = utoa(123456, end);
    size_t len = (size_t)(end - str);

    // Output via write (no null-terminator needed)
    write(STDOUT_FILENO, str, len);
    write(STDOUT_FILENO, "\n", 1);

    // Output via printf using precision specifier
    printf("Result: %.*s (len: %zu)\n", (int)len, str, len);
    return 0;
}
```

#### Build & Run (with C)

```bash
nasm -f elf64 utoa.asm -o utoa.o
gcc main.c utoa.o -o app -no-pie
./app
```

---

### Usage Example (NASM)

```nasm
section .bss
    buf resb 20

section .text
    extern utoa
    global _start

_start:
    mov rdi, 123456         ; integer to convert
    lea rsi, [buf + 20]     ; pointer to the end of the buffer
    call utoa               ; returns: rax = pointer to string start

    ; Calculate string length for sys_write
    lea rdx, [buf + 20]     ; end of the buffer
    sub rdx, rax            ; rdx = buf_end - str_start

    ; Print via sys_write
    mov rsi, rax            ; string address
    mov rdi, 1              ; stdout
    mov rax, 1              ; sys_write
    syscall

    ; Exit
    mov rax, 60             ; sys_exit
    xor rdi, rdi
    syscall
```

#### Build & Run (Pure Assembly)

```bash
nasm -f elf64 utoa.asm -o utoa.o
nasm -f elf64 main.asm -o main.o
ld main.o utoa.o -o app
./app
```
