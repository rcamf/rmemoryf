# External Memory Module Makefile

RTL_DIR = rtl
TB_DIR = tb
WAVES_DIR = waves
OBJ_DIR = obj_dir

VFLAGS = --cc --trace --exe -Wno-fatal

.PHONY: all clean

all: test_memory

# External Memory Test
test_memory: $(RTL_DIR)/external_memory.sv $(TB_DIR)/tb_memory.cpp
	@mkdir -p $(WAVES_DIR)
	@echo "=== Compiling External Memory ==="
	verilator $(VFLAGS) $(RTL_DIR)/external_memory.sv $(TB_DIR)/tb_memory.cpp -o memory_sim
	@echo "=== Building ==="
	make -C $(OBJ_DIR) -f Vexternal_memory.mk
	@echo "=== Running Simulation ==="
	./$(OBJ_DIR)/memory_sim
	@echo ""
	@echo "Waveform saved to $(WAVES_DIR)/memory.vcd"

# Memory Controller Test
test_controller: $(RTL_DIR)/mem_controller.sv $(RTL_DIR)/sync_ff.sv $(TB_DIR)/tb_controller.cpp
	@mkdir -p $(WAVES_DIR)
	@echo "=== Compiling Memory Controller ==="
	verilator $(VFLAGS) $(RTL_DIR)/mem_controller.sv $(RTL_DIR)/sync_ff.sv $(TB_DIR)/tb_controller.cpp -o controller_sim
	@echo "=== Building ==="
	make -C $(OBJ_DIR) -f Vmem_controller.mk
	@echo "=== Running Simulation ==="
	./$(OBJ_DIR)/controller_sim

clean:
	rm -rf $(OBJ_DIR) $(WAVES_DIR)/*.vcd
