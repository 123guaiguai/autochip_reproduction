module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge);

reg [7:0] previous;
reg [7:0] detect;

always @(posedge clk) begin
    detect <= (in & ~previous);  // Detect 0 to 1 transitions
    previous <= in;                // Store current input for next comparison
    anyedge <= detect;           // Set anyedge in the next cycle
end

endmodule
