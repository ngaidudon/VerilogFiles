module decoder_3bit_7seg (
    input  [2:0] bin,       // 3-bit input (0-7)
    output reg [6:0] seg    // seg[6]..seg[0] = a,b,c,d,e,f,g
);
    always @(bin) begin
        case (bin)
        3'b000: seg = 7'b1000000; // 0
        3'b001: seg = 7'b1111001; // 1
        3'b010: seg = 7'b0100100; // 2
        3'b011: seg = 7'b0110000; // 3
        3'b100: seg = 7'b0011001; // 4
        3'b101: seg = 7'b0010010; // 5
        3'b110: seg = 7'b0000010; // 6
        3'b111: seg = 7'b1111000; // 7
        default: seg = 7'b1111111; // blank
        endcase
    end
endmodule