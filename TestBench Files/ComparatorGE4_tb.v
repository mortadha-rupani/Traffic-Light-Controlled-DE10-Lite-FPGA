`timescale 1 ns / 100 ps

module ComparatorGE4_tb;

    reg [3:0] A;
    reg [3:0] B;
    wire GE;

    integer i;
    integer j;
	 
    ComparatorGE4 dut (
        A,
        B,
        GE
    );

    initial begin

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                A = i[3:0];
                B = j[3:0];
                #10;
            end
        end

        $stop;
    end

endmodule