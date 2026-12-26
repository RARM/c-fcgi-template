# ========== Configuration ==========
# Compiler and flags.
CC = gcc
CFLAGS = -Wall -g -std=c11
LDFLAGS = -lfcgi

# Directories.
SRC_DIR = src
BUILD_DIR = build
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

# ========== Commands ==========
.PHONY: build assets clean clean-assets

# Compile the app (target).
build: assets $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR)/$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(BUILD_DIR)/$(TARGET) $(LDFLAGS)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Run Tests
# test:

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