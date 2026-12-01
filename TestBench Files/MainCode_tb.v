`timescale 1 ns / 100 ps

module MainCode_tb;

	// Testbench inputs to MainCode
	reg CLK_50MHz;
	reg rst_n;
	reg PedButton;

	// Testbench outputs from MainCode
	wire [6:0] HexH;
	wire [6:0] HexL;
	wire [6:0] HexT2;
	wire [6:0] HexT3;
	wire [6:0] HexT4;
	wire [6:0] HexT5;

	wire Green;
	wire Red;
	wire Amber;
	
	MainCode dut(
		CLK_50MHz,
		rst_n,
		PedButton,
		HexH,
		HexL,
		HexT2,
		HexT3,
		HexT4,
		HexT5,
		Green,
		Red,
		Amber
	);

	// Generate 50 MHz clock
	// Period = 20 ns
	// Half period = 10 ns
	always begin
		#10;
		CLK_50MHz <= ~CLK_50MHz;
	end

	initial begin
		// Initial input values
		CLK_50MHz <= 1'b0;
		rst_n     <= 1'b0;

		// 1 = not pressed
		// 0 = pressed
		PedButton <= 1'b1;

		// Hold reset low at the start
		#40;
		rst_n <= 1'b1;

		// Run normally for 2 seconds
		// This allows the system to start in Red phase
		#2000000000;

		// Press pedestrian button
		PedButton <= 1'b0;

		// Hold button for 1.5 seconds
		#1500000000;

		// Release pedestrian button
		PedButton <= 1'b1;

		// Run long enough to see:
		// - P indicator appear
		// - next Red phase extend to 15 seconds
		// - request clear after extended Red
		#40000000000;

		$stop;
	end

endmodule