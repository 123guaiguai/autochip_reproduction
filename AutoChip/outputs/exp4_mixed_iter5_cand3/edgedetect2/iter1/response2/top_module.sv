module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
    in_prev <= in;
    edge_detected <= (in & ~in_prev); // Detect 0 to 1 transition
    anyedge <= edge_detected; // Set output one cycle after detection
end

endmodule
