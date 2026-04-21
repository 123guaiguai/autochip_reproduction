module top_module(
    input clk,
    input reset,
    output reg [4:0] q);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 5'b00001; // Set the LFSR to 1 (binary 00001) on reset
    end else begin
        // Calculate the next state of the LFSR
        q <= {q[3:0], q[4] ^ q[2]}; // Shift left and apply XOR on the feedback
    end
end

endmodule
module top_module(
    input clk,
    input reset,
    output reg [4:0] q);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 5'b00001; // Set the LFSR to 1 (binary 00001) on reset
    end else begin
        // Calculate the next state of the LFSR
        q <= {q[3:0], q[4] ^ q[2]}; // Shift left and apply XOR on the feedback
    end
end

endmodule
