CC = gcc
LD = ld
CFLAGS = -m32 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -m elf_i386

kernel.bin: ../kernel/main.c ../kernel/linker.ld
	$(CC) $(CFLAGS) -c ../kernel/main.c -o main.o
	$(LD) $(LDFLAGS) -T ../kernel/linker.ld main.o -o kernel.bin

initramfs.cpio: ../kernel/init.c
	# build init and create initramfs
	mkdir -p tmp
	# compile static init into tmp/bin
	gcc -static -o tmp/bin/init ../kernel/init.c
	chmod +x tmp/bin/init
	sudo mknod -m 666 tmp/dev/null c 1 3 || true
	sudo mknod -m 666 tmp/dev/console c 5 1 || true
	pushd tmp >/dev/null
	find . | cpio -o -H newc > ../initramfs.cpio
	popd >/dev/null
	rm -rf tmp

iso/almonte.iso: kernel.bin initramfs.cpio grub.cfg
	mkdir -p iso/boot/grub
	cp kernel.bin iso/boot/kernel.bin
	cp initramfs.cpio iso/boot/initramfs.cpio
	cp grub.cfg iso/boot/grub/grub.cfg
	grub-mkrescue -o iso/almonte.iso iso 2>/dev/null || xorriso -as mkisofs -R -J -o iso/almonte.iso iso
