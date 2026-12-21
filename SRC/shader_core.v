module shader_core(

    input clk,
    input reset

);

// Internal Signals
wire [7:0] pc;
wire [15:0] instruction;

wire [3:0] opcode;
wire [2:0] dest;
wire [2:0] src1;
wire [2:0] src2;

wire [15:0] read_data1;
wire [15:0] read_data2;

wire [15:0] alu_out;

wire [1:0] state;

// Program Counter
program_counter PC(
    .clk(clk),
    .reset(reset),
    .pc(pc)
);

// Instruction Memory
instruction_memory IM(
    .address(pc[2:0]),
    .instruction(instruction)
);

// Instruction Decoder
instruction_decoder ID(
    .instruction(instruction),
    .opcode(opcode),
    .dest(dest),
    .src1(src1),
    .src2(src2)
);

// Control FSM
control_fsm FSM(
    .clk(clk),
    .reset(reset),
    .state(state)
);

// Register File
register_file RF(
    .clk(clk),
    .we(state == 2'b11),       // Write only in WRITEBACK state
    .write_addr(dest),
    .read_addr1(src1),
    .read_addr2(src2),
    .write_data(alu_out),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// ALU
alu ALU(
    .A(read_data1),
    .B(read_data2),
    .OP(opcode),
    .Y(alu_out)
);

endmodule