module mem_controller #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
)(
    // CPU clock domain
    input                       cpu_clk,
    input                       cpu_rst_n,
    
    // CPU interface
    input                       cpu_req,
    input                       cpu_write,
    input  [ADDR_WIDTH-1:0]     cpu_addr,
    input  [DATA_WIDTH-1:0]     cpu_wdata,
    output logic                cpu_ready,
    output logic [DATA_WIDTH-1:0] cpu_rdata,
    
    // Memory clock domain
    input                       mem_clk,
    input                       mem_rst_n,
    
    // Memory interface
    output logic                mem_req_valid,
    output logic                mem_req_write,
    output logic [ADDR_WIDTH-1:0] mem_req_addr,
    output logic [DATA_WIDTH-1:0] mem_req_wdata,
    input                       mem_resp_valid,
    input  [DATA_WIDTH-1:0]     mem_resp_rdata
);

    // TODO: Synchronize request from CPU clock to memory clock
    
    // TODO: Synchronize response from memory clock to CPU clock
    
    // TODO: Implement handshaking state machine

endmodule
