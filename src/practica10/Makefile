build: 
	gcc -m32 -c main.c
	nasm -f elf practica10.asm
	gcc -m32 practica10.o main.o -L ../../lib -lpc_io -no-pie -z noexecstack -o ../../bin/practica10.exe
run:
	./../../bin/practica10.exe
buildA: 
	nasm -f elf practica10.asm
	ld -m elf_i386 practica10.o -o ../../bin/practica10.exe ../../lib/libpc_io.a
runA:
	./../../bin/practica10.exe
