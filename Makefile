# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -g

# Libraries
LDLIBS = -lcrypto

# Target executables
TARGETS = server client

all: $(TARGETS)

server: server.c
	$(CC) $(CFLAGS) -o server server.c $(LDLIBS)

client: client.c
	$(CC) $(CFLAGS) -o client client.c $(LDLIBS)

clean:
	rm -f $(TARGETS) *.o *~ server_log.txt client_log.txt