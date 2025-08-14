module alu_4bit (
  input  logic [3:0] a, b,
  input  logic [1:0] opcode,
  output reg [1:0] y // 2-bit output for ALU result
);
  reg [4:0] c_out;
  reg c1, c2;   // carry out for addition/subtraction

always @(a, b, y, opcode) begin
    case (opcode)
      2'b00: c_out = a + b;
      2'b01: c_out = a - b;
      2'b10: c_out = ~a;
      2'b11: c_out = a & b;    
      default: y = 4'b0000;
    endcase
    if (y >= 30) begin
    c1 = 3;
    c2 = 0;
end
else if (y < 30 && y >= 20) begin
    c1 = 2;
    c2 = y - 20;
end
else if (y < 20 && y >= 10) begin
    c1 = 1;
    c2 = y - 10;
end
else begin
    c1 = 0;
    c2 = y;
end

end
endmodule