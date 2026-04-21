module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh,  // Using 4-bit parts for BCD
	output reg [3:0] mm,  // Using 4-bit parts for BCD
	output reg [3:0] ss   // Using 4-bit parts for BCD
);

reg [3:0] hh_tens;
reg [3:0] mm_tens;
reg [3:0] ss_tens;

always @(posedge clk) begin
	if (reset) begin
		hh_tens <= 4'b0000; // 0 in BCD
		hh <= 4'b0001; // 1 in BCD (12 o'clock)
		mm_tens <= 4'b0000; // 0 in BCD
		mm <= 4'b0000; // 0 in BCD
		ss_tens <= 4'b0000; // 0 in BCD
		ss <= 4'b0000; // 0 in BCD
		pm <= 1'b0; // AM
	end else if (ena) begin
		// Increment ss
		if (ss == 4'b1001) begin // 9 in BCD
			ss <= 4'b0000; // Reset to 0 in BCD
			ss_tens <= ss_tens + 4'b0001; // Increment tens place in BCD
			if (ss_tens == 4'b0101) begin // 5 in BCD (since we only go up to 59)
				ss_tens <= 4'b0000; // Reset to 0 in BCD
				// Increment mm
				if (mm == 4'b1001) begin // 9 in BCD
					mm <= 4'b0000; // Reset to 0 in BCD
					mm_tens <= mm_tens + 4'b0001; // Increment tens place in BCD
					if (mm_tens == 4'b0100) begin // 4 in BCD (since we only go up to 59)
						mm_tens <= 4'b0000; // Reset to 0 in BCD
						// Increment hh
						if (hh == 4'b1001) begin // 9 in BCD
							if (hh_tens == 4'b0001) begin // 1 in BCD (12 o'clock)
								hh_tens <= 4'b0000; // Reset to 0 in BCD
								hh <= 4'b0001; // Set to 1 in BCD (12 o'clock again)
								pm <= ~pm; // Toggle AM/PM
							end else begin
								hh_tens <= hh_tens + 4'b0001; // Increment tens place in BCD
								hh <= 4'b0000; // Reset units place in BCD
							end
						end else begin
							hh <= hh + 4'b0001; // Increment in BCD
						end
					end
				end else begin
					mm <= mm + 4'b0001; // Increment in BCD
				end
			end
		end else begin
			ss <= ss + 4'b0001; // Increment in BCD
		end
	end
end

// Concatenate tens and units for output
assign {hh} = {hh_tens, hh};
assign {mm} = {mm_tens, mm};
assign {ss} = {ss_tens, ss};

endmodule
