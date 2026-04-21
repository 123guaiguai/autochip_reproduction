module top_module (
    input a, 
    input b,
    input c,
    input d,
    output reg out
);
always @(*) begin
    out = (~c & ~d) | (~b & ~d) | (a & d) | (~c & b) | (~c & a) | (b & d);
end
endmodule
module top_module (
    input a, 
    input b,
    input c,
    input d,
    output reg out
);
always @(*) begin
    out = (~c & (~d | b | a)) | (~b & ~d) | (a & d) | (b & d);
end
endmodule
module top_module (
    input a, 
    input b,
    input c,
    input d,
    output reg out
);
always @(*) begin
    out = (~c & (~d | b | a)) | (~b & ~d) | (a & d) | (b & d);
end
endmodule
