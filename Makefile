AddressBook : main.o file.o contact.o populate.o
	gcc -o AddressBook main.o file.o contact.o populate.o
main.o : main.c
	gcc -c main.c
file.o : file.c
	gcc -c file.c
contact.o : contact.c
	gcc -c contact.c
populate.o : populate.c
	gcc -c populate.c
clean :
	rm -f *.o AddressBook


# // to obtain output
# make
# ls
# make
# make clean


# //Alternate method 
# OBJ := $(patsubst %c, %o, $(wildcard *.c))
# AddressBook : $(OBJ)
# 	gcc -o $@ $^
# clean:
# 	rm *.AddressBook *.o