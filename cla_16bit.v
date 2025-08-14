module cla_16bit (
    input  [15:0] A,
    input  [15:0] B,
    input         Cin,
    output [15:0] S,
    output        Cout
);
    wire [3:0] carry;

    cla_4bit CLA0 (A[3:0],   B[3:0],   Cin,      S[3:0],   carry[0]);
    cla_4bit CLA1 (A[7:4],   B[7:4],   carry[0], S[7:4],   carry[1]);
    cla_4bit CLA2 (A[11:8],  B[11:8],  carry[1], S[11:8],  carry[2]);
    cla_4bit CLA3 (A[15:12], B[15:12], carry[2], S[15:12], Cout);
endmodule
