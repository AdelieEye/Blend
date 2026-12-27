CC  := gcc
CXX := g++

TARGET_EXEC := blend
BUILD_DIR   := ./bin
SRC_DIRS    := ./src
LIBS_DIR    := ./libs

SRCS := $(shell find $(SRC_DIRS) -name '*.cpp' -or -name '*.c')
LIBS := $(shell find $(LIBS_DIR) -maxdepth 2 -name '*.cpp' -or -name '*.c')
LIBS := $(filter-out %imgui_demo.cpp, $(LIBS))
SRCS += $(LIBS)

OBJS := $(SRCS:%=$(BUILD_DIR)/%.o)
DEPS := $(OBJS:.o=.d)


INC_DIRS  := $(shell find $(SRC_DIRS) $(LIBS_DIR) -maxdepth 1 -type d)
INC_FLAGS := $(addprefix -I,$(INC_DIRS))
CPPFLAGS  := $(INC_FLAGS) -MMD -MP

CFLAGS   += -Wall -Wextra -g
CXXFLAGS += -Wall -Wextra -g
LDLIBS   := -lraylib -lGL -lm -lpthread -ldl -lrt -lX11

$(BUILD_DIR)/$(TARGET_EXEC): $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS) $(LDLIBS)

$(BUILD_DIR)/%.c.o: %.c
	mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/%.cpp.o: %.cpp
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

.PHONY: run clean
run: $(BUILD_DIR)/$(TARGET_EXEC)
	./$(BUILD_DIR)/$(TARGET_EXEC)

clean:
	rm -rf $(BUILD_DIR)

-include $(DEPS)
