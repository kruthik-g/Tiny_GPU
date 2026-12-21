`timescale 1ns/1ps

module instruction_memory_tb;

reg [2:0] address;
wire [15:0] instruction;

// Instantiate Instruction Memory
instruction_memory uut (

    .address(address),
    .instruction(instruction)

);

initial begin

    // Read Address 0
    address = 3'b000;
    #10;

    // Read Address 1
    address = 3'b001;
    #10;

    // Read Address 2
    address = 3'b010;
    #10;

    // Read Address 3
    address = 3'b011;
    #10;

    // Read Address 4
    address = 3'b100;
    #10;

    // Read Address 5
    address = 3'b101;
    #10;

    // Read Address 6
    address = 3'b110;
    #10;

    // Read Address 7
    address = 3'b111;
    #10;

    $finish;

end

// Display whenever address or instruction changes
always @(address or instruction)
begin
    $display("Time=%0t ns | Address=%d | Instruction=%h",
              $time, address, instruction);
end

endmodule