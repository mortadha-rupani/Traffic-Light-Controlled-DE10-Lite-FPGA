`timescale 1 ns / 100 ps

module StateDecode_tb;

    reg [1:0] State;
    wire Red;
    wire Amber;
    wire Green;

    StateDecode dut (
        State,
        Red,
        Amber,
        Green
    );

    integer i;

    initial begin
        for (i = 0; i < 4; i = i + 1) begin
            State = i[1:0];
            #20;
        end

        $stop;
    end

endmodule