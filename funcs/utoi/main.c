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

    // output via write (no null-terminator needed)
    write(STDOUT_FILENO, str, len);
    write(STDOUT_FILENO, "\n", 1);

    // output via printf using precision specifier
    printf("Result: %.*s (len: %zu)\n", (int)len, str, len);
    return 0;
}
