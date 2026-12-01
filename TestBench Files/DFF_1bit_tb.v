`timescale 1 ns / 100 ps

module DFF_1bit_tb;

    reg CLK;
    reg rst_n;
    reg D;
    wire Q;
	 
	 DFF_1bit dut (
        CLK,
        rst_n,
        D,
        Q
    );

    always begin
        #10;
        CLK <= ~CLK;
    end

    initial begin
        // Initial values
        CLK   <= 1'b0;
        rst_n <= 1'b0;
        D     <= 1'b0;

        // Reset active, Q should be 0
        #20;

        // Release reset
        rst_n <= 1'b1;

        // Load D = 1 on next rising clock edge
        D <= 1'b1;
        #40;

        // Load D = 0 on next rising clock edge
        D <= 1'b0;
        #40;

        // Load D = 1 again
        D <= 1'b1;
        #40;

        // Test asynchronous reset while running
        rst_n <= 1'b0;
        #20;

        // Release reset again
        rst_n <= 1'b1;
        D <= 1'b1;
        #40;

        $stop;
    end

endmodule