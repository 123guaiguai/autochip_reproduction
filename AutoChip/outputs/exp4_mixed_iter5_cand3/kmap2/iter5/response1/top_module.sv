module top_module (
    input a, 
    input b,
    input c,
    input d,
    output out
);
    assign out = (~a & ~b & ~c) | (~a & ~d) | (b & ~c & d) | (a & c & d) | (a & ~b & ~d) | (~b & c & ~d);
endmodule
