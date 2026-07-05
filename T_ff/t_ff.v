module t_ff(
    input clk,
    input t,
    output reg q,
    output q_b
);
initial
    q=1'b0;
assign q_b = ~q;

always @(posedge clk)
begin
    if (t == 1'b0)
        q <= q;
    else
        q <= ~q;
end

endmodule