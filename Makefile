build:
	nasm -f elf64 -o ld.o ld.asm
	ld -o LD ld.o
	chmod +x LD

clean:
	rm -rf *.o LD
