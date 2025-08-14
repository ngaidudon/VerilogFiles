module shift_register #(parameter N = 8)(
   input wire clk,
	input wire reset, load,
	input wire sin,
	input wire [N-1:0] d,
	output reg [N-1:0] q,
	output wire s_out
);
	always @(posedge clk or posedge reset)begin
		if (reset)
			q <= {N{1'b0}};
		else if (load)
			q <= d;
		else
			q <= {q[N-2:0], sin};
	end
	assign s_out = q[N-1];
endmodule
