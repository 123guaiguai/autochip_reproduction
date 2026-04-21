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
reg [7:0] anyedge_reg;

always @(posedge clk) begin
    in_prev <= in;
    transition <= (in & ~in_prev);
    anyedge_reg <= transition;
end

assign anyedge = anyedge_reg;

endmodule
