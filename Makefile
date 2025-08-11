build:
	# build the assembly linker
	nasm -f bin -o mkdir mkdir.asm
	nasm -f elf64 -o ld.o ld.asm
	ld -o ld ld.o
	chmod +x ld

	# just for fun, let's build a
	# C implementation of the same
	# thing (not required)
	gcc -o ld2 ld.c

run:
	./ld mkdir

clean:
	rm -rf *.bin *.o ld ld2 boop

disassemble:
	ndisasm mkdir
