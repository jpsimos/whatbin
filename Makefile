CCFLAGS = --std=c99 -O0 -Wall -fmessage-length=0
SRCS = $(wildcard *.c)
OBJS = $(SRCS:.c=.o)

.PHONY: clean

all: $(OBJS) whatbin

whatbin: $(OBJS)
	$(CC) $(CCFLAGS) -o whatbin $(OBJS)

clean:
	rm -f $(OBJS) whatbin

%.o: %.c
	$(CC) $(CCFLAGS) -c $< -o $@

