module Decoder (
	input [5:0] ControlSignal,
	input PedActive,
	output [3:0] Count,
	output Green,
	output Red,
	output Amber
);

	// Split ControlSignal into:
	// State   = top 2 bits
	// CountUp = bottom 4 bits
	wire [1:0] State;
	wire [3:0] CountUp;

	// NormalLimit is 10 for Red/Green or 3 for Amber
	wire [3:0] NormalLimit;

	// FinalLimit is either NormalLimit or 15 for pedestrian Red
	wire [3:0] FinalLimit;

	// Inverted CountUp is used for two's complement subtraction
	wire [3:0] InvCountUp;

	wire unused_cout;

	// High only when current state is Red and pedestrian mode is active
	wire red_ped_active;

	// State and upward count from 6-bit control signal
	assign State   = ControlSignal[5:4];
	assign CountUp = ControlSignal[3:0];

	// Decode the 2-bit state into traffic light outputs
	// 00 = Red
	// 01 = Amber
	// 10 = Green
	// 11 = Amber
	StateDecode state_decode0(
		State,
		Red,
		Amber,
		Green
	);

	// Select the normal countdown limit
	// State[0] = 0 for Red/Green, so limit = 10
	// State[0] = 1 for Amber states, so limit = 3
	Mux2to1_4bit normal_limit_mux(
		4'd10,
		4'd3,
		State[0],
		NormalLimit
	);

	// Pedestrian extension only applies during Red
	and(red_ped_active, Red, PedActive);

	// If pedestrian mode is active during Red, use 15 as the limit.
	// Otherwise use the normal selected limit.
	Mux2to1_4bit ped_limit_mux(
		NormalLimit,
		4'd15,
		red_ped_active,
		FinalLimit
	);

	// Two's complement subtraction:
	// Count = FinalLimit - CountUp
	// Count = FinalLimit + ~CountUp + 1
	assign InvCountUp = ~CountUp;

	// Full adder reused as subtractor
	FourBitFullAdder subtractor0(
		FinalLimit,
		InvCountUp,
		1'b1,
		Count,
		unused_cout
	);

endmodule