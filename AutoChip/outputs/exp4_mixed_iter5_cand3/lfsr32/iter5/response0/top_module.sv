module top_module(
    input clk,
    input reset,
    output reg [31:0] q
);

always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1;
    end else begin
        // Galois LFSR with taps at positions 32, 22, 2, and 1
        reg next_bit;
        next_bit = q[31] ^ q[21] ^ q[1] ^ q[0]; // Notice bit 0 corresponds to position 1
        q <= {q[30:0], next_bit}; // Shift left and insert new value at the least significant bit
    end
end

endmodule
