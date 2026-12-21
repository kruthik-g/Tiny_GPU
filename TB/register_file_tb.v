`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg we;
reg [2:0] write_addr;
reg [2:0] read_addr1;
reg [2:0] read_addr2;
reg [15:0] write_data;

wire [15:0] read_data1;
wire [15:0] read_data2;

register_file uut (
    .clk(clk),
    .we(we),
    .write_addr(write_addr),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// Clock generation
always #5 clk = ~clk;
initial begin

    // Initialize signals
    clk = 0;
    we = 0;
    write_addr = 0;
    read_addr1 = 0;
    read_addr2 = 0;
    write_data = 0;

    // Wait for some time
    #10;

    // Write 100 into Register 0
    we = 1;
    write_addr = 3'b000;
    write_data = 16'd100;
    #10;

    // Write 250 into Register 1
    write_addr = 3'b001;
    write_data = 16'd250;
    #10;

    // Stop writing
    we = 0;

    // Read Register 0 and Register 1
    read_addr1 = 3'b000;
    read_addr2 = 3'b001;
    #10;

    // Display values
    $display("Register 0 = %d", read_data1);
    $display("Register 1 = %d", read_data2);

    $finish;

end

endmodule