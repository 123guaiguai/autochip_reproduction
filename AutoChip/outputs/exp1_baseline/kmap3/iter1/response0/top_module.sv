module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);

always @(*) begin
    // Based on the Karnaugh map:
    // out = 0 if (c'd'ba) = 0000, 0001, 0010, 0100
    // out = 1 if (c'd'ba) = 0110, 0111, 1011, 1110, 1111, 1101, 1100, 1001, 1010
    // out = X (don't care) for the remaining combinations 0101

    out = ((~c & ~d & ~b & a) |  // 0001
           (~c & ~d & ~b & ~a) | // 0000
           (~c & ~d & b & ~a) |  // 0010
           (~c & d & ~b & ~a) |  // 0100
           (~c & d & b & a) |    // 0110
           (~c & d & b & ~a) |   // 0111
           (c & b & a) |         // 1110
           (c & b & ~a) |        // 1101
           (c & ~d & a) |        // 1100
           (c & ~d & ~a) |       // 1000
           (c & ~b & a) |        // 1010
           (c & ~b & ~a));       // 1001
end

endmodule
