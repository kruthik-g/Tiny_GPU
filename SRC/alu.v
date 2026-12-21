module alu (
    input  [15:0] A,
    input  [15:0] B,
    input  [3:0] OP,
    output reg [15:0] Y
);

always @(*) begin
    case (OP)

        4'b0000: Y = A + B;      // ADD
        4'b0001: Y = A - B;      // SUB
        4'b0010: Y = A * B;      // MUL
        4'b0011: Y = A & B;      // AND
        4'b0100: Y = A | B;      // OR

        default: Y = 16'h0000;

    endcase
end

endmodule   