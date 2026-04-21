module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output q
);
assign q = a | (b & ~a) | (c & ~a) | (d & ~a);
endmodule
module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output q
);
assign q = a | (b & ~a) | (c & ~a) | (d & ~a);
endmodule
module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output q
);
assign q = a | b | c | d;
endmodule
module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output q
);
assign q = a | (b & c & d);
endmodule
module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output q
);
assign q = a | (b & c & d);
endmodule
