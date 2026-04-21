module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	in_prev <= in; // Store the previous value of in
	anyedge <= (in & ~in_prev); // Detect rising edges and store them in anyedge
end

endmodule
