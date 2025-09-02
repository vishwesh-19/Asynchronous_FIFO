module rptr_empty #(
    parameter ASIZE = 4,
    parameter DSIZE = 8
) (
    input r_clk,
    input r_rstn,
    input a_empty_n,
    input r_inc,

    output reg [ASIZE-1:0] r_ptr,
    output reg r_empty
);
    reg r_empty2;
    wire rg_next, rb_next;

    reg [ASIZE-1:0] r_bin;

    always @(posedge r_clk or negedge r_rstn) begin
        if(~r_rstn) begin
          r_bin <= 0;
          r_ptr <= 0;
        end
        else begin
          r_bin <= rb_next;
          r_ptr <= rg_next;
        end
    end

    assign rb_next = ~r_empty ? (r_bin+1):r_bin;
    assign rg_next = (rb_next>>1) ^ rb_next;     // Binary to Gray Conversion

    always @(posedge r_clk or negedge a_empty_n) begin
        if(~a_empty_n)
            {r_empty, r_empty2} <= 2'b11;
        else
            {r_empty, r_empty2} <= {r_empty2, ~a_empty_n};
    end
    
endmodule