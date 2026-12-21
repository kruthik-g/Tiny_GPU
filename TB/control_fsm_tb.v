`timescale 1ns/1ps

module control_fsm_tb;

reg clk;
reg reset;

wire [1:0] state;

// Instantiate FSM
control_fsm uut (
    .clk(clk),
    .reset(reset),
    .state(state)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;

    // Keep reset active for 10 ns
    #10;
    reset = 0;

    // Run for some time
    #50;

    $finish;

end

// Print state whenever it changes
always @(state)
begin
    case(state)
        2'b00: $display("Time=%0t : FETCH", $time);
        2'b01: $display("Time=%0t : DECODE", $time);
        2'b10: $display("Time=%0t : EXECUTE", $time);
        2'b11: $display("Time=%0t : WRITEBACK", $time);
    endcase
end

endmodule