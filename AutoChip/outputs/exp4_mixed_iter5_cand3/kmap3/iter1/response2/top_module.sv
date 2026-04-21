module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
always @(*) begin
	out = (c & (~d & b)) | /* c'd'b10 */
		  (c & (~d & ~b)) | /* c'd'b11 */
		  (c & d & ~b) |    /* cd'b01 */
		  (c & d & b) |     /* cd'b10 */
		  (c & d & b);     /* cd'b11 */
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
	out = (c & (~d & b)) | /* c'd'b10 */
		  (c & (~d & ~b)) | /* c'd'b11 */
		  (c & d & ~b) |    /* cd'b01 */
		  (c & d & b);     /* cd'b10 and cd'b11 */
end
endmodule
