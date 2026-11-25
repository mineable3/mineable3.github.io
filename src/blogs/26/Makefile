SRC := $(wildcard *.c)
OBJS := $(SRC:.c=.o)
TARGETS := $(SRC:.c=.out)

CC := gcc
# https://stackoverflow.com/questions/3375697/what-are-the-useful-gcc-flags-for-c
# -g is for debugging
C_FLAGS := -Wall -Wextra -std=c99 -g

all: $(TARGETS)
	
%.out: %.c
	$(CC) $(C_FLAGS) -o $@ $(subst .out,.c, $@)

run:
	./servers.out

clean:
	rm $(OBJS) $(TARGETS)

.PHONY: all clean
