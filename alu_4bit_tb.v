// -----------------------------------------------------------------------------
// Testbench: alu_4bit_tb  (self-checking)
// Works on EDA Playground (Icarus Verilog / any IEEE 1364-2001 simulator)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module alu_4bit_tb;

reg  [3:0] A, B;
reg  [2:0] S;
wire [3:0] Y;
wire       Carry;

integer errors;
integer tests;

alu_4bit DUT (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y),
    .Carry(Carry)
);

// Apply one test vector and compare against the expected result
task check;
    input [3:0] a_in;
    input [3:0] b_in;
    input [2:0] s_in;
    input [3:0] exp_y;
    input       exp_c;
    begin
        A = a_in; B = b_in; S = s_in;
        #10;
        tests = tests + 1;
        if (Y !== exp_y || Carry !== exp_c) begin
            errors = errors + 1;
            $display("FAIL: A=%b B=%b S=%b | Y=%b (exp %b) Carry=%b (exp %b)",
                      A, B, S, Y, exp_y, Carry, exp_c);
        end else begin
            $display("PASS: A=%b B=%b S=%b | Y=%b Carry=%b",
                      A, B, S, Y, Carry);
        end
    end
endtask

initial begin
    $dumpfile("alu_4bit.vcd");   // waveform for EPWave / GTKWave
    $dumpvars(0, alu_4bit_tb);

    errors = 0;
    tests  = 0;

    // ---- Original test set: A = 0101 (5), B = 0011 (3) ----
    check(4'b0101, 4'b0011, 3'b000, 4'b1000, 1'b0); // ADD   5+3 = 8
    check(4'b0101, 4'b0011, 3'b001, 4'b0010, 1'b0); // SUB   5-3 = 2
    check(4'b0101, 4'b0011, 3'b010, 4'b0001, 1'b0); // AND
    check(4'b0101, 4'b0011, 3'b011, 4'b0111, 1'b0); // OR
    check(4'b0101, 4'b0011, 3'b100, 4'b0110, 1'b0); // XOR
    check(4'b0101, 4'b0011, 3'b101, 4'b1010, 1'b0); // NOT A

    // ---- Corner cases ----
    check(4'b1111, 4'b0001, 3'b000, 4'b0000, 1'b1); // ADD overflow -> carry
    check(4'b1111, 4'b1111, 3'b000, 4'b1110, 1'b1); // ADD max
    check(4'b0000, 4'b0000, 3'b000, 4'b0000, 1'b0); // ADD zero
    check(4'b0011, 4'b0101, 3'b001, 4'b1110, 1'b1); // SUB 3-5 -> borrow
    check(4'b0101, 4'b0101, 3'b001, 4'b0000, 1'b0); // SUB equal
    check(4'b1111, 4'b0000, 3'b010, 4'b0000, 1'b0); // AND with 0
    check(4'b1010, 4'b0101, 3'b011, 4'b1111, 1'b0); // OR complementary
    check(4'b1111, 4'b1111, 3'b100, 4'b0000, 1'b0); // XOR same
    check(4'b0000, 4'b1111, 3'b101, 4'b1111, 1'b0); // NOT 0

    // ---- Unused opcodes ----
    check(4'b1010, 4'b0101, 3'b110, 4'b0000, 1'b0);
    check(4'b1010, 4'b0101, 3'b111, 4'b0000, 1'b0);

    $display("--------------------------------------------");
    $display("Tests run: %0d   Errors: %0d", tests, errors);
    if (errors == 0) $display("RESULT: ALL TESTS PASSED");
    else             $display("RESULT: TEST FAILURES DETECTED");
    $display("--------------------------------------------");

    $finish;
end

endmodule
