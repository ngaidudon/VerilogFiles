module simple_lifo (
    input clk,
    input rst,
    input push,
    input pop,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output reg empty,
    output reg full
);
    reg [7:0] stack [0:3];  // 4 phần tử, mỗi phần tử 8 bit
    reg [2:0] sp;            // stack pointer

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sp <= 0;
            empty <= 1;
            full <= 0;
        end else begin
            if (push && !full) begin
                stack[sp] <= data_in; // ghi vào vị trí sp
                sp <= sp + 1;
            end
            if (pop && !empty) begin
                sp <= sp - 1;
                data_out <= stack[sp - 1]; // đọc ra phần tử cuối
            end
            empty <= (sp == 0);
            full <= (sp == 4);
        end
    end
endmodule
