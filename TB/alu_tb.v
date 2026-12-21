`timescale 1ns/1ps

module alu_tb;

reg  [15:0] A, B;
reg  [3:0] OP;
wire [15:0] Y;

alu uut (
    .A(A),
    .B(B),
    .OP(OP),
    .Y(Y)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    A = 16'd25;
    B = 16'd10;

    OP = 4'b0000; #10;   // ADD
    OP = 4'b0001; #10;   // SUB
    OP = 4'b0010; #10;   // MUL
    OP = 4'b0011; #10;   // AND
    OP = 4'b0100; #10;   // OR

    $finish;

end

endmodule