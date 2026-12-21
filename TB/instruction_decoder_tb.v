`timescale 1ns/1ps

module instruction_decoder_tb;

reg [15:0] instruction;

wire [3:0] opcode;
wire [2:0] dest;
wire [2:0] src1;
wire [2:0] src2;

// Instantiate Instruction Decoder
instruction_decoder uut (

    .instruction(instruction),
    .opcode(opcode),
    .dest(dest),
    .src1(src1),
    .src2(src2)

);

initial begin

    // Test Case 1
    instruction = 16'b0000_001_010_011_000;
    #10;

    // Test Case 2
    instruction = 16'b0001_100_101_110_000;
    #10;

    // Test Case 3
    instruction = 16'b1111_101_001_010_000;
    #10;

    $finish;

end

// Display decoded fields
always @(instruction or opcode or dest or src1 or src2)
begin
    $display("----------------------------------------");
    $display("Instruction = %b", instruction);
    $display("Opcode      = %b", opcode);
    $display("Destination = R%0d", dest);
    $display("Source1     = R%0d", src1);
    $display("Source2     = R%0d", src2);
end

endmodule