`timescale 1 ns / 100 ps

module Mux2to1_4bit_tb;

    reg [3:0] d0;
    reg [3:0] d1;
    reg s;
    wire [3:0] y;

    Mux2to1_4bit dut(
        d0,
        d1,
        s,
        y
    );

    integer i;

    initial begin
        // Test with s = 0, y should follow d0
        s = 1'b0;

        for (i = 0; i < 4; i = i + 1) begin
            d0 = i;
            d1 = 4'd15 - i;
            #20;
        end

        // Test with s = 1, y should follow d1
        s = 1'b1;

        for (i = 0; i < 4; i = i + 1) begin
            d0 = i;
            d1 = 4'd15 - i;
            #20;
        end

        // Extra clear test cases
        d0 = 4'b1010;
        d1 = 4'b0101;
        s  = 1'b0;      // y should be 1010
        #20;

        s  = 1'b1;      // y should be 0101
        #20;

        $stop;
    end

endmodule