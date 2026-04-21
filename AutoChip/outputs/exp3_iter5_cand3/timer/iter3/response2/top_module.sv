module top_module(
	input clk, 
	input load, 
	input [9:0] data, 
	output reg tc
);
	reg [9:0] counter;

	always @(posedge clk) begin
		if (load) begin
			counter <= data;
			tc <= 0;
		end else if (counter > 0) begin
			counter <= counter - 1;
			if (counter == 1) begin
				tc <= 1;
			end
		end else begin
			// Ensure tc stays 1 when counter is 0
			tc <= 1;
		end
	end
endmodule
module top_module(
	input clk, 
	input load, 
	input [9:0] data, 
	output reg tc
);
	reg [9:0] counter;

	always @(posedge clk) begin
		if (load) begin
			counter <= data;
			tc <= 0;
		end else if (counter > 0) begin
			counter <= counter - 1;
			if (counter == 1) begin
				tc <= 1;
			end else if (counter == 0) begin
				tc <= 1;
			end
		end else begin
			// Ensure tc stays 1 when counter is 0
			tc <= 1;
		end
	end
	
	// Ensure tc is deasserted when load is 1
	always @(posedge clk) begin
		if (load) begin
			tc <= 0;
		end
	end
endmodule
module top_module(
	input clk, 
	input load, 
	input [9:0] data, 
	output reg tc
);
	reg [9:0] counter;

	always @(posedge clk) begin
		if (load) begin
			counter <= data;
			tc <= 0;
		end else if (counter > 0) begin
			counter <= counter - 1;
			if (counter == 0) begin
				tc <= 1;
			end else begin
				tc <= 0;
			end
		end
	end
endmodule
