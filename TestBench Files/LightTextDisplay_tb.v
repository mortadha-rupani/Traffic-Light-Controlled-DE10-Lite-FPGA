`timescale 1 ns / 100 ps

module LightTextDisplay_tb;

	reg Red;
	reg Amber;
	reg Green;

	wire [6:0] HexT2;
	wire [6:0] HexT3;
	wire [6:0] HexT4;
	wire [6:0] HexT5;
	
	LightTextDisplay dut(
		Red,
		Amber,
		Green,
		HexT2,
		HexT3,
		HexT4,
		HexT5
	);

	integer i;

	initial begin
		for (i = 0; i < 8; i = i + 1) begin
			{Red, Amber, Green} = i[2:0];
			#20;
		end

		$stop;
	end

endmodule