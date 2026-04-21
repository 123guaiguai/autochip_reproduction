module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	in_prev <= in;
	anyedge <= (in & (~in_prev)); // Capture the 0-to-1 transition
end

endmodule
