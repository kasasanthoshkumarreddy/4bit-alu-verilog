// -----------------------------------------------------------------------------
// Module : alu_4bit
// Purpose: 4-bit Arithmetic Logic Unit (combinational)
//
//   S    Operation        Y            Carry
//   000  Addition         A + B        carry out
//   001  Subtraction      A - B        borrow (1 when A < B)
//   010  AND              A & B        0
//   011  OR               A | B        0
//   100  XOR              A ^ B        0
//   101  NOT A            ~A           0
//   110  (unused)         0000         0
//   111  (unused)         0000         0
// -----------------------------------------------------------------------------
module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] S,
    output reg [3:0] Y,
    output reg       Carry
);

always @(*) begin
    Carry = 1'b0;
    Y     = 4'b0000;

    case (S)
        3'b000: {Carry, Y} = A + B;                        // Addition
        3'b001: {Carry, Y} = {1'b0, A} - {1'b0, B};        // Subtraction (Carry = borrow)
        3'b010: Y = A & B;                                 // AND
        3'b011: Y = A | B;                                 // OR
        3'b100: Y = A ^ B;                                 // XOR
        3'b101: Y = ~A;                                    // NOT A
        default: begin
            Y     = 4'b0000;
            Carry = 1'b0;
        end
    endcase
end

endmodule
