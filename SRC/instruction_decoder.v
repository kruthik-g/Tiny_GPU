module instruction_decoder(

    input [15:0] instruction,

    output [3:0] opcode,
    output [2:0] dest,
    output [2:0] src1,
    output [2:0] src2

);

assign opcode = instruction[15:12];
assign dest   = instruction[11:9];
assign src1   = instruction[8:6];
assign src2   = instruction[5:3];

endmodule