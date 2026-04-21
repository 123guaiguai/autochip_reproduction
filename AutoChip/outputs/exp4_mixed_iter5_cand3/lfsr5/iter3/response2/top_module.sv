module top_module(
    input clk,
    input reset,
    output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 5'b00001; // Reset to 1, which is 00001 in 5-bit binary
    end else begin
        // Calculate the XOR of the bits at positions 5 and 3 (q[0] and q[2] in this 0-indexed, 5-bit vector)
        reg next_bit;
        next_bit = q[0] ^ q[2];
        
        // Shift the bits to the left and insert the new bit at the most significant position (q[4])
        q <= {q[3:0], next_bit};
    end
end

endmodule
