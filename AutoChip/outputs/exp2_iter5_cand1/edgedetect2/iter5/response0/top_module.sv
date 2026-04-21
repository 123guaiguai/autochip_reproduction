module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

reg [7:0] previous;

always @(posedge clk) begin
    anyedge <= (in & ~previous);  // Detect 0 to 1 transitions and set anyedge in the next cycle
    previous <= in;                // Store current input for next comparison
end

endmodule
module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

reg [7:0] previous = 8'b0;  // Initialize previous to 0

always @(posedge clk) begin
    anyedge <= (in & ~previous);  // Detect 0 to 1 transitions and set anyedge in the next cycle
    previous <= in;                // Store current input for next comparison
end

endmodule
