module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge);

reg [7:0] previous, current_edges;

always @(posedge clk) begin
    current_edges <= (in & ~previous);  // Detect 0 to 1 transitions
    previous <= in;                      // Store current input for next comparison
end

always @(posedge clk) begin
    anyedge <= current_edges;            // Set output one cycle after edge is detected
end

endmodule
