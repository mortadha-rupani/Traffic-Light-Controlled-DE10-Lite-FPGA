module GreenBlinkControl(
	input GreenNorm,
	input CLK_sync,
	input [3:0] Count,
	output Green
);

	// Inverted upper count bits
	wire not_count3;
	wire not_count2;

	// last_three becomes high when Count is 0, 1, 2, or 3
	// In the actual Green phase, this is used for 3, 2, and 1
	wire last_three;

	// Output from mux that decides whether Green is solid or blinking
	wire green_select;

	// Invert Count[3] and Count[2]
	not(not_count3, Count[3]);
	not(not_count2, Count[2]);

	// Count <= 3 when Count[3] = 0 and Count[2] = 0
	and(last_three, not_count3, not_count2);

	// If last_three = 0, select constant 1, so Green is solid
	// If last_three = 1, select CLK_sync, so Green flashes
	Mux2to1_1bit green_blink_mux(
		1'b1,
		CLK_sync,
		last_three,
		green_select
	);

	// Final Green output
	// Green can only be on when GreenNorm is active
	and(Green, GreenNorm, green_select);

endmodule