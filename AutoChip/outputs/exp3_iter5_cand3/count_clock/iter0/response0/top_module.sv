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
		hh <= 8'd12;
		mm <= 8'd0;
		ss <= 8'd0;
		pm <= 1'b0;
	end else if (ena) begin
		if (ss == 8'd59) begin
			ss <= 8'd0;
			if (mm == 8'd59) begin
				mm <= 8'd0;
				if (hh == 8'd12) begin
					hh <= 8'd1;
					pm <= ~pm; // Toggle AM/PM
				end else begin
					hh <= hh + 1'd1;
				end
			end else begin
				mm <= mm + 1'd1;
			end
		end else begin
			ss <= ss + 1'd1;
		end
	end
end

endmodule
