module top_module(
    input clk,
    input reset,
    output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 32'h1;
    end else begin
        reg next_q;
        // Calculate the new bit to be shifted in (XOR of taps)
        next_q = q[31] ^ q[21] ^ q[1] ^ q[0];
        // Shift left and insert the new bit at the LSB
        q <= {q[30:0], next_q};
    end
end

endmodule
