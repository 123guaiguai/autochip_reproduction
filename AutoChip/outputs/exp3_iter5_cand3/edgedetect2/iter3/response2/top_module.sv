module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	in_prev <= in;
	anyedge <= in & (~in_prev); // anyedge is 1 only on the cycle after a rising edge
end

endmodule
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
	
	// Set anyedge to 1 on the cycle after a rising edge and reset it on the next clock cycle
	anyedge <= edge_detected; 
end

endmodule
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
	
	// Set anyedge to 1 on the cycle after a rising edge and keep it set until the next rising edge
	anyedge <= edge_detected | (anyedge & ~in); 
end

endmodule
