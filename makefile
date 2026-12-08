steg: main.o decode.o encode.o
	gcc main.o decode.o encode.o -o steg

main.o: main.c
	gcc -c main.c

decode.o: decode.c decode.h
	gcc -c decode.c

encode.o: encode.c encode.h
	gcc -c encode.c

clean:
	rm -f *.o steg