module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [7:0] hh,
	output reg [7:0] mm,
	output reg [7:0] ss
);

always @(posedge clk) begin
	if (reset) begin
		hh <= 8'b0001_0000; // 12 in BCD
		mm <= 8'b0000_0000; // 00 in BCD
		ss <= 8'b0000_0000; // 00 in BCD
		pm <= 1'b0; // AM
	end else if (ena) begin
		if (ss == 8'b0100_1001) begin // 59 in BCD
			ss <= 8'b0000_0000; // Reset to 00 in BCD
			if (mm == 8'b0100_1001) begin // 59 in BCD
				mm <= 8'b0000_0000; // Reset to 00 in BCD
				if (hh == 8'b0001_0000) begin // 12 in BCD
					hh <= 8'b0000_0001; // Set to 01 in BCD
					pm <= ~pm; // Toggle AM/PM
				end else begin
					hh <= hh + 8'b0000_0001; // Increment in BCD
					if (hh == 8'b0001_0001) begin // 13 in BCD
						hh <= 8'b0000_0001; // Set back to 01 in BCD for 12-hour format
					end
				end
			end else begin
				mm <= mm + 8'b0000_0001; // Increment in BCD
				if (mm > 8'b0100_1001) begin // Reset to 00 if value is invalid BCD
					mm <= 8'b0000_0000;
				end
			end
		end else begin
			ss <= ss + 8'b0000_0001; // Increment in BCD
			if (ss > 8'b0100_1001) begin // Reset to 00 if value is invalid BCD
				ss <= 8'b0000_0000;
			end
		end
	end
end

endmodule
