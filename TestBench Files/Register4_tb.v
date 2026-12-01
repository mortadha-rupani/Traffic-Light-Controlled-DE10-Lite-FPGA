`timescale 1 ns / 100 ps

module Register4_tb;

    reg CLK;
    reg rst_n;
    reg [3:0] D;
    wire [3:0] Q;

    integer i;
	 
	 Register4 dut (
        CLK,
        rst_n,
        D,
        Q
    );

    // 20 ns clock period
    always begin
        #10;
        CLK <= ~CLK;
    end

    initial begin
        CLK   <= 1'b0;
        rst_n <= 1'b0;
        D     <= 4'b0000;

        // reset active
        #20;
        rst_n <= 1'b1;

        // Test all 16 possible 4-bit values
        for (i = 0; i < 16; i = i + 1) begin
            D <= i[3:0];
            #20;
        end

        // Test reset again
        rst_n <= 1'b0;
        #20;

        rst_n <= 1'b1;

        // Test a few more values after reset
        for (i = 15; i >= 12; i = i - 1) begin
            D <= i[3:0];
            #20;
        end

        $stop;
    end

endmodule