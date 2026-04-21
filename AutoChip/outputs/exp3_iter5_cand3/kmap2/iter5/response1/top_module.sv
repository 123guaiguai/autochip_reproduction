module top_module (
    input a, 
    input b,
    input c,
    input d,
    output reg out
);
always @(*) begin
    out = (~a & ~c) | (~c & ~b & d) | (c & b);
end
endmodule
