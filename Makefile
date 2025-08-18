SRC = src
DST = dst

build: LD mkdir rmdir

LD:
	nasm -f elf64 -o LD.o $(SRC)/LD.asm
	ld -o LD LD.o
	chmod +x LD
	rm LD.o

mkdir:
	nasm -f bin -o mkdir.bin $(SRC)/mkdir.asm

rmdir:
	nasm -f bin -o rmdir.bin $(SRC)/rmdir.asm

check: build
	@./LD mkdir.bin
	@./LD rmdir.bin

clean:
	@rm -rfv *.bin *.o LD
