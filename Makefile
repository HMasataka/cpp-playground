# Configurable variables
CXX ?= g++-15
TARGET ?= cpp-playground
CXXSTD ?= c++23
BUILD_TYPE ?= Release

# Directories
SRC_DIRS := . src
OBJ_DIR := build
BIN_DIR := bin

# Sources and outputs
SRCS := $(foreach dir,$(SRC_DIRS),$(wildcard $(dir)/*.cpp))
OBJS := $(patsubst %.cpp,$(OBJ_DIR)/%.o,$(SRCS))
BIN := $(BIN_DIR)/$(TARGET)

# Flags
CXXFLAGS ?= -O2
CXXFLAGS += -std=$(CXXSTD) -Wall -Wextra -Wpedantic
LDFLAGS ?=

.PHONY: all run clean

all: $(BIN)

run: $(BIN)
	./$(BIN)

clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)

# Link
$(BIN): $(OBJS) | $(BIN_DIR)
	$(CXX) $(OBJS) $(LDFLAGS) -o $@

# Compile

$(OBJ_DIR)/%.o: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Ensure directories exist
$(BIN_DIR):
	@mkdir -p $@
