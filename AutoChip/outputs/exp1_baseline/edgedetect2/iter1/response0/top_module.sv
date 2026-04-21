module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;
reg [7:0] rising_edge;

always @(posedge clk) begin
	in_prev <= in; // Store the previous value of in
	rising_edge <= in & ~in_prev; // Detect rising edges
	anyedge <= rising_edge; // Set anyedge to the rising edge detected one cycle ago
end

endmodule
