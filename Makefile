# IPC Demonstration Makefile
# Author: Generated for IPCDemonstration project
# Comprehensive build system for all IPC communication methods

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -g
PTHREAD_FLAGS = -lpthread
# RT_FLAGS = -lrt  # Not needed on macOS, uncomment if needed on Linux
RT_FLAGS =

# Directories
SHARED_MEM_DIR = SharedMemory
NAMED_PIPES_DIR = NamedPipes
MSG_QUEUES_DIR = MessageQueues
ORDINARY_PIPES_DIR = OrdinaryPipes

# Executables
SHARED_MEM_TARGETS = $(SHARED_MEM_DIR)/producer $(SHARED_MEM_DIR)/consumer
NAMED_PIPES_TARGETS = $(NAMED_PIPES_DIR)/producer $(NAMED_PIPES_DIR)/consumer
MSG_QUEUE_TARGETS = $(MSG_QUEUES_DIR)/message_passing
ORDINARY_PIPE_TARGETS = $(ORDINARY_PIPES_DIR)/ordinary_pipe $(ORDINARY_PIPES_DIR)/dup_example_1 $(ORDINARY_PIPES_DIR)/dup_example_2 $(ORDINARY_PIPES_DIR)/dup_map_stdout

# Message queues not available on macOS - include only on Linux
BASIC_TARGETS = $(SHARED_MEM_TARGETS) $(NAMED_PIPES_TARGETS) $(ORDINARY_PIPE_TARGETS)
ALL_TARGETS = $(BASIC_TARGETS) $(MSG_QUEUE_TARGETS)

# Default target (basic IPC methods that work on all systems)
all: $(BASIC_TARGETS)
	@echo "Basic IPC demonstration programs built successfully!"

# All targets including message queues (Linux-specific)
all-linux: $(ALL_TARGETS)
	@echo "All IPC demonstration programs built successfully!"

# Shared Memory IPC
$(SHARED_MEM_DIR)/producer: $(SHARED_MEM_DIR)/producer.c
	@echo "Building Shared Memory Producer..."
	$(CC) $(CFLAGS) -o $@ $< $(RT_FLAGS)

$(SHARED_MEM_DIR)/consumer: $(SHARED_MEM_DIR)/consumer.c
	@echo "Building Shared Memory Consumer..."
	$(CC) $(CFLAGS) -o $@ $< $(RT_FLAGS)

# Named Pipes (FIFO) IPC
$(NAMED_PIPES_DIR)/producer: $(NAMED_PIPES_DIR)/producer.c
	@echo "Building Named Pipe Producer..."
	$(CC) $(CFLAGS) -o $@ $<

$(NAMED_PIPES_DIR)/consumer: $(NAMED_PIPES_DIR)/consumer.c
	@echo "Building Named Pipe Consumer..."
	$(CC) $(CFLAGS) -o $@ $<

# Message Queues IPC
$(MSG_QUEUES_DIR)/message_passing: $(MSG_QUEUES_DIR)/message_passing.c
	@echo "Building POSIX Message Queue Demo..."
	$(CC) $(CFLAGS) -o $@ $< $(RT_FLAGS)

# Ordinary Pipes IPC
$(ORDINARY_PIPES_DIR)/ordinary_pipe: $(ORDINARY_PIPES_DIR)/ordinary_pipe.c
	@echo "Building Ordinary Pipe Demo..."
	$(CC) $(CFLAGS) -o $@ $<

$(ORDINARY_PIPES_DIR)/dup_example_1: $(ORDINARY_PIPES_DIR)/dup_example_1.c
	@echo "Building Dup Example 1..."
	$(CC) $(CFLAGS) -o $@ $<

$(ORDINARY_PIPES_DIR)/dup_example_2: $(ORDINARY_PIPES_DIR)/dup_example_2.c
	@echo "Building Dup Example 2..."
	$(CC) $(CFLAGS) -o $@ $<

$(ORDINARY_PIPES_DIR)/dup_map_stdout: $(ORDINARY_PIPES_DIR)/dup_map_stdout.c
	@echo "Building Dup Map Stdout..."
	$(CC) $(CFLAGS) -o $@ $<

# Individual IPC method builds
shared-memory: $(SHARED_MEM_TARGETS)
	@echo "Shared Memory IPC programs built."

named-pipes: $(NAMED_PIPES_TARGETS)
	@echo "Named Pipes IPC programs built."

message-queues: $(MSG_QUEUE_TARGETS)
	@echo "Message Queue IPC programs built."

ordinary-pipes: $(ORDINARY_PIPE_TARGETS)
	@echo "Ordinary Pipes IPC programs built."

