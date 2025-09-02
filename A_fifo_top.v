// Top Module
module async_fifo #(
    parameter ASIZE = 4,
    parameter DSIZE = 8
)
(
    input rclk,
    input wclk,
    input r_rstn,
    input w_rstn,

    input [DSIZE-1:0] w_data,
    input [DSIZE-1:0] r_data,

    input w_inc,
    input r_inc,

    output w_full,
    output r_empty
);
    wire [ASIZE-1:0] w_ptr, r_ptr;
    wire [ASIZE-1:0] w_addr, r_addr;
    wire a_empty_n, a_full_n;

    fifo_mem_buf #(ASIZE, DSIZE) fmb(.r_data(r_data), .w_data(w_data), .w_addr(w_ptr), .r_addr(r_ptr), .wclk_en(w_inc), .wclk(wclk));

    async_cmp #(ASIZE) a_cmp(.a_empty_n(a_empty_n), .a_full_n(a_full_n), .w_ptr(w_ptr), .r_ptr(r_ptr), .w_rstn(w_rstn));

    rptr_empty #(ASIZE) r_emp(.r_empty(r_empty), .r_ptr(r_ptr), .a_empty_n(a_empty_n), .r_inc(r_inc), .r_clk(r_clk), .r_rstn(r_rstn));

    wptr_full #(ASIZE) wptr_full_0(.w_clk(w_clk), .w_rstn(w_rstn), .w_full(w_full), .a_full_n(a_full_n), .w_inc(w_inc), .w_ptr(w_ptr));
    
endmodule