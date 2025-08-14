module wrong_non_blocking_module(
	input a, b, c,
	output reg x, y
);
	always@(a or b or c) begin
		x <= a & b;
		y <= x | c;
	end
endmodule