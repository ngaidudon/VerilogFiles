module CRA_16bit (
    input  [15:0] A, 
    input  [15:0] B, 
    input         CI,      // Carry in ban đầu
    output [15:0] S,       // Kết quả cộng
    output        CO       // Carry out cuối
);
    wire [15:0] carry; // dây nối carry giữa các FA

    // FA bit 0 (carry in là CI)
    full_add FA0 (A[0], B[0], CI, S[0], carry[0]);

    // FA bit 1 đến 14
    genvar i;
    generate
        for (i = 1; i < 16; i = i + 1) begin : CRA_CHAIN
            full_add FA (A[i], B[i], carry[i-1], S[i], carry[i]);
        end
    endgenerate

    // Carry out cuối
    assign CO = carry[15];

endmodule
