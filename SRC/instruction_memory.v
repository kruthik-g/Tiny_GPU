module instruction_memory (

    input  [2:0] address,
    output [15:0] instruction

);

    // 8 locations, each 16 bits wide
    reg [15:0] memory [7:0];

    // Initialize instruction memory
initial begin

    // ADD  R2 + R3 -> R1
    memory[0] = 16'b0000_001_010_011_000;

    // SUB  R1 - R2 -> R4
    memory[1] = 16'b0001_100_001_010_000;

    // MUL  R1 * R3 -> R5
    memory[2] = 16'b0010_101_001_011_000;

    // AND  R4 & R5 -> R6
    memory[3] = 16'b0011_110_100_101_000;

    // OR   R6 | R1 -> R7
    memory[4] = 16'b0100_111_110_001_000;

    // Empty instructions
    memory[5] = 16'b0000_000_000_000_000;
    memory[6] = 16'b0000_000_000_000_000;
    memory[7] = 16'b0000_000_000_000_000;

end
    // Read instruction from the given address
    assign instruction = memory[address];

endmodule