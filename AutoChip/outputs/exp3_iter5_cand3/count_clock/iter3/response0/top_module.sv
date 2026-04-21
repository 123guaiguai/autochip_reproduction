module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh_tens,
	output reg [3:0] hh_ones,
	output reg [3:0] mm_tens,
	output reg [3:0] mm_ones,
	output reg [3:0] ss_tens,
	output reg [3:0] ss_ones
);

// Combine tens and ones for easier BCD handling
reg [7:0] hh, mm, ss;

assign hh = {hh_tens, hh_ones};
assign mm = {mm_tens, mm_ones};
assign ss = {ss_tens, ss_ones};

always @(posedge clk) begin
	if (reset) begin
		hh <= 8'b0001_0010; // 12 in BCD
		mm <= 8'b0000_0000; // 00 in BCD
		ss <= 8'b0000_0000; // 00 in BCD
		pm <= 1'b0; // AM
	end else if (ena) begin
		if (ss == 8'b0101_0001) begin // 59 in BCD
			ss <= 8'b0000_0000; // Reset to 00 in BCD
			if (mm == 8'b0101_0001) begin // 59 in BCD
				mm <= 8'b0000_0000; // Reset to 00 in BCD
				if (hh == 8'b0001_0010) begin // 12 in BCD
					hh <= 8'b0001_0001; // Set to 01 in BCD
					pm <= ~pm; // Toggle AM/PM
				end else begin
					hh <= hh + 1; // Increment in BCD
					if (hh > 8'b0001_0010) begin // If greater than 12
						hh <= 8'b0001_0001; // Set to 01 in BCD
					end
				end
			end else begin
				mm <= mm + 1; // Increment in BCD
				if (mm > 8'b0101_0001) begin // Reset to 00 if value is invalid BCD
					mm <= 8'b0000_0000;
				end
			end
		end else begin
			ss <= ss + 1; // Increment in BCD
			if (ss > 8'b0101_0001) begin // Reset to 00 if value is invalid BCD
				ss <= 8'b0000_0000;
			end
		end
	end
end

// BCD fix for tens and ones
always @(*) begin
	case (hh)
		8'b0001_0100: hh = 8'b0001_0000; // Fix 14
		8'b0001_0101: hh = 8'b0001_0000; // Fix 15
		8'b0001_0110: hh = 8'b0001_0000; // Fix 16
		8'b0001_0111: hh = 8'b0001_0000; // Fix 17
		8'b0001_1000: hh = 8'b0001_0000; // Fix 18
		8'b0001_1001: hh = 8'b0001_0000; // Fix 19
		8'b0001_1010: hh = 8'b0001_0000; // Fix 1A
		8'b0001_1011: hh = 8'b0001_0000; // Fix 1B
		8'b0001_1100: hh = 8'b0001_0000; // Fix 1C
		8'b0001_1101: hh = 8'b0001_0000; // Fix 1D
		8'b0001_1110: hh = 8'b0001_0000; // Fix 1E
		8'b0001_1111: hh = 8'b0001_0000; // Fix 1F
	endcase

	case (mm)
		8'b0101_0010: mm = 8'b0101_0000; // Fix 5A
		8'b0101_0011: mm = 8'b0101_0000; // Fix 5B
		8'b0101_0100: mm = 8'b0101_0000; // Fix 5C
		8'b0101_0101: mm = 8'b0101_0000; // Fix 5D
		8'b0101_0110: mm = 8'b0101_0000; // Fix 5E
		8'b0101_0111: mm = 8'b0101_0000; // Fix 5F
		8'b0101_1000: mm = 8'b0101_0000; // Fix 60
		8'b0101_1001: mm = 8'b0101_0000; // Fix 61
		8'b0101_1010: mm = 8'b0101_0000; // Fix 62
		8'b0101_1011: mm = 8'b0101_0000; // Fix 63
		8'b0101_1100: mm = 8'b0101_0000; // Fix 64
		8'b0101_1101: mm = 8'b0101_0000; // Fix 65
		8'b0101_1110: mm = 8'b0101_0000; // Fix 66
		8'b0101_1111: mm = 8'b0101_0000; // Fix 67
		8'b0110_0000: mm = 8'b0101_0000; // Fix 68
		8'b0110_0001: mm = 8'b0101_0000; // Fix 69
		8'b0110_0010: mm = 8'b0101_0000; // Fix 6A
		8'b0110_0011: mm = 8'b0101_0000; // Fix 6B
		8'b0110_0100: mm = 8'b0101_0000; // Fix 6C
		8'b0110_0101: mm = 8'b0101_0000; // Fix 6D
		8'b0110_0110: mm = 8'b0101_0000; // Fix 6E
		8'b0110_0111: mm = 8'b0101_0000; // Fix 6F
		8'b0110_1000: mm = 8'b0101_0000; // Fix 70
		8'b0110_1001: mm = 8'b0101_0000; // Fix 71
	endcase

	case (ss)
		8'b0101_0010: ss = 8'b0101_0000; // Fix 5A
		8'b0101_0011: ss = 8'b0101_0000; // Fix 5B
		8'b0101_0100: ss = 8'b0101_0000; // Fix 5C
		8'b0101_0101: ss = 8'b0101_0000; // Fix 5D
		8'b0101_0110: ss = 8'b0101_0000; // Fix 5E
		8'b0101_0111: ss = 8'b0101_0000; // Fix 5F
		8'b0101_1000: ss = 8'b0101_0000; // Fix 60
		8'b0101_1001: ss = 8'b0101_0000; // Fix 61
		8'b0101_1010: ss = 8'b0101_0000; // Fix 62
		8'b0101_1011: ss = 8'b0101_0000; // Fix 63
		8'b0101_1100: ss = 8'b0101_0000; // Fix 64
		8'b0101_1101: ss = 8'b0101_0000; // Fix 65
		8'b0101_1110: ss = 8'b0101_0000; // Fix 66
		8'b0101_1111: ss = 8'b0101_0000; // Fix 67
		8'b0110_0000: ss = 8'b0101_0000; // Fix 68
		8'b0110_0001: ss = 8'b0101_0000; // Fix 69
		8'b0110_0010: ss = 8'b0101_0000; // Fix 6A
		8'b0110_0011: ss = 8'b0101_0000; // Fix 6B
		8'b0110_0100: ss = 8'b0101_0000; // Fix 6C
		8'b0110_0101: ss = 8'b0101_0000; // Fix 6D
		8'b0110_0110: ss = 8'b0101_0000; // Fix 6E
		8'b0110_0111: ss = 8'b0101_0000; // Fix 6F
		8'b0110_1000: ss = 8'b0101_0000; // Fix 70
		8'b0110_1001: ss = 8'b0101_0000; // Fix 71
	endcase
end

endmodule
