module top_module(
    input clk,
    input reset,
    output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 32'h1;
    end else begin
        // Calculate the feedback bit as the XOR of bits at positions 31, 21, 1, and 0
        reg feedback;
        feedback = q[31] ^ q[21] ^ q[1] ^ q[0];
        // Shift the register and insert the feedback bit at the MSB
        q <= {feedback, q[31:1]};
    end
end

endmodule
