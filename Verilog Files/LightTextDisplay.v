module LightTextDisplay(
	input Red,
	input Amber,
	input Green,
	input PedRequest,
	output [6:0] HexT2,
	output [6:0] HexT3,
	output [6:0] HexT4,
	output [6:0] HexT5
);

	wire NoLight;
	assign NoLight = ~(Red | Amber | Green);

	// HEX4 = first letter
	// Red   -> r
	// Green -> G
	// Amber -> A

	assign HexT5[0] = Red | NoLight;          // a
	assign HexT5[1] = Red | Green | NoLight;  // b
	assign HexT5[2] = Red | NoLight;          // c
	assign HexT5[3] = Red | Amber | NoLight;  // d
	assign HexT5[4] = NoLight;                // e
	assign HexT5[5] = Red | NoLight;          // f
	assign HexT5[6] = Green | NoLight;        // g

	// HEX3 = second letter
	// Red   -> E
	// Green -> r
	// Amber -> b

	assign HexT4[0] = Green | Amber | NoLight; // a
	assign HexT4[1] = 1'b1;                    // b
	assign HexT4[2] = Red | Green | NoLight;   // c
	assign HexT4[3] = Green | NoLight;         // d
	assign HexT4[4] = NoLight;                 // e
	assign HexT4[5] = Green | NoLight;         // f
	assign HexT4[6] = NoLight;                 // g

	// HEX2 = third letter
	// Red   -> d
	// Green -> n
	// Amber -> r


	assign HexT3[0] = 1'b1;                    // a
	assign HexT3[1] = Amber | Green | NoLight; // b
	assign HexT3[2] = Amber | NoLight;         // c
	assign HexT3[3] = Amber | Green | NoLight; // d
	assign HexT3[4] = NoLight;                 // e
	assign HexT3[5] = 1'b1;                    // f
	assign HexT3[6] = NoLight;                 // g
	
	// HEX2 = pedestrian request indicator
	// PedRequest = 1 -> P
	// PedRequest = 0 -> blank

	// P = a b e f g

	assign HexT2[0] = ~PedRequest;  // a
	assign HexT2[1] = ~PedRequest;  // b
	assign HexT2[2] = 1'b1;         // c
	assign HexT2[3] = 1'b1;         // d
	assign HexT2[4] = ~PedRequest;  // e
	assign HexT2[5] = ~PedRequest;  // f
	assign HexT2[6] = ~PedRequest;  // g

endmodule