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
		hh <= 8'b0001_0010; // 12 in BCD
		mm <= 8'b0000_0000; // 00 in BCD
		ss <= 8'b0000_0000; // 00 in BCD
		pm <= 1'b0; // AM
	end else if (ena) begin
		// Increment ss
		if (ss == 8'b0100_1001) begin // 59 in BCD
			ss <= 8'b0000_0000; // Reset to 00 in BCD
			// Increment mm
			if (mm == 8'b0100_1001) begin // 59 in BCD
				mm <= 8'b0000_0000; // Reset to 00 in BCD
				// Increment hh
				if (hh == 8'b0001_0010) begin // 12 in BCD
					hh <= 8'b0000_0001; // Set to 01 in BCD
					pm <= ~pm; // Toggle AM/PM
				end else begin
					hh <= hh == 8'b0001_0001 ? 8'b0001_0000 : hh + 8'b0000_0001; // Increment in BCD
				end
			end else begin
				mm <= mm + 8'b0000_0001; // Increment in BCD, ensure valid BCD
				if (mm > 8'b0100_1001) begin // Fix invalid BCD
					mm <= 8'b0001_0000;
				end
			end
		end else begin
			ss <= ss + 8'b0000_0001; // Increment in BCD, ensure valid BCD
			if (ss > 8'b0100_1001) begin // Fix invalid BCD
				ss <= 8'b0001_0000;
			end
		end
	end
end

endmodule
