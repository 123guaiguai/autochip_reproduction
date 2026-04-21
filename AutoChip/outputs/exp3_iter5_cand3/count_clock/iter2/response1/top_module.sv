module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh1, // Most significant digit of hours
	output reg [3:0] hh0, // Least significant digit of hours
	output reg [3:0] mm1, // Most significant digit of minutes
	output reg [3:0] mm0, // Least significant digit of minutes
	output reg [3:0] ss1, // Most significant digit of seconds
	output reg [3:0] ss0  // Least significant digit of seconds
);

always @(posedge clk) begin
	if (reset) begin
		hh1 <= 4'd1; // 1 in BCD
		hh0 <= 4'd2; // 2 in BCD
		mm1 <= 4'd0; // 0 in BCD
		mm0 <= 4'd0; // 0 in BCD
		ss1 <= 4'd0; // 0 in BCD
		ss0 <= 4'd0; // 0 in BCD
		pm  <= 1'b0; // AM
	end else if (ena) begin
		if ({ss1, ss0} == 7'd59) begin // 59 in decimal
			ss1 <= 4'd0; // Reset to 00 in BCD
			ss0 <= 4'd0;
			if ({mm1, mm0} == 7'd59) begin // 59 in decimal
				mm1 <= 4'd0; // Reset to 00 in BCD
				mm0 <= 4'd0;
				if ({hh1, hh0} == 7'd12) begin // 12 in decimal
					hh1 <= 4'd0; // Set to 01 in BCD
					hh0 <= 4'd1;
					pm  <= ~pm;   // Toggle AM/PM
				end else begin
					if ({hh1, hh0} == 7'd12) begin // Set back to 01 if value is 13 in BCD
						hh1 <= 4'd0;
						hh0 <= 4'd1;
					end else begin
						{hh1, hh0} <= {hh1, hh0} + 4'd1; // Increment in BCD
					end
				end
			end else begin
				{mm1, mm0} <= {mm1, mm0} + 4'd1; // Increment in BCD
				if ({mm1, mm0} > 7'd59) begin // Reset to 00 if value is invalid BCD
					mm1 <= 4'd0;
					mm0 <= 4'd0;
				end
			end
		end else begin
			{ss1, ss0} <= {ss1, ss0} + 4'd1; // Increment in BCD
			if ({ss1, ss0} > 7'd59) begin // Reset to 00 if value is invalid BCD
				ss1 <= 4'd0;
				ss0 <= 4'd0;
			end
		end
	end
end

endmodule
