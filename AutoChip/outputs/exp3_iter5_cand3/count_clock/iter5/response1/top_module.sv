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
		if (ss[3:0] == 4'b1001) begin // 9 in BCD
			ss[3:0] <= 4'b0000; // Reset to 0 in BCD
			if (ss[7:4] == 4'b0101) begin // 5 in BCD (60 in decimal)
				ss[7:4] <= 4'b0000; // Reset to 0 in BCD
				// Increment mm
				if (mm[3:0] == 4'b1001) begin // 9 in BCD
					mm[3:0] <= 4'b0000; // Reset to 0 in BCD
					if (mm[7:4] == 4'b0101) begin // 5 in BCD (60 in decimal)
						mm[7:4] <= 4'b0000; // Reset to 0 in BCD
						// Increment hh
						if (hh[3:0] == 4'b0001) begin // 1 in BCD
							if (hh[7:4] == 4'b0001) begin // 10 in BCD
								hh <= 8'b0001_0010; // Set to 12 in BCD
								pm <= ~pm; // Toggle AM/PM
							end else begin
								hh <= hh + 8'b0001_0000; // Increment in BCD
							end
						end else if (hh[3:0] == 4'b1001) begin // 9 in BCD
							hh[3:0] <= 4'b0000; // Reset to 0 in BCD
							hh <= hh + 8'b0001_0000; // Increment in BCD
						end else begin
							hh <= hh + 8'b0000_0001; // Increment in BCD
						end

						// Ensure hh is valid BCD
						if (hh[3:0] > 4'b1001) begin
							hh[3:0] <= 4'b0000; // Fix invalid BCD
							hh <= hh + 8'b0001_0000;
						end
						if (hh[7:4] > 4'b0001) begin
							hh[7:4] <= 4'b0000; // Fix invalid BCD
						end
					end else begin
						mm[7:4] <= mm[7:4] + 4'b0001; // Increment in BCD
					end
				end else begin
					mm[3:0] <= mm[3:0] + 4'b0001; // Increment in BCD
				end

				// Ensure mm is valid BCD
				if (mm[3:0] > 4'b1001) begin
					mm[3:0] <= 4'b0000; // Fix invalid BCD
					mm[7:4] <= mm[7:4] + 4'b0001;
				end
				if (mm[7:4] > 4'b0101) begin
					mm[7:4] <= 4'b0000; // Fix invalid BCD
				end
			end else begin
				ss[7:4] <= ss[7:4] + 4'b0001; // Increment in BCD
			end
		end else begin
			ss[3:0] <= ss[3:0] + 4'b0001; // Increment in BCD
		end

		// Ensure ss is valid BCD
		if (ss[3:0] > 4'b1001) begin
			ss[3:0] <= 4'b0000; // Fix invalid BCD
			ss[7:4] <= ss[7:4] + 4'b0001;
		end
		if (ss[7:4] > 4'b0101) begin
			ss[7:4] <= 4'b0000; // Fix invalid BCD
		end
	end
end

endmodule
