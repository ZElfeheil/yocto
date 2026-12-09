CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc
CFLAGS ?= -O2 -Wall -Wextra

.PHONY: all clean

all: hello libmessage.so

hello: main.o libmessage.so
	$(CC) $(LDFLAGS) -o $@ main.o -L. -Wl,--enable-new-dtags -Wl,-rpath,'$$ORIGIN' -lmessage $(LDLIBS)

libmessage.so: message.o
	$(CC) $(LDFLAGS) -shared -Wl,-soname,libmessage.so -o $@ message.o $(LDLIBS)

main.o: main.c message.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

message.o: message.c message.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -fPIC -c -o $@ $<

clean:
	$(RM) hello libmessage.so main.o message.o
