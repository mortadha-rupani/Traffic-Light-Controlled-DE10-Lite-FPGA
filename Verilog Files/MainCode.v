module MainCode (
	input CLK_50MHz,
	input rst_n,
	input PedButton,
	output [6:0] HexH,
	output [6:0] HexL,
	output [6:0] HexT2,
	output [6:0] HexT3,
	output [6:0] HexT4,
	output [6:0] HexT5,
	output Green,
	output Red,
	output Amber
);

	wire CLK_1Hz;
	wire CLK_sync;
	wire [5:0] ControlSignal;
	wire [3:0] Count;
	wire PedActive;
	wire PedRequestDisplay;
	
	wire GreenNorm;
	wire RedNorm;
	wire AmberNorm;

	wire PedButtonPressed;

	// Generate divided clocks from 50 MHz board clock
	ClockDivider clkdiv(
		CLK_50MHz,
		rst_n,
		CLK_1Hz,
		CLK_sync
	);

	// Invert it so PedButtonPressed = 1 when button is pressed
	not(PedButtonPressed, PedButton);

	// Main traffic-light controller
	CoreLogic core(
		CLK_1Hz,
		CLK_sync,
		rst_n,
		PedButtonPressed,
		ControlSignal,
		PedActive,
		PedRequestDisplay
	);

	// Decode state/count into LEDs and countdown value
	Decoder dec(
		ControlSignal,
		PedActive,
		Count,
		GreenNorm,
		RedNorm,
		AmberNorm
	);

	// Red and Amber are used directly
	assign Red = RedNorm;
	assign Amber = AmberNorm;
	
	// Seven-segment countdown, phase text, and pedestrian P indicator
	SevenSegDisplay seg(
		Count,
		RedNorm,
		AmberNorm,
		GreenNorm,
		PedRequestDisplay,
		HexH,
		HexL,
		HexT2,
		HexT3,
		HexT4,
		HexT5
	);
	
	// Green output goes through blink control
	// so it flashes during countdown 3, 2, 1
	GreenBlinkControl greenblink(
		GreenNorm,
		CLK_sync,
		Count,
		Green
	);

endmodule