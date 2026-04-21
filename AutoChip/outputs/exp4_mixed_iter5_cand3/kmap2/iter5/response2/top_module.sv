module top_module (
    input a, 
    input b,
    input c,
    input d,
    output out
);
    // Correct implementation based on the K-map
    assign out = (~a & ~b & ~d) | (~a & b & ~c) | (a & ~b & ~d) | (a & c) | (b & c & d);
endmodule
