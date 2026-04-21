module top_module(
    input clk,
    input reset,
    output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 32'h1;
    end else begin
        // Calculate the next bit to be shifted into q[0]
        reg next_bit;
        next_bit = q[31] ^ q[21] ^ q[1] ^ q[0];
        
        // Shift q left and insert the next bit
        q <= { q[30:0], next_bit };
    end
end

endmodule
