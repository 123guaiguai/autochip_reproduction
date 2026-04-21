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
        feedback = q[4] ^ q[2]; // XOR of the taps (bit positions 5 and 3, which map to q[4] and q[2] since q is 5 bits wide)
        q <= {q[3:0], feedback}; // Shift the bits and add the feedback to the least significant bit
    end
end

endmodule
module tb_top_module();
    reg clk;
    reg reset;
    wire [4:0] q;

    top_module uut (
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 1;

        // Wait 100 ns for global reset to finish
        #100;

        // Apply test vector
        reset = 0;

        // Simulate for a reasonable time
        #5000;

        // Finish simulation
        $stop;
    end

    always #10 clk = ~clk;

    // Print the state of the LFSR every clock cycle
    always @(posedge clk) begin
        $display("Time %0d, q = %b", $time, q);
    end
endmodule
