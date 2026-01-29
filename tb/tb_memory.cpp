#include <stdlib.h>
#include <iostream>
#include <verilated.h>
#include <verilated_vcd_c.h>
// #include "Vexternal_memory.h"  // Uncomment when testing

vluint64_t sim_time = 0;

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    
    // TODO: Instantiate DUT
    
    // TODO: Setup tracing
    
    // TODO: Test cases:
    // - Write to memory
    // - Read from memory
    // - Test clock domain crossing
    // - Test variable latency
    
    return 0;
}
