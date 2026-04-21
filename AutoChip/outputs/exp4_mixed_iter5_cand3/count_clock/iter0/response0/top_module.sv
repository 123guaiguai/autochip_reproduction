module top_module(
	input clk,
	input load,
	input [511:0] data,
	output reg [511:0] q);

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		q[511:1] <= {q[510], q[509], q[508:0]} & {q[510:0], 1'b0} & {q[511], q[510:1]} | 
					~{q[510], q[509], q[508:0]} & {q[510:0], 1'b0} & {q[511], q[510:1]} | 
					{q[510], q[509], q[508:0]} & ~{q[510:0], 1'b0} & {q[511], q[510:1]} | 
					{q[510], q[509], q[508:0]} & {q[510:0], 1'b0} & ~{q[511], q[510:1]} | 
					~{q[510], q[509], q[508:0]} & {q[510:0], 1'b0} & ~{q[511], q[510:1]} | 
					~{q[510], q[509], q[508:0]} & ~{q[510:0], 1'b0} & {q[511], q[510:1]} | 
					~{q[510], q[509], q[508:0]} & ~{q[510:0], 1'b0} & ~{q[511], q[510:1]};
		q[0] <= q[1] & q[0]; // Special case for the first cell
	end
end

endmodule
