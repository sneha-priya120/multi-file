CC:= gcc
CFLAGS:= -Iinclude -Wall -Werror -O2

SRCS := src/main.c src/hello.c
OBJS := $(SRCS:src/%.c=build/%.o)
BIN := build/firmware.elf
HEX := build/firmware.hex

all: $(BIN) $(HEX)

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@
	
$(BIN): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@
	
$(HEX): $(BIN)
	objcopy -o ihex $< $@
	
build: 
	mkdir -p build
	
clean: 
	rm -rf build
	

