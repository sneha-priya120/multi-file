CC:= gcc
CFLAGS:= -Include -Wall -Werror -02

SRCS := src/main.c src/hello.c
OBJS := $(SRCS:src/%.c=build/%.o)
BIN := build/firmware.elf
HEX := build/firmware.hex

.PHONY: all clean test

all: $(HEX)

build/%.o: src/%.c
	@mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@
	
$(BIN): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@
	
$(HEX): $(BIN)
	objcopy -o ihex $< $@
	
clean: 
	rm -rf build
	
test: all
	@./build/firmware.elf | grep -q "Hello from automotive firmware" && echo "Test passed" || (echo "Test failed" && exit 1)
