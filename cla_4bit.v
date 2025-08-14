module cla_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] S,
    output       Cout
);
    wire [3:0] G, P;
    wire [4:0] C;

    assign C[0] = Cin;

    // Generate và Propagate
    assign G = A & B;     // Generate
    assign P = A ^ B;     // Propagate

    // Công thức carry lookahead
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0]);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C[0]);
    assign C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) 
                             | (P[3] & P[2] & P[1] & P[0] & C[0]);

    // Dùng lại full_adder để cộng từng bit
    full_add FA0 (A[0], B[0], C[0], S[0], /*unused*/);
    full_add FA1 (A[1], B[1], C[1], S[1], /*unused*/);
    full_add FA2 (A[2], B[2], C[2], S[2], /*unused*/);
    full_add FA3 (A[3], B[3], C[3], S[3], /*unused*/);

    assign Cout = C[4];
endmodule
