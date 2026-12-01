module CoreLogic (
	input CLK,
	input CLK_sync,
	input rst_n,
	input PedButton,
	output [5:0] ControlSignal,
	output PedActive,
	output PedRequestDisplay
);

	// 2-bit state register
	// 00 = Red
	// 01 = Amber after Red
	// 10 = Green
	// 11 = Amber after Green
	reg [1:0] State;

	// Stores whether the current Red phase is pedestrian-extended
	reg PedActiveReg;

	// Setting controls how long each phase lasts
	// 9  gives 10 counts: 0 to 9
	// 2  gives 3 counts: 0 to 2
	// 14 gives 15 counts: 0 to 14
	reg [3:0] Setting;

	// Counter output
	wire [3:0] Count;

	// Goes high when Count reaches Setting
	wire hit_limit;

	// Pedestrian request signals
	wire PedRequest;
	wire ClearRequest;

	// Output current pedestrian-active status
	assign PedActive = PedActiveReg;

	// Output latched request to display P on seven-segment display
	assign PedRequestDisplay = PedRequest;
	
	// Counter counts within each traffic-light phase
	CounterUnit counter0(
		CLK,
		Setting,
		rst_n,
		Count
	);
	
	// Stores pedestrian request when button is pressed
	// Clears request after extended Red phase is complete
	PedestrianRequestLatch ped_latch(
		CLK,
		rst_n,
		PedButton,
		ClearRequest,
		PedRequest
	);

	// Select phase length
	always @(*) begin
		if ((State == 2'b00) && PedActiveReg) begin
			Setting = 4'd14;   // Red with pedestrian request = 15 seconds
		end
		else if (State[0] == 1'b1) begin
			Setting = 4'd2;    // Amber = 3 seconds
		end
		else begin
			Setting = 4'd9;    // Normal Red/Green = 10 seconds
		end
	end

	// End of phase detection
	assign hit_limit = (Count == Setting);

	// Clear request at end of pedestrian-extended Red phase
	assign ClearRequest = (State == 2'b00) & hit_limit & PedActiveReg;

	// Build 6-bit control signal:
	// ControlSignal[5:4] = State
	// ControlSignal[3:0] = Count
	assign ControlSignal[5] = State[1];
	assign ControlSignal[4] = State[0];
	assign ControlSignal[3] = Count[3];
	assign ControlSignal[2] = Count[2];
	assign ControlSignal[1] = Count[1];
	assign ControlSignal[0] = Count[0];

	// State transition logic
	always @(posedge CLK or negedge rst_n) begin
		if (!rst_n) begin
			State <= 2'b00;        // Reset to Red
			PedActiveReg <= 1'b0; // No pedestrian extension after reset
		end
		else if (hit_limit) begin
			case (State)

				2'b00: begin
					State <= 2'b01;          // Red -> Amber
					PedActiveReg <= 1'b0;   // Pedestrian phase finished
				end

				2'b01: begin
					State <= 2'b10;          // Amber -> Green
				end

				2'b10: begin
					State <= 2'b11;          // Green -> Amber
				end

				2'b11: begin
					State <= 2'b00;          // Amber -> Red
					PedActiveReg <= PedRequest; // Apply request to next Red phase
				end

				default: begin
					State <= 2'b00;
					PedActiveReg <= 1'b0;
				end

			endcase
		end
	end

endmodule