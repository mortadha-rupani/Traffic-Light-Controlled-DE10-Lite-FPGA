`timescale 1 ns / 100 ps

module SevenSegDisplay_tb;

	reg [3:0] Count;
	reg Red;
	reg Amber;
	reg Green;
	reg PedRequestDisplay;

	wire [6:0] SevenSegH;
	wire [6:0] SevenSegL;
	wire [6:0] HexT2;
	wire [6:0] HexT3;
	wire [6:0] HexT4;
	wire [6:0] HexT5;

	integer i;

	SevenSegDisplay dut(
		Count,
		Red,
		Amber,
		Green,
		PedRequestDisplay,
		SevenSegH,
		SevenSegL,
		HexT2,
		HexT3,
		HexT4,
		HexT5
	);

	initial begin
		// Initial pedestrian request off
		PedRequestDisplay = 1'b0;

		// Test all count values from 0 to 15
		// Text should show rEd during this part
		Red   = 1'b1;
		Amber = 1'b0;
		Green = 1'b0;

		for (i = 0; i < 16; i = i + 1) begin
			Count = i[3:0];
			#20;
		end

		// Test pedestrian request indicator
		// HEX2 should display P when PedRequestDisplay = 1
		PedRequestDisplay = 1'b1;
		Count = 4'd15;
		#20;

		// Clear pedestrian request indicator
		// HEX2 should go blank again
		PedRequestDisplay = 1'b0;
		#20;

		// Test Green text: Grn
		Red   = 1'b0;
		Amber = 1'b0;
		Green = 1'b1;
		Count = 4'd10;
		#20;

		// Test Amber text: Abr
		Red   = 1'b0;
		Amber = 1'b1;
		Green = 1'b0;
		Count = 4'd3;
		#20;

		// Test Red text: rEd
		Red   = 1'b1;
		Amber = 1'b0;
		Green = 1'b0;
		Count = 4'd10;
		#20;

		$stop;
	end

endmodule