module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
	in_prev <= in;
	edge_detected <= in & (~in_prev); // Detect rising edge
end

always @(posedge clk) begin
	anyedge <= edge_detected; // Set anyedge to 1 for one cycle after the rising edge
end

endmodule
