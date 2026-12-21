module control_fsm(
    input clk,
    input reset,
    output reg [1:0] state
);

// State definitions
parameter FETCH     = 2'b00;
parameter DECODE    = 2'b01;
parameter EXECUTE   = 2'b10;
parameter WRITEBACK = 2'b11;

always @(posedge clk or posedge reset)
begin

    if(reset)
        state <= FETCH;

    else
    begin

        case(state)

            FETCH:
                state <= DECODE;

            DECODE:
                state <= EXECUTE;

            EXECUTE:
                state <= WRITEBACK;

            WRITEBACK:
                state <= FETCH;

        endcase

    end

end

endmodule