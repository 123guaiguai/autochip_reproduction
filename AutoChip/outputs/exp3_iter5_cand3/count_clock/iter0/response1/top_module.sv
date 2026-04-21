module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh,
	output reg [3:0] mm,
	output reg [3:0] ss);

// Internal registers to store the time
reg [3:0] hours;
reg [3:0] minutes;
reg [3:0] seconds;

// Initialize the time to 12:00 AM
initial begin
	hours = 4'd12;
	minutes = 4'd0;
	seconds = 4'd0;
	pm = 1'b0;
end

// Main logic for the clock
always @(posedge clk or posedge reset) begin
	if (reset) begin
		hours <= 4'd12;
		minutes <= 4'd0;
		seconds <= 4'd0;
		pm <= 1'b0;
	end else if (ena) begin
		seconds <= seconds + 4'd1;
		if (seconds == 4'd59) begin
			seconds <= 4'd0;
			minutes <= minutes + 4'd1;
			if (minutes == 4'd59) begin
				minutes <= 4'd0;
				hours <= hours + 4'd1;
				if (hours == 4'd12) begin
					hours <= 4'd1;
					pm <= ~pm; // Toggle AM/PM
				end
			end
		end
	end
end

// Assign the output BCD values
assign hh = {4'b0, hours}; // Assuming hh is 8 bits, but only 4 bits are used for BCD
assign mm = {4'b0, minutes};
assign ss = {4'b0, seconds};

endmodule
