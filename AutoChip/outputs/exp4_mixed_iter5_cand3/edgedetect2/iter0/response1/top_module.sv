module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev; // To store the previous value of input
reg [7:0] posedge_detected; // To detect positive edge

always @(posedge clk) begin
	in_prev <= in; // Store current input value to in_prev for next cycle
	posedge_detected <= in & ~in_prev; // Detect positive edge
	anyedge <= posedge_detected; // Set anyedge the cycle after positive edge
end

endmodule
