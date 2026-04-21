module top_module(
	input clk,
	input load,
	input [511:0] data,
	output reg [511:0] q);

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		// Boundary conditions (assuming boundaries q[-1] and q[512] are 0)
		q[0] <= (data[1] & ~data[2]) | (data[0] & ~data[1]) | (~data[0] & data[1]);
		q[511] <= (~data[510] & data[511]) | (data[510] & ~data[511]) | data[510];
		
		// Internal cells
		for (integer i = 1; i < 511; i = i + 1) begin
			q[i] <= (data[i-1] & data[i] & ~data[i+1]) | (data[i-1] & ~data[i] & ~data[i+1]) | 
					(~data[i-1] & data[i] & ~data[i+1]) | (~data[i-1] & data[i] & data[i+1]);
		end
	end
end

endmodule
