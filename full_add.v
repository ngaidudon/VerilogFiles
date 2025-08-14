module full_add (A, B, CI, S, CO);
input A, B, CI;
output S, CO;
wire S1, C1, C2;
half_add PARTSUM(A, B, S1, C1),
			SUM (S1, C1, S, C2);
or CARRY(CO, C2, C1);
endmodule
