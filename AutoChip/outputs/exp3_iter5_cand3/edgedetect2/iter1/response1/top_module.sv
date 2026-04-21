module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
	in_prev <= in;
	edge_detected <= (in & (~in_prev)); // Detects rising edge (0 to 1 transition)
end

always @(posedge clk) begin
	anyedge <= edge_detected; // Sets the output in the next cycle after the rising edge is detected
end

endmodule
