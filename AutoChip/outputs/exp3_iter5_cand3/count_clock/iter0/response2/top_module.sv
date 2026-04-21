module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh,
	output reg [3:0] mm,
	output reg [3:0] ss
);

// Internal BCD registers for seconds, minutes, and hours
reg [3:0] seconds;
reg [3:0] minutes;
reg [3:0] hours;

always @(posedge clk) begin
	if (reset) begin
		// Reset to 12:00 AM
		seconds <= 4'd0;
		minutes <= 4'd0;
		hours <= 4'd0; // 12 in BCD is 0000
		pm <= 0;
	end else if (ena) begin
		// Increment seconds
		if (seconds == 4'd9) begin
			seconds <= 4'd0;
			// Increment minutes
			if (minutes == 4'd5 && seconds == 4'd9) begin
				minutes <= 4'd0;
				// Increment hours
				if (hours == 4'd1 && minutes == 4'd5 && seconds == 4'd9) begin
					hours <= 4'd0;
					// Toggle AM/PM
					pm <= ~pm;
				end else begin
					hours <= hours + 1;
				end
			end else begin
				minutes <= minutes + 1;
			end
		end else begin
			seconds <= seconds + 1;
		end
	end
end

// Assign BCD outputs
assign ss = {2'd0, seconds}; // Convert 4-bit BCD to 8-bit BCD for seconds
assign mm = {2'd0, minutes}; // Convert 4-bit BCD to 8-bit BCD for minutes
assign hh = {2'd0, (hours == 4'd0) ? 4'd1 : hours}; // Convert 4-bit BCD to 8-bit BCD for hours, handle 12-hour clock

endmodule
