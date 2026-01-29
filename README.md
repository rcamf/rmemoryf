# External Memory Module

External memory with separate clock domain for RISC-V CPU project.

## Structure

```
memory/
├── rtl/
│   ├── external_memory.sv    # RAM with own clock, variable latency
│   ├── mem_controller.sv     # Clock domain crossing bridge
│   └── sync_ff.sv            # Synchronizer flip-flops
├── tb/
│   └── tb_memory.cpp         # Testbench
├── Makefile
└── README.md
```

## Modules

### external_memory
- Runs on `mem_clk` (separate from CPU clock)
- Configurable depth and width
- Variable read latency
- Simple valid/ready handshake

### sync_ff
- N-stage flip-flop synchronizer
- Prevents metastability when crossing clock domains

### mem_controller
- Bridges CPU clock domain to memory clock domain
- Handles request/response synchronization
- Manages handshaking protocol

## Building

```bash
make test_memory      # Test external memory
make test_controller  # Test memory controller
make clean
```

## Integration with CPU

Connect to CPU via mem_controller:
```
CPU (cpu_clk) <---> mem_controller <---> external_memory (mem_clk)
```
