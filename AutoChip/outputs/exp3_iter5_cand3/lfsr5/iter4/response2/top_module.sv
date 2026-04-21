module top_module(
    input clk,
    input reset,
    output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        q <= 5'b00001; // Reset to 00001 as specified
    else begin
        // Calculate the next state of the LFSR
        reg feedback;
        feedback = q[4] ^ q[2]; // XOR of the taps (bit positions 5 and 3)
        q <= {q[3:0], feedback}; // Shift the bits and add the feedback to the least significant bit
    end
end

endmodule
module top_module(
    input clk,
    input reset,
    output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        q <= 5'b00001; // Reset to 00001 as specified
    else begin
        // Calculate the next state of the LFSR
        reg feedback;
        feedback = q[4] ^ q[2]; // XOR of the taps (bit positions 5 and 3)
        q <= {q[3:0], feedback}; // Shift the bits and add the feedback to the least significant bit
    end
end

endmodule
module top_module(
    input clk,
    input reset,
    output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        q <= 5'b00001; // Reset to 00001 as specified
    else begin
        // Calculate the next state of the LFSR
        reg feedback;
        feedback = q[4] ^ q[2]; // XOR of the taps (bit positions 5 and 3)
        q <= {q[3:0], feedback}; // Shift the bits and add the feedback to the least significant bit
    end
end

endmodule
