`timescale 1 ns / 100 ps

module CounterUnit_tb;

    reg CLK;
    reg [3:0] Setting;
    reg rst_n;
    wire [3:0] Count;
	 
    CounterUnit dut (
        CLK,
        Setting,
        rst_n,
        Count
    );
    // Generate test clock
    always begin 
        #10;
        CLK <= ~CLK;
    end

    initial begin
        // Initial values
        CLK = 1'b0;
        Setting = 4'd9;   // Counter should count 0 to 9
        rst_n = 1'b0;     // Hold counter in reset first

        // Release reset
        #20;
        rst_n = 1'b1;

        // Allow counter to run with Setting = 9
        #250;

        // Change phase limit to 3
        Setting = 4'd3;

        #120;

        // Test reset during operation
        // Expected Count should return to 0000
        rst_n = 1'b0;
        #20;
        rst_n = 1'b1;

        #100;

        $stop;
    end

endmodule