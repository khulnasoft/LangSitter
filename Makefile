# Makefile for building and testing Tree-sitter grammars

# Default target
all: build

# Target to build all grammars
build: ./scripts/build.sh
	@echo "Running build script..."
	./scripts/build.sh

# Target to run grammar tests
test: ./tests/grammar_tests.sh
	@echo "Running grammar tests..."
	./tests/grammar_tests.sh

# Target to clean up any generated files
clean:
	@echo "Cleaning up build files..."
	# Add clean commands here if necessary, such as removing compiled files

.PHONY: all build test clean
