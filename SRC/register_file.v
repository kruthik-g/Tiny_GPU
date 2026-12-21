module register_file(
    input clk,
    input we,                      // Write Enable
    input [2:0] write_addr,
    input [2:0] read_addr1,
    input [2:0] read_addr2,
    input [15:0] write_data,

    output [15:0] read_data1,
    output [15:0] read_data2
);

reg [15:0] registers [7:0];
initial begin

    registers[0] = 16'd10;
    registers[1] = 16'd20;
    registers[2] = 16'd30;
    registers[3] = 16'd40;
    registers[4] = 16'd50;
    registers[5] = 16'd60;
    registers[6] = 16'd70;
    registers[7] = 16'd80;

end

// Write Operation
always @(posedge clk)
begin
    if (we)
        registers[write_addr] <= write_data;
end

// Read Operations
assign read_data1 = registers[read_addr1];
assign read_data2 = registers[read_addr2];

endmodule