# Demo targets for each IPC method
demo-shared-memory: $(SHARED_MEM_TARGETS)
	@echo "=== Shared Memory IPC Demonstration ==="
	@echo "Run in separate terminals:"
	@echo "Terminal 1: ./$(SHARED_MEM_DIR)/producer"
	@echo "Terminal 2: ./$(SHARED_MEM_DIR)/consumer"
	@echo ""

demo-named-pipes: $(NAMED_PIPES_TARGETS)
	@echo "=== Named Pipes IPC Demonstration ==="
	@echo "Run in separate terminals:"
	@echo "Terminal 1: ./$(NAMED_PIPES_DIR)/producer"
	@echo "Terminal 2: ./$(NAMED_PIPES_DIR)/consumer"
	@echo ""

demo-message-queues: $(MSG_QUEUE_TARGETS)
	@echo "=== Message Queues IPC Demonstration ==="
	@echo "Run: ./$(MSG_QUEUES_DIR)/message_passing"
	@echo "(Creates parent-child processes automatically)"
	@echo ""

demo-ordinary-pipes: $(ORDINARY_PIPE_TARGETS)
	@echo "=== Ordinary Pipes IPC Demonstration ==="
	@echo "Run: ./$(ORDINARY_PIPES_DIR)/ordinary_pipe"
	@echo "(Creates parent-child processes automatically)"
	@echo ""

# Quick test runs
test-all: all
	@echo "Running all IPC demonstrations..."
	@echo "\n=== Message Queues Test ==="
	./$(MSG_QUEUES_DIR)/message_passing
	@echo "\n=== Ordinary Pipes Test ==="
	./$(ORDINARY_PIPES_DIR)/ordinary_pipe

# Clean targets
clean:
	@echo "Cleaning all build artifacts..."
	rm -f $(ALL_TARGETS)
	@echo "Clean complete."

clean-shared-memory:
	rm -f $(SHARED_MEM_TARGETS)

clean-named-pipes:
	rm -f $(NAMED_PIPES_TARGETS)

clean-message-queues:
	rm -f $(MSG_QUEUE_TARGETS)

clean-ordinary-pipes:
	rm -f $(ORDINARY_PIPE_TARGETS)

# Debug builds
debug: CFLAGS += -DDEBUG -O0
debug: all
	@echo "Debug builds complete."

# Release builds
release: CFLAGS += -O2 -DNDEBUG
release: clean all
	@echo "Release builds complete."

# Help target
help:
	@echo "IPC Demonstration Makefile"
	@echo "=========================="
	@echo "Available targets:"
	@echo ""
	@echo "BUILD TARGETS:"
	@echo "  all              - Build all IPC demonstration programs"
	@echo "  shared-memory    - Build shared memory producer/consumer"
	@echo "  named-pipes      - Build named pipe producer/consumer" 
	@echo "  message-queues   - Build POSIX message queue demo"
	@echo "  ordinary-pipes   - Build ordinary pipe demos"
	@echo ""
	@echo "DEMO TARGETS:"
	@echo "  demo-shared-memory   - Instructions for shared memory demo"
	@echo "  demo-named-pipes     - Instructions for named pipes demo"
	@echo "  demo-message-queues  - Instructions for message queues demo"
	@echo "  demo-ordinary-pipes  - Instructions for ordinary pipes demo"
	@echo ""
	@echo "TEST TARGETS:"
	@echo "  test-all         - Run automated tests for self-contained demos"
	@echo ""
	@echo "UTILITY TARGETS:"
	@echo "  clean            - Remove all build artifacts"
	@echo "  debug            - Build with debugging symbols"
	@echo "  release          - Build optimized release versions"
	@echo "  help             - Show this help message"
	@echo ""
	@echo "USAGE EXAMPLES:"
	@echo "  make                    # Build all programs"
	@echo "  make shared-memory      # Build only shared memory demos"
	@echo "  make demo-shared-memory # Get instructions for shared memory"
	@echo "  make test-all           # Run automated tests"
	@echo ""
	@echo "IPC METHODS DEMONSTRATED:"
	@echo "  1. Shared Memory    - POSIX shm_open(), mmap()"
	@echo "  2. Named Pipes      - mkfifo(), FIFO communication"
	@echo "  3. Message Queues   - POSIX mq_open(), mq_send(), mq_receive()"
	@echo "  4. Ordinary Pipes   - pipe(), fork(), parent-child communication"

# Phony targets
.PHONY: all shared-memory named-pipes message-queues ordinary-pipes clean debug release help
.PHONY: demo-shared-memory demo-named-pipes demo-message-queues demo-ordinary-pipes test-all
.PHONY: clean-shared-memory clean-named-pipes clean-message-queues clean-ordinary-pipes
