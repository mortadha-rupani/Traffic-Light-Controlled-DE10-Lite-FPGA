`timescale 1 ns / 100 ps

module GreenBlinkControl_tb;

	reg GreenNorm;
	reg CLK_sync;
	reg [3:0] Count;
	wire Green;
	
	GreenBlinkControl dut(
		GreenNorm,
		CLK_sync,
		Count,
		Green
	);
	
	integer i;

	// Generate test blink clock
	always begin
		#10;
		CLK_sync <= ~CLK_sync;
	end

	initial begin
		CLK_sync  <= 1'b0;
		GreenNorm <= 1'b0;
		Count     <= 4'd0;

		// Case 1:
		// GreenNorm = 0
		for (i = 0; i < 16; i = i + 1) begin
			Count <= i[3:0];
			#20;
		end

		// Case 2:
		// GreenNorm = 1
		// Count from 10 down to 4
		GreenNorm <= 1'b1;

		for (i = 10; i >= 4; i = i - 1) begin
			Count <= i[3:0];
			#20;
		end

		// Case 3:
		// GreenNorm = 1
		// Count from 3 down to 1
		for (i = 3; i >= 1; i = i - 1) begin
			Count <= i[3:0];
			#40;
		end

		// Count = 0 also follows CLK_sync
		Count <= 4'd0;
		#40;

		$stop;
	end

endmodule