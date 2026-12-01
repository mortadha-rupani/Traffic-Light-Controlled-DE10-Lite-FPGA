`timescale 1 ns / 100 ps

module Mux2to1_1bit_tb;

	reg d0;
	reg d1;
	reg s;
	wire y;

	Mux2to1_1bit dut(
		d0,
		d1,
		s,
		y
	);

	integer i;

	initial begin
		for (i = 0; i < 8; i = i + 1) begin
			{d0, d1, s} = i;
			#20;
		end

		$stop;
	end

endmodule