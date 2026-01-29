module external_memory #(
    parameter DEPTH = 1024,
    parameter ADDR_WIDTH = 10,
    parameter DATA_WIDTH = 32
)(
    input                       mem_clk,
    input                       mem_rst_n,
    
    // Request interface
    input                       req_valid,
    input                       req_write,
    input  [ADDR_WIDTH-1:0]     req_addr,
    input  [DATA_WIDTH-1:0]     req_wdata,
    
    // Response interface
    output logic                resp_valid,
    output logic [DATA_WIDTH-1:0] resp_rdata
);

    // TODO: Implement memory array
    
    // TODO: Implement read/write logic
    
    // TODO: Implement variable latency (optional)

endmodule
