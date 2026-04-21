module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh1, // MSB of BCD for hours
	output reg [3:0] hh0, // LSB of BCD for hours
	output reg [3:0] mm1, // MSB of BCD for minutes
	output reg [3:0] mm0, // LSB of BCD for minutes
	output reg [3:0] ss1, // MSB of BCD for seconds
	output reg [3:0] ss0  // LSB of BCD for seconds
);

// Combine the BCD digits for outputs
assign hh = {hh1, hh0};
assign mm = {mm1, mm0};
assign ss = {ss1, ss0};

always @(posedge clk) begin
	if (reset) begin
		hh1 <= 4'd1;
		hh0 <= 4'd2;
		mm1 <= 4'd0;
		mm0 <= 4'd0;
		ss1 <= 4'd0;
		ss0 <= 4'd0;
		pm <= 1'b0;
	end else if (ena) begin
		if (ss0 == 4'd9 && ss1 == 4'd5) begin
			ss0 <= 4'd0;
			ss1 <= 4'd0;
			if (mm0 == 4'd9 && mm1 == 4'd5) begin
				mm0 <= 4'd0;
				mm1 <= 4'd0;
				if (hh0 == 4'd2 && hh1 == 4'd1) begin
					hh0 <= 4'd2;
					hh1 <= 4'd1;
					pm <= ~pm; // Toggle AM/PM
				end else begin
					hh0 <= hh0 + 1'd1;
					if (hh0 == 4'd4 && hh1 == 4'd1) begin
						hh0 <= 4'd2;
						hh1 <= 4'd1;
					end
				end
			end else begin
				mm0 <= mm0 + 1'd1;
				if (mm0 == 4'd4) begin
					mm0 <= 4'd0;
					mm1 <= mm1 + 1'd1;
				end
			end
		end else begin
			ss0 <= ss0 + 1'd1;
			if (ss0 == 4'd4) begin
				ss0 <= 4'd0;
				ss1 <= ss1 + 1'd1;
			end
		end
	end
end

endmodule
