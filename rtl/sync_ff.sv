module sync_ff #(
    parameter WIDTH = 1,
    parameter STAGES = 2
)(
    input                   clk,
    input                   rst_n,
    input  [WIDTH-1:0]      async_in,
    output logic [WIDTH-1:0] sync_out
);

    // TODO: Implement N-stage synchronizer chain

endmodule
