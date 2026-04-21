module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	reg [7:0] edge_detected;
	edge_detected = in & (~in_prev); // Detect rising edge
	in_prev <= in;
	anyedge <= edge_detected; // Set anyedge to 1 for one cycle after the rising edge
end

endmodule
