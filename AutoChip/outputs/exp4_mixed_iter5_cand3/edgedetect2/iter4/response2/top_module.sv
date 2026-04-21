module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge);

reg [7:0] in_prev;
reg [7:0] transition;

always @(posedge clk) begin
    in_prev <= in;
    transition <= (in & ~in_prev);
    anyedge <= transition;
end

endmodule
module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge);

reg [7:0] in_prev;
reg [7:0] transition;

always @(posedge clk) begin
    in_prev <= in;
    transition <= (in & ~in_prev);
    anyedge <= transition;
end

// Delaying the anyedge output by one clock cycle
reg [7:0] anyedge_delayed;

always @(posedge clk) begin
    anyedge_delayed <= transition;
    anyedge <= anyedge_delayed;
end

endmodule
