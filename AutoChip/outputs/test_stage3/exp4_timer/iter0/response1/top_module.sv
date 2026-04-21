module top_module(
	input clk, 
	input load, 
	input [9:0] data, 
	output tc
);
	reg [9:0] counter;
	reg terminal_count;

	always @(posedge clk) begin
		if (load) begin
			counter <= data;
			terminal_count <= 0;
		end else if (counter > 0) begin
			counter <= counter - 1;
		end else begin
			terminal_count <= 1;
		end
	end

	assign tc = terminal_count;
endmodule
