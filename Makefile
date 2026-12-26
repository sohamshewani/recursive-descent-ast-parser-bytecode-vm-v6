CC=g++
CFLAGS=-Wall -std=c++17 -g
SRC=src/parser.cpp src/ast.cpp src/codegen.cpp src/vm.cpp
OBJ=$(SRC:.cpp=.o)
TEST_SRC=tests/test_parser.cpp tests/test_codegen.cpp tests/test_vm.cpp
TEST_OBJ=$(TEST_SRC:.cpp=.o)
EXEC=test_runner

all: $(EXEC)

$(EXEC): main.o $(OBJ) $(TEST_OBJ)
	$(CC) -o $@ main.o $(OBJ) $(TEST_OBJ) $(CFLAGS)

test_runner.o: tests/test_runner.cpp

clean:
	rm -rf $(OBJ) $(TEST_OBJ) $(EXEC)