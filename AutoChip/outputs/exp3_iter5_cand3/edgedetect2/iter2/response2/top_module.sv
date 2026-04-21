module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
	in_prev <= in;
	edge_detected <= (in & (~in_prev)); // Capture the 0-to-1 transition
	anyedge <= edge_detected; // Output the edge_detected signal in the next cycle
end

endmodule
