`timescale 1ns/1ps

module program_counter_tb;

reg clk;
reg reset;

wire [7:0] pc;

// Instantiate Program Counter
program_counter uut (
    .clk(clk),
    .reset(reset),
    .pc(pc)
);

// Generate Clock
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;

    // Hold reset for 10 ns
    #10;
    reset = 0;

    // Let the counter run
    #50;

    $finish;

end

// Display PC value whenever it changes
always @(pc)
begin
    $display("Time = %0t ns, PC = %d", $time, pc);
end

endmodule