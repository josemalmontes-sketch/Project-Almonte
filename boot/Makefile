CC = gcc
LD = ld
CFLAGS = -m32 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -m elf_i386

all: iso/almonte.iso

kernel.bin: ../kernel/main.c ../kernel/linker.ld
	$(CC) $(CFLAGS) -c ../kernel/main.c -o main.o
	$(LD) $(LDFLAGS) -T ../kernel/linker.ld main.o -o kernel.bin

init: ../tools/init.c
	$(CC) $(CFLAGS) -static ../tools/init.c -o init
	mkdir -p iso/boot
	cp init iso/boot/init || true

initramfs: ./tools/mkinitramfs.sh init
	chmod +x ./tools/mkinitramfs.sh
	./tools/mkinitramfs.sh

iso/almonte.iso: kernel.bin grub.cfg initramfs
	mkdir -p iso/boot/grub
	cp kernel.bin iso/boot/kernel.bin
	cp init iso/boot/init || true
	cp initramfs.cpio iso/boot/initramfs.cpio || true
	cp grub.cfg iso/boot/grub/grub.cfg
	grub-mkrescue -o iso/almonte.iso iso 2>/dev/null || xorriso -as mkisofs -R -J -o iso/almonte.iso iso

clean:
	rm -f main.o kernel.bin init initramfs.cpio iso/almonte.iso
