# ========== Configuration ==========
# Compiler and flags.
CC = gcc
CFLAGS = -Wall -std=c99 -O2
LDFLAGS = -lfcgi

# Configuration for Google Unit Test.
CXX = g++
CXXFLAGS = -Wall -g -std=c++17 -I$(SRC_DIR)
GTEST_LIBS = -lgtest -lgtest_main -pthread

# Directories.
SRC_DIR = src
BUILD_DIR = build
TEST_DIR = test
ASSETS_DIR = assets
ASSETS_OUT_DIR = $(SRC_DIR)/assets
TARGET = app

# ========== Folders and Files ==========

# Find all .c files in the source directory.
SOURCES = $(wildcard $(SRC_DIR)/*.c)

# Create a list of object files in the build directory.
OBJECTS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SOURCES))

# Assets files.
ASSETS = $(wildcard $(ASSETS_DIR)/*)
ASSET_HEADERS = $(patsubst $(ASSETS_DIR)/%, $(ASSETS_OUT_DIR)/%.h, $(ASSETS))

# Unit testing.
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)
TEST_BIN = $(BUILD_DIR)/test_runner

# Exclude main.c from library objects used by tests.
LIB_OBJECTS = $(filter-out $(BUILD_DIR)/main.o, $(OBJECTS))

# ========== Commands ==========
.PHONY: build test assets clean-assets clean

# Compile the app (target).
build: assets $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR)/$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(BUILD_DIR)/$(TARGET) $(LDFLAGS)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Run Tests
test: $(TEST_BIN)
	./$(TEST_BIN)

$(TEST_BIN): $(TEST_SOURCES) $(LIB_OBJECTS)
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(GTEST_LIBS)

# Package Assets
assets: $(ASSET_HEADERS)

$(ASSETS_OUT_DIR)/%.h: $(ASSETS_DIR)/%
	@mkdir -p $(ASSETS_OUT_DIR)
	@sym=$$(printf 'asset_%s' "$*" | tr -c '[:alnum:]_' '_'); \
	xxd -i -n "$$sym" "$<" > "$@"

clean-assets:
	rm -rf $(ASSETS_OUT_DIR)/*

# Clean up build artifacts.
clean:
	rm -rf $(BUILD_DIR) $(TARGET)