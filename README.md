# High-Performance Multithreaded Arithmetic Mean Calculator (x64)
**Version 1.0**  
**Author:** Giorgi Abaishvili  
**Academy:** TCTS Academy  

## 📝 Project Overview
An advanced, low-level file parsing and core optimization engine written in **x64 Assembly (MASM)**. The program architecture dynamically parses huge text files containing raw numeric data, sanitizes trailing input artifacts, allocates optimized system memory buffers, and spins up **6 parallel CPU threads** to process the data simultaneously, calculating the exact arithmetic mean with zero runtime lag.

### 🛠️ Integrated Windows API & C-Runtime (CRT) Functions:
1. `system` - Handles workspace setup and initializes file viewing.
2. `GlobalMemoryStatusEx` - Dynamically audits host physical RAM limitations.
3. `fopen` / `fclose` - Safe low-level file stream management.
4. `malloc` - High-performance heap allocation calibrated by raw byte file sizes.
5. `realloc` - Geometric array resizing using efficient bit-shifting operations.
6. `fread` - Direct bulk transfer of binary data into physical memory sub-arrays.
7. `_beginthread` - Parallel multi-core dispatching engine (spins up 6 CPU workers).
8. `WaitForMultipleObjects` - Thread synchronization manager with continuous event monitoring.
9. `exit` - Clean process termination handling standard and custom abort vectors.

---

## 🚀 Key Architectural Features

### ⚡ 1. Smart Automated Distribution (Fread-to-Ram Pipeline)
Dynamically evaluates incoming string formats from text streams and converts them autonomously into machine-readable numeric records.

### 🧩 2. Isolated Calculations (Thread Worker Functions)
Each dispatched thread works inside an isolated, bound address partition. There are no memory overlaps, maximizing caching efficiency across individual logical CPU cores.

### 🔄 3. Geometric Expansion Engine (`shl r14, 1`)
To completely eliminate bottleneck latencies found in frequent reallocations, the array sizing logic utilizes binary bitwise shifting to double block capacities on demand, drastically boosting speed.

### 🛡️ 4. Trailing Artifacts & Safe Abort Filters
Includes active parsing filters to clean raw inputs against trailing data anomalies (like trailing spaces, Carriage Returns `0x0D`, and Line Feeds `0x0A`), backed up by automated process termination subroutines in case of system resource exhaustion.
