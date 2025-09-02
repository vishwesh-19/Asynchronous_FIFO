module wptr_full #(
    parameter ASIZE = 4,
    parameter DSIZE = 8
) (
    input w_clk, 
    input w_rstn,
    input w_inc,
    input a_full_n,
    output reg w_full,
    output reg [ASIZE-1:0] w_ptr
);
    reg [ASIZE-1:0] w_bin;
    reg w_full2;

    wire [ASIZE-1:0] wgnext, wbnext;

    // Gray style pointer
    always @(posedge w_clk or negedge w_rstn) begin
      if(~w_rstn) begin
        w_bin <= 0;
        w_ptr <= 0;
      end
      else begin
        w_bin <= wbnext;
        w_ptr <= wgnext;
      end
    end

    assign wbnext = ~w_full? (w_bin+w_inc):w_bin;
    assign wgnext = (wbnext>>1) ^ wbnext;

    always @(posedge w_clk or negedge a_full_n) begin
      if(~w_rstn)
        {w_full, w_full2} <= 2'b00;
      else if(~a_full_n)
        {w_full, w_full2} <= 2'b11;
      else
        {w_full, w_full2} <= {w_full2, ~a_full_n};
    end
endmodule