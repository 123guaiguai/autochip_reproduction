module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] prev_in; // Register to hold the previous value of 'in'

always @(posedge clk) begin
	anyedge <= (in & ~prev_in); // Detect 0 to 1 transition
	prev_in <= in; // Update previous value
end

endmodule
