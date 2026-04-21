module top_module(
	input clk,
	input d,
	output reg q
);

reg q_r;

always @(posedge clk) begin
    q <= q_r;
    q_r <= d;
end

always @(negedge clk) begin
    q <= q_r;
    q_r <= d;
end

endmodule
