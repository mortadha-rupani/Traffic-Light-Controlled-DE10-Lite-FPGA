`timescale 1ns/100ps

module FourBitFullAdder_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg c_in;

    wire [3:0] sum;
    wire c_out;

    FourBitFullAdder dut(
        (a),
        (b),
        (c_in),
        (sum),
        (c_out)
    );

    integer i;

    initial begin
        c_in = 1'b0;
        for(i = 0; i < 256; i = i + 1) begin
            {b, a} = i;
            #10;
        end

        c_in = 1'b1;
        for(i = 0; i < 256; i = i + 1) begin
            {b, a} = i;
            #10;
        end

        $stop;
    end
endmodule
