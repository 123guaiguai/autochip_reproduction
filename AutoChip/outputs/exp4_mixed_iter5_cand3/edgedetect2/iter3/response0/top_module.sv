module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
    in_prev <= in;
    edge_detected <= in & ~in_prev;
    anyedge <= edge_detected; // Delay the output by one cycle
end

endmodule
module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge);

reg [7:0] in_prev;
reg [7:0] edge_detected;

always @(posedge clk) begin
    in_prev <= in;
    edge_detected <= in & ~in_prev;
    anyedge <= edge_detected; // Delay the output by one cycle
end

endmodule
