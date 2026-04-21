module top_module (
    input a, 
    input b,
    input c,
    input d,
    output reg out
);
always @(*) begin
    out = (~c & ~a) | (~d & ~b) | (b & c) | (a & ~d) | (a & c);
end
endmodule
