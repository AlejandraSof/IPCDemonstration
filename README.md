# IPC Demonstration

A comprehensive collection of **Interprocess Communication (IPC)** examples demonstrating four major IPC methods in Unix/Linux systems. This educational project shows different ways processes can communicate and share data.

## 🔄 **IPC Methods Demonstrated**

### 1. **Shared Memory** (`SharedMemory/`)
- **Producer-Consumer Model** using POSIX shared memory
- Uses `shm_open()`, `mmap()`, `ftruncate()` 
- **Fastest IPC method** - direct memory access
- **Use Case**: High-performance data sharing between processes

### 2. **Named Pipes (FIFO)** (`NamedPipes/`)
- **Bidirectional communication** through filesystem-based pipes
- Uses `mkfifo()`, file I/O operations
- **Persistent** - exists in filesystem until removed
- **Use Case**: Communication between unrelated processes

### 3. **Message Queues** (`MessageQueues/`)
- **POSIX message queues** with priority and ordering
- Uses `mq_open()`, `mq_send()`, `mq_receive()`
- **Structured messaging** with size limits and priorities
- **Use Case**: Reliable message passing with queuing

### 4. **Ordinary Pipes** (`OrdinaryPipes/`)
- **Parent-child communication** using anonymous pipes
- Uses `pipe()`, `fork()`, file descriptors
- **Unidirectional** communication channel
- **Use Case**: Command pipelining, shell operations

## 📁 **Project Structure**

```
IPCDemonstration/
├── Makefile                    # Comprehensive build system
├── README.md                   # This documentation
├── SharedMemory/
│   ├── producer.c             # Writes to shared memory
│   └── consumer.c             # Reads from shared memory
├── NamedPipes/
│   ├── producer.c             # Writes to named pipe
│   └── consumer.c             # Reads from named pipe
├── MessageQueues/
│   └── message_passing.c      # Parent-child message queue demo
└── OrdinaryPipes/
    ├── ordinary_pipe.c        # Basic parent-child pipe
    ├── dup_example_1.c        # File descriptor duplication
    ├── dup_example_2.c        # Advanced dup operations
    └── dup_map_stdout.c       # Redirecting stdout through pipes
```

## 🚀 **Building and Running**

### **Build All Programs**
```bash
make                    # Build everything
make help              # Show all available commands
```

### **Build Individual IPC Methods**
```bash
make shared-memory      # Build shared memory demos
make named-pipes        # Build named pipe demos  
make message-queues     # Build message queue demo
make ordinary-pipes     # Build ordinary pipe demos
```

### **Get Demo Instructions**
```bash
make demo-shared-memory     # Instructions for shared memory
make demo-named-pipes       # Instructions for named pipes
make demo-message-queues    # Instructions for message queues
make demo-ordinary-pipes    # Instructions for ordinary pipes
```

### **Run Automated Tests**
```bash
make test-all          # Run self-contained demos
```

## 🧪 **Running the Demonstrations**

### **Shared Memory IPC**
Requires **two separate terminals**:
```bash
# Terminal 1 (Producer)
./SharedMemory/producer

# Terminal 2 (Consumer) 
./SharedMemory/consumer
```

### **Named Pipes IPC**
Requires **two separate terminals**:
```bash
# Terminal 1 (Producer)
./NamedPipes/producer

# Terminal 2 (Consumer)
./NamedPipes/consumer
```

### **Message Queues IPC**
**Self-contained** (creates parent-child processes):
```bash
./MessageQueues/message_passing
```

### **Ordinary Pipes IPC**
**Self-contained** (creates parent-child processes):
```bash
./OrdinaryPipes/ordinary_pipe
```

## 📊 **IPC Method Comparison**

| Method | Speed | Setup Complexity | Use Case | Bidirectional | Persistent |
|--------|-------|------------------|----------|---------------|------------|
| **Shared Memory** | ⚡ Fastest | Medium | High-performance data sharing | ✅ Yes | ❌ No |
| **Named Pipes** | 🚀 Fast | Low | Process coordination | ✅ Yes | ✅ Yes |
| **Message Queues** | 📨 Medium | High | Structured messaging | ✅ Yes | ✅ Yes |
| **Ordinary Pipes** | 🔄 Fast | Low | Parent-child communication | ❌ No | ❌ No |

## 🎯 **Learning Objectives**

### **Core IPC Concepts**
- Understanding different communication paradigms
- Process synchronization and coordination
- Resource management and cleanup
- Error handling in system programming

### **System Programming Skills**
- POSIX API usage and system calls
- File descriptor management
- Memory mapping and shared resources
- Process creation and management with `fork()`

### **Real-World Applications**
- **Web Servers**: Request handling between processes
- **Database Systems**: Shared memory pools and message passing
- **Operating Systems**: Kernel-userspace communication
- **Distributed Systems**: Message queuing and data sharing

## 🔧 **Key System Calls Demonstrated**

### **Shared Memory**
- `shm_open()` - Create/open shared memory object
- `mmap()` - Map shared memory into address space  
- `ftruncate()` - Set shared memory size
- `shm_unlink()` - Remove shared memory object

### **Named Pipes**
- `mkfifo()` - Create named pipe (FIFO)
- `open()`, `read()`, `write()` - Standard I/O operations
- `unlink()` - Remove FIFO from filesystem

### **Message Queues** 
- `mq_open()` - Create/open message queue
- `mq_send()`, `mq_receive()` - Send/receive messages
- `mq_close()`, `mq_unlink()` - Close and cleanup

### **Ordinary Pipes**
- `pipe()` - Create anonymous pipe
- `fork()` - Create child process
- `dup()`, `dup2()` - Duplicate file descriptors
- `wait()` - Synchronize parent-child processes

## 🧪 **Experimentation Ideas**

### **Performance Testing**
- Compare throughput between different IPC methods
- Measure latency for various message sizes
- Test behavior under high load conditions

### **Error Handling**
- What happens when shared memory is full?
- How do processes behave when pipes are broken?
- Test message queue overflow scenarios

### **Advanced Scenarios**
- Multiple producers/consumers
- Bidirectional communication patterns
- Process cleanup on unexpected termination

## 📚 **Educational Value**

This project demonstrates:
- **Operating Systems Concepts**: Process communication, synchronization
- **Systems Programming**: Low-level APIs, resource management  
- **Software Architecture**: Producer-consumer patterns, message passing
- **Performance Considerations**: Choosing appropriate IPC methods

## 🔧 **Requirements**

- **POSIX-compliant system** (Linux, macOS, Unix)
- **GCC compiler** or compatible
- **Real-time library** (`librt`) for shared memory and message queues
- **C99 standard** or later

## 📄 **Files Overview**

- **`producer.c`** files - Create and send data
- **`consumer.c`** files - Receive and process data  
- **`message_passing.c`** - Complete parent-child message queue demo
- **`ordinary_pipe.c`** - Basic pipe communication demo
- **`dup_*.c`** - Advanced file descriptor manipulation examples

---

*This comprehensive IPC demonstration showcases fundamental concepts in systems programming and interprocess communication, essential for understanding operating systems and distributed computing.*
