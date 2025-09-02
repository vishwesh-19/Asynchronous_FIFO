// Module to check FIFO full and empty
module async_cmp #(
    parameter ASIZE = 4,
    parameter N = ASIZE-1
) (
    output a_empty_n,
    output a_full_n,
    input [N:0] w_ptr,
    input [N:0] r_ptr,
    input w_rstn
);

  reg direction;

  wire dirset_n = ~((w_ptr[N]^r_ptr[N-1]) & ~(w_ptr[N-1]^r_ptr[N]));
  wire dirclr_n = ~(~(w_ptr[N]^r_ptr[N-1]) & (w_ptr[N-1]^r_ptr[N]) | ~w_rstn);

  // Update direction combinationally
  always @(*) begin
    if (~dirclr_n)
      direction = 1'b0;
    else if (~dirset_n)
      direction = 1'b1;
    // else hold previous value - in FIFO papers, this is a latch
    // but usually it's OK to keep as 1'b0 by default or register externally
  end

  assign a_empty_n = ~((w_ptr==r_ptr) & ~direction);
  assign a_full_n  = ~((w_ptr==r_ptr) &  direction);

endmodule
