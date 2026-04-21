module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~c & ~d) | (~b & (d ^ ~c)) | (a & b & c & d);
endmodule
