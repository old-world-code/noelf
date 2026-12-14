SRC = src

build: LD mkdir rmdir
	@mkdir -p bin
	@mv -v LD bin
	@mv -v mkdir.bin bin
	@mv -v rmdir.bin bin

LD:
	nasm -f elf64 -o LD.o $(SRC)/LD.asm
	ld -o LD LD.o
	chmod +x LD
	@rm LD.o

mkdir:
	nasm -f bin -o mkdir.bin $(SRC)/mkdir.asm

rmdir:
	nasm -f bin -o rmdir.bin $(SRC)/rmdir.asm

check: build
	@./LD mkdir.bin
	@./LD rmdir.bin

clean:
	@rm -rfv *.bin bin *.o LD


.PHONY: db
db: ; @cat -- README.md
