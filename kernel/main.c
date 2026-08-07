#include <stdint.h>

static inline void outb(uint16_t port, uint8_t val) {
 __asm__ volatile ("outb %0, %1" : : "a"(val), "Nd"(port));
}

void serial_write(const char *s) {
 while (*s) {
 outb(0x3F8, *s++);
 }
}

void kmain(void) {
 serial_write("Hello, Almonte\n");
 for (;;) __asm__ volatile ("hlt");
}
