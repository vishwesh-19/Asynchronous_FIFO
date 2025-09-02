module fifo_mem_buf #(
    parameter ASIZE = 4,
    parameter DSIZE = 8,
    parameter DEPTH = 1 << ASIZE
)
(
    input wclk,
    input wclk_en,
    input [ASIZE-1:0] r_addr,
    input [ASIZE-1:0] w_addr,
    input [DSIZE-1:0] w_data,
    output [DSIZE-1:0] r_data
);

    reg [DSIZE-1:0] Mem[0:DEPTH-1];

    assign r_data = Mem[r_addr];

    always @(posedge wclk) begin
      if(wclk_en)
        Mem[w_addr] <= w_data;
    end
    
endmodule