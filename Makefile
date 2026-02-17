all: parser/rholang.so

parser/rholang.so: src/parser.c
	mkdir -p parser
	$(CC) -shared -fPIC -o $@ $< -I src

clean:
	rm -f parser/rholang.so

.PHONY: all clean
