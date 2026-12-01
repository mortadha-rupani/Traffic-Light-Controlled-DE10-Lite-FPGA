`timescale 1 ns / 100 ps

module ClockDivider_tb;

	reg CLK_50MHz;
	reg rst_n;

	wire CLK_1Hz;
	wire CLK_sync;
	
	ClockDivider dut (
		CLK_50MHz,
		rst_n,
		CLK_1Hz,
		CLK_sync
	);

	// Generate 50 MHz input clock
	// 50 MHz period = 20 ns
	// Toggle every 10 ns
	always begin
		#10;
		CLK_50MHz <= ~CLK_50MHz;
	end

	initial begin
		// Initial values
		CLK_50MHz <= 1'b0;
		rst_n     <= 1'b0;

		// Hold reset low first
		// Outputs should be forced to 0
		#40;
		rst_n <= 1'b1;

		// Run long enough to see CLK_sync and CLK_1Hz toggle
		#600000000;

		// Reset again
		// CLK_1Hz and CLK_sync should return to 0
		rst_n <= 1'b0;
		#100;

		// Release reset again
		rst_n <= 1'b1;

		#300000000;

		$stop;
	end

endmodule