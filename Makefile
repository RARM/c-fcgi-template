# ========== Configuration ==========
# Compiler and flags.
CC = gcc
CFLAGS = -Wall -g -std=c11
LDFLAGS = -lfcgi

# Directories.
SRC_DIR = src
BUILD_DIR = build
ASSETS_DIR = assets
TARGET = app

# ========== Folders and Files ==========

# Find all .c files in the source directory.
SOURCES = $(wildcard $(SRC_DIR)/*.c)

# Create a list of object files in the build directory.
OBJECTS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SOURCES))

# Assets files.
ASSETS = $(wildcard $(ASSETS_DIR)/*)

# ========== Commands ==========
.PHONY: build clean

# Compile the app (target).
build: $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR)/$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(BUILD_DIR)/$(TARGET) $(LDFLAGS)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Run Tests
# test:

# Package Assets

# Clean up build artifacts.
clean:
	rm -rf $(BUILD_DIR) $(TARGET)