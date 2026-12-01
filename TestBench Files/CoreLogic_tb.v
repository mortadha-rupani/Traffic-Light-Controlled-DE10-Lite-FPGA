`timescale 1 ns / 100 ps

module CoreLogic_tb;

	reg CLK;
	reg CLK_sync;
	reg rst_n;
	reg PedButton;

	wire [5:0] ControlSignal;
	wire PedActive;
	wire PedRequestDisplay;
	
	CoreLogic dut (
		CLK,
		CLK_sync,
		rst_n,
		PedButton,
		ControlSignal,
		PedActive,
		PedRequestDisplay
	);

	// Generate test clock.
	always begin
		#10;
		CLK <= ~CLK;
	end

	// Generate sync clock
	always begin
		#5;
		CLK_sync <= ~CLK_sync;
	end

	initial begin
		// Initial values
		CLK       <= 1'b0;
		CLK_sync  <= 1'b0;
		rst_n     <= 1'b0;
		PedButton <= 1'b0; 

		// Hold reset low first
		#20;
		rst_n <= 1'b1;

		// Run normal sequence for a while
		// Should show Red -> Amber -> Green -> Amber
		#600;

		// Press pedestrian request button
		// set PedButton = 1 to request crossing.
		PedButton <= 1'b1;
		#40;
		PedButton <= 1'b0;

		// Run long enough to see:
		// - PedRequestDisplay become high
		// - next Red phase use PedActive
		// - Pedestrian request clear after extended Red
		#1000;

		// Reset again to check return to default state
		rst_n <= 1'b0;
		#20;
		rst_n <= 1'b1;

		#300;

		$stop;
	end

endmodule