`timescale 1ns/1ps

module shader_core_tb;

reg clk;
reg reset;

shader_core uut(
    .clk(clk),
    .reset(reset)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    // Generate waveform file
    $dumpfile("gpu.vcd");
    $dumpvars(0, shader_core_tb);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #200;

    $finish;

end

endmodule