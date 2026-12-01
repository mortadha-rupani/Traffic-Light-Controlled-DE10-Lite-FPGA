`timescale 1 ns / 100 ps

module Decoder_tb;

	reg [5:0] ControlSignal;
	reg PedActive;

	wire [3:0] Count;
	wire Green;
	wire Red;
	wire Amber;
	
	Decoder dut(
		ControlSignal,
		PedActive,
		Count,
		Green,
		Red,
		Amber
	);

	integer i;

	initial begin

		// Initial values
		ControlSignal = 6'b00_0000;
		PedActive = 1'b0;

		// Normal Red phase
		// State = 00, PedActive = 0
		for (i = 0; i < 10; i = i + 1) begin
			ControlSignal = {2'b00, i[3:0]};
			#20;
		end

		// Amber after Red
		// State = 01
		for (i = 0; i < 3; i = i + 1) begin
			ControlSignal = {2'b01, i[3:0]};
			#20;
		end

		// Green phase
		// State = 10
		for (i = 0; i < 10; i = i + 1) begin
			ControlSignal = {2'b10, i[3:0]};
			#20;
		end

		// Amber after Green
		// State = 11
		for (i = 0; i < 3; i = i + 1) begin
			ControlSignal = {2'b11, i[3:0]};
			#20;
		end

		// Pedestrian Red mode
		// State = 00, PedActive = 1
		PedActive = 1'b1;

		for (i = 0; i < 15; i = i + 1) begin
			ControlSignal = {2'b00, i[3:0]};
			#20;
		end

		// Check PedActive does not affect Amber
		for (i = 0; i < 3; i = i + 1) begin
			ControlSignal = {2'b01, i[3:0]};
			#20;
		end

		// Check PedActive does not affect Green
		for (i = 0; i < 10; i = i + 1) begin
			ControlSignal = {2'b10, i[3:0]};
			#20;
		end

		$stop;
	end

endmodule