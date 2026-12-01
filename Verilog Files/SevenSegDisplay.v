module SevenSegDisplay(
	input [3:0] Count,
	input Red,
	input Amber,
	input Green,
	input PedRequestDisplay,
	output [6:0] SevenSegH,
	output [6:0] SevenSegL,
	output [6:0] HexT2,
	output [6:0] HexT3,
	output [6:0] HexT4,
	output [6:0] HexT5
);

	// BCD outputs from binary_to_bcd
	// BCD4 is the tens digit
	// BCD3 to BCD0 are the ones digit
	wire BCD0;
	wire BCD1;
	wire BCD2;
	wire BCD3;
	wire BCD4;

	// Convert 4-bit binary Count into BCD format
	// This allows values 0 to 15 to be displayed as decimal
	binary_to_bcd bin2bcd0(
		Count[3],
		Count[2],
		Count[1],
		Count[0],
		BCD0,
		BCD1,
		BCD2,
		BCD3,
		BCD4
	);

	// Low digit = ones digit
	// Displays 0 to 9, or 0 to 5 for values 10 to 15
	bcd_to_7seg segL(
		BCD3,
		BCD2,
		BCD1,
		BCD0,
		SevenSegL
	);

	// High digit = tens digit
	// For values 0 to 15, tens digit is only 0 or 1
	bcd_to_7seg segH(
		1'b0,
		1'b0,
		1'b0,
		BCD4,
		SevenSegH
	);

	// Text display:
	// HEX5 HEX4 HEX3 show rEd, Abr, or Grn
	// HEX2 shows P when pedestrian request is latched
	LightTextDisplay text(
		Red,
		Amber,
		Green,
		PedRequestDisplay,
		HexT2,
		HexT3,
		HexT4,
		HexT5
	);

endmodule