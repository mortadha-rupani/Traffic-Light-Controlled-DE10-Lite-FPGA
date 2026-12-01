`timescale 1 ns / 100 ps

module PedestrianRequestLatch_tb;

	reg CLK;
	reg rst_n;
	reg PedButton;
	reg ClearRequest;
	wire PedRequest;

	PedestrianRequestLatch dut(
		CLK,
		rst_n,
		PedButton,
		ClearRequest,
		PedRequest
	);
	
	// Generate test clock
	always begin
		#10;
		CLK <= ~CLK;
	end

	initial begin
		// Initial values
		CLK          <= 1'b0;
		rst_n        <= 1'b0;
		PedButton    <= 1'b0;
		ClearRequest <= 1'b0;

		// Reset active
		#20;

		// Release reset
		rst_n <= 1'b1;
		#20;

		// Press pedestrian button briefly
		PedButton <= 1'b1;
		#20;
		PedButton <= 1'b0;
		#60;

		// Clear the request
		ClearRequest <= 1'b1;
		#20;
		ClearRequest <= 1'b0;
		#40;

		// Press button again to check it can latch a new request
		PedButton <= 1'b1;
		#20;
		PedButton <= 1'b0;
		#40;

		// Test reset while request is stored
		rst_n <= 1'b0;
		#20;
		rst_n <= 1'b1;
		#40;

		$stop;
	end

endmodule